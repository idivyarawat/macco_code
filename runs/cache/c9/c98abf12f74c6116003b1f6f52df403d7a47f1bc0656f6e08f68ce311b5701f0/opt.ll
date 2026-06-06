; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_2h_rifba\input.ll'
source_filename = "benchmarks\\infix-to-postfix.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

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
  %6 = call ptr @__acrt_iob_func(i32 noundef 1)
  %7 = call i32 @_vfprintf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %7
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
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  store i32 0, ptr %6, align 4
  store i32 0, ptr %5, align 4
  br label %codeRepl1

codeRepl1:                                        ; preds = %2
  call void @infixToPostfix.extracted.1(ptr %5, ptr %0, ptr %8, ptr %6, ptr %1, ptr %7)
  br label %9

9:                                                ; preds = %codeRepl1
  br label %codeRepl

codeRepl:                                         ; preds = %9
  call void @infixToPostfix.extracted(ptr %6, ptr %1)
  br label %10

10:                                               ; preds = %codeRepl
  %11 = load i32, ptr %6, align 4
  %12 = zext i32 %11 to i64
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 %12
  store i8 0, ptr %13, align 1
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

7:                                                ; preds = %40, %1
  %8 = load i32, ptr %6, align 4
  %9 = zext i32 %8 to i64
  %10 = call i64 @strlen(ptr noundef %0) #5
  %11 = icmp ult i64 %9, %10
  br i1 %11, label %12, label %42

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %9
  %14 = load i8, ptr %13, align 1
  %15 = sext i8 %14 to i32
  %16 = icmp sle i32 %15, 57
  br i1 %16, label %17, label %21

17:                                               ; preds = %12
  %18 = icmp sge i32 %15, 48
  br i1 %18, label %19, label %21

19:                                               ; preds = %17
  %20 = sub nsw i32 %15, 48
  call void @push(i32 noundef %20)
  br label %39

21:                                               ; preds = %17, %12
  %22 = call i32 @pop()
  store i32 %22, ptr %3, align 4
  %23 = call i32 @pop()
  store i32 %23, ptr %4, align 4
  %24 = load i8, ptr %13, align 1
  %25 = sext i8 %24 to i32
  switch i32 %25, label %38 [
    i32 43, label %26
    i32 45, label %28
    i32 42, label %30
    i32 47, label %32
    i32 37, label %34
    i32 94, label %36
  ]

26:                                               ; preds = %21
  %27 = add nsw i32 %23, %22
  br label %.gvnsink.split

28:                                               ; preds = %21
  %29 = sub nsw i32 %23, %22
  br label %.gvnsink.split

30:                                               ; preds = %21
  %31 = mul nsw i32 %23, %22
  br label %.gvnsink.split

32:                                               ; preds = %21
  %33 = sdiv i32 %23, %22
  br label %.gvnsink.split

34:                                               ; preds = %21
  %35 = srem i32 %23, %22
  br label %.gvnsink.split

36:                                               ; preds = %21
  %37 = call i32 @power(i32 noundef %23, i32 noundef %22)
  br label %.gvnsink.split

.gvnsink.split:                                   ; preds = %26, %28, %30, %32, %34, %36
  %.sink = phi i32 [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %31, %30 ], [ %29, %28 ], [ %27, %26 ]
  call void @push(i32 noundef %.sink)
  br label %38

38:                                               ; preds = %.gvnsink.split, %21
  br label %39

39:                                               ; preds = %38, %19
  br label %40

40:                                               ; preds = %39
  %41 = add i32 %8, 1
  store i32 %41, ptr %6, align 4
  br label %7, !llvm.loop !8

42:                                               ; preds = %7
  %43 = call i32 @pop()
  store i32 %43, ptr %5, align 4
  ret i32 %43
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
  %9 = sext i32 %3 to i64
  %10 = shl i64 %9, 2
  %11 = add i64 ptrtoint (ptr @stack to i64), %10
  %12 = add i64 %11, 4
  %13 = inttoptr i64 %12 to ptr
  store i32 %0, ptr %13, align 4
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
    i32 43, label %6
    i32 45, label %6
    i32 42, label %7
    i32 47, label %7
    i32 37, label %7
    i32 94, label %8
  ]

5:                                                ; preds = %1
  br label %10

6:                                                ; preds = %1, %1
  br label %10

7:                                                ; preds = %1, %1, %1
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

7:                                                ; preds = %13, %2
  %8 = load i32, ptr %5, align 4
  %9 = icmp sle i32 %8, %1
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i32, ptr %6, align 4
  %12 = mul nsw i32 %11, %0
  store i32 %12, ptr %6, align 4
  br label %13

13:                                               ; preds = %10
  %14 = add nsw i32 %8, 1
  store i32 %14, ptr %5, align 4
  br label %7, !llvm.loop !10

15:                                               ; preds = %7
  %16 = load i32, ptr %6, align 4
  ret i32 %16
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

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
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %12 = call ptr @__local_stdio_printf_options()
  %13 = load i64, ptr %12, align 8
  %14 = or i64 %13, 1
  %15 = call i32 @__stdio_common_vsprintf(i64 noundef %14, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  store i32 %15, ptr %11, align 4
  %16 = icmp slt i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %5
  br label %19

18:                                               ; preds = %5
  br label %19

19:                                               ; preds = %18, %17
  %20 = phi i32 [ -1, %17 ], [ %15, %18 ]
  ret i32 %20
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #1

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

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define internal void @infixToPostfix.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %6
  %3 = call i32 @isEmpty()
  %4 = icmp ne i32 %3, 0
  %5 = xor i1 %4, true
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %2
  %7 = call i32 @pop()
  %8 = trunc i32 %7 to i8
  %9 = load i32, ptr %0, align 4
  %10 = add i32 %9, 1
  store i32 %10, ptr %0, align 4
  %11 = zext i32 %9 to i64
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 %11
  store i8 %8, ptr %12, align 1
  br label %2, !llvm.loop !11

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @infixToPostfix.extracted.1(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5) #0 {
newFuncRoot:
  br label %6

6:                                                ; preds = %newFuncRoot, %62
  %7 = load i32, ptr %0, align 4
  %8 = zext i32 %7 to i64
  %9 = call i64 @strlen(ptr noundef %1) #5
  %10 = icmp ult i64 %8, %9
  br i1 %10, label %11, label %.exitStub

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 %8
  %13 = load i8, ptr %12, align 1
  store i8 %13, ptr %2, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp eq i32 %14, 32
  br i1 %15, label %61, label %16

16:                                               ; preds = %11
  %17 = icmp eq i32 %14, 9
  br i1 %17, label %61, label %18

18:                                               ; preds = %16
  switch i32 %14, label %55 [
    i32 40, label %54
    i32 41, label %42
    i32 43, label %19
    i32 45, label %19
    i32 42, label %19
    i32 47, label %19
    i32 37, label %19
    i32 94, label %19
  ]

19:                                               ; preds = %18, %18, %18, %18, %18, %18
  br label %20

20:                                               ; preds = %35, %19
  %21 = call i32 @isEmpty()
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %32, label %23

23:                                               ; preds = %20
  %24 = load i32, ptr @top, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = trunc i32 %27 to i8
  %29 = call i32 @precedence(i8 noundef %28)
  %30 = call i32 @precedence(i8 noundef %13)
  %31 = icmp sge i32 %29, %30
  br label %32

32:                                               ; preds = %23, %20
  %33 = phi i1 [ false, %20 ], [ %31, %23 ]
  br i1 %33, label %35, label %34

34:                                               ; preds = %32
  call void @push(i32 noundef %14)
  br label %60

35:                                               ; preds = %32
  %36 = call i32 @pop()
  %37 = trunc i32 %36 to i8
  %38 = load i32, ptr %3, align 4
  %39 = add i32 %38, 1
  store i32 %39, ptr %3, align 4
  %40 = zext i32 %38 to i64
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 %40
  store i8 %37, ptr %41, align 1
  br label %20, !llvm.loop !12

42:                                               ; preds = %18
  br label %43

43:                                               ; preds = %49, %42
  %44 = call i32 @pop()
  %45 = trunc i32 %44 to i8
  store i8 %45, ptr %5, align 1
  %46 = sext i8 %45 to i32
  %47 = icmp ne i32 %46, 40
  br i1 %47, label %49, label %48

48:                                               ; preds = %43
  br label %60

49:                                               ; preds = %43
  %50 = load i32, ptr %3, align 4
  %51 = add i32 %50, 1
  store i32 %51, ptr %3, align 4
  %52 = zext i32 %50 to i64
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 %52
  store i8 %45, ptr %53, align 1
  br label %43, !llvm.loop !13

54:                                               ; preds = %18
  call void @push(i32 noundef %14)
  br label %60

55:                                               ; preds = %18
  %56 = load i32, ptr %3, align 4
  %57 = add i32 %56, 1
  store i32 %57, ptr %3, align 4
  %58 = zext i32 %56 to i64
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 %58
  store i8 %13, ptr %59, align 1
  br label %60

60:                                               ; preds = %55, %34, %48, %54
  br label %62

61:                                               ; preds = %16, %11
  br label %62

62:                                               ; preds = %60, %61
  %63 = add i32 %7, 1
  store i32 %63, ptr %0, align 4
  br label %6, !llvm.loop !14

.exitStub:                                        ; preds = %6
  ret void
}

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
