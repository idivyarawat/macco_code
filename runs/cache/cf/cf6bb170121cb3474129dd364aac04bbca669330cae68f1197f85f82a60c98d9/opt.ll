; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_nz2pp0oj\input.ll'
source_filename = "benchmarks\\heap-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Enter number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Sorted array is :\0A\00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca [50 x i32], align 16
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@")
  %6 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  store i32 1, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %7

7:                                                ; preds = %18, %0
  %8 = load i32, ptr %2, align 4
  %9 = load i32, ptr %4, align 4
  %10 = icmp sle i32 %8, %9
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 4, i32 0, i64 -1)
  br i1 %10, label %11, label %21

11:                                               ; preds = %7
  %12 = load i32, ptr %2, align 4
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %12)
  %14 = load i32, ptr %2, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds [50 x i32], ptr %3, i64 0, i64 %15
  %17 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %16)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 5, i32 0, i64 -1)
  br label %18

18:                                               ; preds = %11
  %19 = load i32, ptr %2, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 8, i32 0, i64 -1)
  br label %7, !llvm.loop !19

21:                                               ; preds = %7
  %22 = load i32, ptr %4, align 4
  %23 = getelementptr inbounds nuw [50 x i32], ptr %3, i64 0, i64 0
  call void @heapSort(ptr noundef %23, i32 noundef %22)
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@")
  store i32 1, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 9, i32 0, i64 -1)
  br label %25

25:                                               ; preds = %35, %21
  %26 = load i32, ptr %2, align 4
  %27 = load i32, ptr %4, align 4
  %28 = icmp sle i32 %26, %27
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 12, i32 0, i64 -1)
  br i1 %28, label %29, label %38

29:                                               ; preds = %25
  %30 = load i32, ptr %2, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds [50 x i32], ptr %3, i64 0, i64 %31
  %33 = load i32, ptr %32, align 4
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %33)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 13, i32 0, i64 -1)
  br label %35

35:                                               ; preds = %29
  %36 = load i32, ptr %2, align 4
  %37 = add nsw i32 %36, 1
  store i32 %37, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 15, i32 0, i64 -1)
  br label %25, !llvm.loop !21

38:                                               ; preds = %25
  %39 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  ret i32 %39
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
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 0)
  %8 = call i32 @_vfscanf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %9 = load i32, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @heapSort(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = load ptr, ptr %4, align 8
  call void @buildHeap_BottomUp(ptr noundef %7, i32 noundef %6)
  call void @llvm.pseudoprobe(i64 -3728764377693641881, i64 1, i32 0, i64 -1)
  br label %8

8:                                                ; preds = %11, %2
  %9 = load i32, ptr %3, align 4
  %10 = icmp sgt i32 %9, 1
  call void @llvm.pseudoprobe(i64 -3728764377693641881, i64 3, i32 0, i64 -1)
  br i1 %10, label %11, label %23

11:                                               ; preds = %8
  %12 = load ptr, ptr %4, align 8
  %13 = call i32 @deleteRoot(ptr noundef %12, ptr noundef %3)
  store i32 %13, ptr %5, align 4
  %14 = load i32, ptr %5, align 4
  %15 = load ptr, ptr %4, align 8
  %16 = load i32, ptr %3, align 4
  %17 = sext i32 %16 to i64
  %18 = ptrtoint ptr %15 to i64
  %19 = shl i64 %17, 2
  %20 = add i64 %18, %19
  %21 = add i64 %20, 4
  %22 = inttoptr i64 %21 to ptr
  store i32 %14, ptr %22, align 4
  call void @llvm.pseudoprobe(i64 -3728764377693641881, i64 4, i32 0, i64 -1)
  br label %8, !llvm.loop !22

23:                                               ; preds = %8
  call void @llvm.pseudoprobe(i64 -3728764377693641881, i64 6, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @buildHeap_BottomUp(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = sdiv i32 %6, 2
  store i32 %7, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 1788220549092360078, i64 1, i32 0, i64 -1)
  br label %8

8:                                                ; preds = %15, %2
  %9 = load i32, ptr %5, align 4
  %10 = icmp sge i32 %9, 1
  call void @llvm.pseudoprobe(i64 1788220549092360078, i64 2, i32 0, i64 -1)
  br i1 %10, label %11, label %18

11:                                               ; preds = %8
  %12 = load i32, ptr %3, align 4
  %13 = load i32, ptr %5, align 4
  %14 = load ptr, ptr %4, align 8
  call void @restoreDown(ptr noundef %14, i32 noundef %13, i32 noundef %12)
  call void @llvm.pseudoprobe(i64 1788220549092360078, i64 3, i32 0, i64 -1)
  br label %15

15:                                               ; preds = %11
  %16 = load i32, ptr %5, align 4
  %17 = add nsw i32 %16, -1
  store i32 %17, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 1788220549092360078, i64 5, i32 0, i64 -1)
  br label %8, !llvm.loop !23

18:                                               ; preds = %8
  call void @llvm.pseudoprobe(i64 1788220549092360078, i64 6, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @deleteRoot(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds nuw i32, ptr %6, i64 1
  %8 = load i32, ptr %7, align 4
  store i32 %8, ptr %5, align 4
  %9 = load ptr, ptr %4, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = load i32, ptr %10, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i32, ptr %9, i64 %12
  %14 = load i32, ptr %13, align 4
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds nuw i32, ptr %15, i64 1
  store i32 %14, ptr %16, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = load i32, ptr %17, align 4
  %19 = add nsw i32 %18, -1
  store i32 %19, ptr %17, align 4
  %20 = load ptr, ptr %3, align 8
  %21 = load i32, ptr %20, align 4
  %22 = load ptr, ptr %4, align 8
  call void @restoreDown(ptr noundef %22, i32 noundef 1, i32 noundef %21)
  %23 = load i32, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 -7446563455295717569, i64 1, i32 0, i64 -1)
  ret i32 %23
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @restoreDown(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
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
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 1, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %80, %3
  %20 = load i32, ptr %9, align 4
  %21 = load i32, ptr %4, align 4
  %22 = icmp sle i32 %20, %21
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 2, i32 0, i64 -1)
  br i1 %22, label %23, label %loop.exit.guard

23:                                               ; preds = %19
  %24 = load i32, ptr %7, align 4
  %25 = load ptr, ptr %6, align 8
  %26 = load i32, ptr %8, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds i32, ptr %25, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp sge i32 %24, %29
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 3, i32 0, i64 -1)
  br i1 %30, label %31, label %._crit_edge

._crit_edge:                                      ; preds = %23
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 4, i32 0, i64 -1)
  br label %45

31:                                               ; preds = %23
  %32 = load i32, ptr %7, align 4
  %33 = load ptr, ptr %6, align 8
  %34 = load i32, ptr %9, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i32, ptr %33, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = icmp sge i32 %32, %37
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 5, i32 0, i64 -1)
  br i1 %38, label %loop.exit.guard, label %._crit_edge1

._crit_edge1:                                     ; preds = %31
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 6, i32 0, i64 -1)
  br label %45

39:                                               ; preds = %loop.exit.guard
  %40 = load i32, ptr %7, align 4
  %41 = load ptr, ptr %6, align 8
  %42 = load i32, ptr %5, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i32, ptr %41, i64 %43
  store i32 %40, ptr %44, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 7, i32 0, i64 -1)
  br label %114

45:                                               ; preds = %._crit_edge1, %._crit_edge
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
  %56 = icmp sgt i32 %50, %55
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 8, i32 0, i64 -1)
  br i1 %56, label %57, label %68

57:                                               ; preds = %45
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
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 9, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 10, i32 0, i64 -1)
  br label %79

79:                                               ; preds = %68, %57
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 11, i32 0, i64 -1)
  br label %80

80:                                               ; preds = %79
  %81 = load i32, ptr %5, align 4
  %82 = mul nsw i32 2, %81
  store i32 %82, ptr %8, align 4
  %83 = load i32, ptr %8, align 4
  %84 = add nsw i32 %83, 1
  store i32 %84, ptr %9, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 12, i32 0, i64 -1)
  br label %19, !llvm.loop !24

85:                                               ; preds = %loop.exit.guard
  %86 = load i32, ptr %8, align 4
  %87 = load i32, ptr %4, align 4
  %88 = icmp eq i32 %86, %87
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 13, i32 0, i64 -1)
  br i1 %88, label %89, label %._crit_edge2

._crit_edge2:                                     ; preds = %85
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 14, i32 0, i64 -1)
  br label %108

89:                                               ; preds = %85
  %90 = load i32, ptr %7, align 4
  %91 = load ptr, ptr %6, align 8
  %92 = load i32, ptr %8, align 4
  %93 = sext i32 %92 to i64
  %94 = getelementptr inbounds i32, ptr %91, i64 %93
  %95 = load i32, ptr %94, align 4
  %96 = icmp slt i32 %90, %95
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 15, i32 0, i64 -1)
  br i1 %96, label %97, label %._crit_edge3

._crit_edge3:                                     ; preds = %89
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 16, i32 0, i64 -1)
  br label %108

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
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 17, i32 0, i64 -1)
  br label %108

108:                                              ; preds = %._crit_edge3, %._crit_edge2, %97
  %109 = load i32, ptr %7, align 4
  %110 = load ptr, ptr %6, align 8
  %111 = load i32, ptr %5, align 4
  %112 = sext i32 %111 to i64
  %113 = getelementptr inbounds i32, ptr %110, i64 %112
  store i32 %109, ptr %113, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 18, i32 0, i64 -1)
  br label %114

114:                                              ; preds = %108, %39
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 19, i32 0, i64 -1)
  ret void

loop.exit.guard:                                  ; preds = %31, %19
  %Guard. = phi i1 [ true, %19 ], [ false, %31 ]
  br i1 %Guard., label %85, label %39
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
  ret i32 %15
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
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
  %13 = call ptr @__local_stdio_scanf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfscanf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %15
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #3

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\heap-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2624081020897602054, i64 1970498116744576, !"main"}
!9 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!10 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!11 = !{i64 -3728764377693641881, i64 563022654381390, !"heapSort"}
!12 = !{i64 1788220549092360078, i64 281561395676419, !"buildHeap_BottomUp"}
!13 = !{i64 -7446563455295717569, i64 281479271677951, !"deleteRoot"}
!14 = !{i64 5750737179966644385, i64 414118678348, !"restoreDown"}
!15 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!16 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!17 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!18 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!19 = distinct !{!19, !20}
!20 = !{!"llvm.loop.mustprogress"}
!21 = distinct !{!21, !20}
!22 = distinct !{!22, !20}
!23 = distinct !{!23, !20}
!24 = distinct !{!24, !20}
