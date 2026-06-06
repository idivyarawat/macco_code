; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_bm8dd7sc\input.ll'
source_filename = "benchmarks\\infix-to-postfix.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" = comdat any

$"??_C@_02PCIJFNDE@?$AN?6?$AA@" = comdat any

$"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" = comdat any

$"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" = comdat any

$"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@" = comdat any

$"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@" = comdat any

@top = dso_local global i32 -1, align 4
@"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Enter infix expression: \00", comdat, align 1
@"??_C@_02PCIJFNDE@?$AN?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0D\0A\00", comdat, align 1
@"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Postfix expression is : %s\0A\00", comdat, align 1
@"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"Value of expression : %ld\0A\00", comdat, align 1
@stack = dso_local global [100 x i32] zeroinitializer, align 16
@"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Stack overflow\0A\00", comdat, align 1
@"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Stack underflow\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i8], align 16
  %3 = alloca [100 x i8], align 16
  store i32 0, ptr %1, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@")
  %5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %6 = call ptr @fgets(ptr noundef %2, i32 noundef 100, ptr noundef %5)
  %7 = icmp ne ptr %6, null
  br i1 %7, label %9, label %8

8:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %15

9:                                                ; preds = %0
  %10 = call i64 @strcspn(ptr noundef %2, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %11 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %10
  store i8 0, ptr %11, align 1
  call void @infixToPostfix(ptr noundef %2, ptr noundef %3)
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@", ptr noundef %3)
  %13 = call i32 @evaluatePostfix(ptr noundef %3)
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@", i32 noundef %13)
  br label %15

15:                                               ; preds = %9, %8
  %16 = load i32, ptr %1, align 4
  ret i32 %16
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

declare dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #1

declare dso_local ptr @__acrt_iob_func(i32 noundef) #1

declare dso_local i64 @strcspn(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @infixToPostfix(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i8, align 1
  %8 = alloca i8, align 1
  %.reg2mem = alloca i1, align 1
  %.reg2mem9 = alloca i1, align 1
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  store i32 0, ptr %6, align 4
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %74, %2
  %10 = load i32, ptr %5, align 4
  %11 = zext i32 %10 to i64
  %12 = load ptr, ptr %4, align 8
  %13 = call i64 @strlen(ptr noundef %12) #5
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %77

15:                                               ; preds = %9
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %5, align 4
  %18 = zext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 %18
  %20 = load i8, ptr %19, align 1
  store i8 %20, ptr %8, align 1
  %21 = sext i8 %20 to i32
  %22 = icmp eq i32 %21, 32
  br i1 %22, label %._crit_edge, label %23

._crit_edge:                                      ; preds = %15
  br label %25

23:                                               ; preds = %15
  %24 = icmp eq i32 %21, 9
  br i1 %24, label %._crit_edge1, label %26

._crit_edge1:                                     ; preds = %23
  br label %25

25:                                               ; preds = %._crit_edge1, %._crit_edge
  br label %74

26:                                               ; preds = %23
  switch i32 %21, label %67 [
    i32 40, label %27
    i32 41, label %28
    i32 43, label %._crit_edge2
    i32 45, label %._crit_edge3
    i32 42, label %._crit_edge4
    i32 47, label %._crit_edge5
    i32 37, label %._crit_edge6
    i32 94, label %._crit_edge7
  ]

._crit_edge7:                                     ; preds = %26
  br label %41

._crit_edge6:                                     ; preds = %26
  br label %41

._crit_edge5:                                     ; preds = %26
  br label %41

._crit_edge4:                                     ; preds = %26
  br label %41

._crit_edge3:                                     ; preds = %26
  br label %41

._crit_edge2:                                     ; preds = %26
  br label %41

27:                                               ; preds = %26
  call void @push(i32 noundef %21)
  br label %73

28:                                               ; preds = %26
  br label %29

29:                                               ; preds = %34, %28
  %30 = call i32 @pop()
  %31 = trunc i32 %30 to i8
  store i8 %31, ptr %7, align 1
  %32 = sext i8 %31 to i32
  %33 = icmp ne i32 %32, 40
  br i1 %33, label %34, label %40

34:                                               ; preds = %29
  %35 = load ptr, ptr %3, align 8
  %36 = load i32, ptr %6, align 4
  %37 = add i32 %36, 1
  store i32 %37, ptr %6, align 4
  %38 = zext i32 %36 to i64
  %39 = getelementptr inbounds nuw i8, ptr %35, i64 %38
  store i8 %31, ptr %39, align 1
  br label %29, !llvm.loop !8

40:                                               ; preds = %29
  br label %73

41:                                               ; preds = %._crit_edge7, %._crit_edge6, %._crit_edge5, %._crit_edge4, %._crit_edge3, %._crit_edge2
  br label %42

42:                                               ; preds = %56, %41
  %43 = call i32 @isEmpty()
  %44 = icmp ne i32 %43, 0
  br i1 %44, label %._crit_edge8, label %45

._crit_edge8:                                     ; preds = %42
  store i1 false, ptr %.reg2mem9, align 1
  br label %55

45:                                               ; preds = %42
  %46 = load i32, ptr @top, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %47
  %49 = load i32, ptr %48, align 4
  %50 = trunc i32 %49 to i8
  %51 = call i32 @precedence(i8 noundef %50)
  %52 = load i8, ptr %8, align 1
  %53 = call i32 @precedence(i8 noundef %52)
  %54 = icmp sge i32 %51, %53
  store i1 %54, ptr %.reg2mem, align 1
  store i1 %54, ptr %.reg2mem9, align 1
  br label %55

55:                                               ; preds = %._crit_edge8, %45
  %.reload10 = load i1, ptr %.reg2mem9, align 1
  br i1 %.reload10, label %56, label %64

56:                                               ; preds = %55
  %57 = call i32 @pop()
  %58 = trunc i32 %57 to i8
  %59 = load ptr, ptr %3, align 8
  %60 = load i32, ptr %6, align 4
  %61 = add i32 %60, 1
  store i32 %61, ptr %6, align 4
  %62 = zext i32 %60 to i64
  %63 = getelementptr inbounds nuw i8, ptr %59, i64 %62
  store i8 %58, ptr %63, align 1
  br label %42, !llvm.loop !10

64:                                               ; preds = %55
  %65 = load i8, ptr %8, align 1
  %66 = sext i8 %65 to i32
  call void @push(i32 noundef %66)
  br label %73

67:                                               ; preds = %26
  %68 = load ptr, ptr %3, align 8
  %69 = load i32, ptr %6, align 4
  %70 = add i32 %69, 1
  store i32 %70, ptr %6, align 4
  %71 = zext i32 %69 to i64
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 %71
  store i8 %20, ptr %72, align 1
  br label %73

73:                                               ; preds = %67, %64, %40, %27
  br label %74

74:                                               ; preds = %73, %25
  %75 = load i32, ptr %5, align 4
  %76 = add i32 %75, 1
  store i32 %76, ptr %5, align 4
  br label %9, !llvm.loop !11

77:                                               ; preds = %9
  br label %78

78:                                               ; preds = %82, %77
  %79 = call i32 @isEmpty()
  %80 = icmp ne i32 %79, 0
  %81 = xor i1 %80, true
  br i1 %81, label %82, label %90

82:                                               ; preds = %78
  %83 = call i32 @pop()
  %84 = trunc i32 %83 to i8
  %85 = load ptr, ptr %3, align 8
  %86 = load i32, ptr %6, align 4
  %87 = add i32 %86, 1
  store i32 %87, ptr %6, align 4
  %88 = zext i32 %86 to i64
  %89 = getelementptr inbounds nuw i8, ptr %85, i64 %88
  store i8 %84, ptr %89, align 1
  br label %78, !llvm.loop !12

90:                                               ; preds = %78
  %91 = load ptr, ptr %3, align 8
  %92 = load i32, ptr %6, align 4
  %93 = zext i32 %92 to i64
  %94 = getelementptr inbounds nuw i8, ptr %91, i64 %93
  store i8 0, ptr %94, align 1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @evaluatePostfix(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %6, align 4
  br label %7

7:                                                ; preds = %54, %1
  %8 = load i32, ptr %6, align 4
  %9 = zext i32 %8 to i64
  %10 = load ptr, ptr %2, align 8
  %11 = call i64 @strlen(ptr noundef %10) #5
  %12 = icmp ult i64 %9, %11
  br i1 %12, label %13, label %57

13:                                               ; preds = %7
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %6, align 4
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 %16
  %18 = load i8, ptr %17, align 1
  %19 = sext i8 %18 to i32
  %20 = icmp sle i32 %19, 57
  br i1 %20, label %21, label %._crit_edge

._crit_edge:                                      ; preds = %13
  br label %25

21:                                               ; preds = %13
  %22 = icmp sge i32 %19, 48
  br i1 %22, label %23, label %._crit_edge1

._crit_edge1:                                     ; preds = %21
  br label %25

23:                                               ; preds = %21
  %24 = sub nsw i32 %19, 48
  call void @push(i32 noundef %24)
  br label %53

25:                                               ; preds = %._crit_edge1, %._crit_edge
  %26 = call i32 @pop()
  store i32 %26, ptr %3, align 4
  %27 = call i32 @pop()
  store i32 %27, ptr %4, align 4
  %28 = load ptr, ptr %2, align 8
  %29 = load i32, ptr %6, align 4
  %30 = zext i32 %29 to i64
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 %30
  %32 = load i8, ptr %31, align 1
  %33 = sext i8 %32 to i32
  switch i32 %33, label %._crit_edge2 [
    i32 43, label %34
    i32 45, label %37
    i32 42, label %40
    i32 47, label %43
    i32 37, label %46
    i32 94, label %49
  ]

._crit_edge2:                                     ; preds = %25
  br label %52

34:                                               ; preds = %25
  %35 = load i32, ptr %3, align 4
  %36 = add nsw i32 %27, %35
  br label %.gvnsink.split

37:                                               ; preds = %25
  %38 = load i32, ptr %3, align 4
  %39 = sub nsw i32 %27, %38
  br label %.gvnsink.split

40:                                               ; preds = %25
  %41 = load i32, ptr %3, align 4
  %42 = mul nsw i32 %27, %41
  br label %.gvnsink.split

43:                                               ; preds = %25
  %44 = load i32, ptr %3, align 4
  %45 = sdiv i32 %27, %44
  br label %.gvnsink.split

46:                                               ; preds = %25
  %47 = load i32, ptr %3, align 4
  %48 = srem i32 %27, %47
  br label %.gvnsink.split

49:                                               ; preds = %25
  %50 = load i32, ptr %3, align 4
  %51 = call i32 @power(i32 noundef %27, i32 noundef %50)
  br label %.gvnsink.split

.gvnsink.split:                                   ; preds = %34, %37, %40, %43, %46, %49
  %.sink = phi i32 [ %51, %49 ], [ %48, %46 ], [ %45, %43 ], [ %42, %40 ], [ %39, %37 ], [ %36, %34 ]
  call void @push(i32 noundef %.sink)
  br label %52

52:                                               ; preds = %.gvnsink.split, %._crit_edge2
  br label %53

53:                                               ; preds = %52, %23
  br label %54

54:                                               ; preds = %53
  %55 = load i32, ptr %6, align 4
  %56 = add i32 %55, 1
  store i32 %56, ptr %6, align 4
  br label %7, !llvm.loop !13

57:                                               ; preds = %7
  %58 = call i32 @pop()
  store i32 %58, ptr %5, align 4
  ret i32 %58
}

; Function Attrs: nounwind
declare dso_local i64 @strlen(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr @top, align 4
  %4 = icmp sgt i32 %3, 100
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

7:                                                ; preds = %1
  %8 = add nsw i32 %3, 1
  store i32 %8, ptr @top, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %9
  store i32 %0, ptr %10, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @precedence(i8 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  %4 = sext i8 %0 to i32
  switch i32 %4, label %9 [
    i32 40, label %5
    i32 43, label %._crit_edge
    i32 45, label %._crit_edge1
    i32 42, label %._crit_edge2
    i32 47, label %._crit_edge3
    i32 37, label %._crit_edge4
    i32 94, label %8
  ]

._crit_edge4:                                     ; preds = %1
  br label %7

._crit_edge3:                                     ; preds = %1
  br label %7

._crit_edge2:                                     ; preds = %1
  br label %7

._crit_edge1:                                     ; preds = %1
  br label %6

._crit_edge:                                      ; preds = %1
  br label %6

5:                                                ; preds = %1
  br label %10

6:                                                ; preds = %._crit_edge1, %._crit_edge
  br label %10

7:                                                ; preds = %._crit_edge4, %._crit_edge3, %._crit_edge2
  br label %10

8:                                                ; preds = %1
  br label %10

9:                                                ; preds = %1
  br label %10

10:                                               ; preds = %9, %8, %7, %6, %5
  %.sink = phi i32 [ 3, %8 ], [ 2, %7 ], [ 1, %6 ], [ 0, %5 ], [ 0, %9 ]
  store i32 %.sink, ptr %2, align 4
  %11 = load i32, ptr %2, align 4
  ret i32 %11
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @pop() #0 {
  %1 = call i32 @isEmpty()
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr @top, align 4
  %7 = add nsw i32 %6, -1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %6 to i64
  %9 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, -1
  br i1 %3, label %4, label %5

4:                                                ; preds = %0
  store i32 1, ptr %1, align 4
  br label %6

5:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %6

6:                                                ; preds = %5, %4
  %7 = load i32, ptr %1, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @power(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store i32 1, ptr %6, align 4
  store i32 1, ptr %5, align 4
  br label %7

7:                                                ; preds = %15, %2
  %8 = load i32, ptr %5, align 4
  %9 = load i32, ptr %3, align 4
  %10 = icmp sle i32 %8, %9
  br i1 %10, label %11, label %18

11:                                               ; preds = %7
  %12 = load i32, ptr %6, align 4
  %13 = load i32, ptr %4, align 4
  %14 = mul nsw i32 %12, %13
  store i32 %14, ptr %6, align 4
  br label %15

15:                                               ; preds = %11
  %16 = load i32, ptr %5, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, ptr %5, align 4
  br label %7, !llvm.loop !14

18:                                               ; preds = %7
  %19 = load i32, ptr %6, align 4
  ret i32 %19
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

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

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { nounwind }
attributes #6 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\infix-to-postfix.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
