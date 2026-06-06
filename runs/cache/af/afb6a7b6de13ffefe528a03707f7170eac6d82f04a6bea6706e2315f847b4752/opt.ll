; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_7qkrpyuq\input.ll'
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
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat !guid !8 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat !guid !9 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat !guid !10 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !11 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !guid !12 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i8], align 16
  %3 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 0, ptr %1, align 4
  store i32 121, ptr %3, align 4
  br label %4

4:                                                ; preds = %27, %0
  %5 = load i32, ptr %3, align 4
  %6 = icmp eq i32 %5, 121
  br i1 %6, label %7, label %.loopexit

7:                                                ; preds = %4
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@")
  %9 = call ptr @__acrt_iob_func(i32 noundef 0)
  %10 = call ptr @fgets(ptr noundef %2, i32 noundef 100, ptr noundef %9)
  %11 = icmp ne ptr %10, null
  br i1 %11, label %13, label %12

12:                                               ; preds = %7
  br label %28

13:                                               ; preds = %7
  %14 = call i64 @strcspn(ptr noundef %2, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %15 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %14
  store i8 0, ptr %15, align 1
  call void @initializeStack()
  %16 = call i32 @isValid(ptr noundef %2)
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %18, label %20

18:                                               ; preds = %13
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@")
  br label %22

20:                                               ; preds = %13
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@")
  br label %22

22:                                               ; preds = %20, %18
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@")
  %24 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_03ONPDDLC@?5?$CFc?$AA@", ptr noundef %3)
  %25 = icmp eq i32 %24, 1
  br i1 %25, label %27, label %26

26:                                               ; preds = %22
  br label %28

27:                                               ; preds = %22
  br label %4, !llvm.loop !13

.loopexit:                                        ; preds = %4
  br label %28

28:                                               ; preds = %.loopexit, %26, %12
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat !guid !15 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define dso_local i32 @isValid(ptr noundef %0) #0 !guid !16 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  %.reg2mem = alloca i8, align 1
  %.reg2mem10 = alloca i32, align 4
  %.reg2mem14 = alloca i32, align 4
  %.reg2mem18 = alloca i8, align 1
  %.reg2mem21 = alloca ptr, align 8
  %.reg2mem26 = alloca i64, align 8
  %.reg2mem29 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %0, ptr %3, align 8
  store i32 0, ptr %4, align 4
  br label %6

6:                                                ; preds = %46, %1
  %7 = load i32, ptr %4, align 4
  store i32 %7, ptr %.reg2mem29, align 4
  %.reload31 = load i32, ptr %.reg2mem29, align 4
  %8 = sext i32 %.reload31 to i64
  store i64 %8, ptr %.reg2mem26, align 8
  %9 = call i64 @strlen(ptr noundef %0) #5
  %.reload28 = load i64, ptr %.reg2mem26, align 8
  %10 = icmp ult i64 %.reload28, %9
  br i1 %10, label %11, label %48

11:                                               ; preds = %6
  %.reload27 = load i64, ptr %.reg2mem26, align 8
  %12 = getelementptr inbounds i8, ptr %0, i64 %.reload27
  store ptr %12, ptr %.reg2mem21, align 8
  %.reload25 = load ptr, ptr %.reg2mem21, align 8
  %13 = load i8, ptr %.reload25, align 1
  store i8 %13, ptr %.reg2mem18, align 1
  %.reload20 = load i8, ptr %.reg2mem18, align 1
  %14 = sext i8 %.reload20 to i32
  store i32 %14, ptr %.reg2mem14, align 4
  %.reload17 = load i32, ptr %.reg2mem14, align 4
  %15 = icmp eq i32 %.reload17, 40
  br i1 %15, label %._crit_edge, label %16

._crit_edge:                                      ; preds = %11
  br label %20

16:                                               ; preds = %11
  %.reload16 = load i32, ptr %.reg2mem14, align 4
  %17 = icmp eq i32 %.reload16, 123
  br i1 %17, label %._crit_edge1, label %18

._crit_edge1:                                     ; preds = %16
  br label %20

18:                                               ; preds = %16
  %.reload15 = load i32, ptr %.reg2mem14, align 4
  %19 = icmp eq i32 %.reload15, 91
  br i1 %19, label %._crit_edge2, label %._crit_edge3

._crit_edge3:                                     ; preds = %18
  br label %21

._crit_edge2:                                     ; preds = %18
  br label %20

20:                                               ; preds = %._crit_edge2, %._crit_edge1, %._crit_edge
  %.reload19 = load i8, ptr %.reg2mem18, align 1
  call void @push(i8 noundef %.reload19)
  br label %21

21:                                               ; preds = %._crit_edge3, %20
  %.reload24 = load ptr, ptr %.reg2mem21, align 8
  %22 = load i8, ptr %.reload24, align 1
  %23 = sext i8 %22 to i32
  store i32 %23, ptr %.reg2mem10, align 4
  %.reload13 = load i32, ptr %.reg2mem10, align 4
  %24 = icmp eq i32 %.reload13, 41
  br i1 %24, label %._crit_edge4, label %25

._crit_edge4:                                     ; preds = %21
  br label %29

25:                                               ; preds = %21
  %.reload12 = load i32, ptr %.reg2mem10, align 4
  %26 = icmp eq i32 %.reload12, 125
  br i1 %26, label %._crit_edge5, label %27

._crit_edge5:                                     ; preds = %25
  br label %29

27:                                               ; preds = %25
  %.reload11 = load i32, ptr %.reg2mem10, align 4
  %28 = icmp eq i32 %.reload11, 93
  br i1 %28, label %._crit_edge6, label %._crit_edge7

._crit_edge7:                                     ; preds = %27
  br label %46

._crit_edge6:                                     ; preds = %27
  br label %29

29:                                               ; preds = %._crit_edge6, %._crit_edge5, %._crit_edge4
  %30 = call i32 @isEmpty()
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %34, label %32

32:                                               ; preds = %29
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@")
  store i32 0, ptr %2, align 4
  br label %55

34:                                               ; preds = %29
  %35 = call i8 @pop()
  store i8 %35, ptr %.reg2mem, align 1
  %.reload9 = load i8, ptr %.reg2mem, align 1
  store i8 %.reload9, ptr %5, align 1
  %.reload23 = load ptr, ptr %.reg2mem21, align 8
  %36 = load i8, ptr %.reload23, align 1
  %.reload8 = load i8, ptr %.reg2mem, align 1
  %37 = call i32 @matchParentheses(i8 noundef %.reload8, i8 noundef %36)
  %38 = icmp ne i32 %37, 0
  br i1 %38, label %45, label %39

39:                                               ; preds = %34
  %40 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@")
  %.reload22 = load ptr, ptr %.reg2mem21, align 8
  %41 = load i8, ptr %.reload22, align 1
  %42 = sext i8 %41 to i32
  %.reload = load i8, ptr %.reg2mem, align 1
  %43 = sext i8 %.reload to i32
  %44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@", i32 noundef %43, i32 noundef %42)
  store i32 0, ptr %2, align 4
  br label %55

45:                                               ; preds = %34
  br label %46

46:                                               ; preds = %._crit_edge7, %45
  %.reload30 = load i32, ptr %.reg2mem29, align 4
  %47 = add nsw i32 %.reload30, 1
  store i32 %47, ptr %4, align 4
  br label %6, !llvm.loop !17

48:                                               ; preds = %6
  %49 = call i32 @isEmpty()
  %50 = icmp ne i32 %49, 0
  br i1 %50, label %51, label %53

51:                                               ; preds = %48
  %52 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@")
  store i32 1, ptr %2, align 4
  br label %55

53:                                               ; preds = %48
  %54 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@")
  store i32 0, ptr %2, align 4
  br label %55

55:                                               ; preds = %53, %51, %39, %32
  %56 = load i32, ptr %2, align 4
  ret i32 %56
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat !guid !18 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define dso_local void @push(i8 noundef %0) #0 !guid !19 {
  %2 = alloca i8, align 1
  %.reg2mem = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i8 %0, ptr %2, align 1
  %3 = load i32, ptr @top, align 4
  store i32 %3, ptr %.reg2mem, align 4
  %.reload1 = load i32, ptr %.reg2mem, align 4
  %4 = icmp eq i32 %.reload1, 99
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@")
  br label %11

7:                                                ; preds = %1
  %.reload = load i32, ptr %.reg2mem, align 4
  %8 = add nsw i32 %.reload, 1
  store i32 %8, ptr @top, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %9
  store i8 %0, ptr %10, align 1
  br label %11

11:                                               ; preds = %7, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @matchParentheses(i8 noundef %0, i8 noundef %1) #0 !guid !20 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca i8, align 1
  %.reg2mem = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i8 %1, ptr %4, align 1
  store i8 %0, ptr %5, align 1
  %6 = sext i8 %0 to i32
  store i32 %6, ptr %.reg2mem, align 4
  %.reload7 = load i32, ptr %.reg2mem, align 4
  %7 = icmp eq i32 %.reload7, 91
  br i1 %7, label %8, label %._crit_edge

._crit_edge:                                      ; preds = %2
  br label %12

8:                                                ; preds = %2
  %9 = sext i8 %1 to i32
  %10 = icmp eq i32 %9, 93
  br i1 %10, label %11, label %._crit_edge1

._crit_edge1:                                     ; preds = %8
  br label %12

11:                                               ; preds = %8
  store i32 1, ptr %3, align 4
  br label %25

12:                                               ; preds = %._crit_edge1, %._crit_edge
  %.reload6 = load i32, ptr %.reg2mem, align 4
  %13 = icmp eq i32 %.reload6, 123
  br i1 %13, label %14, label %._crit_edge2

._crit_edge2:                                     ; preds = %12
  br label %18

14:                                               ; preds = %12
  %15 = sext i8 %1 to i32
  %16 = icmp eq i32 %15, 125
  br i1 %16, label %17, label %._crit_edge3

._crit_edge3:                                     ; preds = %14
  br label %18

17:                                               ; preds = %14
  store i32 1, ptr %3, align 4
  br label %25

18:                                               ; preds = %._crit_edge3, %._crit_edge2
  %.reload = load i32, ptr %.reg2mem, align 4
  %19 = icmp eq i32 %.reload, 40
  br i1 %19, label %20, label %._crit_edge4

._crit_edge4:                                     ; preds = %18
  br label %24

20:                                               ; preds = %18
  %21 = sext i8 %1 to i32
  %22 = icmp eq i32 %21, 41
  br i1 %22, label %23, label %._crit_edge5

._crit_edge5:                                     ; preds = %20
  br label %24

23:                                               ; preds = %20
  store i32 1, ptr %3, align 4
  br label %25

24:                                               ; preds = %._crit_edge5, %._crit_edge4
  store i32 0, ptr %3, align 4
  br label %25

25:                                               ; preds = %24, %23, %17, %11
  %26 = load i32, ptr %3, align 4
  ret i32 %26
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8 @pop() #0 !guid !21 {
  %.reg2mem = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %1 = load i32, ptr @top, align 4
  store i32 %1, ptr %.reg2mem, align 4
  %.reload2 = load i32, ptr %.reg2mem, align 4
  %2 = icmp eq i32 %.reload2, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

5:                                                ; preds = %0
  %.reload = load i32, ptr %.reg2mem, align 4
  %6 = add nsw i32 %.reload, -1
  store i32 %6, ptr @top, align 4
  %.reload1 = load i32, ptr %.reg2mem, align 4
  %7 = sext i32 %.reload1 to i64
  %8 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %7
  %9 = load i8, ptr %8, align 1
  ret i8 %9
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 !guid !22 {
  %1 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define dso_local void @initializeStack() #0 !guid !23 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !24 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat !guid !25 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem3 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  %.reload2 = load i32, ptr %.reg2mem, align 4
  store i32 %.reload2, ptr %11, align 4
  %.reload1 = load i32, ptr %.reg2mem, align 4
  %16 = icmp slt i32 %.reload1, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem3, align 4
  br label %19

18:                                               ; preds = %5
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %.reg2mem3, align 4
  br label %19

19:                                               ; preds = %18, %17
  %.reload4 = load i32, ptr %.reg2mem3, align 4
  ret i32 %.reload4
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat !guid !26 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !27 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !28 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat !guid !29 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_scanf_options._OptionsStorage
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
!1 = !DIFile(filename: "benchmarks\\balanced-parentheses.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2178657047614540164}
!9 = !{i64 -6033521565664902890}
!10 = !{i64 1240600777177905098}
!11 = !{i64 5230459023540845933}
!12 = !{i64 -2624081020897602054}
!13 = distinct !{!13, !14}
!14 = !{!"llvm.loop.mustprogress"}
!15 = !{i64 7383291119112528047}
!16 = !{i64 -7221239039917919026}
!17 = distinct !{!17, !14}
!18 = !{i64 4001416940554001468}
!19 = !{i64 -787216864045325535}
!20 = !{i64 5155107280218939638}
!21 = !{i64 6039688819580345010}
!22 = !{i64 -702527689381045705}
!23 = !{i64 -5016130563626316533}
!24 = !{i64 4600520502581911801}
!25 = !{i64 1897431810639763529}
!26 = !{i64 -2737992687029287256}
!27 = !{i64 3267398248104778570}
!28 = !{i64 4531308752831133499}
!29 = !{i64 -2414486288874940241}
