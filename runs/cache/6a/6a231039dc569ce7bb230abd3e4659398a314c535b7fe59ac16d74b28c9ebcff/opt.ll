; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_z14qowck\input.ll'
source_filename = "benchmarks\\balanced-parentheses.c"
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
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %3)
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %4)
  call void @llvm.va_end.p0(ptr %3)
  call void @llvm.pseudoprobe(i64 -2178657047614540164, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
  ret i32 %4
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %5)
  call void @llvm.va_end.p0(ptr %4)
  call void @llvm.pseudoprobe(i64 1240600777177905098, i64 1, i32 0, i64 -1)
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [100 x i8], align 16
  %2 = alloca i32, align 4
  store i32 121, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %3

3:                                                ; preds = %26, %0
  %4 = load i32, ptr %2, align 4
  %5 = icmp eq i32 %4, 121
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 2, i32 0, i64 -1)
  br i1 %5, label %6, label %27

6:                                                ; preds = %3
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@")
  %8 = call ptr @__acrt_iob_func(i32 noundef 0)
  %9 = call ptr @fgets(ptr noundef %1, i32 noundef 100, ptr noundef %8)
  %10 = icmp ne ptr %9, null
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br i1 %10, label %12, label %11

11:                                               ; preds = %6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 7, i32 0, i64 -1)
  br label %27

12:                                               ; preds = %6
  %13 = call i64 @strcspn(ptr noundef %1, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %14 = getelementptr inbounds nuw [100 x i8], ptr %1, i64 0, i64 %13
  store i8 0, ptr %14, align 1
  call void @initializeStack()
  %15 = call i32 @isValid(ptr noundef %1)
  %16 = icmp ne i32 %15, 0
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 8, i32 0, i64 -1)
  br i1 %16, label %17, label %19

17:                                               ; preds = %12
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 12, i32 0, i64 -1)
  br label %21

19:                                               ; preds = %12
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 14, i32 0, i64 -1)
  br label %21

21:                                               ; preds = %19, %17
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@")
  %23 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_03ONPDDLC@?5?$CFc?$AA@", ptr noundef %2)
  %24 = icmp ne i32 %23, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  br i1 %24, label %25, label %26

25:                                               ; preds = %21
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 19, i32 0, i64 -1)
  br label %27

26:                                               ; preds = %21
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br label %3, !llvm.loop !27

27:                                               ; preds = %25, %11, %3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 21, i32 0, i64 -1)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
  ret i32 %5
}

declare dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #1

declare dso_local ptr @__acrt_iob_func(i32 noundef) #1

declare dso_local i64 @strcspn(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isValid(ptr noundef %0) #0 {
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 1, i32 0, i64 -1)
  br label %2

2:                                                ; preds = %53, %1
  %.01 = phi i32 [ 0, %1 ], [ %54, %53 ]
  %3 = sext i32 %.01 to i64
  %4 = call i64 @strlen(ptr noundef %0) #9
  %5 = icmp ult i64 %3, %4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 2, i32 0, i64 -1)
  br i1 %5, label %6, label %55

6:                                                ; preds = %2
  %7 = sext i32 %.01 to i64
  %8 = getelementptr inbounds i8, ptr %0, i64 %7
  %9 = load i8, ptr %8, align 1
  %10 = sext i8 %9 to i32
  %11 = icmp eq i32 %10, 40
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 4, i32 0, i64 -1)
  br i1 %11, label %16, label %12

12:                                               ; preds = %6
  %13 = icmp eq i32 %10, 123
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 5, i32 0, i64 -1)
  br i1 %13, label %16, label %14

14:                                               ; preds = %12
  %15 = icmp eq i32 %10, 91
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 6, i32 0, i64 -1)
  br i1 %15, label %16, label %20

16:                                               ; preds = %14, %12, %6
  %17 = sext i32 %.01 to i64
  %18 = getelementptr inbounds i8, ptr %0, i64 %17
  %19 = load i8, ptr %18, align 1
  call void @push(i8 noundef %19)
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 7, i32 0, i64 -1)
  br label %20

20:                                               ; preds = %16, %14
  %21 = sext i32 %.01 to i64
  %22 = getelementptr inbounds i8, ptr %0, i64 %21
  %23 = load i8, ptr %22, align 1
  %24 = sext i8 %23 to i32
  %25 = icmp eq i32 %24, 41
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 9, i32 0, i64 -1)
  br i1 %25, label %30, label %26

26:                                               ; preds = %20
  %27 = icmp eq i32 %24, 125
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 10, i32 0, i64 -1)
  br i1 %27, label %30, label %28

28:                                               ; preds = %26
  %29 = icmp eq i32 %24, 93
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 11, i32 0, i64 -1)
  br i1 %29, label %30, label %52

30:                                               ; preds = %28, %26, %20
  %31 = call i32 @isEmpty()
  %32 = icmp ne i32 %31, 0
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 12, i32 0, i64 -1)
  br i1 %32, label %33, label %35

33:                                               ; preds = %30
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@")
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 14, i32 0, i64 -1)
  br label %62

35:                                               ; preds = %30
  %36 = call i8 @pop()
  %37 = sext i32 %.01 to i64
  %38 = getelementptr inbounds i8, ptr %0, i64 %37
  %39 = load i8, ptr %38, align 1
  %40 = call i32 @matchParentheses(i8 noundef %36, i8 noundef %39)
  %41 = icmp ne i32 %40, 0
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 16, i32 0, i64 -1)
  br i1 %41, label %50, label %42

42:                                               ; preds = %35
  %43 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@")
  %44 = sext i32 %.01 to i64
  %45 = getelementptr inbounds i8, ptr %0, i64 %44
  %46 = load i8, ptr %45, align 1
  %47 = sext i8 %46 to i32
  %48 = sext i8 %36 to i32
  %49 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@", i32 noundef %48, i32 noundef %47)
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 19, i32 0, i64 -1)
  br label %62

50:                                               ; preds = %35
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 22, i32 0, i64 -1)
  br label %51

51:                                               ; preds = %50
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 23, i32 0, i64 -1)
  br label %52

52:                                               ; preds = %51, %28
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 24, i32 0, i64 -1)
  br label %53

53:                                               ; preds = %52
  %54 = add nsw i32 %.01, 1
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 25, i32 0, i64 -1)
  br label %2, !llvm.loop !29

55:                                               ; preds = %2
  %56 = call i32 @isEmpty()
  %57 = icmp ne i32 %56, 0
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 26, i32 0, i64 -1)
  br i1 %57, label %58, label %60

58:                                               ; preds = %55
  %59 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@")
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 28, i32 0, i64 -1)
  br label %62

60:                                               ; preds = %55
  %61 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@")
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 30, i32 0, i64 -1)
  br label %62

62:                                               ; preds = %60, %58, %42, %33
  %.0 = phi i32 [ 0, %33 ], [ 0, %42 ], [ 1, %58 ], [ 0, %60 ]
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 32, i32 0, i64 -1)
  ret i32 %.0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: nounwind
declare dso_local i64 @strlen(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(i8 noundef %0) #0 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, 99
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@")
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 2, i32 0, i64 -1)
  br label %10

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %8
  store i8 %0, ptr %9, align 1
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 4, i32 0, i64 -1)
  br label %10

10:                                               ; preds = %6, %4
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 5, i32 0, i64 -1)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @matchParentheses(i8 noundef %0, i8 noundef %1) #3 {
  %3 = sext i8 %0 to i32
  %4 = icmp eq i32 %3, 91
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 1, i32 0, i64 -1)
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = sext i8 %1 to i32
  %7 = icmp eq i32 %6, 93
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 2, i32 0, i64 -1)
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 3, i32 0, i64 -1)
  br label %24

9:                                                ; preds = %5, %2
  %10 = sext i8 %0 to i32
  %11 = icmp eq i32 %10, 123
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 4, i32 0, i64 -1)
  br i1 %11, label %12, label %16

12:                                               ; preds = %9
  %13 = sext i8 %1 to i32
  %14 = icmp eq i32 %13, 125
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 5, i32 0, i64 -1)
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 6, i32 0, i64 -1)
  br label %24

16:                                               ; preds = %12, %9
  %17 = sext i8 %0 to i32
  %18 = icmp eq i32 %17, 40
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 7, i32 0, i64 -1)
  br i1 %18, label %19, label %23

19:                                               ; preds = %16
  %20 = sext i8 %1 to i32
  %21 = icmp eq i32 %20, 41
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 8, i32 0, i64 -1)
  br i1 %21, label %22, label %23

22:                                               ; preds = %19
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 9, i32 0, i64 -1)
  br label %24

23:                                               ; preds = %19, %16
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 10, i32 0, i64 -1)
  br label %24

24:                                               ; preds = %23, %22, %15, %8
  %.0 = phi i32 [ 1, %8 ], [ 1, %15 ], [ 1, %22 ], [ 0, %23 ]
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 11, i32 0, i64 -1)
  ret i32 %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8 @pop() #0 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  call void @llvm.pseudoprobe(i64 6039688819580345010, i64 1, i32 0, i64 -1)
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #10
  call void @llvm.pseudoprobe(i64 6039688819580345010, i64 2, i32 0, i64 -1)
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %7
  %9 = load i8, ptr %8, align 1
  call void @llvm.pseudoprobe(i64 6039688819580345010, i64 5, i32 0, i64 -1)
  ret i8 %9
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #4

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local i32 @isEmpty() #5 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 1, i32 0, i64 -1)
  br i1 %2, label %3, label %4

3:                                                ; preds = %0
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 2, i32 0, i64 -1)
  br label %5

4:                                                ; preds = %0
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 3, i32 0, i64 -1)
  br label %5

5:                                                ; preds = %4, %3
  %.0 = phi i32 [ 1, %3 ], [ 0, %4 ]
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 4, i32 0, i64 -1)
  ret i32 %.0
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() #6 {
  store i32 -1, ptr @top, align 4
  call void @llvm.pseudoprobe(i64 -5016130563626316533, i64 1, i32 0, i64 -1)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = call ptr @__local_stdio_printf_options()
  %7 = load i64, ptr %6, align 8
  %8 = or i64 %7, 1
  %9 = call i32 @__stdio_common_vsprintf(i64 noundef %8, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  %10 = icmp slt i32 %9, 0
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 4, i32 0, i64 -1)
  br label %13

12:                                               ; preds = %5
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 5, i32 0, i64 -1)
  br label %13

13:                                               ; preds = %12, %11
  %14 = phi i32 [ -1, %11 ], [ %9, %12 ]
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #8

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nocallback nofree nosync nounwind willreturn }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #9 = { nounwind }
attributes #10 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\balanced-parentheses.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2178657047614540164, i64 281479271677951, !"sprintf"}
!9 = !{i64 -6033521565664902890, i64 281479271677951, !"vsprintf"}
!10 = !{i64 1240600777177905098, i64 281479271677951, !"_snprintf"}
!11 = !{i64 5230459023540845933, i64 281479271677951, !"_vsnprintf"}
!12 = !{i64 -2624081020897602054, i64 2814992100198482, !"main"}
!13 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!14 = !{i64 -7221239039917919026, i64 3096744009782611, !"isValid"}
!15 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!16 = !{i64 -787216864045325535, i64 281547602941152, !"push"}
!17 = !{i64 5155107280218939638, i64 278212026790, !"matchParentheses"}
!18 = !{i64 6039688819580345010, i64 562988325459929, !"pop"}
!19 = !{i64 -702527689381045705, i64 72617220756, !"isEmpty"}
!20 = !{i64 -5016130563626316533, i64 4294967295, !"initializeStack"}
!21 = !{i64 4600520502581911801, i64 281479271677951, !"_vsprintf_l"}
!22 = !{i64 1897431810639763529, i64 563021840832870, !"_vsnprintf_l"}
!23 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!24 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!25 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!26 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!27 = distinct !{!27, !28}
!28 = !{!"llvm.loop.mustprogress"}
!29 = distinct !{!29, !28}
