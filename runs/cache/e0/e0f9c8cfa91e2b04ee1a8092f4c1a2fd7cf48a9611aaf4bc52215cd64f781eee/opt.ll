; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_jnsu9tkd\input.ll'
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
  call void @llvm.va_start.p0(ptr nonnull %6)
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = call i32 @_vsprintf_l(ptr noundef %9, ptr noundef %8, ptr noundef null, ptr noundef %7)
  store i32 %10, ptr %5, align 4
  call void @llvm.va_end.p0(ptr nonnull %6)
  %11 = load i32, ptr %5, align 4
  ret i32 %11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  ret i32 %9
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
  call void @llvm.va_start.p0(ptr nonnull %8)
  %9 = load ptr, ptr %8, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = load i64, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call i32 @_vsnprintf(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef %9)
  store i32 %13, ptr %7, align 4
  call void @llvm.va_end.p0(ptr nonnull %8)
  %14 = load i32, ptr %7, align 4
  ret i32 %14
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
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load i64, ptr %7, align 8
  %12 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  ret i32 %12
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i8], align 16
  %3 = alloca [100 x i8], align 16
  store i32 0, ptr %1, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@")
  %5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %6 = call ptr @fgets(ptr noundef nonnull %2, i32 noundef 100, ptr noundef %5)
  %7 = icmp ne ptr %6, null
  br i1 %7, label %9, label %8

8:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %15

9:                                                ; preds = %0
  %10 = call i64 @strcspn(ptr noundef nonnull %2, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %11 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %10
  store i8 0, ptr %11, align 1
  call void @infixToPostfix(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@", ptr noundef nonnull %3)
  %13 = call i32 @evaluatePostfix(ptr noundef nonnull %3)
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
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 1)
  %8 = call i32 @_vfprintf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr nonnull %4)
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
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  store i32 0, ptr %6, align 4
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %69, %2
  %10 = load i32, ptr %5, align 4
  %11 = zext i32 %10 to i64
  %12 = load ptr, ptr %4, align 8
  %13 = call i64 @strlen(ptr noundef %12) #5
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %72

15:                                               ; preds = %9
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %5, align 4
  %18 = zext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 %18
  %20 = load i8, ptr %19, align 1
  store i8 %20, ptr %8, align 1
  %21 = sext i8 %20 to i32
  %22 = icmp eq i32 %21, 32
  br i1 %22, label %69, label %23

23:                                               ; preds = %15
  %24 = icmp eq i32 %21, 9
  br i1 %24, label %69, label %25

25:                                               ; preds = %23
  switch i32 %21, label %63 [
    i32 40, label %26
    i32 41, label %27
    i32 43, label %39
    i32 45, label %39
    i32 42, label %39
    i32 47, label %39
    i32 37, label %39
    i32 94, label %39
  ]

26:                                               ; preds = %25
  call void @push(i32 noundef %21)
  br label %69

27:                                               ; preds = %25
  br label %28

28:                                               ; preds = %33, %27
  %29 = call i32 @pop()
  %30 = trunc i32 %29 to i8
  store i8 %30, ptr %7, align 1
  %31 = sext i8 %30 to i32
  %32 = icmp ne i32 %31, 40
  br i1 %32, label %33, label %.loopexit

33:                                               ; preds = %28
  %34 = load ptr, ptr %3, align 8
  %35 = load i32, ptr %6, align 4
  %36 = add i32 %35, 1
  store i32 %36, ptr %6, align 4
  %37 = zext i32 %35 to i64
  %38 = getelementptr inbounds nuw i8, ptr %34, i64 %37
  store i8 %30, ptr %38, align 1
  br label %28, !llvm.loop !8

39:                                               ; preds = %25, %25, %25, %25, %25, %25
  br label %40

40:                                               ; preds = %53, %39
  %41 = call i32 @isEmpty()
  %42 = icmp ne i32 %41, 0
  br i1 %42, label %.thread, label %43

43:                                               ; preds = %40
  %44 = load i32, ptr @top, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %45
  %47 = load i32, ptr %46, align 4
  %48 = trunc i32 %47 to i8
  %49 = call i32 @precedence(i8 noundef %48)
  %50 = load i8, ptr %8, align 1
  %51 = call i32 @precedence(i8 noundef %50)
  %52 = icmp sge i32 %49, %51
  br i1 %52, label %53, label %.thread

53:                                               ; preds = %43
  %54 = call i32 @pop()
  %55 = trunc i32 %54 to i8
  %56 = load ptr, ptr %3, align 8
  %57 = load i32, ptr %6, align 4
  %58 = add i32 %57, 1
  store i32 %58, ptr %6, align 4
  %59 = zext i32 %57 to i64
  %60 = getelementptr inbounds nuw i8, ptr %56, i64 %59
  store i8 %55, ptr %60, align 1
  br label %40, !llvm.loop !10

.thread:                                          ; preds = %40, %43
  %61 = load i8, ptr %8, align 1
  %62 = sext i8 %61 to i32
  call void @push(i32 noundef %62)
  br label %69

63:                                               ; preds = %25
  %64 = load ptr, ptr %3, align 8
  %65 = load i32, ptr %6, align 4
  %66 = add i32 %65, 1
  store i32 %66, ptr %6, align 4
  %67 = zext i32 %65 to i64
  %68 = getelementptr inbounds nuw i8, ptr %64, i64 %67
  store i8 %20, ptr %68, align 1
  br label %69

.loopexit:                                        ; preds = %28
  br label %69

69:                                               ; preds = %.loopexit, %26, %.thread, %63, %15, %23
  %70 = load i32, ptr %5, align 4
  %71 = add i32 %70, 1
  store i32 %71, ptr %5, align 4
  br label %9, !llvm.loop !11

72:                                               ; preds = %9
  br label %73

73:                                               ; preds = %77, %72
  %74 = call i32 @isEmpty()
  %75 = icmp ne i32 %74, 0
  %76 = xor i1 %75, true
  br i1 %76, label %77, label %85

77:                                               ; preds = %73
  %78 = call i32 @pop()
  %79 = trunc i32 %78 to i8
  %80 = load ptr, ptr %3, align 8
  %81 = load i32, ptr %6, align 4
  %82 = add i32 %81, 1
  store i32 %82, ptr %6, align 4
  %83 = zext i32 %81 to i64
  %84 = getelementptr inbounds nuw i8, ptr %80, i64 %83
  store i8 %79, ptr %84, align 1
  br label %73, !llvm.loop !12

85:                                               ; preds = %73
  %86 = load ptr, ptr %3, align 8
  %87 = load i32, ptr %6, align 4
  %88 = zext i32 %87 to i64
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 %88
  store i8 0, ptr %89, align 1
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

7:                                                ; preds = %52, %1
  %8 = load i32, ptr %6, align 4
  %9 = zext i32 %8 to i64
  %10 = load ptr, ptr %2, align 8
  %11 = call i64 @strlen(ptr noundef %10) #5
  %12 = icmp ult i64 %9, %11
  br i1 %12, label %13, label %55

13:                                               ; preds = %7
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %6, align 4
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 %16
  %18 = load i8, ptr %17, align 1
  %19 = sext i8 %18 to i32
  %20 = icmp sle i32 %19, 57
  br i1 %20, label %21, label %25

21:                                               ; preds = %13
  %22 = icmp sge i32 %19, 48
  br i1 %22, label %23, label %25

23:                                               ; preds = %21
  %24 = sub nuw nsw i32 %19, 48
  call void @push(i32 noundef %24)
  br label %52

25:                                               ; preds = %21, %13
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
  switch i32 %33, label %52 [
    i32 43, label %34
    i32 45, label %37
    i32 42, label %40
    i32 47, label %43
    i32 37, label %46
    i32 94, label %49
  ]

34:                                               ; preds = %25
  %35 = load i32, ptr %3, align 4
  %36 = add nsw i32 %27, %35
  call void @push(i32 noundef %36)
  br label %52

37:                                               ; preds = %25
  %38 = load i32, ptr %3, align 4
  %39 = sub nsw i32 %27, %38
  call void @push(i32 noundef %39)
  br label %52

40:                                               ; preds = %25
  %41 = load i32, ptr %3, align 4
  %42 = mul nsw i32 %27, %41
  call void @push(i32 noundef %42)
  br label %52

43:                                               ; preds = %25
  %44 = load i32, ptr %3, align 4
  %45 = sdiv i32 %27, %44
  call void @push(i32 noundef %45)
  br label %52

46:                                               ; preds = %25
  %47 = load i32, ptr %3, align 4
  %48 = srem i32 %27, %47
  call void @push(i32 noundef %48)
  br label %52

49:                                               ; preds = %25
  %50 = load i32, ptr %3, align 4
  %51 = call i32 @power(i32 noundef %27, i32 noundef %50)
  call void @push(i32 noundef %51)
  br label %52

52:                                               ; preds = %23, %49, %46, %43, %40, %37, %34, %25
  %53 = load i32, ptr %6, align 4
  %54 = add i32 %53, 1
  store i32 %54, ptr %6, align 4
  br label %7, !llvm.loop !13

55:                                               ; preds = %7
  %56 = call i32 @pop()
  store i32 %56, ptr %5, align 4
  ret i32 %56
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
  %10 = shl nsw i64 %9, 2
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
  store i32 0, ptr %2, align 4
  br label %10

6:                                                ; preds = %1, %1
  store i32 1, ptr %2, align 4
  br label %10

7:                                                ; preds = %1, %1, %1
  store i32 2, ptr %2, align 4
  br label %10

8:                                                ; preds = %1
  store i32 3, ptr %2, align 4
  br label %10

9:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %10

10:                                               ; preds = %9, %8, %7, %6, %5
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

7:                                                ; preds = %11, %2
  %8 = load i32, ptr %5, align 4
  %9 = load i32, ptr %3, align 4
  %10 = icmp sle i32 %8, %9
  br i1 %10, label %11, label %17

11:                                               ; preds = %7
  %12 = load i32, ptr %6, align 4
  %13 = load i32, ptr %4, align 4
  %14 = mul nsw i32 %12, %13
  store i32 %14, ptr %6, align 4
  %15 = load i32, ptr %5, align 4
  %16 = add nsw i32 %15, 1
  store i32 %16, ptr %5, align 4
  br label %7, !llvm.loop !14

17:                                               ; preds = %7
  %18 = load i32, ptr %6, align 4
  ret i32 %18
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
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %12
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
  %12 = load ptr, ptr %6, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i64, ptr %9, align 8
  %16 = call ptr @__local_stdio_printf_options()
  %17 = load i64, ptr %16, align 8
  %18 = or i64 %17, 1
  %19 = call i32 @__stdio_common_vsprintf(i64 noundef %18, ptr noundef %0, i64 noundef %15, ptr noundef %14, ptr noundef %13, ptr noundef %12)
  store i32 %19, ptr %11, align 4
  %20 = icmp slt i32 %19, 0
  br i1 %20, label %22, label %21

21:                                               ; preds = %5
  br label %22

22:                                               ; preds = %5, %21
  %23 = phi i32 [ %19, %21 ], [ -1, %5 ]
  ret i32 %23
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
