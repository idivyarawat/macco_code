; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_q6vxwl6f\input.ll'
source_filename = "benchmarks\\merge-sort-iterative.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$scanf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Sorted list is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.va_start.p0(ptr %6)
  %7 = load ptr, ptr %6, align 8
  %8 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %7)
  store i32 %8, ptr %5, align 4
  call void @llvm.va_end.p0(ptr %6)
  ret i32 %8
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  call void @llvm.va_start.p0(ptr %8)
  %9 = load ptr, ptr %8, align 8
  %10 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %9)
  store i32 %10, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i32], align 16
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem2 = alloca i32, align 4
  %.reg2mem5 = alloca i32, align 4
  %.lcssa.reg2mem = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %6 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  store i32 0, ptr %3, align 4
  br label %7

7:                                                ; preds = %17, %0
  %8 = load i32, ptr %3, align 4
  store i32 %8, ptr %.reg2mem5, align 4
  %9 = load i32, ptr %4, align 4
  store i32 %9, ptr %.reg2mem2, align 4
  %10 = icmp slt i32 %8, %9
  store i32 %9, ptr %.lcssa.reg2mem, align 4
  br i1 %10, label %11, label %18

11:                                               ; preds = %7
  %12 = add nsw i32 %8, 1
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %12)
  %14 = sext i32 %8 to i64
  %15 = getelementptr inbounds [100 x i32], ptr %2, i64 0, i64 %14
  %16 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %15)
  br label %17

17:                                               ; preds = %11
  store i32 %12, ptr %3, align 4
  br label %7, !llvm.loop !8

18:                                               ; preds = %7
  call void @mergeSort(ptr noundef %2, i32 noundef %9)
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@")
  store i32 0, ptr %3, align 4
  br label %20

20:                                               ; preds = %29, %18
  %21 = load i32, ptr %3, align 4
  store i32 %21, ptr %.reg2mem, align 4
  %22 = load i32, ptr %4, align 4
  %23 = icmp slt i32 %21, %22
  br i1 %23, label %24, label %31

24:                                               ; preds = %20
  %25 = sext i32 %21 to i64
  %26 = getelementptr inbounds [100 x i32], ptr %2, i64 0, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %27)
  br label %29

29:                                               ; preds = %24
  %30 = add nsw i32 %21, 1
  store i32 %30, ptr %3, align 4
  br label %20, !llvm.loop !10

31:                                               ; preds = %20
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call ptr @__acrt_iob_func(i32 noundef 1)
  %7 = call i32 @_vfprintf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call ptr @__acrt_iob_func(i32 noundef 0)
  %7 = call i32 @_vfscanf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @mergeSort(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca [100 x i32], align 16
  %6 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem2 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  store i32 1, ptr %6, align 4
  br label %7

7:                                                ; preds = %11, %2
  %8 = load i32, ptr %6, align 4
  store i32 %8, ptr %.reg2mem2, align 4
  store i32 %1, ptr %.reg2mem, align 4
  %9 = sub nsw i32 %1, 1
  %10 = icmp sle i32 %8, %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %7
  call void @sortPass(ptr noundef %0, ptr noundef %5, i32 noundef %8, i32 noundef %1)
  %12 = mul nsw i32 %8, 2
  store i32 %12, ptr %6, align 4
  br label %7, !llvm.loop !11

13:                                               ; preds = %7
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sortPass(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %.reg2mem = alloca ptr, align 8
  %.reg2mem5 = alloca ptr, align 8
  %.reg2mem8 = alloca i32, align 4
  %.reg2mem11 = alloca i32, align 4
  %.reg2mem14 = alloca i32, align 4
  %.reg2mem17 = alloca i32, align 4
  %.reg2mem20 = alloca i32, align 4
  %.lcssa.reg2mem = alloca ptr, align 8
  %.lcssa1.reg2mem = alloca ptr, align 8
  %.lcssa2.reg2mem = alloca i32, align 4
  %.lcssa3.reg2mem = alloca i32, align 4
  store i32 %3, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  store i32 0, ptr %10, align 4
  br label %14

14:                                               ; preds = %25, %4
  %15 = load i32, ptr %10, align 4
  store i32 %15, ptr %.reg2mem20, align 4
  %16 = add nsw i32 %15, %2
  store i32 %16, ptr %.reg2mem17, align 4
  %17 = sub nsw i32 %3, 1
  %18 = icmp sle i32 %16, %17
  store i32 %15, ptr %.lcssa3.reg2mem, align 4
  br i1 %18, label %19, label %28

19:                                               ; preds = %14
  %20 = sub nsw i32 %16, 1
  store i32 %20, ptr %11, align 4
  store i32 %16, ptr %12, align 4
  %21 = add nsw i32 %16, %2
  %22 = sub nsw i32 %21, 1
  store i32 %22, ptr %13, align 4
  store i32 %3, ptr %.reg2mem14, align 4
  %23 = icmp sge i32 %22, %3
  br i1 %23, label %24, label %._crit_edge

._crit_edge:                                      ; preds = %19
  br label %25

24:                                               ; preds = %19
  store i32 %17, ptr %13, align 4
  br label %25

25:                                               ; preds = %._crit_edge, %24
  %26 = load i32, ptr %13, align 4
  call void @merge(ptr noundef %0, ptr noundef %1, i32 noundef %15, i32 noundef %20, i32 noundef %16, i32 noundef %26)
  %27 = add nsw i32 %26, 1
  store i32 %27, ptr %10, align 4
  br label %14, !llvm.loop !12

28:                                               ; preds = %14
  store i32 %15, ptr %9, align 4
  br label %29

29:                                               ; preds = %37, %28
  %30 = load i32, ptr %9, align 4
  store i32 %30, ptr %.reg2mem11, align 4
  store i32 %3, ptr %.reg2mem8, align 4
  %31 = icmp sle i32 %30, %17
  store ptr %1, ptr %.reg2mem5, align 8
  store ptr %0, ptr %.reg2mem, align 8
  store ptr %0, ptr %.lcssa.reg2mem, align 8
  store ptr %1, ptr %.lcssa1.reg2mem, align 8
  store i32 %3, ptr %.lcssa2.reg2mem, align 4
  br i1 %31, label %32, label %39

32:                                               ; preds = %29
  %33 = sext i32 %30 to i64
  %34 = getelementptr inbounds i32, ptr %0, i64 %33
  %35 = load i32, ptr %34, align 4
  %36 = getelementptr inbounds i32, ptr %1, i64 %33
  store i32 %35, ptr %36, align 4
  br label %37

37:                                               ; preds = %32
  %38 = add nsw i32 %30, 1
  store i32 %38, ptr %9, align 4
  br label %29, !llvm.loop !13

39:                                               ; preds = %29
  call void @copy(ptr noundef %0, ptr noundef %1, i32 noundef %3)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @merge(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem5 = alloca i32, align 4
  %.reg2mem9 = alloca i64, align 8
  %.reg2mem11 = alloca i32, align 4
  %.reg2mem13 = alloca ptr, align 8
  %.reg2mem15 = alloca ptr, align 8
  %.reg2mem18 = alloca i32, align 4
  %.reg2mem21 = alloca ptr, align 8
  %.reg2mem24 = alloca i32, align 4
  %.reg2mem27 = alloca i1, align 1
  %.sink2.reg2mem = alloca ptr, align 8
  %.reg2mem29 = alloca i1, align 1
  store i32 %5, ptr %7, align 4
  store i32 %4, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store ptr %1, ptr %11, align 8
  store ptr %0, ptr %12, align 8
  store i32 %2, ptr %13, align 4
  store i32 %4, ptr %14, align 4
  store i32 %2, ptr %15, align 4
  br label %16

16:                                               ; preds = %39, %6
  %17 = load i32, ptr %13, align 4
  %18 = icmp sle i32 %17, %3
  br i1 %18, label %19, label %._crit_edge

._crit_edge:                                      ; preds = %16
  store i1 false, ptr %.reg2mem29, align 1
  br label %22

19:                                               ; preds = %16
  %20 = load i32, ptr %14, align 4
  %21 = icmp sle i32 %20, %5
  store i1 %21, ptr %.reg2mem27, align 1
  store i1 %21, ptr %.reg2mem29, align 1
  br label %22

22:                                               ; preds = %._crit_edge, %19
  %.reload30 = load i1, ptr %.reg2mem29, align 1
  br i1 %.reload30, label %23, label %42

23:                                               ; preds = %22
  store i32 %17, ptr %.reg2mem24, align 4
  %24 = sext i32 %17 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  store ptr %25, ptr %.reg2mem21, align 8
  %26 = load i32, ptr %25, align 4
  %27 = load i32, ptr %14, align 4
  store i32 %27, ptr %.reg2mem18, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds i32, ptr %0, i64 %28
  store ptr %29, ptr %.reg2mem15, align 8
  %30 = load i32, ptr %29, align 4
  %31 = icmp sle i32 %26, %30
  store ptr %1, ptr %.reg2mem13, align 8
  %32 = load i32, ptr %15, align 4
  %33 = add nsw i32 %32, 1
  store i32 %33, ptr %.reg2mem11, align 4
  %34 = sext i32 %32 to i64
  store i64 %34, ptr %.reg2mem9, align 8
  br i1 %31, label %35, label %37

35:                                               ; preds = %23
  %36 = add nsw i32 %17, 1
  store i32 %36, ptr %13, align 4
  store ptr %25, ptr %.sink2.reg2mem, align 8
  br label %39

37:                                               ; preds = %23
  %38 = add nsw i32 %27, 1
  store i32 %38, ptr %14, align 4
  store ptr %29, ptr %.sink2.reg2mem, align 8
  br label %39

39:                                               ; preds = %37, %35
  %.sink2.reload = load ptr, ptr %.sink2.reg2mem, align 8
  %40 = load i32, ptr %.sink2.reload, align 4
  store i32 %33, ptr %15, align 4
  %41 = getelementptr inbounds i32, ptr %1, i64 %34
  store i32 %40, ptr %41, align 4
  br label %16, !llvm.loop !14

42:                                               ; preds = %22
  br label %43

43:                                               ; preds = %46, %42
  %44 = load i32, ptr %13, align 4
  store i32 %44, ptr %.reg2mem5, align 4
  %45 = icmp sle i32 %44, %3
  br i1 %45, label %46, label %55

46:                                               ; preds = %43
  %47 = add nsw i32 %44, 1
  store i32 %47, ptr %13, align 4
  %48 = sext i32 %44 to i64
  %49 = getelementptr inbounds i32, ptr %0, i64 %48
  %50 = load i32, ptr %49, align 4
  %51 = load i32, ptr %15, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, ptr %15, align 4
  %53 = sext i32 %51 to i64
  %54 = getelementptr inbounds i32, ptr %1, i64 %53
  store i32 %50, ptr %54, align 4
  br label %43, !llvm.loop !15

55:                                               ; preds = %43
  br label %56

56:                                               ; preds = %59, %55
  %57 = load i32, ptr %14, align 4
  store i32 %57, ptr %.reg2mem, align 4
  %58 = icmp sle i32 %57, %5
  br i1 %58, label %59, label %68

59:                                               ; preds = %56
  %60 = add nsw i32 %57, 1
  store i32 %60, ptr %14, align 4
  %61 = sext i32 %57 to i64
  %62 = getelementptr inbounds i32, ptr %0, i64 %61
  %63 = load i32, ptr %62, align 4
  %64 = load i32, ptr %15, align 4
  %65 = add nsw i32 %64, 1
  store i32 %65, ptr %15, align 4
  %66 = sext i32 %64 to i64
  %67 = getelementptr inbounds i32, ptr %1, i64 %66
  store i32 %63, ptr %67, align 4
  br label %56, !llvm.loop !16

68:                                               ; preds = %56
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @copy(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  store i32 %2, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  store i32 0, ptr %7, align 4
  br label %8

8:                                                ; preds = %16, %3
  %9 = load i32, ptr %7, align 4
  store i32 %9, ptr %.reg2mem, align 4
  %10 = icmp slt i32 %9, %2
  br i1 %10, label %11, label %18

11:                                               ; preds = %8
  %12 = sext i32 %9 to i64
  %13 = getelementptr inbounds i32, ptr %1, i64 %12
  %14 = load i32, ptr %13, align 4
  %15 = getelementptr inbounds i32, ptr %0, i64 %12
  store i32 %14, ptr %15, align 4
  br label %16

16:                                               ; preds = %11
  %17 = add nsw i32 %9, 1
  store i32 %17, ptr %7, align 4
  br label %8, !llvm.loop !17

18:                                               ; preds = %8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem3 = alloca i32, align 4
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %12 = call ptr @__local_stdio_printf_options()
  %13 = load i64, ptr %12, align 8
  %14 = or i64 %13, 1
  %15 = call i32 @__stdio_common_vsprintf(i64 noundef %14, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  store i32 %15, ptr %.reg2mem, align 4
  store i32 %15, ptr %11, align 4
  %16 = icmp slt i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem3, align 4
  br label %19

18:                                               ; preds = %5
  store i32 %15, ptr %.reg2mem3, align 4
  br label %19

19:                                               ; preds = %18, %17
  %.reload4 = load i32, ptr %.reg2mem3, align 4
  ret i32 %.reload4
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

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
  %9 = call ptr @__local_stdio_printf_options()
  %10 = load i64, ptr %9, align 8
  %11 = call i32 @__stdio_common_vfprintf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %11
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
  %9 = call ptr @__local_stdio_scanf_options()
  %10 = load i64, ptr %9, align 8
  %11 = call i32 @__stdio_common_vfscanf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %11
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
!1 = !DIFile(filename: "benchmarks\\merge-sort-iterative.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
!15 = distinct !{!15, !9}
!16 = distinct !{!16, !9}
!17 = distinct !{!17, !9}
