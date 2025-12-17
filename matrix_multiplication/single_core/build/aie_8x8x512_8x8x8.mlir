module {
  aie.device(npu2) {
    func.func private @zero_scalar_i32(memref<8x8xi32>)
    func.func private @dft_scalar_i8_i32(memref<8x8xi8>, memref<8x8xf32>, memref<8x8xi32>)
    func.func private @matmul_scalar_i8_i32(memref<8x8xi8>, memref<8x8xf32>, memref<8x8xi32>)
    %shim_noc_tile_0_0 = aie.tile(0, 0)
    %mem_tile_0_1 = aie.tile(0, 1)
    %tile_0_2 = aie.tile(0, 2)
    aie.objectfifo @inA(%shim_noc_tile_0_0, {%mem_tile_0_1}, 2 : i32) : !aie.objectfifo<memref<8x8xi8>> 
    aie.objectfifo @memA(%mem_tile_0_1, {%tile_0_2}, 2 : i32) : !aie.objectfifo<memref<8x8xi8>> 
    aie.objectfifo.link [@inA] -> [@memA]([] [])
    aie.objectfifo @inB(%shim_noc_tile_0_0, {%mem_tile_0_1}, 2 : i32) : !aie.objectfifo<memref<8x8xf32>> 
    aie.objectfifo @memB(%mem_tile_0_1, {%tile_0_2}, 2 : i32) : !aie.objectfifo<memref<8x8xf32>> 
    aie.objectfifo.link [@inB] -> [@memB]([] [])
    aie.objectfifo @memC(%tile_0_2, {%mem_tile_0_1}, 2 : i32) : !aie.objectfifo<memref<8x8xi32>> 
    aie.objectfifo @outC(%mem_tile_0_1, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<8x8xi32>> 
    aie.objectfifo.link [@memC] -> [@outC]([] [])
    %core_0_2 = aie.core(%tile_0_2) {
      %c0 = arith.constant 0 : index
      %c4294967295 = arith.constant 4294967295 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c4294967295 step %c1 {
        %c0_0 = arith.constant 0 : index
        %c64 = arith.constant 64 : index
        %c1_1 = arith.constant 1 : index
        scf.for %arg1 = %c0_0 to %c64 step %c1_1 {
          %0 = aie.objectfifo.acquire @memC(Produce, 1) : !aie.objectfifosubview<memref<8x8xi32>>
          %1 = aie.objectfifo.subview.access %0[0] : !aie.objectfifosubview<memref<8x8xi32>> -> memref<8x8xi32>
          func.call @zero_scalar_i32(%1) : (memref<8x8xi32>) -> ()
          %2 = aie.objectfifo.acquire @memA(Consume, 1) : !aie.objectfifosubview<memref<8x8xi8>>
          %3 = aie.objectfifo.subview.access %2[0] : !aie.objectfifosubview<memref<8x8xi8>> -> memref<8x8xi8>
          %4 = aie.objectfifo.acquire @memB(Consume, 1) : !aie.objectfifosubview<memref<8x8xf32>>
          %5 = aie.objectfifo.subview.access %4[0] : !aie.objectfifosubview<memref<8x8xf32>> -> memref<8x8xf32>
          func.call @dft_scalar_i8_i32(%3, %5, %1) : (memref<8x8xi8>, memref<8x8xf32>, memref<8x8xi32>) -> ()
          aie.objectfifo.release @memA(Consume, 1)
          aie.objectfifo.release @memB(Consume, 1)
          aie.objectfifo.release @memC(Produce, 1)
        }
      }
      aie.end
    } {link_with = "mm_8x8x8.o", stack_size = 3328 : i32}
    aiex.runtime_sequence @sequence(%arg0: memref<64xi8>, %arg1: memref<4096xf32>, %arg2: memref<4096xi32>) {
      aiex.npu.dma_memcpy_nd(%arg2[0, 0, 0, 0][1, 64, 8, 8][4096, 8, 512, 1]) {id = 0 : i64, metadata = @outC} : memref<4096xi32>
      aiex.npu.dma_memcpy_nd(%arg0[0, 0, 0, 0][64, 1, 8, 8][0, 8, 8, 1]) {id = 1 : i64, metadata = @inA} : memref<64xi8>
      aiex.npu.dma_memcpy_nd(%arg1[0, 0, 0, 0][64, 1, 8, 8][64, 8, 8, 1]) {id = 2 : i64, metadata = @inB} : memref<4096xf32>
      aiex.npu.dma_wait {symbol = @outC}
    }
  }
}

