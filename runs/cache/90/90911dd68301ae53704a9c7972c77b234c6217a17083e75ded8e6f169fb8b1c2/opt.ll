; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ljuexre4\input.ll'
source_filename = "benchmarks\\build-heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@__const.main.a1 = private unnamed_addr constant [13 x i32] [i32 99999, i32 20, i32 33, i32 15, i32 6, i32 40, i32 60, i32 45, i32 16, i32 75, i32 10, i32 80, i32 12], align 16
@__const.main.a2 = private unnamed_addr constant [13 x i32] [i32 99999, i32 20, i32 33, i32 15, i32 6, i32 40, i32 60, i32 45, i32 16, i32 75, i32 10, i32 80, i32 12], align 16
@"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Heap is empty\0A\00", comdat, align 1
@"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap size = %d\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [13 x i32], align 16
  %2 = alloca [13 x i32], align 16
  %3 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %1, ptr align 16 @__const.main.a1, i64 52, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %2, ptr align 16 @__const.main.a2, i64 52, i1 false)
  store i32 12, ptr %3, align 4
  %4 = load i32, ptr %3, align 4
  %5 = getelementptr inbounds nuw [13 x i32], ptr %1, i64 0, i64 0
  call void @buildHeap_TopDown(ptr noundef %5, i32 noundef %4)
  %6 = load i32, ptr %3, align 4
  %7 = getelementptr inbounds nuw [13 x i32], ptr %2, i64 0, i64 0
  call void @buildHeap_BottomUp(ptr noundef %7, i32 noundef %6)
  %8 = load i32, ptr %3, align 4
  %9 = getelementptr inbounds nuw [13 x i32], ptr %1, i64 0, i64 0
  call void @display(ptr noundef %9, i32 noundef %8)
  %10 = load i32, ptr %3, align 4
  %11 = getelementptr inbounds nuw [13 x i32], ptr %2, i64 0, i64 0
  call void @display(ptr noundef %11, i32 noundef %10)
  ret i32 0
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @buildHeap_TopDown(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %.reg2mem = alloca i1, align 1
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  store i32 2, ptr %5, align 4
  br label %6

6:                                                ; preds = %Flow._crit_edge, %2
  %7 = load i32, ptr %5, align 4
  %8 = load i32, ptr %3, align 4
  %9 = icmp sle i32 %7, %8
  br i1 %9, label %10, label %.Flow_crit_edge

.Flow_crit_edge:                                  ; preds = %6
  store i1 true, ptr %.reg2mem, align 1
  br label %Flow

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4
  %12 = load ptr, ptr %4, align 8
  call void @restoreUp(ptr noundef %12, i32 noundef %11)
  br label %13

Flow:                                             ; preds = %.Flow_crit_edge, %13
  %.reload = load i1, ptr %.reg2mem, align 1
  br i1 %.reload, label %16, label %Flow._crit_edge

Flow._crit_edge:                                  ; preds = %Flow
  br label %6

13:                                               ; preds = %10
  %14 = load i32, ptr %5, align 4
  %15 = add nsw i32 %14, 1
  store i32 %15, ptr %5, align 4
  store i1 false, ptr %.reg2mem, align 1
  br label %Flow

16:                                               ; preds = %Flow
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @buildHeap_BottomUp(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %.reg2mem = alloca i1, align 1
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = sdiv i32 %6, 2
  store i32 %7, ptr %5, align 4
  br label %8

8:                                                ; preds = %Flow._crit_edge, %2
  %9 = load i32, ptr %5, align 4
  %10 = icmp sge i32 %9, 1
  br i1 %10, label %11, label %.Flow_crit_edge

.Flow_crit_edge:                                  ; preds = %8
  store i1 true, ptr %.reg2mem, align 1
  br label %Flow

11:                                               ; preds = %8
  %12 = load i32, ptr %3, align 4
  %13 = load i32, ptr %5, align 4
  %14 = load ptr, ptr %4, align 8
  call void @restoreDown(ptr noundef %14, i32 noundef %13, i32 noundef %12)
  br label %15

Flow:                                             ; preds = %.Flow_crit_edge, %15
  %.reload = load i1, ptr %.reg2mem, align 1
  br i1 %.reload, label %18, label %Flow._crit_edge

Flow._crit_edge:                                  ; preds = %Flow
  br label %8

15:                                               ; preds = %11
  %16 = load i32, ptr %5, align 4
  %17 = add nsw i32 %16, -1
  store i32 %17, ptr %5, align 4
  store i1 false, ptr %.reg2mem, align 1
  br label %Flow

18:                                               ; preds = %Flow
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %.reg2mem = alloca i1, align 1
  %.reg2mem2 = alloca i1, align 1
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %10, label %.Flow1_crit_edge

.Flow1_crit_edge:                                 ; preds = %2
  store i1 true, ptr %.reg2mem2, align 1
  br label %Flow1

8:                                                ; preds = %Flow1
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@")
  br label %29

10:                                               ; preds = %2
  %11 = load i32, ptr %3, align 4
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %11)
  store i32 1, ptr %5, align 4
  br label %13

Flow1:                                            ; preds = %.Flow1_crit_edge, %27
  %.reload3 = load i1, ptr %.reg2mem2, align 1
  br i1 %.reload3, label %8, label %Flow1._crit_edge

Flow1._crit_edge:                                 ; preds = %Flow1
  br label %29

13:                                               ; preds = %Flow._crit_edge, %10
  %14 = load i32, ptr %5, align 4
  %15 = load i32, ptr %3, align 4
  %16 = icmp sle i32 %14, %15
  br i1 %16, label %17, label %.Flow_crit_edge

.Flow_crit_edge:                                  ; preds = %13
  store i1 true, ptr %.reg2mem, align 1
  br label %Flow

17:                                               ; preds = %13
  %18 = load ptr, ptr %4, align 8
  %19 = load i32, ptr %5, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds i32, ptr %18, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %22)
  br label %24

Flow:                                             ; preds = %.Flow_crit_edge, %24
  %.reload = load i1, ptr %.reg2mem, align 1
  br i1 %.reload, label %27, label %Flow._crit_edge

Flow._crit_edge:                                  ; preds = %Flow
  br label %13

24:                                               ; preds = %17
  %25 = load i32, ptr %5, align 4
  %26 = add nsw i32 %25, 1
  store i32 %26, ptr %5, align 4
  store i1 false, ptr %.reg2mem, align 1
  br label %Flow

27:                                               ; preds = %Flow
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  store i1 false, ptr %.reg2mem2, align 1
  br label %Flow1

29:                                               ; preds = %Flow1._crit_edge, %8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @restoreUp(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %.reg2mem = alloca i1, align 1
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr %3, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds i32, ptr %7, i64 %9
  %11 = load i32, ptr %10, align 4
  store i32 %11, ptr %5, align 4
  %12 = load i32, ptr %3, align 4
  %13 = sdiv i32 %12, 2
  store i32 %13, ptr %6, align 4
  br label %14

14:                                               ; preds = %Flow._crit_edge, %2
  %15 = load ptr, ptr %4, align 8
  %16 = load i32, ptr %6, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i32, ptr %15, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = load i32, ptr %5, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %.Flow_crit_edge

.Flow_crit_edge:                                  ; preds = %14
  store i1 true, ptr %.reg2mem, align 1
  br label %Flow

22:                                               ; preds = %14
  %23 = load ptr, ptr %4, align 8
  %24 = load i32, ptr %6, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds i32, ptr %23, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = load ptr, ptr %4, align 8
  %29 = load i32, ptr %3, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds i32, ptr %28, i64 %30
  store i32 %27, ptr %31, align 4
  %32 = load i32, ptr %6, align 4
  store i32 %32, ptr %3, align 4
  %33 = load i32, ptr %3, align 4
  %34 = sdiv i32 %33, 2
  store i32 %34, ptr %6, align 4
  store i1 false, ptr %.reg2mem, align 1
  br label %Flow

Flow:                                             ; preds = %.Flow_crit_edge, %22
  %.reload = load i1, ptr %.reg2mem, align 1
  br i1 %.reload, label %35, label %Flow._crit_edge

Flow._crit_edge:                                  ; preds = %Flow
  br label %14

35:                                               ; preds = %Flow
  %36 = load i32, ptr %5, align 4
  %37 = load ptr, ptr %4, align 8
  %38 = load i32, ptr %3, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i32, ptr %37, i64 %39
  store i32 %36, ptr %40, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @restoreDown(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %.reg2mem = alloca i1, align 1
  %.reg2mem8 = alloca i1, align 1
  %.reg2mem10 = alloca i1, align 1
  %.reg2mem12 = alloca i1, align 1
  %.reg2mem14 = alloca i1, align 1
  %.reg2mem16 = alloca i1, align 1
  %.inv2.reg2mem = alloca i1, align 1
  %.reg2mem18 = alloca i1, align 1
  %.reg2mem20 = alloca i1, align 1
  %.reg2mem22 = alloca i1, align 1
  %.reg2mem24 = alloca i1, align 1
  %.reg2mem26 = alloca i1, align 1
  %.reg2mem28 = alloca i1, align 1
  %.reg2mem30 = alloca i1, align 1
  %.reg2mem32 = alloca i1, align 1
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load i32, ptr %5, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i32, ptr %10, i64 %12
  %14 = load i32, ptr %13, align 4
  store i32 %14, ptr %7, align 4
  %15 = load i32, ptr %5, align 4
  %16 = mul nsw i32 2, %15
  store i32 %16, ptr %8, align 4
  %17 = load i32, ptr %8, align 4
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr %9, align 4
  br label %19

19:                                               ; preds = %Flow3._crit_edge, %3
  %20 = load i32, ptr %9, align 4
  %21 = load i32, ptr %4, align 4
  %22 = icmp sle i32 %20, %21
  br i1 %22, label %23, label %.Flow3_crit_edge

.Flow3_crit_edge:                                 ; preds = %19
  store i1 true, ptr %.reg2mem28, align 1
  store i1 false, ptr %.reg2mem30, align 1
  store i1 true, ptr %.reg2mem32, align 1
  br label %Flow3

23:                                               ; preds = %19
  %24 = load i32, ptr %7, align 4
  %25 = load ptr, ptr %6, align 8
  %26 = load i32, ptr %8, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds i32, ptr %25, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp sge i32 %24, %29
  %.inv2 = xor i1 %30, true
  store i1 %.inv2, ptr %.inv2.reg2mem, align 1
  br i1 %30, label %31, label %.Flow4_crit_edge

.Flow4_crit_edge:                                 ; preds = %23
  %.inv2.reload = load i1, ptr %.inv2.reg2mem, align 1
  store i1 %.inv2.reload, ptr %.reg2mem24, align 1
  store i1 false, ptr %.reg2mem26, align 1
  br label %Flow4

Flow3:                                            ; preds = %.Flow3_crit_edge, %Flow5
  %.reload33 = load i1, ptr %.reg2mem32, align 1
  %.reload31 = load i1, ptr %.reg2mem30, align 1
  %.reload29 = load i1, ptr %.reg2mem28, align 1
  store i1 %.reload31, ptr %.reg2mem16, align 1
  store i1 %.reload29, ptr %.reg2mem14, align 1
  br i1 %.reload33, label %Flow6, label %Flow3._crit_edge

Flow3._crit_edge:                                 ; preds = %Flow3
  br label %19

31:                                               ; preds = %23
  %32 = load i32, ptr %7, align 4
  %33 = load ptr, ptr %6, align 8
  %34 = load i32, ptr %9, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i32, ptr %33, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = icmp slt i32 %32, %37
  store i1 %38, ptr %.reg2mem12, align 1
  %.reload13 = load i1, ptr %.reg2mem12, align 1
  store i1 %.reload13, ptr %.reg2mem24, align 1
  store i1 true, ptr %.reg2mem26, align 1
  br label %Flow4

39:                                               ; preds = %Flow7
  %40 = load i32, ptr %7, align 4
  %41 = load ptr, ptr %6, align 8
  %42 = load i32, ptr %5, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i32, ptr %41, i64 %43
  store i32 %40, ptr %44, align 4
  br label %114

Flow4:                                            ; preds = %.Flow4_crit_edge, %31
  %.reload27 = load i1, ptr %.reg2mem26, align 1
  %.reload25 = load i1, ptr %.reg2mem24, align 1
  store i1 %.reload27, ptr %.reg2mem10, align 1
  br i1 %.reload25, label %45, label %Flow4.Flow5_crit_edge

Flow4.Flow5_crit_edge:                            ; preds = %Flow4
  %.reload11 = load i1, ptr %.reg2mem10, align 1
  store i1 %.reload11, ptr %.reg2mem18, align 1
  store i1 true, ptr %.reg2mem20, align 1
  br label %Flow5

45:                                               ; preds = %Flow4
  %46 = load ptr, ptr %6, align 8
  %47 = load i32, ptr %8, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds i32, ptr %46, i64 %48
  %50 = load i32, ptr %49, align 4
  %51 = load ptr, ptr %6, align 8
  %52 = load i32, ptr %9, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i32, ptr %51, i64 %53
  %55 = load i32, ptr %54, align 4
  %56 = icmp sle i32 %50, %55
  br i1 %56, label %68, label %.Flow1_crit_edge

.Flow1_crit_edge:                                 ; preds = %45
  store i1 true, ptr %.reg2mem22, align 1
  br label %Flow1

Flow1:                                            ; preds = %.Flow1_crit_edge, %68
  %.reload23 = load i1, ptr %.reg2mem22, align 1
  br i1 %.reload23, label %57, label %Flow1._crit_edge

Flow1._crit_edge:                                 ; preds = %Flow1
  br label %79

57:                                               ; preds = %Flow1
  %58 = load ptr, ptr %6, align 8
  %59 = load i32, ptr %8, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds i32, ptr %58, i64 %60
  %62 = load i32, ptr %61, align 4
  %63 = load ptr, ptr %6, align 8
  %64 = load i32, ptr %5, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds i32, ptr %63, i64 %65
  store i32 %62, ptr %66, align 4
  %67 = load i32, ptr %8, align 4
  store i32 %67, ptr %5, align 4
  br label %79

68:                                               ; preds = %45
  %69 = load ptr, ptr %6, align 8
  %70 = load i32, ptr %9, align 4
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds i32, ptr %69, i64 %71
  %73 = load i32, ptr %72, align 4
  %74 = load ptr, ptr %6, align 8
  %75 = load i32, ptr %5, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i32, ptr %74, i64 %76
  store i32 %73, ptr %77, align 4
  %78 = load i32, ptr %9, align 4
  store i32 %78, ptr %5, align 4
  store i1 false, ptr %.reg2mem22, align 1
  br label %Flow1

Flow5:                                            ; preds = %Flow4.Flow5_crit_edge, %80
  %.reload21 = load i1, ptr %.reg2mem20, align 1
  %.reload19 = load i1, ptr %.reg2mem18, align 1
  store i1 %.reload21, ptr %.reg2mem8, align 1
  store i1 %.reload19, ptr %.reg2mem, align 1
  %.reload = load i1, ptr %.reg2mem, align 1
  %.reload9 = load i1, ptr %.reg2mem8, align 1
  store i1 false, ptr %.reg2mem28, align 1
  store i1 %.reload, ptr %.reg2mem30, align 1
  store i1 %.reload9, ptr %.reg2mem32, align 1
  br label %Flow3

79:                                               ; preds = %Flow1._crit_edge, %57
  br label %80

80:                                               ; preds = %79
  %81 = load i32, ptr %5, align 4
  %82 = mul nsw i32 2, %81
  store i32 %82, ptr %8, align 4
  %83 = load i32, ptr %8, align 4
  %84 = add nsw i32 %83, 1
  store i32 %84, ptr %9, align 4
  store i1 false, ptr %.reg2mem18, align 1
  store i1 false, ptr %.reg2mem20, align 1
  br label %Flow5

Flow6:                                            ; preds = %Flow3
  %.reload15 = load i1, ptr %.reg2mem14, align 1
  br i1 %.reload15, label %85, label %Flow6.Flow7_crit_edge

Flow6.Flow7_crit_edge:                            ; preds = %Flow6
  br label %Flow7

85:                                               ; preds = %Flow6
  %86 = load i32, ptr %8, align 4
  %87 = load i32, ptr %4, align 4
  %88 = icmp eq i32 %86, %87
  br i1 %88, label %89, label %._crit_edge

._crit_edge:                                      ; preds = %85
  br label %108

89:                                               ; preds = %85
  %90 = load i32, ptr %7, align 4
  %91 = load ptr, ptr %6, align 8
  %92 = load i32, ptr %8, align 4
  %93 = sext i32 %92 to i64
  %94 = getelementptr inbounds i32, ptr %91, i64 %93
  %95 = load i32, ptr %94, align 4
  %96 = icmp slt i32 %90, %95
  br i1 %96, label %97, label %.Flow_crit_edge

.Flow_crit_edge:                                  ; preds = %89
  br label %Flow

97:                                               ; preds = %89
  %98 = load ptr, ptr %6, align 8
  %99 = load i32, ptr %8, align 4
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds i32, ptr %98, i64 %100
  %102 = load i32, ptr %101, align 4
  %103 = load ptr, ptr %6, align 8
  %104 = load i32, ptr %5, align 4
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds i32, ptr %103, i64 %105
  store i32 %102, ptr %106, align 4
  %107 = load i32, ptr %8, align 4
  store i32 %107, ptr %5, align 4
  br label %Flow

Flow:                                             ; preds = %.Flow_crit_edge, %97
  br label %108

Flow7:                                            ; preds = %Flow6.Flow7_crit_edge, %108
  %.reload17 = load i1, ptr %.reg2mem16, align 1
  br i1 %.reload17, label %39, label %Flow7._crit_edge

Flow7._crit_edge:                                 ; preds = %Flow7
  br label %114

108:                                              ; preds = %._crit_edge, %Flow
  %109 = load i32, ptr %7, align 4
  %110 = load ptr, ptr %6, align 8
  %111 = load i32, ptr %5, align 4
  %112 = sext i32 %111 to i64
  %113 = getelementptr inbounds i32, ptr %110, i64 %112
  store i32 %109, ptr %113, align 4
  br label %Flow7

114:                                              ; preds = %Flow7._crit_edge, %39
  ret void
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 1)
  %8 = call i32 @_vfprintf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call ptr @__local_stdio_printf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfprintf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %15
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\build-heap.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
