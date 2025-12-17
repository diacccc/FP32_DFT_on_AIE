//===- test.cpp -------------------------------------------000---*- C++ -*-===//
//
// This file is licensed under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// Copyright (C) 2023, Advanced Micro Devices, Inc.
//
//===----------------------------------------------------------------------===//

#include "cxxopts.hpp"
#include <bits/stdc++.h>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <ctime>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <stdfloat>
#include <complex>
#include <cmath>
#include <bitset>
#include <fftw3.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

#include "xrt/xrt_bo.h"
#include "xrt/xrt_device.h"
#include "xrt/xrt_kernel.h"

#include "common.h"

#ifndef DATATYPES_USING_DEFINED
#define DATATYPES_USING_DEFINED
#ifndef DTYPE_IN
#define DTYPE_IN std::bfloat16_t
#endif
#ifndef DTYPE_OUT
#define DTYPE_OUT std::bfloat16_t
#endif
#ifndef DTYPE_ACC
#define DTYPE_ACC float
#endif

#ifndef DTYPE_PRECISION
#define DTYPE_PRECISION float
#endif

using A_DATATYPE = DTYPE_IN;
using B_DATATYPE = DTYPE_PRECISION;
using C_DATATYPE = DTYPE_OUT;
using ACC_DATATYPE = DTYPE_ACC;
#endif

#define XSTR(X) STR(X)
#define STR(X) #X

constexpr long long verify_stochastic_threshold = 1024 * 1024 * 1024;
constexpr int verify_stochastic_n_samples = 1000;
constexpr bool profile = true;
// Verification tolerance
// See "Note on Numerical Tolerances" in README.md
float abs_tol = matmul_common::get_abs_tol<C_DATATYPE>();
float rel_tol = matmul_common::get_rel_tol<C_DATATYPE>();

/**
 * Perform variable-size FFT using FFTW with batch processing
 * @param input: Input data as complex<float> array [batch_size * fft_size]
 * @param output: Output data as complex<float> array [batch_size * fft_size]  
 * @param fft_size: Size of each FFT (e.g., 8, 16, 32, 64, etc.)
 * @param batch_size: Number of FFTs to compute
 * @param forward: true for forward FFT, false for inverse FFT
 */
void fft_variable_batch(std::complex<float>* input, 
                       std::complex<float>* output, 
                       int fft_size,
                       int batch_size, 
                       bool forward = true) {
    
    // FFTW uses fftwf_complex which is compatible with std::complex<float>
    fftwf_complex* in = reinterpret_cast<fftwf_complex*>(input);
    fftwf_complex* out = reinterpret_cast<fftwf_complex*>(output);
    
    // Create FFTW plan for batched variable-size FFT
    // Parameters: rank=1 (1D FFT), n=fft_size, howmany=batch_size (batch count)
    // inembed=NULL, istride=1, idist=fft_size (distance between FFTs in input)
    // onembed=NULL, ostride=1, odist=fft_size (distance between FFTs in output)
    int sign = forward ? FFTW_FORWARD : FFTW_BACKWARD;
    
    fftwf_plan plan = fftwf_plan_many_dft(
        1,                    // rank (1D)
        &fft_size,            // n (FFT size)
        batch_size,           // howmany (batch size)
        in,                   // input
        NULL,                 // inembed
        1,                    // istride
        fft_size,             // idist
        out,                  // output
        NULL,                 // onembed  
        1,                    // ostride
        fft_size,             // odist
        sign,                 // sign (FORWARD/BACKWARD)
        FFTW_ESTIMATE         // flags
    );
    
    if (plan == NULL) {
        std::cerr << "FFTW plan creation failed for size " << fft_size << "!" << std::endl;
        return;
    }
    
    // Execute the FFT
    fftwf_execute(plan);
    
    // Clean up
    fftwf_destroy_plan(plan);
    
    // If inverse FFT, normalize by N (fft_size)
    if (!forward) {
        float norm_factor = 1.0f / static_cast<float>(fft_size);
        for (int i = 0; i < batch_size * fft_size; i++) {
            output[i] *= norm_factor;
        }
    }
}


std::string format_bits_with_spaces(uint32_t value) {
    std::bitset<32> bits(value);
    std::string bit_str = bits.to_string();
    return bit_str.substr(24, 8) + " " + 
           bit_str.substr(16, 8) + " " + 
           bit_str.substr(8, 8) + " " + 
           bit_str.substr(0, 8);
}

int main(int argc, const char *argv[]) {
  // Program arguments parsing
  cxxopts::Options options("Matrix Matrix Multiplication Test");
  cxxopts::ParseResult vm;
  matmul_common::add_default_options(options);

  matmul_common::parse_options(argc, argv, options, vm);
  int verbosity = vm["verbosity"].as<int>();
  int do_verify = vm["verify"].as<bool>();
  int n_iterations = vm["iters"].as<int>();
  int n_warmup_iterations = vm["warmup"].as<int>();
  int trace_size = vm["trace_sz"].as<int>();
  int b_col_maj = vm["b_col_maj"].as<int>();
  int c_col_maj = vm["c_col_maj"].as<int>();

  // Fix the seed to ensure reproducibility in CI.
  srand(1726250518); // srand(time(NULL));

  int M = vm["M"].as<int>();
  int K = vm["K"].as<int>();
  int N = vm["N"].as<int>();

  std::cout << "iters: " << n_iterations << ", warmup: " << n_warmup_iterations << std::endl;

  int m = 8;
  int n = 8;
  int k = 8;


  bool do_verify_stochastic =
      (long long)M * N * K > verify_stochastic_threshold;

  if (verbosity >= 1) {
    std::cout << "Matrix size " << M << "x" << K << "x" << N << std::endl;
  }

  int A_VOLUME = M * K;
  int B_VOLUME = N * K;
  int C_VOLUME = M * N;

  size_t A_SIZE = (A_VOLUME * sizeof(A_DATATYPE));
  size_t B_SIZE = (B_VOLUME * sizeof(B_DATATYPE));
  size_t C_SIZE = (C_VOLUME * sizeof(C_DATATYPE));

  std::vector<uint32_t> instr_v =
      test_utils::load_instr_binary(vm["instr"].as<std::string>());

  if (verbosity >= 1)
    std::cout << "Sequence instr count: " << instr_v.size() << "\n";

  // Start the XRT test code
  // Get a device handle
  unsigned int device_index = 0;
  auto device = xrt::device(device_index);

  // Load the xclbin
  if (verbosity >= 1)
    std::cout << "Loading xclbin: " << vm["xclbin"].as<std::string>() << "\n";
  auto xclbin = xrt::xclbin(vm["xclbin"].as<std::string>());

  if (verbosity >= 1)
    std::cout << "Kernel opcode: " << vm["kernel"].as<std::string>() << "\n";
  std::string Node = vm["kernel"].as<std::string>();

  // Get the kernel from the xclbin
  auto xkernels = xclbin.get_kernels();
  auto xkernel = *std::find_if(xkernels.begin(), xkernels.end(),
                               [Node, verbosity](xrt::xclbin::kernel &k) {
                                 auto name = k.get_name();
                                 if (verbosity >= 1) {
                                   std::cout << "Name: " << name << std::endl;
                                 }
                                 return name.rfind(Node, 0) == 0;
                               });
  auto kernelName = xkernel.get_name();

  if (verbosity >= 1)
    std::cout << "Registering xclbin: " << vm["xclbin"].as<std::string>()
              << "\n";

  device.register_xclbin(xclbin);

  // get a hardware context
  if (verbosity >= 1)
    std::cout << "Getting hardware context.\n";
  xrt::hw_context context(device, xclbin.get_uuid());

  // get a kernel handle
  if (verbosity >= 1)
    std::cout << "Getting handle to kernel:" << kernelName << "\n";
  auto kernel = xrt::kernel(context, kernelName);

  auto bo_instr = xrt::bo(device, instr_v.size() * sizeof(int),
                          XCL_BO_FLAGS_CACHEABLE, kernel.group_id(1));
  auto bo_a =
      xrt::bo(device, A_SIZE, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(3));
  auto bo_b =
      xrt::bo(device, B_SIZE, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(4));
  auto bo_out =
      xrt::bo(device, C_SIZE, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(5));

  auto bo_tmp1 = xrt::bo(device, 1, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(6));

  // Workaround so we declare a really small trace buffer when one is not used
  int tmp_trace_size = (trace_size > 0) ? trace_size : 1;
  auto bo_trace = xrt::bo(device, tmp_trace_size * 4, XRT_BO_FLAGS_HOST_ONLY,
                          kernel.group_id(7));

  if (verbosity >= 1) {
    std::cout << "Writing data into buffer objects.\n";
  }

  A_DATATYPE *bufA = bo_a.map<A_DATATYPE *>();
  std::vector<A_DATATYPE> AVec(A_VOLUME);
  
  // Initialize AVec with Radix-4 DFT twiddle factor matrix (8x8)
  // Each twiddle factor W_k = exp(-j*2*pi*k/4) is represented as a 2x2 matrix:
  // [W_k_real, -W_k_imag]
  // [W_k_imag,  W_k_real]
  
  // Clear the matrix first
  std::fill(AVec.begin(), AVec.end(), A_DATATYPE(0));
  
  // Lookup table for 4-point DFT twiddle factors W_k = exp(-j*2*pi*k/4)
  // Precomputed values for k = 0, 1, 2, 3
  const float twiddle_real[4] = {
    1.0,           // W_0 = exp(-j*2*pi*0/4) = 1
    0.0,           // W_1 = exp(-j*2*pi*1/4) = 0
    -1.0,          // W_2 = exp(-j*2*pi*2/4) = -1
    0.0            // W_3 = exp(-j*2*pi*3/4) = 0
  };
  
  const float twiddle_imag[4] = {
    0.0,           // W_0 imaginary part = 0
    -1.0,          // W_1 imaginary part = -1
    0.0,           // W_2 imaginary part = 0
    1.0            // W_3 imaginary part = 1
  };
  
  // For an 8x8 matrix with 2x2 blocks representing complex twiddle factors
  // We have 4x4 = 16 twiddle factors, but using 4-point DFT pattern
  const int twiddle_size = 4; // 4x4 twiddle factors for 4-point DFT expanded to 8x8
  
  for (int row = 0; row < twiddle_size; row++) {
    for (int col = 0; col < twiddle_size; col++) {
      // Calculate twiddle factor index for 4-point DFT
      int k = (row * col) % 4; // Modulo 4 for 4-point DFT
      
      // Get precomputed twiddle factor values
      float w_real = twiddle_real[k];
      float w_imag = twiddle_imag[k];
      
      // Map to 2x2 block in the 8x8 matrix
      int base_row = row * 2;
      int base_col = col * 2;
      
      if (base_row + 1 < M && base_col + 1 < K) {
        // [w_real, -w_imag]
        // [w_imag,  w_real]
        AVec[base_row * K + base_col]     = A_DATATYPE(w_real);  // Real part
        AVec[base_row * K + base_col + 1] = A_DATATYPE(-w_imag); // -Imaginary part
        AVec[(base_row + 1) * K + base_col]     = A_DATATYPE(w_imag);  // Imaginary part
        AVec[(base_row + 1) * K + base_col + 1] = A_DATATYPE(w_real);  // Real part
      }
    }
  }
  // for (int i = 0; i < A_VOLUME; ++i) {
  //   // AVec[i] = matmul_common::get_random<A_DATATYPE>();
  //   AVec[i] = i;
  // }
  
  memcpy(bufA, AVec.data(), (AVec.size() * sizeof(A_DATATYPE)));
  B_DATATYPE *bufB = bo_b.map<B_DATATYPE *>();
  std::vector<B_DATATYPE> BVec(B_VOLUME);
  for (int i = 0; i < B_VOLUME; i++) {
    BVec[i] = matmul_common::get_random<B_DATATYPE>();
    // Diagonal:
    // if(i % N == i / N) {
    //   BVec[i] = 1.0;
    // } else {
    //   BVec[i] = 0.0;
    // }
  }
  memcpy(bufB, BVec.data(), (BVec.size() * sizeof(B_DATATYPE)));


  std::ofstream logfile("log.txt");
  
  logfile << "A Matrix (Twiddle Factors):" << std::endl;
  for (int i = 0; i < M; i++) {
    for (int j = 0; j < K; j++) {
      logfile << (int)*reinterpret_cast<int8_t*>(&AVec[i * K + j]) << " ";
    }
    logfile << std::endl;
  }
  
  logfile << "B Matrix (Input Data):" << std::endl;
  for (int j = 0; j < K; j++) {
    for (int i = 0; i < N; i++) {
      uint32_t bits = *reinterpret_cast<uint32_t*>(&BVec[i * K + j]);
      logfile << std::bitset<32>(bits) << " ";
    }
    logfile << std::endl;
  }

  // Initialize outputs; bufOut is results matrix plus tracing info
  char *bufOut = bo_out.map<char *>();
  std::vector<C_DATATYPE> CVec(C_VOLUME);
  memset(bufOut, 0, C_SIZE);

  char *bufTrace = bo_trace.map<char *>();
  if (trace_size > 0)
    memset(bufTrace, 0, trace_size);

  if (verbosity >= 2) {
    std::cout << "DTYPE_IN  = " XSTR(DTYPE_IN) "\n";
    std::cout << "DTYPE_OUT = " XSTR(DTYPE_OUT) "\n";
    std::cout << "Verification tolerance " << abs_tol << " absolute, "
              << rel_tol << " relative.\n";
    std::cout << "A = \n";
    matmul_common::print_matrix(AVec, K);
    std::cout << "B = \n";
    matmul_common::print_matrix(BVec, N);
  }

  // Instruction buffer for DMA configuration
  void *bufInstr = bo_instr.map<void *>();
  memcpy(bufInstr, instr_v.data(), instr_v.size() * sizeof(int));

  bo_instr.sync(XCL_BO_SYNC_BO_TO_DEVICE);
  bo_a.sync(XCL_BO_SYNC_BO_TO_DEVICE);
  bo_b.sync(XCL_BO_SYNC_BO_TO_DEVICE);
  bo_out.sync(XCL_BO_SYNC_BO_TO_DEVICE);
  if (trace_size > 0)
    bo_trace.sync(XCL_BO_SYNC_BO_TO_DEVICE);

  unsigned num_iter = n_iterations + n_warmup_iterations;
  float npu_time_total = 0;
  float npu_time_min = 9999999;
  float npu_time_max = 0;

  int min_kernel_cycles = 1 << 30;
  int max_kernel_cycles = 0;
  long long sum_kernel_cycles = 0;
  int num_samples = 0;

  int errors = 0;
  float macs = 2.0 * float(M) * float(K) * float(N);

  for (unsigned iter = 0; iter < num_iter; iter++) {

    if (verbosity >= 1) {
      std::cout << "Running Kernel (iteration " << iter << ").\n";
    }
    auto start = std::chrono::high_resolution_clock::now();
    unsigned int opcode = 3;
    auto run = kernel(opcode, bo_instr, instr_v.size(), bo_a, bo_b, bo_out,
                      bo_tmp1, bo_trace);
    ert_cmd_state r = run.wait();
    if (r != ERT_CMD_STATE_COMPLETED) {
      std::cout << "Kernel did not complete. Returned status: " << r << "\n";
      return 1;
    }
    auto stop = std::chrono::high_resolution_clock::now();
    bo_out.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
    if (trace_size > 0)
      bo_trace.sync(XCL_BO_SYNC_BO_FROM_DEVICE);

    if (iter < n_warmup_iterations) {
      /* Warmup iterations do not count towards average runtime. */
      continue;
    }

    std::vector<std::complex<float>> CVec_ref(C_VOLUME / 2);
    std::vector<std::complex<float>> BVec_ref(B_VOLUME / 2);
    for (int i = 0; i < B_VOLUME; i += 2) {
      BVec_ref[i / 2] = std::complex<float>((float)BVec[i], (float)BVec[i + 1]);
    }
    fft_variable_batch(reinterpret_cast<std::complex<float>*>(BVec_ref.data()),
                         reinterpret_cast<std::complex<float>*>(CVec_ref.data()),
                         4, N, true);


    memcpy(CVec.data(), bufOut, (CVec.size() * sizeof(C_DATATYPE)));
    std::ofstream errorfile("error.csv");
    errorfile << "index,batch_index,real,imag,ref_real,ref_imag,abs_error_real,abs_error_imag\n";
    for (int i = 0; i < CVec_ref.size(); ++i) {
      int x = i % 4; 
      int y = i / 4;
      float real_val = *reinterpret_cast<float*>(&CVec[2 * x * N + y]);
      float imag_val = *reinterpret_cast<float*>(&CVec[(2 * x + 1) * N + y]);
      errorfile << i << "," << i / 4 << "," << real_val << ","
                 << imag_val << "," << CVec_ref[i].real() << ","
                 << CVec_ref[i].imag() << "," << std::abs(CVec_ref[i].real() - real_val) << ","
                 << std::abs(CVec_ref[i].imag() - imag_val) << "\n";
    }

    // for (int i = 0; i < K; ++i) {
    //   for (int j = 0; j < N; ++j) {
    //     float val = *reinterpret_cast<float*>(&BVec[i + j * K]);
    //     printf("%5.2f ", val);
    //   }
    //   printf("\n");
    // }

    // printf("\n");

    // logfile << "C Matrix (Output Data):" << std::endl;

    // for (int i = 0; i < M; ++i) {
    //   for (int j = 0; j < N; ++j) {
    //     // float val = *reinterpret_cast<float*>(&CVec[i * N + j]);
    //     // printf("%5.2f ", val);
    //     int32_t val = *reinterpret_cast<int32_t*>(&CVec[i * N + j]);
        
    //     // Method 1: Using bit shifts and masks
    //     int8_t byte0 = (val >> 0) & 0xFF;   // LSB (bits 0-7)
    //     int8_t byte1 = (val >> 8) & 0xFF;   // bits 8-15
    //     int8_t byte2 = (val >> 16) & 0xFF;  // bits 16-23
    //     int8_t byte3 = (val >> 24) & 0xFF;  // MSB (bits 24-31)
    //     printf("[%4d %4d %4d %4d] ", byte3, byte2, byte1, byte0);
      
    //   }
    //   printf("\n");
    // }
    // printf("\n");
    

    if (profile) {
      for (int ilocal = 0; ilocal < M; ilocal += m) {
        for (int jlocal = 0; jlocal < N; jlocal += n) {
          int kernel_cycles = 0;
          memcpy(&kernel_cycles, (int *) (((C_DATATYPE *) bufOut) + ilocal*N + jlocal) + 0, sizeof(int));
          if (verbosity >= 1) {
            std::cout << "Kernel cycles: " << kernel_cycles << std::endl;
          }

          min_kernel_cycles = std::min(min_kernel_cycles, kernel_cycles);
          max_kernel_cycles = std::max(max_kernel_cycles, kernel_cycles);
          sum_kernel_cycles += kernel_cycles;
          num_samples++;
        }
      }
    }

    for (int j = 0; j < M; ++j) {
      for (int i = 0; i < N; ++i) {
        logfile << std::bitset<32>(static_cast<uint32_t>(CVec[i + j * N])) << " | ";
      }
      logfile << std::endl;
    }

    logfile.close();
    // if (do_verify) {
    //   memcpy(CVec.data(), bufOut, (CVec.size() * sizeof(C_DATATYPE)));
    //   if (verbosity >= 1) {
    //     if (do_verify_stochastic) {
    //       std::cout << "Verifying " << verify_stochastic_n_samples
    //                 << " random samples against reference matmul ..."
    //                 << std::endl;
    //     } else {
    //       std::cout << "Verifying against reference matmul ..." << std::endl;
    //     }
    //   }
    //   auto vstart = std::chrono::system_clock::now();
    //   if (do_verify_stochastic) {
    //     errors = matmul_common::verify_stochastic<A_DATATYPE, C_DATATYPE,
    //                                               ACC_DATATYPE>(
    //         M, N, K, AVec, BVec_ref, CVec, verify_stochastic_n_samples, verbosity,
    //         abs_tol, rel_tol, b_col_maj, c_col_maj);
    //   } else {
    //     errors = matmul_common::verify<A_DATATYPE, C_DATATYPE, ACC_DATATYPE>(
    //         M, N, K, AVec, BVec_ref, CVec, verbosity, abs_tol, rel_tol, b_col_maj,
    //         c_col_maj);
    //   }
    //   auto vstop = std::chrono::system_clock::now();
    //   float vtime =
    //       std::chrono::duration_cast<std::chrono::seconds>(vstop - vstart)
    //           .count();
    //   if (verbosity >= 1) {
    //     std::cout << "Verify time: " << vtime << " s." << std::endl;
    //   }
    // } else {
    //   if (verbosity >= 1)
    //     std::cout << "WARNING: matmul results not verified." << std::endl;
    // }

    float npu_time =
        std::chrono::duration_cast<std::chrono::microseconds>(stop - start)
            .count();

    npu_time_total += npu_time;
    npu_time_min = (npu_time < npu_time_min) ? npu_time : npu_time_min;
    npu_time_max = (npu_time > npu_time_max) ? npu_time : npu_time_max;
  }

  // Only write out trace of last iteration.
  if (trace_size > 0) {
    matmul_common::write_out_trace((char *)bufTrace, trace_size,
                                   vm["trace_file"].as<std::string>());
  }

  std::cout << std::endl
            << "Avg NPU matmul time: " << npu_time_total / n_iterations << "us."
            << std::endl;
  std::cout << "Avg NPU gflops: "
            << macs / (1000 * npu_time_total / n_iterations) << std::endl;

  std::cout << std::endl
            << "Min NPU matmul time: " << npu_time_min << "us." << std::endl;
  std::cout << "Max NPU gflops: " << macs / (1000 * npu_time_min) << std::endl;

  std::cout << std::endl
            << "Max NPU matmul time: " << npu_time_max << "us." << std::endl;
  std::cout << "Min NPU gflops: " << macs / (1000 * npu_time_max) << std::endl;


  if (profile) {
    std::cout << std::endl
              << "Avg NPU kernel time: "
              << sum_kernel_cycles / num_samples << " cycles" << std::endl;

    std::cout << "Min NPU kernel time: "
              << min_kernel_cycles << " cycles" << std::endl;

    std::cout << "Max NPU kernel time: "
              << max_kernel_cycles << " cycles" << std::endl;
  }

  if (!errors) {
    std::cout << "\nPASS!\n\n";
    return 0;
  } else {
    std::cout << "\nError count: " << errors;
    if (do_verify_stochastic) {
      std::cout << " (out of " << verify_stochastic_n_samples
                << " random samples)";
    }
    std::cout << "\n\n";

    std::cout << "\nFailed.\n\n";
    return 1;
  }
}
