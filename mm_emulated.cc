//===- mm.cc ----------------------------------------------000---*- C++ -*-===//
//
// This file is licensed under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
// Copyright (C) 2025, Advanced Micro Devices, Inc.
//
//===----------------------------------------------------------------------===//

#define NOCPP

#include <stdio.h>
#include <stdlib.h>

#define REL_WRITE 0
#define REL_READ 1

#include <aie_api/aie.hpp>

#include "../aie_kernel_utils.h"

#include "zero.cc"

#define PROFILING 1

template <typename T_in, typename T_out, int rowA, int colA, int colB,
          bool b_row_maj = true, bool c_row_maj = true>
static inline void matmul_scalar(T_in *a, T_in *b, T_out *c) {
  event0();
  for (int row = 0; row < rowA; row++) {
    for (int col = 0; col < colB; col++) {
      T_out running_sum = 0;
      for (int i = 0; i < colA; i++) {
        T_in a_val = a[row * colA + i];
        T_in b_val;
        if constexpr (b_row_maj) {
          b_val = b[i * colB + col];
        } else {
          b_val = b[i + col * colA];
        }
        running_sum += a_val * b_val;
      }
      T_out *c_ptr;
      if constexpr (c_row_maj) {
        c_ptr = &c[row * colB + col];
      } else {
        c_ptr = &c[row + col * rowA];
      }
      *c_ptr += running_sum;
    }
  }
  event1();
}

/* Blocked MatMul kernel (vectorized) utilizing the aie::mmul class.
 * The matrices are assumed to be pre-tiled with the following shapes
 * for the aie:mmul class: A => rxs, B => sxt, C => rxt.
 *
 * The matrix dimensions of the kernel are defined by rowA, colA and colB.
 * In this particular kernel we expand the aie::mmul two times in each
 * input matrices A (in 'm' dimension, or rowA) and B (in 'n' dimension, or
 * ColB), leading to a 2x2 expansion in output matrix C (see C00, C01, C10, C11
 * below). This expansion helps with accumulator registers usage, which leads in
 * attaining high kernel efficiency (SIMD utilization).
 *
 * Data within each tile (rxs, sxt and rxt) are assumed to be in row-major
 * order. Also, the entire tiles themselves are stored in row-major order, as
 * shown in the example below for matrix A:
 *
 *      <-s->
 *    _  ________________________
 * 	  r |  1 |  2 |  3 | ...
 * 	  _ |____|____|____|
 * 	    |  x | x+1| x+2| ...
 * 	    |____|____|____|
 * 	    |.
 * 	    |.
 * 	    |.
 *
 * A simplified example of this kernel can be found in the AIE-API
 * documentation: https://xilinx.github.io/aie_api/group__group__mmul.html
 */
template <typename T_in, typename T_out, unsigned rowA, unsigned colA,
          unsigned colB, unsigned r, unsigned s, unsigned t,
          bool b_row_maj = true, bool c_row_maj = true>
static inline void matmul_vectorized_2x2_mmul(const T_in *__restrict pA,
                                              const T_in *__restrict pB,
                                              T_out *__restrict pC) {

  using MMUL = aie::mmul<r, s, t, T_in, T_in, accauto>;

  event0();

  for (unsigned z = 0; z < rowA; z += 2)
    chess_prepare_for_pipelining chess_loop_range(4, ) {

      T_out *__restrict pC1;
      T_out *__restrict pC2;
      if constexpr (c_row_maj) {
        pC1 = pC + (z * colB) * MMUL::size_C;
        pC2 = pC + ((z + 1) * colB) * MMUL::size_C;
      }

      for (unsigned j = 0; j < colB; j += 2)
#ifdef OPT_PERF_ENABLED
        chess_flatten_loop
#endif
        {

          if constexpr (!c_row_maj) {
            pC1 = pC + j * rowA * MMUL::size_C + z * MMUL::size_C;
            pC2 = pC + (j + 1) * rowA * MMUL::size_C + z * MMUL::size_C;
          }
          const T_in *__restrict pA1 = pA + (z * colA) * MMUL::size_A;
          const T_in *__restrict pA2 = pA + ((z + 1) * colA) * MMUL::size_A;
          const T_in *__restrict pB1;
          const T_in *__restrict pB2;
          if constexpr (b_row_maj) {
            pB1 = pB + (j)*MMUL::size_B;
            pB2 = pB + (j + 1) * MMUL::size_B;
          } else {
            pB1 = pB + (j * colA) * MMUL::size_B;
            pB2 = pB + ((j + 1) * colA) * MMUL::size_B;
          }

          aie::vector<T_in, MMUL::size_A> A0;
          aie::vector<T_in, MMUL::size_A> A1;
          aie::vector<T_in, MMUL::size_B> B0;
          aie::vector<T_in, MMUL::size_B> B1;

          // Load partial results from C buffer for accumulation in-place. The
          // zero.cc function handles the zeroing of data when a new
          // accumulation is needed (after the 'K' reduction dimension)
          aie::vector<T_out, MMUL::size_C> acc_C00;
          aie::vector<T_out, MMUL::size_C> acc_C01;
          aie::vector<T_out, MMUL::size_C> acc_C10;
          aie::vector<T_out, MMUL::size_C> acc_C11;
          if constexpr (c_row_maj) {
            acc_C00 = aie::load_v<MMUL::size_C>(pC1);
            acc_C01 = aie::load_v<MMUL::size_C>(pC1 + MMUL::size_C);
            acc_C10 = aie::load_v<MMUL::size_C>(pC2);
            acc_C11 = aie::load_v<MMUL::size_C>(pC2 + MMUL::size_C);
          } else {
            acc_C00 = aie::transpose(aie::load_v<MMUL::size_C>(pC1), t, r);
            acc_C01 = aie::transpose(aie::load_v<MMUL::size_C>(pC2), t, r);
            acc_C10 = aie::transpose(
                aie::load_v<MMUL::size_C>(pC1 + MMUL::size_C), t, r);
            acc_C11 = aie::transpose(
                aie::load_v<MMUL::size_C>(pC2 + MMUL::size_C), t, r);
          }

          MMUL C00(acc_C00);
          MMUL C01(acc_C01);
          MMUL C10(acc_C10);
          MMUL C11(acc_C11);

          for (unsigned i = 0; i < colA; ++i)
#ifdef OPT_PERF_ENABLED
            chess_flatten_loop
#endif
            {
              A0 = aie::load_v<MMUL::size_A>(pA1);
              pA1 += MMUL::size_A;
              A1 = aie::load_v<MMUL::size_A>(pA2);
              pA2 += MMUL::size_A;
              if constexpr (b_row_maj) {
                B0 = aie::load_v<MMUL::size_B>(pB1);
                pB1 += MMUL::size_B * colB;
                B1 = aie::load_v<MMUL::size_B>(pB2);
                pB2 += MMUL::size_B * colB;
              } else {
                B0 = aie::transpose(aie::load_v<MMUL::size_B>(pB1), t, s);
                pB1 += MMUL::size_B;
                B1 = aie::transpose(aie::load_v<MMUL::size_B>(pB2), t, s);
                pB2 += MMUL::size_B;
              }

              C00.mac(A0, B0);
              C01.mac(A0, B1);
              C10.mac(A1, B0);
              C11.mac(A1, B1);
            }

          // TODO make shift right here to keep most significat bits
          // when lowering the output
          // example below shows how to shift right 10 bits
          // #define SHIFT 10
          // aie::store_v(pC1, C00.template to_vector<T_out>(SHIFT));

          if constexpr (c_row_maj) {
            aie::store_v(pC1, C00.template to_vector<T_out>());
            pC1 += MMUL::size_C;
            aie::store_v(pC1, C01.template to_vector<T_out>());
            pC1 += MMUL::size_C;
            aie::store_v(pC2, C10.template to_vector<T_out>());
            pC2 += MMUL::size_C;
            aie::store_v(pC2, C11.template to_vector<T_out>());
            pC2 += MMUL::size_C;
          } else {
            aie::store_v(pC1,
                         aie::transpose(C00.template to_vector<T_out>(), r, t));
            pC1 += MMUL::size_C;
            aie::store_v(pC2,
                         aie::transpose(C01.template to_vector<T_out>(), r, t));
            pC2 += MMUL::size_C;
            aie::store_v(pC1,
                         aie::transpose(C10.template to_vector<T_out>(), r, t));
            pC1 += MMUL::size_C;
            aie::store_v(pC2,
                         aie::transpose(C11.template to_vector<T_out>(), r, t));
            pC2 += MMUL::size_C;
          }
        }
    }

  event1();
}

template <typename T_in, typename T_out, unsigned rowA, unsigned colA,
          unsigned colB, unsigned r, unsigned s, unsigned t,
          bool b_row_maj = true, bool c_row_maj = true>
static inline void matmul_vectorized_1x1_mmul(const T_in *__restrict pA,
                                              const T_in *__restrict pB,
                                              T_out *__restrict pC) {

  using MMUL = aie::mmul<r, s, t, T_in, T_in, accauto>;

  event0();

  // Single MMUL block (1x1 expansion) - no unrolling in M or N dimension
  for (unsigned z = 0; z < rowA; ++z)
    chess_prepare_for_pipelining chess_loop_range(4, ) {

      T_out *__restrict pC_row;
      if constexpr (c_row_maj) {
        pC_row = pC + (z * colB) * MMUL::size_C;
      }

      for (unsigned j = 0; j < colB; ++j)
#ifdef OPT_PERF_ENABLED
        chess_flatten_loop
#endif
        {

          if constexpr (!c_row_maj) {
            pC_row = pC + j * rowA * MMUL::size_C + z * MMUL::size_C;
          }
          
          const T_in *__restrict pA_row = pA + (z * colA) * MMUL::size_A;
          const T_in *__restrict pB_col;
          
          if constexpr (b_row_maj) {
            pB_col = pB + j * MMUL::size_B;
          } else {
            pB_col = pB + (j * colA) * MMUL::size_B;
          }

          aie::vector<T_in, MMUL::size_A> A;
          aie::vector<T_in, MMUL::size_B> B;

          // Load partial results from C buffer for accumulation in-place
          aie::vector<T_out, MMUL::size_C> acc_C;
          if constexpr (c_row_maj) {
            acc_C = aie::load_v<MMUL::size_C>(pC_row);
          } else {
            acc_C = aie::transpose(aie::load_v<MMUL::size_C>(pC_row), t, r);
          }

          MMUL C(acc_C);

          for (unsigned i = 0; i < colA; ++i)
#ifdef OPT_PERF_ENABLED
            chess_flatten_loop
#endif
            {
              A = aie::load_v<MMUL::size_A>(pA_row);
              pA_row += MMUL::size_A;
              
              if constexpr (b_row_maj) {
                B = aie::load_v<MMUL::size_B>(pB_col);
                pB_col += MMUL::size_B * colB;
              } else {
                B = aie::transpose(aie::load_v<MMUL::size_B>(pB_col), t, s);
                pB_col += MMUL::size_B;
              }

              C.mac(A, B);
            }

          // Store result back to C
          if constexpr (c_row_maj) {
            aie::store_v(pC_row, C.template to_vector<T_out>());
            pC_row += MMUL::size_C;
          } else {
            aie::store_v(pC_row,
                         aie::transpose(C.template to_vector<T_out>(), r, t));
            pC_row += MMUL::size_C;
          }
        }
    }

  event1();
}

#ifdef B_COL_MAJ
constexpr bool is_b_row_maj = false;
#else
constexpr bool is_b_row_maj = true;
#endif

#ifdef C_COL_MAJ
constexpr bool is_c_row_maj = false;
#else
constexpr bool is_c_row_maj = true;
#endif

// The following kernel definitions use mmul shapes that have been found to be
// optimal for AIE2P in combination with the 2x2 mmul expanded kernel.
//
// All available matrix multiplication shapes in the AIE-API can be found here:
// https://xilinx.github.io/aie_api/group__group__mmul.html
//
// They are all defined based on the shape of the mmul, the input data format
// and the output data format.
//
// Additionally, they check for the correct
// divisibility of the tile dimensions. Note that while both the 'm' and 'n'
// dimensions of the mmul are expanded, the 'k' dimension is not.

template <unsigned m, unsigned k, unsigned n>
static inline void matmul_vectorized_4x4x8_i16_i16(const int16 *__restrict pA,
                                                   const int16 *__restrict pB,
                                                   int16 *__restrict pC) {
  constexpr int r = 4;
  constexpr int s = 4;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<int16, int16, (m / r), (k / s), (n / t), r,
                                    s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
                                                                      pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void matmul_vectorized_4x4x8_i16_i32(const int16 *__restrict pA,
                                                   const int16 *__restrict pB,
                                                   int32 *__restrict pC) {
  constexpr int r = 4;
  constexpr int s = 4;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<int16, int32, (m / r), (k / s), (n / t), r,
                                    s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
                                                                      pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void
matmul_vectorized_4x8x8_bf16_bf16(const bfloat16 *__restrict pA,
                                  const bfloat16 *__restrict pB,
                                  bfloat16 *__restrict pC) {
  constexpr int r = 4;
  constexpr int s = 8;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<bfloat16, bfloat16, (m / r), (k / s),
                                    (n / t), r, s, t, is_b_row_maj,
                                    is_c_row_maj>(pA, pB, pC);
}

// Note that this shape is only possible for bf16 when using bfp16 emulation
// during matmuls.
template <unsigned m, unsigned k, unsigned n>
static inline void
matmul_vectorized_8x8x8_bf16_bf16(const bfloat16 *__restrict pA,
                                  const bfloat16 *__restrict pB,
                                  bfloat16 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<bfloat16, bfloat16, (m / r), (k / s),
                                    (n / t), r, s, t, is_b_row_maj,
                                    is_c_row_maj>(pA, pB, pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void
matmul_vectorized_4x8x8_bf16_f32(const bfloat16 *__restrict pA,
                                 const bfloat16 *__restrict pB,
                                 float *__restrict pC) {
  constexpr int r = 4;
  constexpr int s = 8;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<bfloat16, float, (m / r), (k / s), (n / t),
                                    r, s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
                                                                         pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void
matmul_vectorized_8x8x8_bf16_f32(const bfloat16 *__restrict pA,
                                 const bfloat16 *__restrict pB,
                                 float *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<bfloat16, float, (m / r), (k / s), (n / t),
                                    r, s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
                                                                         pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void matmul_vectorized_8x8x8_i8_i8(const int8 *__restrict pA,
                                                 const int8 *__restrict pB,
                                                 int8 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<int8, int8, (m / r), (k / s), (n / t), r, s,
                                    t, is_b_row_maj, is_c_row_maj>(pA, pB, pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void matmul_vectorized_8x8x8_i8_i16(const int8 *__restrict pA,
                                                  const int8 *__restrict pB,
                                                  int16 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  static_assert(m % (2 * r) == 0);
  static_assert(k % s == 0);
  static_assert(n % (2 * t) == 0);

  return matmul_vectorized_2x2_mmul<int8, int16, (m / r), (k / s), (n / t), r,
                                    s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
                                                                      pC);
}

template <unsigned m, unsigned k, unsigned n>
static inline void matmul_vectorized_8x8x8_i8_i32(const int8 *__restrict pA,
                                                  const int8 *__restrict pB,
                                                  int32 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  // static_assert(m % (2 * r) == 0);
  // static_assert(k % s == 0);
  // static_assert(n % (2 * t) == 0);

  // return matmul_vectorized_2x2_mmul<int8, int32, (m / r), (k / s), (n / t), r,
  //                                   s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
  //                                                                     pC);

  return matmul_vectorized_1x1_mmul<int8, int32, (m / r), (k / s), (n / t), r,
                                    s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
                                                                      pC);

                                                                    }

template <unsigned m, unsigned k, unsigned n>
static inline void dft_vectorized_8x8x8_i8_i32(const int8 *__restrict pA,
                                                  const float *__restrict pB,
                                                  int32 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  // static_assert(m % (2 * r) == 0);
  // static_assert(k % s == 0);
  // static_assert(n % (2 * t) == 0);

  // return matmul_vectorized_2x2_mmul<int8, int32, (m / r), (k / s), (n / t), r,
  //                                   s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
  //                                                                     pC);
  int8 * pB_int8 = (int8 *) pB;
  return matmul_vectorized_1x1_mmul<int8, int32, (m / r), (k / s), (n / t), r,
                                    s, t, is_b_row_maj, is_c_row_maj>(pA, pB_int8,
                                                                      pC);

                                                                    }


#define KERNEL_INSTANCE(offset) \
    do { \
        v32float VecAlo = *(v32float *)(pA_f32 + offset); \
        v32float VecAhi = *(v32float *)(pA_f32 + offset + 32); \
        v32float VecBlo = *(v32float *)(pB + offset); \
        v32float VecBhi = *(v32float *)(pB + offset + 32); \
        v32accfloat ans_lo = mul_elem_32_accuracy_low(VecAlo, VecBlo); \
        v32accfloat ans_hi = mul_elem_32_accuracy_low(VecAhi, VecBhi); \
        *(v32accfloat *)(pC + offset) = ans_lo; \
        *(v32accfloat *)(pC + offset + 32) = ans_hi; \
    } while(0)

#define KERNEL_INSTANCE(offset) \
    do { \
        v64float VecA = *(v64float *)(pA_f32 + offset); \
        v64float VecB = *(v64float *)(pB + offset); \
        v64accfloat ans = *(v64accfloat *)(pC + offset); \
        ans = mac_elem_64_accuracy_fast(VecA, VecB, ans, 0, 0, 0); \
        *(v64accfloat *)(pC + offset) = ans; \
    } while(0)


#define REPEAT_KERNEL_10() \
    KERNEL_INSTANCE(0); KERNEL_INSTANCE(64); KERNEL_INSTANCE(128); KERNEL_INSTANCE(192); KERNEL_INSTANCE(256); \
    KERNEL_INSTANCE(320); KERNEL_INSTANCE(384); KERNEL_INSTANCE(448); KERNEL_INSTANCE(512); KERNEL_INSTANCE(576);
    
#define REPEAT_KERNEL_100() \
    REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); \
    REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); REPEAT_KERNEL_10(); REPEAT_KERNEL_10();

template <unsigned m, unsigned k, unsigned n>
/* m = 8, k = 8, n = 8 */
static inline void elem_matmul(const int8 *__restrict pA,
                                                  const float *__restrict pB,
                                                  int32 *__restrict pC) {
  
  // float pA_f32[m*k];
  // for (int i = 0; i < m*k; ++i) {
  //   pA_f32[i] = static_cast<float>(pA[i]);
  // }

  float *pA_f32 = (float *) pA;

  unsigned long long start;
  unsigned long long end;
  if constexpr (PROFILING) {
    start = get_cycles();
  }

        // v32float VecAlo = *(v32float *)pA_f32;
        // v32float VecAhi = *(v32float *)(pA_f32 + 32);

        // v32float VecBlo = *(v32float *)pB;
        // v32float VecBhi = *(v32float *)(pB + 32);
        
        // v32accfloat ans_lo = mul_elem_32_accuracy_fast(VecAlo, VecBlo);
        // v32accfloat ans_hi = mul_elem_32_accuracy_fast(VecAhi, VecBhi);
        
        // *(v32accfloat *)pC = ans_lo;
        // *(v32accfloat *)(pC + 32) = ans_hi;

        // v64float VecA = *(v64float *)pA_f32;
        // v64float VecB = *(v64float *)pB;
        //
        REPEAT_KERNEL_10();
        // KERNEL_INSTANCE(0);

        

        // REPEAT_KERNEL_100();
    


  if constexpr (PROFILING) {
    end = get_cycles();
  }
  if constexpr (PROFILING) {
    unsigned long long time = end - start;
    *((unsigned long long *)pC + 0) = time; // store without casting
  }
}

template <unsigned m, unsigned k, unsigned n>
static inline void dft_scalar(const int8 *__restrict pA,
                                                  const float *__restrict pB,
                                                  int32 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  // static_assert(m % (2 * r) == 0);
  // static_assert(k % s == 0);
  // static_assert(n % (2 * t) == 0);

  // return matmul_vectorized_2x2_mmul<int8, int32, (m / r), (k / s), (n / t), r,
  //                                   s, t, is_b_row_maj, is_c_row_maj>(pA, pB,
  //                                                                     pC);

  unsigned long long start;
  if constexpr (PROFILING) {
    start = get_cycles();
  }
  int8 pB_int8[k*4*n];
  for (int j = 0; j < n; ++j) {
    
    for (int i = 0; i < k; ++i) {
      const uint32_t bits = *reinterpret_cast<const uint32_t*>(&pB[j * k + i]);
      uint32_t mant = (bits & 0x007FFFFF) | 0x00800000; // add implicit leading 1;
      pB_int8[j * 4 * k + i] = pB[j * k + i] > 0 ? (static_cast<int8>((mant >> 17) & 0x7f)) : -(static_cast<int8>((mant >> 17) & 0x7f));
      pB_int8[j * 4 * k + i + k] = pB[j * k + i] > 0 ? (static_cast<int8>(((mant >> 10) & 0x7f))) : -(static_cast<int8>(((mant >> 10) & 0x7f)));
      pB_int8[j * 4 * k + i + 2 * k] = pB[j * k + i] > 0 ? (static_cast<int8>(((mant >> 3) & 0x7f))) : -(static_cast<int8>(((mant >> 3) & 0x7f)));
      pB_int8[j * 4 * k + i + 3 * k] = pB[j * k + i] > 0 ? (static_cast<int8>(((mant << 4) & 0x7f))) : -(static_cast<int8>(((mant << 4) & 0x7f)));
      // printf("pB_int8[%d] = %d\n", j * 4 * k + i, pB_int8[j * 4 * k + i]); // printf not available in AIE runtime
    }
  }
  int32 pC_int32[m*4*n];
  for (int i = 0; i < m*n*4; ++i) {
    pC_int32[i] = 0;
  }

  // for (int i = 0; i < m; ++i) {
  //   for (int j = 0; j < n; ++j) {
  //     int32_t val = *reinterpret_cast<const int32*>(&pB[i + j * m]);
  //     pC[i * n + j] = val;
  //   }
  // }
  if constexpr (PROFILING) {
    unsigned long long end;
    end = get_cycles();
    unsigned long long time = end - start;
    *((unsigned long long *)pC + 0) = time; // store without casting
    // if constexpr (START_STOP_PROFILING) {
    //   *(((unsigned long long *)pC) + 1) = start; // store without casting
    //   *(((unsigned long long *)pC) + 2) = end; // store without casting
    // }
  }

  
  
  matmul_scalar<int8, int32, m, k, 4*n, is_b_row_maj, is_c_row_maj>(const_cast<int8*>(pA), pB_int8,
                                                                      pC_int32);
  
  
  for (int j = 0; j < n; ++j) {
    for (int i = 0; i < m; ++i) {
      int64_t v0 = (((int64_t)pC_int32[i * 4 * n + j * 4]) << 21);
      int64_t v1 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 1]) << 14);
      int64_t v2 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 2]) << 7);
      int64_t v3 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 3]));
      int64_t val = v0 + v1 + v2 + v3;
      uint64_t abs_val = val < 0 ? -val : val;
      
      // Custom implementation to replace __builtin_clzll
      int leading_zeros = 0;
      if (abs_val == 0) {
        leading_zeros = 64;
      } else {
        uint64_t temp = abs_val;
        if (temp <= 0xFFFFFFFFULL) { leading_zeros += 32; temp <<= 32; }
        if (temp <= 0xFFFFFFFFFFFFULL) { leading_zeros += 16; temp <<= 16; }
        if (temp <= 0xFFFFFFFFFFFFFFULL) { leading_zeros += 8; temp <<= 8; }
        if (temp <= 0xFFFFFFFFFFFFFFFULL) { leading_zeros += 4; temp <<= 4; }
        if (temp <= 0x3FFFFFFFFFFFFFFFULL) { leading_zeros += 2; temp <<= 2; }
        if (temp <= 0x7FFFFFFFFFFFFFFFULL) { leading_zeros += 1; }
      }
      int msb_pos = 63 - leading_zeros;

      uint32_t exp = (msb_pos - 23) + 127 - 4; 
      uint32_t mant = (abs_val >> (msb_pos - 23)) & 0x7FFFFF; 
      uint32_t result_bits = (val < 0 ? 0x80000000 : 0) | (exp << 23) | mant;
      if (!(i == 0 && j == 0))
      pC[j + i * n] = *reinterpret_cast<int32*>(&result_bits);
    }
  }

}


template <unsigned m, unsigned k, unsigned n>
static inline void dft_vectorized(const int8 *__restrict pA,
                                                  const float *__restrict pB,
                                                  int32 *__restrict pC) {
  constexpr int r = 8;
  constexpr int s = 8;
  constexpr int t = 8;

  int8 pB_int8[k*4*n] = {0};
  int32 pC_int32[m*4*n] = {0};

  

  unsigned long long start;
  if constexpr (PROFILING) {
    start = get_cycles();
  }

  const v16int32 MANT = broadcast_s32(0x007FFFFF);
  const v16int32 SIGN = broadcast_s32(0x00800000);
  const v16int32 ZERO = broadcast_s32(0x00000000);
  
  
  // const v16int32 SPLIT1 = broadcast_s32(0x007F0000);
  // const v16int32 SPLIT2 = broadcast_s32(0x00007F00);
  // const v16int32 SPLIT3 = broadcast_s32(0x0000007F);
  // for (int i = 0; i < n; i += 2) {
  //   v16int32 bits = *(v16int32 *)(pB + i * k);
  //   unsigned int mask;
  //   min_ge(bits, ZERO, mask);
  //   unsigned long long mask_lo = (unsigned long long)mask & 0xFF;
  //   unsigned long long mask_hi = (unsigned long long)mask & 0xFF00;
  //   unsigned long long sign_mask = mask_lo + (mask_lo << 8) + (mask_lo << 16) + (mask_lo << 24) +
  //                                  (mask_hi << 24) + (mask_hi << 32) + (mask_hi << 40) + (mask_hi << 48);
  //   v16int32 mant = (bits & MANT) | SIGN; // add implicit leading 1;
  //   v16int32 B0 = ups_to_v16acc32(srs_to_v16int16(mant, 17), 24);
  //   v16int32 B1 = ups_to_v16acc32(srs_to_v16int16(mant, 10), 16) & SPLIT1;
  //   v16int32 B2 = ups_to_v16acc32(srs_to_v16int16(mant,  3),  8) & SPLIT2;
  //   v16int32 B3 = ups_to_v16acc32(srs_to_v16int16(mant, -4),  0) & SPLIT3;
  //   v64int8 B = v64int8(B0 | B1 | B2 | B3);
  //   B = shuffle(B, T8_8x4);
  //   B = sel(neg(B), B, sign_mask);
  //   *(v64int8 *)(pB_int8 + i * k * 4) = B;
  // }
  const v16int32 SPLIT1_BITS = broadcast_s32(0x0001FC00);
  const v16int32 SPLIT2_BITS = broadcast_s32(0x000003F8);
  const v16int32 SPLIT3_BITS = broadcast_s32(0x00000007);

  const v16int32 LO3 = broadcast_s32(0x00000007);
  for (int i = 0; i < n; i += 2) {
    v16int32 bits = *(v16int32 *)(pB + i * k);
    unsigned int mask;
    min_ge(bits, ZERO, mask);
    unsigned long long mask_lo = (unsigned long long)mask & 0xFF;
    unsigned long long mask_hi = (unsigned long long)mask & 0xFF00;
    unsigned long long sign_mask = mask_lo + (mask_lo << 8) + (mask_lo << 16) + (mask_lo << 24) +
                                   (mask_hi << 24) + (mask_hi << 32) + (mask_hi << 40) + (mask_hi << 48);
    v16int32 mant = (bits & MANT) | SIGN; 
    v32int8 B01 = pack(concat(v16int16(srs_to_v16int16(v16acc32(mant), 17)), v16int16(srs_to_v16int16(v16acc32(mant & SPLIT1_BITS), 10))));
    v32int8 B23 = pack(concat(v16int16(srs_to_v16int16(v16acc32(mant & SPLIT2_BITS), 3)),  v16int16(srs_to_v16int16(v16acc32(mant & SPLIT3_BITS), -4))));
    v64int8 B = concat(B01, B23);
    B = shuffle(B, T64_4x2);
    B = sel(neg(B), B, sign_mask);
    *(v64int8 *)(pB_int8 + i * k * 4) = B;
  }
  // for (int i = 0; i < m * n; ++i) {
  //   pC[i] = static_cast<int32>(pB_int8[i]);
  // }

  if constexpr (PROFILING) {
    unsigned long long end;
    end = get_cycles();
    unsigned long long time = end - start;
    *((unsigned long long *)pC + 0) = time; // store without casting
    // if constexpr (START_STOP_PROFILING) {
    //   *(((unsigned long long *)pC) + 1) = start; // store without casting
    //   *(((unsigned long long *)pC) + 2) = end; // store without casting
    // }
  }

  
  
  
  matmul_scalar<int8, int32, m, k, 4*n, is_b_row_maj, is_c_row_maj>(const_cast<int8*>(pA), pB_int8,
                                                                      pC_int32);

  

// for (int iter = 0; iter < 1000000; ++iter) {
  for (int j = 0; j < n; ++j) {
    for (int i = 0; i < m; ++i) {
      int64_t v0 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 0]) << 21);
      int64_t v1 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 1]) << 14);
      int64_t v2 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 2]) << 7);
      int64_t v3 = (((int64_t)pC_int32[i * 4 * n + j * 4 + 3]));
      int64_t val = v0 + v1 + v2 + v3;
      uint64_t abs_val = val < 0 ? -val : val;
      
      // Custom implementation to replace __builtin_clzll
      int leading_zeros = 0;
      if (abs_val == 0) {
        leading_zeros = 64;
      } else {
        uint64_t temp = abs_val;
        if (temp <= 0xFFFFFFFFULL) { leading_zeros += 32; temp <<= 32; }
        if (temp <= 0xFFFFFFFFFFFFULL) { leading_zeros += 16; temp <<= 16; }
        if (temp <= 0xFFFFFFFFFFFFFFULL) { leading_zeros += 8; temp <<= 8; }
        if (temp <= 0xFFFFFFFFFFFFFFFULL) { leading_zeros += 4; temp <<= 4; }
        if (temp <= 0x3FFFFFFFFFFFFFFFULL) { leading_zeros += 2; temp <<= 2; }
        if (temp <= 0x7FFFFFFFFFFFFFFFULL) { leading_zeros += 1; }
      }
      int msb_pos = 63 - leading_zeros;

      uint32_t exp = (msb_pos - 23) + 127 - 4; 
      uint32_t mant = (abs_val >> (msb_pos - 23)) & 0x7FFFFF; 
      uint32_t result_bits = (val < 0 ? 0x80000000 : 0) | (exp << 23) | mant;
      if(i != 0 || j != 0)
      pC[j + i * n] = *reinterpret_cast<int32*>(&result_bits);
      // pC[j * m + i] = msb_pos;
    }
  }
// }
}


extern "C" {

// If you want to compile microkernels with different inner tile sizes,
// define DIM_M, DIM_K and DIM_N at compile time using -DDIM_M 32 etc.
// These dimensions must be divisible by the r, s, t dimensions used in
// the kernels.

#ifndef DIM_M
#define DIM_M 64
#endif

#ifndef DIM_K
#define DIM_K 64
#endif

#ifndef DIM_N
#define DIM_N 64
#endif

#ifdef i8_i8_ONLY
#define combos(X) X(int8, i8, int8, i8, 8, 8, 8)
#endif

#ifdef i8_i16_ONLY
#define combos(X) X(int8, i8, int16, i16, 8, 8, 8)
#endif

#ifdef i8_i32_ONLY
#define combos(X) X(int8, i8, int32, i32, 8, 8, 8)
#endif

#ifdef i16_i16_ONLY
#define combos(X) X(int16, i16, int16, i16, 4, 4, 8)
#endif

#ifdef i16_i32_ONLY
#define combos(X) X(int16, i16, int32, i32, 4, 4, 8)
#endif

// The emulation of bf16 changes the available shapes for matrix multiplication
#ifdef bf16_bf16_ONLY
#ifdef AIE_API_EMULATE_BFLOAT16_MMUL_WITH_BFP16
#define combos(X) X(bfloat16, bf16, bfloat16, bf16, 8, 8, 8)
#else
#define combos(X) X(bfloat16, bf16, bfloat16, bf16, 4, 8, 8)
#endif
#endif

#ifdef bf16_f32_ONLY
#ifdef AIE_API_EMULATE_BFLOAT16_MMUL_WITH_BFP16
#define combos(X) X(bfloat16, bf16, float, f32, 8, 8, 8)
#else
#define combos(X) X(bfloat16, bf16, float, f32, 4, 8, 8)
#endif
#endif

#ifndef combos
#ifdef AIE_API_EMULATE_BFLOAT16_MMUL_WITH_BFP16
#define combos(X)                                                              \
  X(int8, i8, int8, i8, 8, 8, 8)                                               \
  X(int16, i16, int16, i16, 4, 4, 8)                                           \
  X(int16, i16, int32, i32, 4, 4, 8)                                           \
  X(bfloat16, bf16, bfloat16, bf16, 8, 8, 8)                                   \
  X(bfloat16, bf16, float, f32, 8, 8, 8)
#else
#define combos(X)                                                              \
  X(int8, i8, int8, i8, 8, 8, 8)                                               \
  X(int8, i8, int32, i32, 8, 8, 8)                                               \
  X(int16, i16, int16, i16, 4, 4, 8)                                           \
  X(int16, i16, int32, i32, 4, 4, 8)                                           \
  X(bfloat16, bf16, bfloat16, bf16, 4, 8, 8)                                   \
  X(bfloat16, bf16, float, f32, 4, 8, 8)
#endif
#endif

#define matmul_vectorized_c_func(ctype_in, mlir_type_in, ctype_out,            \
                                 mlir_type_out, r, s, t)                       \
  void matmul_##mlir_type_in##_##mlir_type_out(ctype_in *a_in, ctype_in *b_in, \
                                               ctype_out *c_out) {             \
    matmul_vectorized_##r##x##s##x##t##_##mlir_type_in##_##mlir_type_out<      \
        DIM_M, DIM_K, DIM_N>(a_in, b_in, c_out);                               \
  }

#define matmul_scalar_c_func(ctype_in, mlir_type_in, ctype_out, mlir_type_out, \
                             r, s, t)                                          \
  void matmul_scalar_##mlir_type_in##_##mlir_type_out(                         \
      ctype_in *a_in, ctype_in *b_in, ctype_out *c_out) {                      \
    matmul_scalar<ctype_in, ctype_out, DIM_M, DIM_K, DIM_N, is_b_row_maj,      \
                  is_c_row_maj>(a_in, b_in, c_out);                            \
  }

#define zero_vectorized_c_func(ctype_in, mlir_type_in, ctype_out,              \
                               mlir_type_out, r, s, t)                         \
  void zero_##mlir_type_out(ctype_out *c_out) {                                \
    zero_vectorized<ctype_out, DIM_M, DIM_N>(c_out);                           \
  }

#define zero_scalar_c_func(ctype_in, mlir_type_in, ctype_out, mlir_type_out,   \
                           r, s, t)                                            \
  void zero_scalar_##mlir_type_out(ctype_out *c_out) {                         \
    zero_scalar<ctype_out, DIM_M, DIM_N>(c_out);                               \
  }


#define dft_vectorized_c_func(ctype_in, mlir_type_in, ctype_out,               \
                                 mlir_type_out, r, s, t)                       \
  void dft_##mlir_type_in##_##mlir_type_out(ctype_in *a_in, float *b_in,       \
                                               ctype_out *c_out) {             \
    dft_vectorized<                                                            \
        DIM_M, DIM_K, DIM_N>(a_in, b_in, c_out);                               \
  }

#define dft_scalar_c_func(ctype_in, mlir_type_in, ctype_out, mlir_type_out,    \
                             r, s, t)                                          \
  void dft_scalar_##mlir_type_in##_##mlir_type_out(                         \
      ctype_in *a_in, float *b_in, ctype_out *c_out) {                         \
    dft_scalar<                                                                \
        DIM_M, DIM_K, DIM_N>(a_in, b_in, c_out);                               \
  }

#define elem_matmul_c_func(ctype_in, mlir_type_in, ctype_out, mlir_type_out,    \
                             r, s, t)                                          \
  void elem_matmul(                         \
      ctype_in *a_in, float *b_in, ctype_out *c_out) {                         \
    elem_matmul<                                                                \
        DIM_M, DIM_K, DIM_N>(a_in, b_in, c_out);                               \
  }



combos(matmul_vectorized_c_func) combos(matmul_scalar_c_func)
    combos(zero_vectorized_c_func) combos(zero_scalar_c_func)
    combos(dft_vectorized_c_func) combos(dft_scalar_c_func)
    combos(elem_matmul_c_func)

} // extern "C"