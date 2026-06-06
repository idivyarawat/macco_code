; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_e_48d6dr\input.ll'
source_filename = "benchmarks\\sorting-records.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.student = type { [20 x i8], %struct.date, i32 }
%struct.date = type { i32, i32, i32 }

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

$"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@" = comdat any

$"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@" = comdat any

$"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@" = comdat any

$"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = comdat any

$"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" = comdat any

$"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" = comdat any

$"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@__const.main.stu = private unnamed_addr constant [6 x %struct.student] [%struct.student { [20 x i8] c"Sam\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 12, i32 1, i32 1993 }, i32 2 }, %struct.student { [20 x i8] c"Pam\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 24, i32 1, i32 1993 }, i32 3 }, %struct.student { [20 x i8] c"Adam\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 14, i32 3, i32 1992 }, i32 4 }, %struct.student { [20 x i8] c"Tom\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 23, i32 1, i32 1994 }, i32 4 }, %struct.student { [20 x i8] c"Chris\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 2, i32 1, i32 1992 }, i32 3 }, %struct.student { [20 x i8] c"John\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 23, i32 2, i32 1993 }, i32 2 }], align 16
@"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"1.Sort by name alphabetically\0A\00", comdat, align 1
@"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@" = linkonce_odr dso_local unnamed_addr constant [46 x i8] c"2.Sort by date of birth, in descending order\0A\00", comdat, align 1
@"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"3.Sort by grade in ascending order\0A\00", comdat, align 1
@"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"4.Exit\0A\00", comdat, align 1
@"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter your choice :\00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%s\09\09\00", comdat, align 1
@"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"%d/%d/%d\09\09\00", comdat, align 1
@"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d\0A\00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  ret i32 %11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = call i32 @_vsnprintf_l(ptr noundef %9, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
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
  %10 = load ptr, ptr %4, align 8
  %11 = load i64, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call i32 @_vsnprintf(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef %9)
  store i32 %13, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  %14 = load i32, ptr %7, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load i64, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  ret i32 %13
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [6 x %struct.student], align 16
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 0, ptr %1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %2, ptr align 16 @__const.main.stu, i64 216, i1 false)
  store i32 6, ptr %4, align 4
  br label %6

6:                                                ; preds = %27, %0
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@")
  %12 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %13 = load i32, ptr %5, align 4
  switch i32 %13, label %24 [
    i32 1, label %14
    i32 2, label %17
    i32 3, label %20
    i32 4, label %23
  ]

14:                                               ; preds = %6
  %15 = load i32, ptr %4, align 4
  %16 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 0
  call void @sortName(ptr noundef %16, i32 noundef %15)
  br label %26

17:                                               ; preds = %6
  %18 = load i32, ptr %4, align 4
  %19 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 0
  call void @sortDob(ptr noundef %19, i32 noundef %18)
  br label %26

20:                                               ; preds = %6
  %21 = load i32, ptr %4, align 4
  %22 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 0
  call void @sortGrade(ptr noundef %22, i32 noundef %21)
  br label %26

23:                                               ; preds = %6
  ret i32 0

24:                                               ; preds = %6
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %26

26:                                               ; preds = %24, %20, %17, %14
  store i32 0, ptr %3, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %26
  call void @main.extracted(ptr %3, ptr %4, ptr %2)
  br label %27

27:                                               ; preds = %codeRepl
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %6
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
define dso_local void @sortName(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca %struct.student, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %9 = load i32, ptr %3, align 4
  %10 = sub nsw i32 %9, 2
  store i32 %10, ptr %6, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %2
  %targetBlock = call i1 @sortName.extracted(ptr %6, ptr %8, ptr %7, ptr %4, ptr %5)
  br i1 %targetBlock, label %._crit_edge, label %11

._crit_edge:                                      ; preds = %codeRepl
  br label %12

11:                                               ; preds = %codeRepl
  br label %12

12:                                               ; preds = %._crit_edge, %11
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sortDob(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca %struct.student, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca %struct.date, align 4
  %10 = alloca %struct.date, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %11 = load i32, ptr %3, align 4
  %12 = sub nsw i32 %11, 2
  store i32 %12, ptr %6, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %2
  %targetBlock = call i1 @sortDob.extracted(ptr %6, ptr %8, ptr %7, ptr %4, ptr %9, ptr %10, ptr %5)
  br i1 %targetBlock, label %._crit_edge, label %13

._crit_edge:                                      ; preds = %codeRepl
  br label %14

13:                                               ; preds = %codeRepl
  br label %14

14:                                               ; preds = %._crit_edge, %13
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sortGrade(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca %struct.student, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %9 = load i32, ptr %3, align 4
  %10 = sub nsw i32 %9, 2
  store i32 %10, ptr %6, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %2
  %targetBlock = call i1 @sortGrade.extracted(ptr %6, ptr %8, ptr %7, ptr %4, ptr %5)
  br i1 %targetBlock, label %._crit_edge, label %11

._crit_edge:                                      ; preds = %codeRepl
  br label %12

11:                                               ; preds = %codeRepl
  br label %12

12:                                               ; preds = %._crit_edge, %11
  ret void
}

; Function Attrs: nounwind
declare dso_local i32 @strcmp(ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @dateCmp(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %1, ptr %4, align 8
  store ptr %0, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 2
  %7 = load i32, ptr %6, align 4
  %8 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 2
  %9 = load i32, ptr %8, align 4
  %10 = icmp slt i32 %7, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %2
  br label %48

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 2
  %14 = load i32, ptr %13, align 4
  %15 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 2
  %16 = load i32, ptr %15, align 4
  %17 = icmp sgt i32 %14, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %12
  br label %48

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  %22 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 1
  %23 = load i32, ptr %22, align 4
  %24 = icmp slt i32 %21, %23
  br i1 %24, label %25, label %26

25:                                               ; preds = %19
  br label %48

26:                                               ; preds = %19
  %27 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 1
  %28 = load i32, ptr %27, align 4
  %29 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 1
  %30 = load i32, ptr %29, align 4
  %31 = icmp sgt i32 %28, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %26
  br label %48

33:                                               ; preds = %26
  %34 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 0
  %35 = load i32, ptr %34, align 4
  %36 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 0
  %37 = load i32, ptr %36, align 4
  %38 = icmp slt i32 %35, %37
  br i1 %38, label %39, label %40

39:                                               ; preds = %33
  br label %48

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 0
  %42 = load i32, ptr %41, align 4
  %43 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 0
  %44 = load i32, ptr %43, align 4
  %45 = icmp sgt i32 %42, %44
  br i1 %45, label %46, label %47

46:                                               ; preds = %40
  br label %48

47:                                               ; preds = %40
  br label %48

48:                                               ; preds = %47, %46, %39, %32, %25, %18, %11
  %.sink = phi i32 [ 0, %47 ], [ -1, %46 ], [ 1, %39 ], [ -1, %32 ], [ 1, %25 ], [ -1, %18 ], [ 1, %11 ]
  store i32 %.sink, ptr %3, align 4
  %49 = load i32, ptr %3, align 4
  ret i32 %49
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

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
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  br i1 %22, label %23, label %24

23:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem1, align 4
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  store i32 %25, ptr %.reg2mem, align 4
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %.reg2mem1, align 4
  br label %26

26:                                               ; preds = %24, %23
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #4

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  ret i32 %15
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %39
  %4 = load i32, ptr %0, align 4
  %5 = load i32, ptr %1, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %7, label %.exitStub

7:                                                ; preds = %3
  %8 = load i32, ptr %0, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %9
  %11 = getelementptr inbounds nuw %struct.student, ptr %10, i32 0, i32 0
  %12 = getelementptr inbounds [20 x i8], ptr %11, i64 0, i64 0
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@", ptr noundef %12)
  %14 = load i32, ptr %0, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %15
  %17 = getelementptr inbounds nuw %struct.student, ptr %16, i32 0, i32 1
  %18 = getelementptr inbounds nuw %struct.date, ptr %17, i32 0, i32 2
  %19 = load i32, ptr %18, align 4
  %20 = load i32, ptr %0, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %21
  %23 = getelementptr inbounds nuw %struct.student, ptr %22, i32 0, i32 1
  %24 = getelementptr inbounds nuw %struct.date, ptr %23, i32 0, i32 1
  %25 = load i32, ptr %24, align 4
  %26 = load i32, ptr %0, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %27
  %29 = getelementptr inbounds nuw %struct.student, ptr %28, i32 0, i32 1
  %30 = getelementptr inbounds nuw %struct.date, ptr %29, i32 0, i32 0
  %31 = load i32, ptr %30, align 4
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@", i32 noundef %31, i32 noundef %25, i32 noundef %19)
  %33 = load i32, ptr %0, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %34
  %36 = getelementptr inbounds nuw %struct.student, ptr %35, i32 0, i32 2
  %37 = load i32, ptr %36, align 4
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@", i32 noundef %37)
  br label %39

39:                                               ; preds = %7
  %40 = load i32, ptr %0, align 4
  %41 = add nsw i32 %40, 1
  store i32 %41, ptr %0, align 4
  br label %3, !llvm.loop !8

.exitStub:                                        ; preds = %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @sortName.extracted(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4) #0 {
newFuncRoot:
  br label %5

5:                                                ; preds = %newFuncRoot, %17
  %6 = load i32, ptr %0, align 4
  %7 = icmp sge i32 %6, 0
  br i1 %7, label %8, label %._crit_edge.exitStub

8:                                                ; preds = %5
  store i32 0, ptr %1, align 4
  store i32 0, ptr %2, align 4
  br label %9

9:                                                ; preds = %67, %8
  %10 = load i32, ptr %2, align 4
  %11 = load i32, ptr %0, align 4
  %12 = icmp sle i32 %10, %11
  br i1 %12, label %20, label %13

13:                                               ; preds = %9
  %14 = load i32, ptr %1, align 4
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %.exitStub, label %16

16:                                               ; preds = %13
  br label %17

17:                                               ; preds = %16
  %18 = load i32, ptr %0, align 4
  %19 = add nsw i32 %18, -1
  store i32 %19, ptr %0, align 4
  br label %5, !llvm.loop !10

20:                                               ; preds = %9
  %21 = load ptr, ptr %3, align 8
  %22 = load i32, ptr %2, align 4
  %23 = sext i32 %22 to i64
  %24 = ptrtoint ptr %21 to i64
  %25 = mul i64 %23, 36
  %26 = add i64 %24, %25
  %27 = add i64 %26, 36
  %28 = inttoptr i64 %27 to ptr
  %29 = getelementptr inbounds nuw %struct.student, ptr %28, i32 0, i32 0
  %30 = getelementptr inbounds [20 x i8], ptr %29, i64 0, i64 0
  %31 = load ptr, ptr %3, align 8
  %32 = load i32, ptr %2, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds %struct.student, ptr %31, i64 %33
  %35 = getelementptr inbounds nuw %struct.student, ptr %34, i32 0, i32 0
  %36 = getelementptr inbounds [20 x i8], ptr %35, i64 0, i64 0
  %37 = call i32 @strcmp(ptr noundef %36, ptr noundef %30) #5
  %38 = icmp sgt i32 %37, 0
  br i1 %38, label %39, label %._crit_edge1

._crit_edge1:                                     ; preds = %20
  br label %66

39:                                               ; preds = %20
  %40 = load ptr, ptr %3, align 8
  %41 = load i32, ptr %2, align 4
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds %struct.student, ptr %40, i64 %42
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %4, ptr align 4 %43, i64 36, i1 false)
  %44 = load ptr, ptr %3, align 8
  %45 = load i32, ptr %2, align 4
  %46 = sext i32 %45 to i64
  %47 = getelementptr inbounds %struct.student, ptr %44, i64 %46
  %48 = load ptr, ptr %3, align 8
  %49 = load i32, ptr %2, align 4
  %50 = sext i32 %49 to i64
  %51 = ptrtoint ptr %48 to i64
  %52 = mul i64 %50, 36
  %53 = add i64 %51, %52
  %54 = add i64 %53, 36
  %55 = inttoptr i64 %54 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %47, ptr align 4 %55, i64 36, i1 false)
  %56 = load ptr, ptr %3, align 8
  %57 = load i32, ptr %2, align 4
  %58 = sext i32 %57 to i64
  %59 = ptrtoint ptr %56 to i64
  %60 = mul i64 %58, 36
  %61 = add i64 %59, %60
  %62 = add i64 %61, 36
  %63 = inttoptr i64 %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %63, ptr align 4 %4, i64 36, i1 false)
  %64 = load i32, ptr %1, align 4
  %65 = add nsw i32 %64, 1
  store i32 %65, ptr %1, align 4
  br label %66

66:                                               ; preds = %._crit_edge1, %39
  br label %67

67:                                               ; preds = %66
  %68 = load i32, ptr %2, align 4
  %69 = add nsw i32 %68, 1
  store i32 %69, ptr %2, align 4
  br label %9, !llvm.loop !11

._crit_edge.exitStub:                             ; preds = %5
  ret i1 true

.exitStub:                                        ; preds = %13
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @sortDob.extracted(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6) #0 {
newFuncRoot:
  br label %7

7:                                                ; preds = %newFuncRoot, %19
  %8 = load i32, ptr %0, align 4
  %9 = icmp sge i32 %8, 0
  br i1 %9, label %10, label %._crit_edge.exitStub

10:                                               ; preds = %7
  store i32 0, ptr %1, align 4
  store i32 0, ptr %2, align 4
  br label %11

11:                                               ; preds = %67, %10
  %12 = load i32, ptr %2, align 4
  %13 = load i32, ptr %0, align 4
  %14 = icmp sle i32 %12, %13
  br i1 %14, label %22, label %15

15:                                               ; preds = %11
  %16 = load i32, ptr %1, align 4
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %.exitStub, label %18

18:                                               ; preds = %15
  br label %19

19:                                               ; preds = %18
  %20 = load i32, ptr %0, align 4
  %21 = add nsw i32 %20, -1
  store i32 %21, ptr %0, align 4
  br label %7, !llvm.loop !12

22:                                               ; preds = %11
  %23 = load ptr, ptr %3, align 8
  %24 = load i32, ptr %2, align 4
  %25 = sext i32 %24 to i64
  %26 = ptrtoint ptr %23 to i64
  %27 = mul i64 %25, 36
  %28 = add i64 %26, %27
  %29 = add i64 %28, 36
  %30 = inttoptr i64 %29 to ptr
  %31 = getelementptr inbounds nuw %struct.student, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %3, align 8
  %33 = load i32, ptr %2, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds %struct.student, ptr %32, i64 %34
  %36 = getelementptr inbounds nuw %struct.student, ptr %35, i32 0, i32 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %4, ptr align 4 %36, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %31, i64 12, i1 false)
  %37 = call i32 @dateCmp(ptr noundef %4, ptr noundef %5)
  %38 = icmp sgt i32 %37, 0
  br i1 %38, label %39, label %._crit_edge1

._crit_edge1:                                     ; preds = %22
  br label %66

39:                                               ; preds = %22
  %40 = load ptr, ptr %3, align 8
  %41 = load i32, ptr %2, align 4
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds %struct.student, ptr %40, i64 %42
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %43, i64 36, i1 false)
  %44 = load ptr, ptr %3, align 8
  %45 = load i32, ptr %2, align 4
  %46 = sext i32 %45 to i64
  %47 = getelementptr inbounds %struct.student, ptr %44, i64 %46
  %48 = load ptr, ptr %3, align 8
  %49 = load i32, ptr %2, align 4
  %50 = sext i32 %49 to i64
  %51 = ptrtoint ptr %48 to i64
  %52 = mul i64 %50, 36
  %53 = add i64 %51, %52
  %54 = add i64 %53, 36
  %55 = inttoptr i64 %54 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %47, ptr align 4 %55, i64 36, i1 false)
  %56 = load ptr, ptr %3, align 8
  %57 = load i32, ptr %2, align 4
  %58 = sext i32 %57 to i64
  %59 = ptrtoint ptr %56 to i64
  %60 = mul i64 %58, 36
  %61 = add i64 %59, %60
  %62 = add i64 %61, 36
  %63 = inttoptr i64 %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %63, ptr align 4 %6, i64 36, i1 false)
  %64 = load i32, ptr %1, align 4
  %65 = add nsw i32 %64, 1
  store i32 %65, ptr %1, align 4
  br label %66

66:                                               ; preds = %._crit_edge1, %39
  br label %67

67:                                               ; preds = %66
  %68 = load i32, ptr %2, align 4
  %69 = add nsw i32 %68, 1
  store i32 %69, ptr %2, align 4
  br label %11, !llvm.loop !13

._crit_edge.exitStub:                             ; preds = %7
  ret i1 true

.exitStub:                                        ; preds = %15
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @sortGrade.extracted(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4) #0 {
newFuncRoot:
  br label %5

5:                                                ; preds = %newFuncRoot, %17
  %6 = load i32, ptr %0, align 4
  %7 = icmp sge i32 %6, 0
  br i1 %7, label %8, label %._crit_edge.exitStub

8:                                                ; preds = %5
  store i32 0, ptr %1, align 4
  store i32 0, ptr %2, align 4
  br label %9

9:                                                ; preds = %66, %8
  %10 = load i32, ptr %2, align 4
  %11 = load i32, ptr %0, align 4
  %12 = icmp sle i32 %10, %11
  br i1 %12, label %20, label %13

13:                                               ; preds = %9
  %14 = load i32, ptr %1, align 4
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %.exitStub, label %16

16:                                               ; preds = %13
  br label %17

17:                                               ; preds = %16
  %18 = load i32, ptr %0, align 4
  %19 = add nsw i32 %18, -1
  store i32 %19, ptr %0, align 4
  br label %5, !llvm.loop !14

20:                                               ; preds = %9
  %21 = load ptr, ptr %3, align 8
  %22 = load i32, ptr %2, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds %struct.student, ptr %21, i64 %23
  %25 = getelementptr inbounds nuw %struct.student, ptr %24, i32 0, i32 2
  %26 = load i32, ptr %25, align 4
  %27 = load ptr, ptr %3, align 8
  %28 = load i32, ptr %2, align 4
  %29 = sext i32 %28 to i64
  %30 = ptrtoint ptr %27 to i64
  %31 = mul i64 %29, 36
  %32 = add i64 %30, %31
  %33 = add i64 %32, 36
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw %struct.student, ptr %34, i32 0, i32 2
  %36 = load i32, ptr %35, align 4
  %37 = icmp sgt i32 %26, %36
  br i1 %37, label %38, label %._crit_edge1

._crit_edge1:                                     ; preds = %20
  br label %65

38:                                               ; preds = %20
  %39 = load ptr, ptr %3, align 8
  %40 = load i32, ptr %2, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds %struct.student, ptr %39, i64 %41
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %4, ptr align 4 %42, i64 36, i1 false)
  %43 = load ptr, ptr %3, align 8
  %44 = load i32, ptr %2, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds %struct.student, ptr %43, i64 %45
  %47 = load ptr, ptr %3, align 8
  %48 = load i32, ptr %2, align 4
  %49 = sext i32 %48 to i64
  %50 = ptrtoint ptr %47 to i64
  %51 = mul i64 %49, 36
  %52 = add i64 %50, %51
  %53 = add i64 %52, 36
  %54 = inttoptr i64 %53 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %46, ptr align 4 %54, i64 36, i1 false)
  %55 = load ptr, ptr %3, align 8
  %56 = load i32, ptr %2, align 4
  %57 = sext i32 %56 to i64
  %58 = ptrtoint ptr %55 to i64
  %59 = mul i64 %57, 36
  %60 = add i64 %58, %59
  %61 = add i64 %60, 36
  %62 = inttoptr i64 %61 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %62, ptr align 4 %4, i64 36, i1 false)
  %63 = load i32, ptr %1, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, ptr %1, align 4
  br label %65

65:                                               ; preds = %._crit_edge1, %38
  br label %66

66:                                               ; preds = %65
  %67 = load i32, ptr %2, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %2, align 4
  br label %9, !llvm.loop !15

._crit_edge.exitStub:                             ; preds = %5
  ret i1 true

.exitStub:                                        ; preds = %13
  ret i1 false
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\sorting-records.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
