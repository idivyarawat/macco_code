; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_8joo9ers\input.ll'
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
  %6 = getelementptr inbounds [100 x i8], ptr %2, i64 0, i64 0
  %7 = call ptr @fgets(ptr noundef %6, i32 noundef 100, ptr noundef %5)
  %8 = icmp ne ptr %7, null
  br i1 %8, label %10, label %9

9:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %21

10:                                               ; preds = %0
  %11 = getelementptr inbounds [100 x i8], ptr %2, i64 0, i64 0
  %12 = call i64 @strcspn(ptr noundef %11, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %13 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %12
  store i8 0, ptr %13, align 1
  %14 = getelementptr inbounds [100 x i8], ptr %3, i64 0, i64 0
  %15 = getelementptr inbounds [100 x i8], ptr %2, i64 0, i64 0
  call void @infixToPostfix(ptr noundef %15, ptr noundef %14)
  %16 = getelementptr inbounds [100 x i8], ptr %3, i64 0, i64 0
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@", ptr noundef %16)
  %18 = getelementptr inbounds [100 x i8], ptr %3, i64 0, i64 0
  %19 = call i32 @evaluatePostfix(ptr noundef %18)
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@", i32 noundef %19)
  br label %21

21:                                               ; preds = %10, %9
  %22 = load i32, ptr %1, align 4
  ret i32 %22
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
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  store i32 0, ptr %6, align 4
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %82, %2
  %10 = load i32, ptr %5, align 4
  %11 = zext i32 %10 to i64
  %12 = load ptr, ptr %4, align 8
  %13 = call i64 @strlen(ptr noundef %12) #5
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %85

15:                                               ; preds = %9
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %5, align 4
  %18 = zext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 %18
  %20 = load i8, ptr %19, align 1
  store i8 %20, ptr %8, align 1
  %21 = load i8, ptr %8, align 1
  %22 = sext i8 %21 to i32
  %23 = icmp eq i32 %22, 32
  br i1 %23, label %28, label %24

24:                                               ; preds = %15
  %25 = load i8, ptr %8, align 1
  %26 = sext i8 %25 to i32
  %27 = icmp eq i32 %26, 9
  br i1 %27, label %28, label %29

28:                                               ; preds = %24, %15
  br label %82

29:                                               ; preds = %24
  %30 = load i8, ptr %8, align 1
  %31 = sext i8 %30 to i32
  switch i32 %31, label %72 [
    i32 40, label %32
    i32 41, label %33
    i32 43, label %47
    i32 45, label %47
    i32 42, label %47
    i32 47, label %47
    i32 37, label %47
    i32 94, label %47
  ]

32:                                               ; preds = %29
  br label %.gvnsink.split

33:                                               ; preds = %29
  br label %34

34:                                               ; preds = %39, %33
  %35 = call i32 @pop()
  %36 = trunc i32 %35 to i8
  store i8 %36, ptr %7, align 1
  %37 = sext i8 %36 to i32
  %38 = icmp ne i32 %37, 40
  br i1 %38, label %39, label %46

39:                                               ; preds = %34
  %40 = load i8, ptr %7, align 1
  %41 = load ptr, ptr %3, align 8
  %42 = load i32, ptr %6, align 4
  %43 = add i32 %42, 1
  store i32 %43, ptr %6, align 4
  %44 = zext i32 %42 to i64
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 %44
  store i8 %40, ptr %45, align 1
  br label %34, !llvm.loop !8

46:                                               ; preds = %34
  br label %81

47:                                               ; preds = %29, %29, %29, %29, %29, %29
  br label %48

48:                                               ; preds = %63, %47
  %49 = call i32 @isEmpty()
  %50 = icmp ne i32 %49, 0
  br i1 %50, label %61, label %51

51:                                               ; preds = %48
  %52 = load i32, ptr @top, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %53
  %55 = load i32, ptr %54, align 4
  %56 = trunc i32 %55 to i8
  %57 = call i32 @precedence(i8 noundef %56)
  %58 = load i8, ptr %8, align 1
  %59 = call i32 @precedence(i8 noundef %58)
  %60 = icmp sge i32 %57, %59
  br label %61

61:                                               ; preds = %51, %48
  %62 = phi i1 [ false, %48 ], [ %60, %51 ]
  br i1 %62, label %63, label %71

63:                                               ; preds = %61
  %64 = call i32 @pop()
  %65 = trunc i32 %64 to i8
  %66 = load ptr, ptr %3, align 8
  %67 = load i32, ptr %6, align 4
  %68 = add i32 %67, 1
  store i32 %68, ptr %6, align 4
  %69 = zext i32 %67 to i64
  %70 = getelementptr inbounds nuw i8, ptr %66, i64 %69
  store i8 %65, ptr %70, align 1
  br label %48, !llvm.loop !10

71:                                               ; preds = %61
  br label %.gvnsink.split

72:                                               ; preds = %29
  %73 = load i8, ptr %8, align 1
  %74 = load ptr, ptr %3, align 8
  %75 = load i32, ptr %6, align 4
  %76 = add i32 %75, 1
  store i32 %76, ptr %6, align 4
  %77 = zext i32 %75 to i64
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 %77
  store i8 %73, ptr %78, align 1
  br label %81

.gvnsink.split:                                   ; preds = %32, %71
  %79 = load i8, ptr %8, align 1
  %80 = sext i8 %79 to i32
  call void @push(i32 noundef %80)
  br label %81

81:                                               ; preds = %.gvnsink.split, %72, %46
  br label %82

82:                                               ; preds = %81, %28
  %83 = load i32, ptr %5, align 4
  %84 = add i32 %83, 1
  store i32 %84, ptr %5, align 4
  br label %9, !llvm.loop !11

85:                                               ; preds = %9
  br label %86

86:                                               ; preds = %90, %85
  %87 = call i32 @isEmpty()
  %88 = icmp ne i32 %87, 0
  %89 = xor i1 %88, true
  br i1 %89, label %90, label %98

90:                                               ; preds = %86
  %91 = call i32 @pop()
  %92 = trunc i32 %91 to i8
  %93 = load ptr, ptr %3, align 8
  %94 = load i32, ptr %6, align 4
  %95 = add i32 %94, 1
  store i32 %95, ptr %6, align 4
  %96 = zext i32 %94 to i64
  %97 = getelementptr inbounds nuw i8, ptr %93, i64 %96
  store i8 %92, ptr %97, align 1
  br label %86, !llvm.loop !12

98:                                               ; preds = %86
  %99 = load ptr, ptr %3, align 8
  %100 = load i32, ptr %6, align 4
  %101 = zext i32 %100 to i64
  %102 = getelementptr inbounds nuw i8, ptr %99, i64 %101
  store i8 0, ptr %102, align 1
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

7:                                                ; preds = %72, %1
  %8 = load i32, ptr %6, align 4
  %9 = zext i32 %8 to i64
  %10 = load ptr, ptr %2, align 8
  %11 = call i64 @strlen(ptr noundef %10) #5
  %12 = icmp ult i64 %9, %11
  br i1 %12, label %13, label %75

13:                                               ; preds = %7
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %6, align 4
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 %16
  %18 = load i8, ptr %17, align 1
  %19 = sext i8 %18 to i32
  %20 = icmp sle i32 %19, 57
  br i1 %20, label %21, label %37

21:                                               ; preds = %13
  %22 = load ptr, ptr %2, align 8
  %23 = load i32, ptr %6, align 4
  %24 = zext i32 %23 to i64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 %24
  %26 = load i8, ptr %25, align 1
  %27 = sext i8 %26 to i32
  %28 = icmp sge i32 %27, 48
  br i1 %28, label %29, label %37

29:                                               ; preds = %21
  %30 = load ptr, ptr %2, align 8
  %31 = load i32, ptr %6, align 4
  %32 = zext i32 %31 to i64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 %32
  %34 = load i8, ptr %33, align 1
  %35 = sext i8 %34 to i32
  %36 = sub nsw i32 %35, 48
  call void @push(i32 noundef %36)
  br label %71

37:                                               ; preds = %21, %13
  %38 = call i32 @pop()
  store i32 %38, ptr %3, align 4
  %39 = call i32 @pop()
  store i32 %39, ptr %4, align 4
  %40 = load ptr, ptr %2, align 8
  %41 = load i32, ptr %6, align 4
  %42 = zext i32 %41 to i64
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 %42
  %44 = load i8, ptr %43, align 1
  %45 = sext i8 %44 to i32
  switch i32 %45, label %70 [
    i32 43, label %46
    i32 45, label %50
    i32 42, label %54
    i32 47, label %58
    i32 37, label %62
    i32 94, label %66
  ]

46:                                               ; preds = %37
  %47 = load i32, ptr %4, align 4
  %48 = load i32, ptr %3, align 4
  %49 = add nsw i32 %47, %48
  br label %.gvnsink.split

50:                                               ; preds = %37
  %51 = load i32, ptr %4, align 4
  %52 = load i32, ptr %3, align 4
  %53 = sub nsw i32 %51, %52
  br label %.gvnsink.split

54:                                               ; preds = %37
  %55 = load i32, ptr %4, align 4
  %56 = load i32, ptr %3, align 4
  %57 = mul nsw i32 %55, %56
  br label %.gvnsink.split

58:                                               ; preds = %37
  %59 = load i32, ptr %4, align 4
  %60 = load i32, ptr %3, align 4
  %61 = sdiv i32 %59, %60
  br label %.gvnsink.split

62:                                               ; preds = %37
  %63 = load i32, ptr %4, align 4
  %64 = load i32, ptr %3, align 4
  %65 = srem i32 %63, %64
  br label %.gvnsink.split

66:                                               ; preds = %37
  %67 = load i32, ptr %3, align 4
  %68 = load i32, ptr %4, align 4
  %69 = call i32 @power(i32 noundef %68, i32 noundef %67)
  br label %.gvnsink.split

.gvnsink.split:                                   ; preds = %46, %50, %54, %58, %62, %66
  %.sink = phi i32 [ %69, %66 ], [ %65, %62 ], [ %61, %58 ], [ %57, %54 ], [ %53, %50 ], [ %49, %46 ]
  call void @push(i32 noundef %.sink)
  br label %70

70:                                               ; preds = %.gvnsink.split, %37
  br label %71

71:                                               ; preds = %70, %29
  br label %72

72:                                               ; preds = %71
  %73 = load i32, ptr %6, align 4
  %74 = add i32 %73, 1
  store i32 %74, ptr %6, align 4
  br label %7, !llvm.loop !13

75:                                               ; preds = %7
  %76 = call i32 @pop()
  store i32 %76, ptr %5, align 4
  %77 = load i32, ptr %5, align 4
  ret i32 %77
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
  %8 = load i32, ptr %2, align 4
  %9 = load i32, ptr @top, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr @top, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %11
  store i32 %8, ptr %12, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @precedence(i8 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  %4 = load i8, ptr %3, align 1
  %5 = sext i8 %4 to i32
  switch i32 %5, label %10 [
    i32 40, label %6
    i32 43, label %7
    i32 45, label %7
    i32 42, label %8
    i32 47, label %8
    i32 37, label %8
    i32 94, label %9
  ]

6:                                                ; preds = %1
  br label %11

7:                                                ; preds = %1, %1
  br label %11

8:                                                ; preds = %1, %1, %1
  br label %11

9:                                                ; preds = %1
  br label %11

10:                                               ; preds = %1
  br label %11

11:                                               ; preds = %10, %9, %8, %7, %6
  %.sink = phi i32 [ 3, %9 ], [ 2, %8 ], [ 1, %7 ], [ 0, %6 ], [ 0, %10 ]
  store i32 %.sink, ptr %2, align 4
  %12 = load i32, ptr %2, align 4
  ret i32 %12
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
  %12 = load ptr, ptr %8, align 8
  %13 = call ptr @__local_stdio_printf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfprintf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %15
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
