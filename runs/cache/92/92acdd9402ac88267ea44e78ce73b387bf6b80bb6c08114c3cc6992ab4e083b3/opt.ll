; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_pqk5uik6\input.ll'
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
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.va_start.p0(ptr %6)
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = call i32 @_vsprintf_l(ptr noundef %9, ptr noundef %8, ptr noundef null, ptr noundef %7)
  store i32 %10, ptr %5, align 4
  call void @llvm.va_end.p0(ptr %6)
  %11 = load i32, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 -2178657047614540164, i64 1, i32 0, i64 -1)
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
  %9 = load ptr, ptr %6, align 8
  %10 = call i32 @_vsnprintf_l(ptr noundef %9, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
  ret i32 %10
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
  %10 = load ptr, ptr %4, align 8
  %11 = load i64, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call i32 @_vsnprintf(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef %9)
  store i32 %13, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  %14 = load i32, ptr %7, align 4
  call void @llvm.pseudoprobe(i64 1240600777177905098, i64 1, i32 0, i64 -1)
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
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %13
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i8], align 16
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 121, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %4

4:                                                ; preds = %30, %0
  %5 = load i32, ptr %3, align 4
  %6 = icmp eq i32 %5, 121
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 2, i32 0, i64 -1)
  br i1 %6, label %7, label %loop.exit.guard

._crit_edge:                                      ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br label %31

7:                                                ; preds = %4
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@")
  %9 = call ptr @__acrt_iob_func(i32 noundef 0)
  %10 = getelementptr inbounds [100 x i8], ptr %2, i64 0, i64 0
  %11 = call ptr @fgets(ptr noundef %10, i32 noundef 100, ptr noundef %9)
  %12 = icmp ne ptr %11, null
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 4, i32 0, i64 -1)
  br i1 %12, label %14, label %loop.exit.guard

13:                                               ; preds = %loop.exit.guard1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 8, i32 0, i64 -1)
  br label %31

14:                                               ; preds = %7
  %15 = getelementptr inbounds [100 x i8], ptr %2, i64 0, i64 0
  %16 = call i64 @strcspn(ptr noundef %15, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %17 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %16
  store i8 0, ptr %17, align 1
  call void @initializeStack()
  %18 = getelementptr inbounds [100 x i8], ptr %2, i64 0, i64 0
  %19 = call i32 @isValid(ptr noundef %18)
  %20 = icmp ne i32 %19, 0
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 9, i32 0, i64 -1)
  br i1 %20, label %21, label %23

21:                                               ; preds = %14
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 13, i32 0, i64 -1)
  br label %25

23:                                               ; preds = %14
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 15, i32 0, i64 -1)
  br label %25

25:                                               ; preds = %23, %21
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@")
  %27 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_03ONPDDLC@?5?$CFc?$AA@", ptr noundef %3)
  %28 = icmp ne i32 %27, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 17, i32 0, i64 -1)
  br i1 %28, label %loop.exit.guard, label %30

29:                                               ; preds = %loop.exit.guard1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br label %31

30:                                               ; preds = %25
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 21, i32 0, i64 -1)
  br label %4, !llvm.loop !27

31:                                               ; preds = %._crit_edge, %29, %13
  %32 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  ret i32 %32

loop.exit.guard:                                  ; preds = %25, %7, %4
  %Guard.._crit_edge = phi i1 [ true, %4 ], [ false, %7 ], [ false, %25 ]
  %Guard. = phi i1 [ false, %4 ], [ true, %7 ], [ false, %25 ]
  br i1 %Guard.._crit_edge, label %._crit_edge, label %loop.exit.guard1

loop.exit.guard1:                                 ; preds = %loop.exit.guard
  br i1 %Guard., label %13, label %29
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
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 1, i32 0, i64 -1)
  br label %6

6:                                                ; preds = %95, %1
  %7 = load i32, ptr %4, align 4
  %8 = sext i32 %7 to i64
  %9 = load ptr, ptr %3, align 8
  %10 = call i64 @strlen(ptr noundef %9) #6
  %11 = icmp ult i64 %8, %10
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 2, i32 0, i64 -1)
  br i1 %11, label %12, label %loop.exit.guard

12:                                               ; preds = %6
  %13 = load ptr, ptr %3, align 8
  %14 = load i32, ptr %4, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds i8, ptr %13, i64 %15
  %17 = load i8, ptr %16, align 1
  %18 = sext i8 %17 to i32
  %19 = icmp eq i32 %18, 40
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 4, i32 0, i64 -1)
  br i1 %19, label %._crit_edge, label %20

._crit_edge:                                      ; preds = %12
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 5, i32 0, i64 -1)
  br label %36

20:                                               ; preds = %12
  %21 = load ptr, ptr %3, align 8
  %22 = load i32, ptr %4, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i8, ptr %21, i64 %23
  %25 = load i8, ptr %24, align 1
  %26 = sext i8 %25 to i32
  %27 = icmp eq i32 %26, 123
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 6, i32 0, i64 -1)
  br i1 %27, label %._crit_edge1, label %28

._crit_edge1:                                     ; preds = %20
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 7, i32 0, i64 -1)
  br label %36

28:                                               ; preds = %20
  %29 = load ptr, ptr %3, align 8
  %30 = load i32, ptr %4, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds i8, ptr %29, i64 %31
  %33 = load i8, ptr %32, align 1
  %34 = sext i8 %33 to i32
  %35 = icmp eq i32 %34, 91
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 8, i32 0, i64 -1)
  br i1 %35, label %._crit_edge2, label %._crit_edge3

._crit_edge3:                                     ; preds = %28
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 9, i32 0, i64 -1)
  br label %42

._crit_edge2:                                     ; preds = %28
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 10, i32 0, i64 -1)
  br label %36

36:                                               ; preds = %._crit_edge2, %._crit_edge1, %._crit_edge
  %37 = load ptr, ptr %3, align 8
  %38 = load i32, ptr %4, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i8, ptr %37, i64 %39
  %41 = load i8, ptr %40, align 1
  call void @push(i8 noundef %41)
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 11, i32 0, i64 -1)
  br label %42

42:                                               ; preds = %._crit_edge3, %36
  %43 = load ptr, ptr %3, align 8
  %44 = load i32, ptr %4, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds i8, ptr %43, i64 %45
  %47 = load i8, ptr %46, align 1
  %48 = sext i8 %47 to i32
  %49 = icmp eq i32 %48, 41
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 13, i32 0, i64 -1)
  br i1 %49, label %._crit_edge4, label %50

._crit_edge4:                                     ; preds = %42
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 14, i32 0, i64 -1)
  br label %66

50:                                               ; preds = %42
  %51 = load ptr, ptr %3, align 8
  %52 = load i32, ptr %4, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i8, ptr %51, i64 %53
  %55 = load i8, ptr %54, align 1
  %56 = sext i8 %55 to i32
  %57 = icmp eq i32 %56, 125
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 15, i32 0, i64 -1)
  br i1 %57, label %._crit_edge5, label %58

._crit_edge5:                                     ; preds = %50
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 16, i32 0, i64 -1)
  br label %66

58:                                               ; preds = %50
  %59 = load ptr, ptr %3, align 8
  %60 = load i32, ptr %4, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds i8, ptr %59, i64 %61
  %63 = load i8, ptr %62, align 1
  %64 = sext i8 %63 to i32
  %65 = icmp eq i32 %64, 93
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 17, i32 0, i64 -1)
  br i1 %65, label %._crit_edge6, label %._crit_edge7

._crit_edge7:                                     ; preds = %58
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 18, i32 0, i64 -1)
  br label %94

._crit_edge6:                                     ; preds = %58
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 19, i32 0, i64 -1)
  br label %66

66:                                               ; preds = %._crit_edge6, %._crit_edge5, %._crit_edge4
  %67 = call i32 @isEmpty()
  %68 = icmp ne i32 %67, 0
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 20, i32 0, i64 -1)
  br i1 %68, label %loop.exit.guard, label %71

69:                                               ; preds = %loop.exit.guard8
  %70 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@")
  store i32 0, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 22, i32 0, i64 -1)
  br label %105

71:                                               ; preds = %66
  %72 = call i8 @pop()
  store i8 %72, ptr %5, align 1
  %73 = load ptr, ptr %3, align 8
  %74 = load i32, ptr %4, align 4
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds i8, ptr %73, i64 %75
  %77 = load i8, ptr %76, align 1
  %78 = load i8, ptr %5, align 1
  %79 = call i32 @matchParentheses(i8 noundef %78, i8 noundef %77)
  %80 = icmp ne i32 %79, 0
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 24, i32 0, i64 -1)
  br i1 %80, label %92, label %loop.exit.guard

81:                                               ; preds = %loop.exit.guard8
  %82 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@")
  %83 = load ptr, ptr %3, align 8
  %84 = load i32, ptr %4, align 4
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds i8, ptr %83, i64 %85
  %87 = load i8, ptr %86, align 1
  %88 = sext i8 %87 to i32
  %89 = load i8, ptr %5, align 1
  %90 = sext i8 %89 to i32
  %91 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@", i32 noundef %90, i32 noundef %88)
  store i32 0, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 27, i32 0, i64 -1)
  br label %105

92:                                               ; preds = %71
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 30, i32 0, i64 -1)
  br label %93

93:                                               ; preds = %92
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 31, i32 0, i64 -1)
  br label %94

94:                                               ; preds = %._crit_edge7, %93
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 32, i32 0, i64 -1)
  br label %95

95:                                               ; preds = %94
  %96 = load i32, ptr %4, align 4
  %97 = add nsw i32 %96, 1
  store i32 %97, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 33, i32 0, i64 -1)
  br label %6, !llvm.loop !29

98:                                               ; preds = %loop.exit.guard
  %99 = call i32 @isEmpty()
  %100 = icmp ne i32 %99, 0
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 34, i32 0, i64 -1)
  br i1 %100, label %101, label %103

101:                                              ; preds = %98
  %102 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@")
  store i32 1, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 36, i32 0, i64 -1)
  br label %105

103:                                              ; preds = %98
  %104 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@")
  store i32 0, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 38, i32 0, i64 -1)
  br label %105

105:                                              ; preds = %103, %101, %81, %69
  %106 = load i32, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -7221239039917919026, i64 40, i32 0, i64 -1)
  ret i32 %106

loop.exit.guard:                                  ; preds = %71, %66, %6
  %Guard. = phi i1 [ true, %6 ], [ false, %66 ], [ false, %71 ]
  %Guard.9 = phi i1 [ false, %6 ], [ true, %66 ], [ false, %71 ]
  br i1 %Guard., label %98, label %loop.exit.guard8

loop.exit.guard8:                                 ; preds = %loop.exit.guard
  br i1 %Guard.9, label %69, label %81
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

; Function Attrs: nounwind
declare dso_local i64 @strlen(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(i8 noundef %0) #0 {
  %2 = alloca i8, align 1
  store i8 %0, ptr %2, align 1
  %3 = load i32, ptr @top, align 4
  %4 = icmp eq i32 %3, 99
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 1, i32 0, i64 -1)
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@")
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 2, i32 0, i64 -1)
  br label %14

7:                                                ; preds = %1
  %8 = load i32, ptr @top, align 4
  %9 = add nsw i32 %8, 1
  store i32 %9, ptr @top, align 4
  %10 = load i8, ptr %2, align 1
  %11 = load i32, ptr @top, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %12
  store i8 %10, ptr %13, align 1
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 4, i32 0, i64 -1)
  br label %14

14:                                               ; preds = %7, %5
  call void @llvm.pseudoprobe(i64 -787216864045325535, i64 5, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @matchParentheses(i8 noundef %0, i8 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca i8, align 1
  store i8 %1, ptr %4, align 1
  store i8 %0, ptr %5, align 1
  %6 = load i8, ptr %5, align 1
  %7 = sext i8 %6 to i32
  %8 = icmp eq i32 %7, 91
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 1, i32 0, i64 -1)
  br i1 %8, label %9, label %._crit_edge

._crit_edge:                                      ; preds = %2
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 2, i32 0, i64 -1)
  br label %14

9:                                                ; preds = %2
  %10 = load i8, ptr %4, align 1
  %11 = sext i8 %10 to i32
  %12 = icmp eq i32 %11, 93
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 3, i32 0, i64 -1)
  br i1 %12, label %13, label %._crit_edge1

._crit_edge1:                                     ; preds = %9
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 4, i32 0, i64 -1)
  br label %14

13:                                               ; preds = %9
  store i32 1, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 5, i32 0, i64 -1)
  br label %33

14:                                               ; preds = %._crit_edge1, %._crit_edge
  %15 = load i8, ptr %5, align 1
  %16 = sext i8 %15 to i32
  %17 = icmp eq i32 %16, 123
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 6, i32 0, i64 -1)
  br i1 %17, label %18, label %._crit_edge2

._crit_edge2:                                     ; preds = %14
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 7, i32 0, i64 -1)
  br label %23

18:                                               ; preds = %14
  %19 = load i8, ptr %4, align 1
  %20 = sext i8 %19 to i32
  %21 = icmp eq i32 %20, 125
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 8, i32 0, i64 -1)
  br i1 %21, label %22, label %._crit_edge3

._crit_edge3:                                     ; preds = %18
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 9, i32 0, i64 -1)
  br label %23

22:                                               ; preds = %18
  store i32 1, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 10, i32 0, i64 -1)
  br label %33

23:                                               ; preds = %._crit_edge3, %._crit_edge2
  %24 = load i8, ptr %5, align 1
  %25 = sext i8 %24 to i32
  %26 = icmp eq i32 %25, 40
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 11, i32 0, i64 -1)
  br i1 %26, label %27, label %._crit_edge4

._crit_edge4:                                     ; preds = %23
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 12, i32 0, i64 -1)
  br label %32

27:                                               ; preds = %23
  %28 = load i8, ptr %4, align 1
  %29 = sext i8 %28 to i32
  %30 = icmp eq i32 %29, 41
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 13, i32 0, i64 -1)
  br i1 %30, label %31, label %._crit_edge5

._crit_edge5:                                     ; preds = %27
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 14, i32 0, i64 -1)
  br label %32

31:                                               ; preds = %27
  store i32 1, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 15, i32 0, i64 -1)
  br label %33

32:                                               ; preds = %._crit_edge5, %._crit_edge4
  store i32 0, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 16, i32 0, i64 -1)
  br label %33

33:                                               ; preds = %32, %31, %22, %13
  %34 = load i32, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5155107280218939638, i64 17, i32 0, i64 -1)
  ret i32 %34
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8 @pop() #0 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  call void @llvm.pseudoprobe(i64 6039688819580345010, i64 1, i32 0, i64 -1)
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #7
  call void @llvm.pseudoprobe(i64 6039688819580345010, i64 2, i32 0, i64 -1)
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr @top, align 4
  %7 = add nsw i32 %6, -1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %6 to i64
  %9 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %8
  %10 = load i8, ptr %9, align 1
  call void @llvm.pseudoprobe(i64 6039688819580345010, i64 5, i32 0, i64 -1)
  ret i8 %10
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, -1
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %5

4:                                                ; preds = %0
  store i32 1, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 2, i32 0, i64 -1)
  br label %6

5:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 3, i32 0, i64 -1)
  br label %6

6:                                                ; preds = %5, %4
  %7 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 4, i32 0, i64 -1)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeStack() #0 {
  store i32 -1, ptr @top, align 4
  call void @llvm.pseudoprobe(i64 -5016130563626316533, i64 1, i32 0, i64 -1)
  ret void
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
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
  ret i32 %13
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
  %.reg2mem = alloca i32, align 4
  %.reg2mem1 = alloca i32, align 4
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i64, ptr %9, align 8
  %16 = load ptr, ptr %10, align 8
  %17 = call ptr @__local_stdio_printf_options()
  %18 = load i64, ptr %17, align 8
  %19 = or i64 %18, 1
  %20 = call i32 @__stdio_common_vsprintf(i64 noundef %19, ptr noundef %16, i64 noundef %15, ptr noundef %14, ptr noundef %13, ptr noundef %12)
  store i32 %20, ptr %11, align 4
  %21 = load i32, ptr %11, align 4
  %22 = icmp slt i32 %21, 0
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  br i1 %22, label %23, label %24

23:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 4, i32 0, i64 -1)
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  store i32 %25, ptr %.reg2mem, align 4
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 5, i32 0, i64 -1)
  br label %26

26:                                               ; preds = %24, %23
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #1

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #5

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #6 = { nounwind }
attributes #7 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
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
!12 = !{i64 -2624081020897602054, i64 2815010903803585, !"main"}
!13 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!14 = !{i64 -7221239039917919026, i64 3096880066335943, !"isValid"}
!15 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!16 = !{i64 -787216864045325535, i64 281547602941152, !"push"}
!17 = !{i64 5155107280218939638, i64 381168436183, !"matchParentheses"}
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
