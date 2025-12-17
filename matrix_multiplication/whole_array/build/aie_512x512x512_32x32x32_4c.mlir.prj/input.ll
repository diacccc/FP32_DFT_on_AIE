; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"
target triple = "aie2p"

@A_L3L2_0_cons_buff_1 = external global [1024 x i8]
@A_L3L2_0_cons_buff_0 = external global [1024 x i8]
@A_L3L2_1_cons_buff_1 = external global [1024 x i8]
@A_L3L2_1_cons_buff_0 = external global [1024 x i8]
@A_L3L2_2_cons_buff_1 = external global [1024 x i8]
@A_L3L2_2_cons_buff_0 = external global [1024 x i8]
@A_L3L2_3_cons_buff_1 = external global [1024 x i8]
@A_L3L2_3_cons_buff_0 = external global [1024 x i8]
@A_L2L1_0_3_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_0_3_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_0_2_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_0_2_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_0_1_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_0_1_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_0_0_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_0_0_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_1_3_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_1_3_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_1_2_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_1_2_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_1_1_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_1_1_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_1_0_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_1_0_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_2_3_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_2_3_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_2_2_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_2_2_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_2_1_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_2_1_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_2_0_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_2_0_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_3_3_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_3_3_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_3_2_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_3_2_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_3_1_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_3_1_cons_buff_0 = external global [32 x [32 x i8]]
@A_L2L1_3_0_cons_buff_1 = external global [32 x [32 x i8]]
@A_L2L1_3_0_cons_buff_0 = external global [32 x [32 x i8]]
@B_L3L2_0_cons_buff_1 = external global [1024 x i8]
@B_L3L2_0_cons_buff_0 = external global [1024 x i8]
@B_L2L1_0_3_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_0_3_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_0_2_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_0_2_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_0_1_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_0_1_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_0_0_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_0_0_cons_buff_0 = external global [32 x [32 x i8]]
@B_L3L2_1_cons_buff_1 = external global [1024 x i8]
@B_L3L2_1_cons_buff_0 = external global [1024 x i8]
@B_L2L1_1_3_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_1_3_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_1_2_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_1_2_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_1_1_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_1_1_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_1_0_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_1_0_cons_buff_0 = external global [32 x [32 x i8]]
@B_L3L2_2_cons_buff_1 = external global [1024 x i8]
@B_L3L2_2_cons_buff_0 = external global [1024 x i8]
@B_L2L1_2_3_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_2_3_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_2_2_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_2_2_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_2_1_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_2_1_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_2_0_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_2_0_cons_buff_0 = external global [32 x [32 x i8]]
@B_L3L2_3_cons_buff_1 = external global [1024 x i8]
@B_L3L2_3_cons_buff_0 = external global [1024 x i8]
@B_L2L1_3_3_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_3_3_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_3_2_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_3_2_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_3_1_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_3_1_cons_buff_0 = external global [32 x [32 x i8]]
@B_L2L1_3_0_cons_buff_1 = external global [32 x [32 x i8]]
@B_L2L1_3_0_cons_buff_0 = external global [32 x [32 x i8]]
@C_L1L2_0_0_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_0_0_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_0_1_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_0_1_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_0_2_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_0_2_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_0_3_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_0_3_buff_0 = external global [32 x [32 x i32]]
@C_L2L3_0_buff_1 = external global [4096 x i32]
@C_L2L3_0_buff_0 = external global [4096 x i32]
@C_L1L2_1_0_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_1_0_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_1_1_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_1_1_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_1_2_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_1_2_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_1_3_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_1_3_buff_0 = external global [32 x [32 x i32]]
@C_L2L3_1_buff_1 = external global [4096 x i32]
@C_L2L3_1_buff_0 = external global [4096 x i32]
@C_L1L2_2_0_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_2_0_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_2_1_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_2_1_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_2_2_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_2_2_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_2_3_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_2_3_buff_0 = external global [32 x [32 x i32]]
@C_L2L3_2_buff_1 = external global [4096 x i32]
@C_L2L3_2_buff_0 = external global [4096 x i32]
@C_L1L2_3_0_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_3_0_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_3_1_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_3_1_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_3_2_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_3_2_buff_0 = external global [32 x [32 x i32]]
@C_L1L2_3_3_buff_1 = external global [32 x [32 x i32]]
@C_L1L2_3_3_buff_0 = external global [32 x [32 x i32]]
@C_L2L3_3_buff_1 = external global [4096 x i32]
@C_L2L3_3_buff_0 = external global [4096 x i32]
@C_L2L3_3_cons = external global [4096 x i32]
@C_L2L3_3 = external global [4096 x i32]
@C_L1L2_3_3_cons = external global [32 x [32 x i32]]
@C_L1L2_3_3 = external global [32 x [32 x i32]]
@C_L1L2_3_2_cons = external global [32 x [32 x i32]]
@C_L1L2_3_2 = external global [32 x [32 x i32]]
@C_L1L2_3_1_cons = external global [32 x [32 x i32]]
@C_L1L2_3_1 = external global [32 x [32 x i32]]
@C_L1L2_3_0_cons = external global [32 x [32 x i32]]
@C_L1L2_3_0 = external global [32 x [32 x i32]]
@C_L2L3_2_cons = external global [4096 x i32]
@C_L2L3_2 = external global [4096 x i32]
@C_L1L2_2_3_cons = external global [32 x [32 x i32]]
@C_L1L2_2_3 = external global [32 x [32 x i32]]
@C_L1L2_2_2_cons = external global [32 x [32 x i32]]
@C_L1L2_2_2 = external global [32 x [32 x i32]]
@C_L1L2_2_1_cons = external global [32 x [32 x i32]]
@C_L1L2_2_1 = external global [32 x [32 x i32]]
@C_L1L2_2_0_cons = external global [32 x [32 x i32]]
@C_L1L2_2_0 = external global [32 x [32 x i32]]
@C_L2L3_1_cons = external global [4096 x i32]
@C_L2L3_1 = external global [4096 x i32]
@C_L1L2_1_3_cons = external global [32 x [32 x i32]]
@C_L1L2_1_3 = external global [32 x [32 x i32]]
@C_L1L2_1_2_cons = external global [32 x [32 x i32]]
@C_L1L2_1_2 = external global [32 x [32 x i32]]
@C_L1L2_1_1_cons = external global [32 x [32 x i32]]
@C_L1L2_1_1 = external global [32 x [32 x i32]]
@C_L1L2_1_0_cons = external global [32 x [32 x i32]]
@C_L1L2_1_0 = external global [32 x [32 x i32]]
@C_L2L3_0_cons = external global [4096 x i32]
@C_L2L3_0 = external global [4096 x i32]
@C_L1L2_0_3_cons = external global [32 x [32 x i32]]
@C_L1L2_0_3 = external global [32 x [32 x i32]]
@C_L1L2_0_2_cons = external global [32 x [32 x i32]]
@C_L1L2_0_2 = external global [32 x [32 x i32]]
@C_L1L2_0_1_cons = external global [32 x [32 x i32]]
@C_L1L2_0_1 = external global [32 x [32 x i32]]
@C_L1L2_0_0_cons = external global [32 x [32 x i32]]
@C_L1L2_0_0 = external global [32 x [32 x i32]]
@B_L2L1_3_0_cons = external global [32 x [32 x i8]]
@B_L2L1_3_1_cons = external global [32 x [32 x i8]]
@B_L2L1_3_2_cons = external global [32 x [32 x i8]]
@B_L2L1_3_3_cons = external global [32 x [32 x i8]]
@B_L2L1_3 = external global [32 x [32 x i8]]
@B_L3L2_3_cons = external global [1024 x i8]
@B_L3L2_3 = external global [1024 x i8]
@B_L2L1_2_0_cons = external global [32 x [32 x i8]]
@B_L2L1_2_1_cons = external global [32 x [32 x i8]]
@B_L2L1_2_2_cons = external global [32 x [32 x i8]]
@B_L2L1_2_3_cons = external global [32 x [32 x i8]]
@B_L2L1_2 = external global [32 x [32 x i8]]
@B_L3L2_2_cons = external global [1024 x i8]
@B_L3L2_2 = external global [1024 x i8]
@B_L2L1_1_0_cons = external global [32 x [32 x i8]]
@B_L2L1_1_1_cons = external global [32 x [32 x i8]]
@B_L2L1_1_2_cons = external global [32 x [32 x i8]]
@B_L2L1_1_3_cons = external global [32 x [32 x i8]]
@B_L2L1_1 = external global [32 x [32 x i8]]
@B_L3L2_1_cons = external global [1024 x i8]
@B_L3L2_1 = external global [1024 x i8]
@B_L2L1_0_0_cons = external global [32 x [32 x i8]]
@B_L2L1_0_1_cons = external global [32 x [32 x i8]]
@B_L2L1_0_2_cons = external global [32 x [32 x i8]]
@B_L2L1_0_3_cons = external global [32 x [32 x i8]]
@B_L2L1_0 = external global [32 x [32 x i8]]
@B_L3L2_0_cons = external global [1024 x i8]
@B_L3L2_0 = external global [1024 x i8]
@A_L2L1_3_0_cons = external global [32 x [32 x i8]]
@A_L2L1_3_1_cons = external global [32 x [32 x i8]]
@A_L2L1_3_2_cons = external global [32 x [32 x i8]]
@A_L2L1_3_3_cons = external global [32 x [32 x i8]]
@A_L2L1_3 = external global [32 x [32 x i8]]
@A_L2L1_2_0_cons = external global [32 x [32 x i8]]
@A_L2L1_2_1_cons = external global [32 x [32 x i8]]
@A_L2L1_2_2_cons = external global [32 x [32 x i8]]
@A_L2L1_2_3_cons = external global [32 x [32 x i8]]
@A_L2L1_2 = external global [32 x [32 x i8]]
@A_L2L1_1_0_cons = external global [32 x [32 x i8]]
@A_L2L1_1_1_cons = external global [32 x [32 x i8]]
@A_L2L1_1_2_cons = external global [32 x [32 x i8]]
@A_L2L1_1_3_cons = external global [32 x [32 x i8]]
@A_L2L1_1 = external global [32 x [32 x i8]]
@A_L2L1_0_0_cons = external global [32 x [32 x i8]]
@A_L2L1_0_1_cons = external global [32 x [32 x i8]]
@A_L2L1_0_2_cons = external global [32 x [32 x i8]]
@A_L2L1_0_3_cons = external global [32 x [32 x i8]]
@A_L2L1_0 = external global [32 x [32 x i8]]
@A_L3L2_3_cons = external global [1024 x i8]
@A_L3L2_3 = external global [1024 x i8]
@A_L3L2_2_cons = external global [1024 x i8]
@A_L3L2_2 = external global [1024 x i8]
@A_L3L2_1_cons = external global [1024 x i8]
@A_L3L2_1 = external global [1024 x i8]
@A_L3L2_0_cons = external global [1024 x i8]
@A_L3L2_0 = external global [1024 x i8]

declare void @debug_i32(i32)

; Unknown intrinsic
declare void @llvm.aie2p.put.ms(i32, i32)

; Unknown intrinsic
declare { i32, i32 } @llvm.aie2p.get.ss()

; Unknown intrinsic
declare void @llvm.aie2p.mcd.write.vec(<16 x i32>, i32)

; Unknown intrinsic
declare <16 x i32> @llvm.aie2p.scd.read.vec(i32)

; Unknown intrinsic
declare void @llvm.aie2p.acquire(i32, i32)

; Unknown intrinsic
declare void @llvm.aie2p.release(i32, i32)

declare void @zero_i32(ptr)

declare void @matmul_i8_i32(ptr, ptr, ptr)

define void @core_3_5() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_3_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_3_cons_buff_0, ptr @B_L2L1_3_3_cons_buff_0, ptr @C_L1L2_3_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_3_cons_buff_1, ptr @B_L2L1_3_3_cons_buff_1, ptr @C_L1L2_3_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_3_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_3_cons_buff_0, ptr @B_L2L1_3_3_cons_buff_0, ptr @C_L1L2_3_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_3_cons_buff_1, ptr @B_L2L1_3_3_cons_buff_1, ptr @C_L1L2_3_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_2_5() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_3_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_2_cons_buff_0, ptr @B_L2L1_2_3_cons_buff_0, ptr @C_L1L2_2_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_2_cons_buff_1, ptr @B_L2L1_2_3_cons_buff_1, ptr @C_L1L2_2_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_3_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_2_cons_buff_0, ptr @B_L2L1_2_3_cons_buff_0, ptr @C_L1L2_2_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_2_cons_buff_1, ptr @B_L2L1_2_3_cons_buff_1, ptr @C_L1L2_2_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_1_5() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_3_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_1_cons_buff_0, ptr @B_L2L1_1_3_cons_buff_0, ptr @C_L1L2_1_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_1_cons_buff_1, ptr @B_L2L1_1_3_cons_buff_1, ptr @C_L1L2_1_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_3_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_1_cons_buff_0, ptr @B_L2L1_1_3_cons_buff_0, ptr @C_L1L2_1_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_1_cons_buff_1, ptr @B_L2L1_1_3_cons_buff_1, ptr @C_L1L2_1_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_0_5() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_3_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_0_cons_buff_0, ptr @B_L2L1_0_3_cons_buff_0, ptr @C_L1L2_0_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_0_cons_buff_1, ptr @B_L2L1_0_3_cons_buff_1, ptr @C_L1L2_0_3_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_3_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_0_cons_buff_0, ptr @B_L2L1_0_3_cons_buff_0, ptr @C_L1L2_0_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_3_0_cons_buff_1, ptr @B_L2L1_0_3_cons_buff_1, ptr @C_L1L2_0_3_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_3_4() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_2_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_3_cons_buff_0, ptr @B_L2L1_3_2_cons_buff_0, ptr @C_L1L2_3_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_3_cons_buff_1, ptr @B_L2L1_3_2_cons_buff_1, ptr @C_L1L2_3_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_2_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_3_cons_buff_0, ptr @B_L2L1_3_2_cons_buff_0, ptr @C_L1L2_3_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_3_cons_buff_1, ptr @B_L2L1_3_2_cons_buff_1, ptr @C_L1L2_3_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_2_4() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_2_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_2_cons_buff_0, ptr @B_L2L1_2_2_cons_buff_0, ptr @C_L1L2_2_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_2_cons_buff_1, ptr @B_L2L1_2_2_cons_buff_1, ptr @C_L1L2_2_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_2_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_2_cons_buff_0, ptr @B_L2L1_2_2_cons_buff_0, ptr @C_L1L2_2_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_2_cons_buff_1, ptr @B_L2L1_2_2_cons_buff_1, ptr @C_L1L2_2_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_1_4() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_2_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_1_cons_buff_0, ptr @B_L2L1_1_2_cons_buff_0, ptr @C_L1L2_1_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_1_cons_buff_1, ptr @B_L2L1_1_2_cons_buff_1, ptr @C_L1L2_1_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_2_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_1_cons_buff_0, ptr @B_L2L1_1_2_cons_buff_0, ptr @C_L1L2_1_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_1_cons_buff_1, ptr @B_L2L1_1_2_cons_buff_1, ptr @C_L1L2_1_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_0_4() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_2_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_0_cons_buff_0, ptr @B_L2L1_0_2_cons_buff_0, ptr @C_L1L2_0_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_0_cons_buff_1, ptr @B_L2L1_0_2_cons_buff_1, ptr @C_L1L2_0_2_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_2_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_0_cons_buff_0, ptr @B_L2L1_0_2_cons_buff_0, ptr @C_L1L2_0_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_2_0_cons_buff_1, ptr @B_L2L1_0_2_cons_buff_1, ptr @C_L1L2_0_2_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_3_3() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_1_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_3_cons_buff_0, ptr @B_L2L1_3_1_cons_buff_0, ptr @C_L1L2_3_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_3_cons_buff_1, ptr @B_L2L1_3_1_cons_buff_1, ptr @C_L1L2_3_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_1_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_3_cons_buff_0, ptr @B_L2L1_3_1_cons_buff_0, ptr @C_L1L2_3_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_3_cons_buff_1, ptr @B_L2L1_3_1_cons_buff_1, ptr @C_L1L2_3_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_2_3() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_1_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_2_cons_buff_0, ptr @B_L2L1_2_1_cons_buff_0, ptr @C_L1L2_2_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_2_cons_buff_1, ptr @B_L2L1_2_1_cons_buff_1, ptr @C_L1L2_2_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_1_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_2_cons_buff_0, ptr @B_L2L1_2_1_cons_buff_0, ptr @C_L1L2_2_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_2_cons_buff_1, ptr @B_L2L1_2_1_cons_buff_1, ptr @C_L1L2_2_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_1_3() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_1_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_1_cons_buff_0, ptr @B_L2L1_1_1_cons_buff_0, ptr @C_L1L2_1_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_1_cons_buff_1, ptr @B_L2L1_1_1_cons_buff_1, ptr @C_L1L2_1_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_1_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_1_cons_buff_0, ptr @B_L2L1_1_1_cons_buff_0, ptr @C_L1L2_1_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_1_cons_buff_1, ptr @B_L2L1_1_1_cons_buff_1, ptr @C_L1L2_1_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_0_3() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_1_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_0_cons_buff_0, ptr @B_L2L1_0_1_cons_buff_0, ptr @C_L1L2_0_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_0_cons_buff_1, ptr @B_L2L1_0_1_cons_buff_1, ptr @C_L1L2_0_1_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_1_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_0_cons_buff_0, ptr @B_L2L1_0_1_cons_buff_0, ptr @C_L1L2_0_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_1_0_cons_buff_1, ptr @B_L2L1_0_1_cons_buff_1, ptr @C_L1L2_0_1_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_3_2() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_0_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_3_cons_buff_0, ptr @B_L2L1_3_0_cons_buff_0, ptr @C_L1L2_3_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_3_cons_buff_1, ptr @B_L2L1_3_0_cons_buff_1, ptr @C_L1L2_3_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_3_0_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_3_cons_buff_0, ptr @B_L2L1_3_0_cons_buff_0, ptr @C_L1L2_3_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_3_cons_buff_1, ptr @B_L2L1_3_0_cons_buff_1, ptr @C_L1L2_3_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_2_2() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_0_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_2_cons_buff_0, ptr @B_L2L1_2_0_cons_buff_0, ptr @C_L1L2_2_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_2_cons_buff_1, ptr @B_L2L1_2_0_cons_buff_1, ptr @C_L1L2_2_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_2_0_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_2_cons_buff_0, ptr @B_L2L1_2_0_cons_buff_0, ptr @C_L1L2_2_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_2_cons_buff_1, ptr @B_L2L1_2_0_cons_buff_1, ptr @C_L1L2_2_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_1_2() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_0_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_1_cons_buff_0, ptr @B_L2L1_1_0_cons_buff_0, ptr @C_L1L2_1_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_1_cons_buff_1, ptr @B_L2L1_1_0_cons_buff_1, ptr @C_L1L2_1_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_1_0_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_1_cons_buff_0, ptr @B_L2L1_1_0_cons_buff_0, ptr @C_L1L2_1_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_1_cons_buff_1, ptr @B_L2L1_1_0_cons_buff_1, ptr @C_L1L2_1_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

define void @core_0_2() {
  br label %1

1:                                                ; preds = %21, %0
  %2 = phi i64 [ %22, %21 ], [ 0, %0 ]
  %3 = icmp slt i64 %2, 4294967295
  br i1 %3, label %4, label %23

4:                                                ; preds = %19, %1
  %5 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %6 = icmp slt i64 %5, 16
  br i1 %6, label %7, label %21

7:                                                ; preds = %4
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_0_buff_0)
  br label %8

8:                                                ; preds = %11, %7
  %9 = phi i64 [ %12, %11 ], [ 0, %7 ]
  %10 = icmp slt i64 %9, 16
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_0_cons_buff_0, ptr @B_L2L1_0_0_cons_buff_0, ptr @C_L1L2_0_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_0_cons_buff_1, ptr @B_L2L1_0_0_cons_buff_1, ptr @C_L1L2_0_0_buff_0)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %12 = add i64 %9, 2
  br label %8

13:                                               ; preds = %8
  call void @llvm.aie2p.release(i32 53, i32 1)
  call void @llvm.aie2p.acquire(i32 52, i32 -1)
  call void @zero_i32(ptr @C_L1L2_0_0_buff_1)
  br label %14

14:                                               ; preds = %17, %13
  %15 = phi i64 [ %18, %17 ], [ 0, %13 ]
  %16 = icmp slt i64 %15, 16
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_0_cons_buff_0, ptr @B_L2L1_0_0_cons_buff_0, ptr @C_L1L2_0_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  call void @llvm.aie2p.acquire(i32 49, i32 -1)
  call void @llvm.aie2p.acquire(i32 51, i32 -1)
  call void @matmul_i8_i32(ptr @A_L2L1_0_0_cons_buff_1, ptr @B_L2L1_0_0_cons_buff_1, ptr @C_L1L2_0_0_buff_1)
  call void @llvm.aie2p.release(i32 48, i32 1)
  call void @llvm.aie2p.release(i32 50, i32 1)
  %18 = add i64 %15, 2
  br label %14

19:                                               ; preds = %14
  call void @llvm.aie2p.release(i32 53, i32 1)
  %20 = add i64 %5, 2
  br label %4

21:                                               ; preds = %4
  %22 = add i64 %2, 1
  br label %1

23:                                               ; preds = %1
  ret void
}

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
