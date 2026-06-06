; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_9dltt4s_\input.ll'
source_filename = "benchmarks\\heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_09IIGJAOID@1?4Insert?6?$AA@" = comdat any

$"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@" = comdat any

$"??_C@_0L@JAILMPPO@3?4Display?6?$AA@" = comdat any

$"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" = comdat any

$"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@" = comdat any

$"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_09IIGJAOID@1?4Insert?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"1.Insert\0A\00", comdat, align 1
@"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"2.Delete root\0A\00", comdat, align 1
@"??_C@_0L@JAILMPPO@3?4Display?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"3.Display\0A\00", comdat, align 1
@"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"4.Exit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the value to be inserted : \00", comdat, align 1
@"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap is empty \0A\00", comdat, align 1
@"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Maximum value is %d\0A\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Heap is empty\0A\00", comdat, align 1
@"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap size = %d\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [50 x i32], align 16
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %3, align 4
  store i32 99999, ptr %2, align 16
  br label %6

6:                                                ; preds = %34, %0
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09IIGJAOID@1?4Insert?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@JAILMPPO@3?4Display?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %12 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %13 = load i32, ptr %4, align 4
  %14 = icmp eq i32 %13, 4
  br i1 %14, label %15, label %16

15:                                               ; preds = %6
  br label %35

16:                                               ; preds = %6
  switch i32 %13, label %32 [
    i32 1, label %17
    i32 2, label %21
    i32 3, label %30
  ]

17:                                               ; preds = %16
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %20 = load i32, ptr %5, align 4
  call void @insert(i32 noundef %20, ptr noundef %2, ptr noundef %3)
  br label %34

21:                                               ; preds = %16
  %22 = load i32, ptr %3, align 4
  %23 = icmp eq i32 %22, 0
  br i1 %23, label %24, label %26

24:                                               ; preds = %21
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@")
  br label %29

26:                                               ; preds = %21
  %27 = call i32 @deleteRoot(ptr noundef %2, ptr noundef %3)
  store i32 %27, ptr %5, align 4
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@", i32 noundef %27)
  br label %29

29:                                               ; preds = %26, %24
  br label %34

30:                                               ; preds = %16
  %31 = load i32, ptr %3, align 4
  call void @display(ptr noundef %2, i32 noundef %31)
  br label %34

32:                                               ; preds = %16
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %34

34:                                               ; preds = %32, %30, %29, %17
  br label %6

35:                                               ; preds = %15
  %36 = load i32, ptr %1, align 4
  ret i32 %36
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
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(i32 noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %0, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr %7, align 4
  %9 = add nsw i32 %8, 1
  store i32 %9, ptr %7, align 4
  %10 = load i32, ptr %6, align 4
  %11 = load ptr, ptr %5, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = load i32, ptr %12, align 4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds i32, ptr %11, i64 %14
  store i32 %10, ptr %15, align 4
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %16, align 4
  %18 = load ptr, ptr %5, align 8
  call void @restoreUp(ptr noundef %18, i32 noundef %17)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @deleteRoot(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  %6 = getelementptr inbounds nuw i32, ptr %0, i64 1
  %7 = load i32, ptr %6, align 4
  store i32 %7, ptr %5, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = load i32, ptr %9, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds i32, ptr %8, i64 %11
  %13 = load i32, ptr %12, align 4
  %14 = getelementptr inbounds nuw i32, ptr %8, i64 1
  store i32 %13, ptr %14, align 4
  %15 = load ptr, ptr %3, align 8
  %16 = load i32, ptr %15, align 4
  %17 = add nsw i32 %16, -1
  store i32 %17, ptr %15, align 4
  %18 = load ptr, ptr %3, align 8
  %19 = load i32, ptr %18, align 4
  %20 = load ptr, ptr %4, align 8
  call void @restoreDown(ptr noundef %20, i32 noundef 1, i32 noundef %19)
  %21 = load i32, ptr %5, align 4
  ret i32 %21
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@")
  br label %27

10:                                               ; preds = %2
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %6)
  store i32 1, ptr %5, align 4
  br label %12

12:                                               ; preds = %22, %10
  %13 = load i32, ptr %5, align 4
  %14 = load i32, ptr %3, align 4
  %15 = icmp sle i32 %13, %14
  br i1 %15, label %16, label %25

16:                                               ; preds = %12
  %17 = load ptr, ptr %4, align 8
  %18 = sext i32 %13 to i64
  %19 = getelementptr inbounds i32, ptr %17, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %20)
  br label %22

22:                                               ; preds = %16
  %23 = load i32, ptr %5, align 4
  %24 = add nsw i32 %23, 1
  store i32 %24, ptr %5, align 4
  br label %12, !llvm.loop !8

25:                                               ; preds = %12
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %27

27:                                               ; preds = %25, %8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @restoreUp(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = load i32, ptr %3, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  store i32 %10, ptr %5, align 4
  %11 = load i32, ptr %3, align 4
  %12 = sdiv i32 %11, 2
  store i32 %12, ptr %6, align 4
  br label %13

13:                                               ; preds = %21, %2
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %6, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds i32, ptr %14, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = load i32, ptr %5, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %21, label %27

21:                                               ; preds = %13
  %22 = load i32, ptr %3, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i32, ptr %14, i64 %23
  store i32 %18, ptr %24, align 4
  %25 = load i32, ptr %6, align 4
  store i32 %25, ptr %3, align 4
  %26 = sdiv i32 %25, 2
  store i32 %26, ptr %6, align 4
  br label %13, !llvm.loop !10

27:                                               ; preds = %13
  %28 = load i32, ptr %3, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds i32, ptr %14, i64 %29
  store i32 %19, ptr %30, align 4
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
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %10 = load i32, ptr %5, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds i32, ptr %0, i64 %11
  %13 = load i32, ptr %12, align 4
  store i32 %13, ptr %7, align 4
  %14 = load i32, ptr %5, align 4
  %15 = mul nsw i32 %14, 2
  store i32 %15, ptr %8, align 4
  %16 = add nsw i32 %15, 1
  store i32 %16, ptr %9, align 4
  br label %17

17:                                               ; preds = %60, %3
  %18 = load i32, ptr %9, align 4
  %19 = load i32, ptr %4, align 4
  %20 = icmp sle i32 %18, %19
  br i1 %20, label %21, label %64

21:                                               ; preds = %17
  %22 = load i32, ptr %7, align 4
  %23 = load ptr, ptr %6, align 8
  %24 = load i32, ptr %8, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds i32, ptr %23, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = icmp sge i32 %22, %27
  br i1 %28, label %29, label %._crit_edge

._crit_edge:                                      ; preds = %21
  br label %38

29:                                               ; preds = %21
  %30 = sext i32 %18 to i64
  %31 = getelementptr inbounds i32, ptr %23, i64 %30
  %32 = load i32, ptr %31, align 4
  %33 = icmp sge i32 %22, %32
  br i1 %33, label %34, label %._crit_edge1

._crit_edge1:                                     ; preds = %29
  br label %38

34:                                               ; preds = %29
  %35 = load i32, ptr %5, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds i32, ptr %23, i64 %36
  store i32 %22, ptr %37, align 4
  br label %85

38:                                               ; preds = %._crit_edge1, %._crit_edge
  %39 = load ptr, ptr %6, align 8
  %40 = load i32, ptr %8, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds i32, ptr %39, i64 %41
  %43 = load i32, ptr %42, align 4
  %44 = load i32, ptr %9, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds i32, ptr %39, i64 %45
  %47 = load i32, ptr %46, align 4
  %48 = icmp sgt i32 %43, %47
  br i1 %48, label %49, label %54

49:                                               ; preds = %38
  %50 = load i32, ptr %5, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i32, ptr %39, i64 %51
  store i32 %43, ptr %52, align 4
  %53 = load i32, ptr %8, align 4
  store i32 %53, ptr %5, align 4
  br label %59

54:                                               ; preds = %38
  %55 = load i32, ptr %5, align 4
  %56 = sext i32 %55 to i64
  %57 = getelementptr inbounds i32, ptr %39, i64 %56
  store i32 %47, ptr %57, align 4
  %58 = load i32, ptr %9, align 4
  store i32 %58, ptr %5, align 4
  br label %59

59:                                               ; preds = %54, %49
  br label %60

60:                                               ; preds = %59
  %61 = load i32, ptr %5, align 4
  %62 = mul nsw i32 %61, 2
  store i32 %62, ptr %8, align 4
  %63 = add nsw i32 %62, 1
  store i32 %63, ptr %9, align 4
  br label %17, !llvm.loop !11

64:                                               ; preds = %17
  %65 = load i32, ptr %8, align 4
  %66 = icmp eq i32 %65, %19
  br i1 %66, label %67, label %._crit_edge2

._crit_edge2:                                     ; preds = %64
  br label %79

67:                                               ; preds = %64
  %68 = load i32, ptr %7, align 4
  %69 = load ptr, ptr %6, align 8
  %70 = sext i32 %65 to i64
  %71 = getelementptr inbounds i32, ptr %69, i64 %70
  %72 = load i32, ptr %71, align 4
  %73 = icmp slt i32 %68, %72
  br i1 %73, label %74, label %._crit_edge3

._crit_edge3:                                     ; preds = %67
  br label %79

74:                                               ; preds = %67
  %75 = load i32, ptr %5, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i32, ptr %69, i64 %76
  store i32 %72, ptr %77, align 4
  %78 = load i32, ptr %8, align 4
  store i32 %78, ptr %5, align 4
  br label %79

79:                                               ; preds = %._crit_edge3, %._crit_edge2, %74
  %80 = load i32, ptr %7, align 4
  %81 = load ptr, ptr %6, align 8
  %82 = load i32, ptr %5, align 4
  %83 = sext i32 %82 to i64
  %84 = getelementptr inbounds i32, ptr %81, i64 %83
  store i32 %80, ptr %84, align 4
  br label %85

85:                                               ; preds = %79, %34
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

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
  %12 = call ptr @__local_stdio_printf_options()
  %13 = load i64, ptr %12, align 8
  %14 = call i32 @__stdio_common_vfprintf(i64 noundef %13, ptr noundef %0, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %14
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
  %12 = call ptr @__local_stdio_scanf_options()
  %13 = load i64, ptr %12, align 8
  %14 = call i32 @__stdio_common_vfscanf(i64 noundef %13, ptr noundef %0, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\heap.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
