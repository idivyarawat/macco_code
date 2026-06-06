; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_msmdrd85\input.ll'
source_filename = "benchmarks\\sorting-records.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.student = type { [20 x i8], %struct.date, i32 }
%struct.date = type { i32, i32, i32 }

$printf = comdat any

$scanf = comdat any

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
define dso_local i32 @main() #0 {
  %1 = alloca [6 x %struct.student], align 16
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %1, ptr align 16 @__const.main.stu, i64 216, i1 false)
  store i32 6, ptr %3, align 4
  br label %5

5:                                                ; preds = %50, %0
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %12 = load i32, ptr %4, align 4
  switch i32 %12, label %20 [
    i32 1, label %13
    i32 2, label %15
    i32 3, label %17
    i32 4, label %19
  ]

13:                                               ; preds = %5
  %14 = load i32, ptr %3, align 4
  call void @sortName(ptr noundef %1, i32 noundef %14)
  br label %22

15:                                               ; preds = %5
  %16 = load i32, ptr %3, align 4
  call void @sortDob(ptr noundef %1, i32 noundef %16)
  br label %22

17:                                               ; preds = %5
  %18 = load i32, ptr %3, align 4
  call void @sortGrade(ptr noundef %1, i32 noundef %18)
  br label %22

19:                                               ; preds = %5
  ret i32 0

20:                                               ; preds = %5
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %22

22:                                               ; preds = %20, %17, %15, %13
  store i32 0, ptr %2, align 4
  br label %23

23:                                               ; preds = %47, %22
  %24 = load i32, ptr %2, align 4
  %25 = load i32, ptr %3, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %27, label %50

27:                                               ; preds = %23
  %28 = sext i32 %24 to i64
  %29 = getelementptr inbounds [6 x %struct.student], ptr %1, i64 0, i64 %28
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@", ptr noundef %29)
  %31 = load i32, ptr %2, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds [6 x %struct.student], ptr %1, i64 0, i64 %32
  %34 = getelementptr inbounds nuw %struct.student, ptr %33, i32 0, i32 1
  %35 = getelementptr inbounds nuw %struct.date, ptr %34, i32 0, i32 2
  %36 = load i32, ptr %35, align 4
  %37 = getelementptr inbounds nuw %struct.date, ptr %34, i32 0, i32 1
  %38 = load i32, ptr %37, align 4
  %39 = load i32, ptr %34, align 4
  %40 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@", i32 noundef %39, i32 noundef %38, i32 noundef %36)
  %41 = load i32, ptr %2, align 4
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds [6 x %struct.student], ptr %1, i64 0, i64 %42
  %44 = getelementptr inbounds nuw %struct.student, ptr %43, i32 0, i32 2
  %45 = load i32, ptr %44, align 4
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@", i32 noundef %45)
  br label %47

47:                                               ; preds = %27
  %48 = load i32, ptr %2, align 4
  %49 = add nsw i32 %48, 1
  store i32 %49, ptr %2, align 4
  br label %23, !llvm.loop !8

50:                                               ; preds = %23
  %51 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %5
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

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
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %9 = load i32, ptr %3, align 4
  %10 = sub nsw i32 %9, 2
  store i32 %10, ptr %6, align 4
  br label %11

11:                                               ; preds = %56, %2
  %12 = load i32, ptr %6, align 4
  %13 = icmp sge i32 %12, 0
  br i1 %13, label %14, label %._crit_edge

._crit_edge:                                      ; preds = %11
  br label %58

14:                                               ; preds = %11
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %15

15:                                               ; preds = %48, %14
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %6, align 4
  %18 = icmp sle i32 %16, %17
  br i1 %18, label %19, label %51

19:                                               ; preds = %15
  %20 = load ptr, ptr %4, align 8
  %21 = add nsw i32 %16, 1
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds %struct.student, ptr %20, i64 %22
  %24 = sext i32 %16 to i64
  %25 = getelementptr inbounds %struct.student, ptr %20, i64 %24
  %26 = call i32 @strcmp(ptr noundef %25, ptr noundef %23) #5
  %27 = icmp sgt i32 %26, 0
  br i1 %27, label %28, label %._crit_edge1

._crit_edge1:                                     ; preds = %19
  br label %47

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 8
  %30 = load i32, ptr %7, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds %struct.student, ptr %29, i64 %31
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %32, i64 36, i1 false)
  %33 = load ptr, ptr %4, align 8
  %34 = load i32, ptr %7, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds %struct.student, ptr %33, i64 %35
  %37 = add nsw i32 %34, 1
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds %struct.student, ptr %33, i64 %38
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %36, ptr align 4 %39, i64 36, i1 false)
  %40 = load ptr, ptr %4, align 8
  %41 = load i32, ptr %7, align 4
  %42 = add nsw i32 %41, 1
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds %struct.student, ptr %40, i64 %43
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %44, ptr align 4 %5, i64 36, i1 false)
  %45 = load i32, ptr %8, align 4
  %46 = add nsw i32 %45, 1
  store i32 %46, ptr %8, align 4
  br label %47

47:                                               ; preds = %._crit_edge1, %28
  br label %48

48:                                               ; preds = %47
  %49 = load i32, ptr %7, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, ptr %7, align 4
  br label %15, !llvm.loop !10

51:                                               ; preds = %15
  %.lcssa = phi i32 [ %17, %15 ]
  %52 = load i32, ptr %8, align 4
  %53 = icmp eq i32 %52, 0
  br i1 %53, label %54, label %55

54:                                               ; preds = %51
  br label %58

55:                                               ; preds = %51
  br label %56

56:                                               ; preds = %55
  %57 = add nsw i32 %.lcssa, -1
  store i32 %57, ptr %6, align 4
  br label %11, !llvm.loop !11

58:                                               ; preds = %._crit_edge, %54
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
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %11 = load i32, ptr %3, align 4
  %12 = sub nsw i32 %11, 2
  store i32 %12, ptr %6, align 4
  br label %13

13:                                               ; preds = %60, %2
  %14 = load i32, ptr %6, align 4
  %15 = icmp sge i32 %14, 0
  br i1 %15, label %16, label %._crit_edge

._crit_edge:                                      ; preds = %13
  br label %62

16:                                               ; preds = %13
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %17

17:                                               ; preds = %52, %16
  %18 = load i32, ptr %7, align 4
  %19 = load i32, ptr %6, align 4
  %20 = icmp sle i32 %18, %19
  br i1 %20, label %21, label %55

21:                                               ; preds = %17
  %22 = load ptr, ptr %4, align 8
  %23 = add nsw i32 %18, 1
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds %struct.student, ptr %22, i64 %24
  %26 = getelementptr inbounds nuw %struct.student, ptr %25, i32 0, i32 1
  %27 = sext i32 %18 to i64
  %28 = getelementptr inbounds %struct.student, ptr %22, i64 %27
  %29 = getelementptr inbounds nuw %struct.student, ptr %28, i32 0, i32 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %9, ptr align 4 %29, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %10, ptr align 4 %26, i64 12, i1 false)
  %30 = call i32 @dateCmp(ptr noundef %9, ptr noundef %10)
  %31 = icmp sgt i32 %30, 0
  br i1 %31, label %32, label %._crit_edge1

._crit_edge1:                                     ; preds = %21
  br label %51

32:                                               ; preds = %21
  %33 = load ptr, ptr %4, align 8
  %34 = load i32, ptr %7, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds %struct.student, ptr %33, i64 %35
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %36, i64 36, i1 false)
  %37 = load ptr, ptr %4, align 8
  %38 = load i32, ptr %7, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds %struct.student, ptr %37, i64 %39
  %41 = add nsw i32 %38, 1
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds %struct.student, ptr %37, i64 %42
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %40, ptr align 4 %43, i64 36, i1 false)
  %44 = load ptr, ptr %4, align 8
  %45 = load i32, ptr %7, align 4
  %46 = add nsw i32 %45, 1
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds %struct.student, ptr %44, i64 %47
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %48, ptr align 4 %5, i64 36, i1 false)
  %49 = load i32, ptr %8, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, ptr %8, align 4
  br label %51

51:                                               ; preds = %._crit_edge1, %32
  br label %52

52:                                               ; preds = %51
  %53 = load i32, ptr %7, align 4
  %54 = add nsw i32 %53, 1
  store i32 %54, ptr %7, align 4
  br label %17, !llvm.loop !12

55:                                               ; preds = %17
  %.lcssa = phi i32 [ %19, %17 ]
  %56 = load i32, ptr %8, align 4
  %57 = icmp eq i32 %56, 0
  br i1 %57, label %58, label %59

58:                                               ; preds = %55
  br label %62

59:                                               ; preds = %55
  br label %60

60:                                               ; preds = %59
  %61 = add nsw i32 %.lcssa, -1
  store i32 %61, ptr %6, align 4
  br label %13, !llvm.loop !13

62:                                               ; preds = %._crit_edge, %58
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
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %9 = load i32, ptr %3, align 4
  %10 = sub nsw i32 %9, 2
  store i32 %10, ptr %6, align 4
  br label %11

11:                                               ; preds = %55, %2
  %12 = load i32, ptr %6, align 4
  %13 = icmp sge i32 %12, 0
  br i1 %13, label %14, label %._crit_edge

._crit_edge:                                      ; preds = %11
  br label %57

14:                                               ; preds = %11
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %15

15:                                               ; preds = %47, %14
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %6, align 4
  %18 = icmp sle i32 %16, %17
  br i1 %18, label %19, label %50

19:                                               ; preds = %15
  %20 = load ptr, ptr %4, align 8
  %21 = sext i32 %16 to i64
  %22 = getelementptr inbounds %struct.student, ptr %20, i64 %21
  %23 = getelementptr inbounds nuw %struct.student, ptr %22, i32 0, i32 2
  %24 = load i32, ptr %23, align 4
  %25 = add nsw i32 %16, 1
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds %struct.student, ptr %20, i64 %26
  %28 = getelementptr inbounds nuw %struct.student, ptr %27, i32 0, i32 2
  %29 = load i32, ptr %28, align 4
  %30 = icmp sgt i32 %24, %29
  br i1 %30, label %31, label %._crit_edge1

._crit_edge1:                                     ; preds = %19
  br label %46

31:                                               ; preds = %19
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %22, i64 36, i1 false)
  %32 = load ptr, ptr %4, align 8
  %33 = load i32, ptr %7, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds %struct.student, ptr %32, i64 %34
  %36 = add nsw i32 %33, 1
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds %struct.student, ptr %32, i64 %37
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %35, ptr align 4 %38, i64 36, i1 false)
  %39 = load ptr, ptr %4, align 8
  %40 = load i32, ptr %7, align 4
  %41 = add nsw i32 %40, 1
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds %struct.student, ptr %39, i64 %42
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %43, ptr align 4 %5, i64 36, i1 false)
  %44 = load i32, ptr %8, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %8, align 4
  br label %46

46:                                               ; preds = %._crit_edge1, %31
  br label %47

47:                                               ; preds = %46
  %48 = load i32, ptr %7, align 4
  %49 = add nsw i32 %48, 1
  store i32 %49, ptr %7, align 4
  br label %15, !llvm.loop !14

50:                                               ; preds = %15
  %.lcssa = phi i32 [ %17, %15 ]
  %51 = load i32, ptr %8, align 4
  %52 = icmp eq i32 %51, 0
  br i1 %52, label %53, label %54

53:                                               ; preds = %50
  br label %57

54:                                               ; preds = %50
  br label %55

55:                                               ; preds = %54
  %56 = add nsw i32 %.lcssa, -1
  store i32 %56, ptr %6, align 4
  br label %11, !llvm.loop !15

57:                                               ; preds = %._crit_edge, %53
  ret void
}

; Function Attrs: nounwind
declare dso_local i32 @strcmp(ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @dateCmp(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 2
  %5 = load i32, ptr %4, align 4
  %6 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 2
  %7 = load i32, ptr %6, align 4
  %8 = icmp slt i32 %5, %7
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  store i32 1, ptr %3, align 4
  br label %32

10:                                               ; preds = %2
  %11 = icmp sgt i32 %5, %7
  br i1 %11, label %12, label %13

12:                                               ; preds = %10
  store i32 -1, ptr %3, align 4
  br label %32

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 1
  %15 = load i32, ptr %14, align 4
  %16 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 1
  %17 = load i32, ptr %16, align 4
  %18 = icmp slt i32 %15, %17
  br i1 %18, label %19, label %20

19:                                               ; preds = %13
  store i32 1, ptr %3, align 4
  br label %32

20:                                               ; preds = %13
  %21 = icmp sgt i32 %15, %17
  br i1 %21, label %22, label %23

22:                                               ; preds = %20
  store i32 -1, ptr %3, align 4
  br label %32

23:                                               ; preds = %20
  %24 = load i32, ptr %0, align 4
  %25 = load i32, ptr %1, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  store i32 1, ptr %3, align 4
  br label %32

28:                                               ; preds = %23
  %29 = icmp sgt i32 %24, %25
  br i1 %29, label %30, label %31

30:                                               ; preds = %28
  store i32 -1, ptr %3, align 4
  br label %32

31:                                               ; preds = %28
  store i32 0, ptr %3, align 4
  br label %32

32:                                               ; preds = %31, %30, %27, %22, %19, %12, %9
  %33 = load i32, ptr %3, align 4
  ret i32 %33
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #4

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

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
  %12 = call ptr @__local_stdio_scanf_options()
  %13 = load i64, ptr %12, align 8
  %14 = call i32 @__stdio_common_vfscanf(i64 noundef %13, ptr noundef %0, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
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
