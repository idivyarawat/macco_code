; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_l0ox_gqm\input.ll'
source_filename = "benchmarks\\balanced-parentheses.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@" = comdat any

$"??_C@_02PCIJFNDE@?$AN?6?$AA@" = comdat any

$"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@" = comdat any

$"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@" = comdat any

$"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@" = comdat any

$"??_C@_03ONPDDLC@?5?$CFc?$AA@" = comdat any

$"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@" = comdat any

$"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@" = comdat any

$"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@" = comdat any

$"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@" = comdat any

$"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@" = comdat any

$"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" = comdat any

$"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" = comdat any

@"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Enter an expression with parentheses : \00", comdat, align 1
@"??_C@_02PCIJFNDE@?$AN?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0D\0A\00", comdat, align 1
@"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Valid expression\0A\00", comdat, align 1
@"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Invalid expression\0A\00", comdat, align 1
@"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@" = linkonce_odr dso_local unnamed_addr constant [56 x i8] c"Want to check another expression (Enter 'y' for yes) : \00", comdat, align 1
@"??_C@_03ONPDDLC@?5?$CFc?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c" %c\00", comdat, align 1
@"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@" = linkonce_odr dso_local unnamed_addr constant [50 x i8] c"Right parentheses are more than left parentheses\0A\00", comdat, align 1
@"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Mismatched parentheses are : \00", comdat, align 1
@"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"%c and %c\0A\00", comdat, align 1
@"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Balanced Parentheses\0A\00", comdat, align 1
@"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@" = linkonce_odr dso_local unnamed_addr constant [50 x i8] c"Left parentheses are more than right parentheses\0A\00", comdat, align 1
@top = dso_local global i32 0, align 4
@"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Stack Overflow\0A\00", comdat, align 1
@stack = dso_local global [100 x i8] zeroinitializer, align 16
@"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Stack Underflow\0A\00", comdat, align 1
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i8], align 16
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 121, ptr %3, align 4
  br label %4

4:                                                ; preds = %28, %0
  %5 = load i32, ptr %3, align 4
  %6 = icmp eq i32 %5, 121
  br i1 %6, label %8, label %7

7:                                                ; preds = %4
  br label %29

8:                                                ; preds = %4
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@")
  %10 = call ptr @__acrt_iob_func(i32 noundef 0)
  %11 = call ptr @fgets(ptr noundef %2, i32 noundef 100, ptr noundef %10)
  %12 = icmp ne ptr %11, null
  br i1 %12, label %14, label %13

13:                                               ; preds = %8
  br label %29

14:                                               ; preds = %8
  %15 = call i64 @strcspn(ptr noundef %2, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %16 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %15
  store i8 0, ptr %16, align 1
  call void @initializeStack()
  %17 = call i32 @isValid(ptr noundef %2)
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %19, label %21

19:                                               ; preds = %14
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@")
  br label %23

21:                                               ; preds = %14
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@")
  br label %23

23:                                               ; preds = %21, %19
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_03ONPDDLC@?5?$CFc?$AA@", ptr noundef %3)
  %26 = icmp ne i32 %25, 1
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  br label %29

28:                                               ; preds = %23
  br label %4, !llvm.loop !6

29:                                               ; preds = %7, %27, %13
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

declare dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #1

declare dso_local ptr @__acrt_iob_func(i32 noundef) #1

declare dso_local i64 @strcspn(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isValid(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  store ptr %0, ptr %3, align 8
  store i32 0, ptr %4, align 4
  br label %6

6:                                                ; preds = %56, %1
  %7 = load i32, ptr %4, align 4
  %8 = sext i32 %7 to i64
  %9 = call i64 @strlen(ptr noundef %0) #5
  %10 = icmp ult i64 %8, %9
  br i1 %10, label %11, label %58

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 %8
  %13 = load i8, ptr %12, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp eq i32 %14, 40
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  br label %24

17:                                               ; preds = %11
  %18 = icmp eq i32 %14, 123
  br i1 %18, label %19, label %20

19:                                               ; preds = %17
  br label %24

20:                                               ; preds = %17
  %21 = icmp eq i32 %14, 91
  br i1 %21, label %23, label %22

22:                                               ; preds = %20
  br label %25

23:                                               ; preds = %20
  br label %24

24:                                               ; preds = %23, %19, %16
  call void @push(i8 noundef %13)
  br label %25

25:                                               ; preds = %22, %24
  %26 = load i8, ptr %12, align 1
  %27 = sext i8 %26 to i32
  %28 = icmp eq i32 %27, 41
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  br label %37

30:                                               ; preds = %25
  %31 = icmp eq i32 %27, 125
  br i1 %31, label %32, label %33

32:                                               ; preds = %30
  br label %37

33:                                               ; preds = %30
  %34 = icmp eq i32 %27, 93
  br i1 %34, label %36, label %35

35:                                               ; preds = %33
  br label %55

36:                                               ; preds = %33
  br label %37

37:                                               ; preds = %36, %32, %29
  %38 = call i32 @isEmpty()
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %42

40:                                               ; preds = %37
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@")
  store i32 0, ptr %2, align 4
  br label %65

42:                                               ; preds = %37
  %43 = call i8 @pop()
  store i8 %43, ptr %5, align 1
  %44 = load i8, ptr %12, align 1
  %45 = call i32 @matchParentheses(i8 noundef %43, i8 noundef %44)
  %46 = icmp ne i32 %45, 0
  br i1 %46, label %53, label %47

47:                                               ; preds = %42
  %48 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@")
  %49 = load i8, ptr %12, align 1
  %50 = sext i8 %49 to i32
  %51 = sext i8 %43 to i32
  %52 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@", i32 noundef %51, i32 noundef %50)
  store i32 0, ptr %2, align 4
  br label %65

53:                                               ; preds = %42
  br label %54

54:                                               ; preds = %53
  br label %55

55:                                               ; preds = %35, %54
  br label %56

56:                                               ; preds = %55
  %57 = add nsw i32 %7, 1
  store i32 %57, ptr %4, align 4
  br label %6, !llvm.loop !8

58:                                               ; preds = %6
  %59 = call i32 @isEmpty()
  %60 = icmp ne i32 %59, 0
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@")
  store i32 1, ptr %2, align 4
  br label %65

63:                                               ; preds = %58
  %64 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@")
  store i32 0, ptr %2, align 4
  br label %65

65:                                               ; preds = %63, %61, %47, %40
  %66 = load i32, ptr %2, align 4
  ret i32 %66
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

; Function Attrs: nounwind
declare dso_local i64 @strlen(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(i8 noundef %0) #0 {
  %2 = alloca i8, align 1
  store i8 %0, ptr %2, align 1
  %3 = load i32, ptr @top, align 4
  %4 = icmp eq i32 %3, 99
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@")
  br label %11

7:                                                ; preds = %1
  %8 = add nsw i32 %3, 1
  store i32 %8, ptr @top, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %9
  store i8 %0, ptr %10, align 1
  br label %11

11:                                               ; preds = %7, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @matchParentheses(i8 noundef %0, i8 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca i8, align 1
  store i8 %1, ptr %4, align 1
  store i8 %0, ptr %5, align 1
  %6 = sext i8 %0 to i32
  %7 = icmp eq i32 %6, 91
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  br label %14

9:                                                ; preds = %2
  %10 = sext i8 %1 to i32
  %11 = icmp eq i32 %10, 93
  br i1 %11, label %13, label %12

12:                                               ; preds = %9
  br label %14

13:                                               ; preds = %9
  store i32 1, ptr %3, align 4
  br label %31

14:                                               ; preds = %12, %8
  %15 = icmp eq i32 %6, 123
  br i1 %15, label %17, label %16

16:                                               ; preds = %14
  br label %22

17:                                               ; preds = %14
  %18 = sext i8 %1 to i32
  %19 = icmp eq i32 %18, 125
  br i1 %19, label %21, label %20

20:                                               ; preds = %17
  br label %22

21:                                               ; preds = %17
  store i32 1, ptr %3, align 4
  br label %31

22:                                               ; preds = %20, %16
  %23 = icmp eq i32 %6, 40
  br i1 %23, label %25, label %24

24:                                               ; preds = %22
  br label %30

25:                                               ; preds = %22
  %26 = sext i8 %1 to i32
  %27 = icmp eq i32 %26, 41
  br i1 %27, label %29, label %28

28:                                               ; preds = %25
  br label %30

29:                                               ; preds = %25
  store i32 1, ptr %3, align 4
  br label %31

30:                                               ; preds = %28, %24
  store i32 0, ptr %3, align 4
  br label %31

31:                                               ; preds = %30, %29, %21, %13
  %32 = load i32, ptr %3, align 4
  ret i32 %32
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8 @pop() #0 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %7
  %9 = load i8, ptr %8, align 1
  ret i8 %9
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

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
define dso_local void @initializeStack() #0 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @0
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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @1
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { nounwind }
attributes #6 = { noreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !{i32 1, !"wchar_size", i32 2}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 1, !"MaxTLSAlign", i32 65536}
!5 = !{!"clang version 21.1.8"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
