; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_urrqyik9\input.ll'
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
  %1 = alloca i32, align 4
  %2 = alloca [6 x %struct.student], align 16
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %2, ptr align 16 @__const.main.stu, i64 216, i1 false)
  store i32 6, ptr %4, align 4
  br label %6

6:                                                ; preds = %66, %0
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@")
  %12 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %13 = load i32, ptr %5, align 4
  br label %NodeBlock5

NodeBlock5:                                       ; preds = %6
  %Pivot6 = icmp slt i32 %13, 3
  br i1 %Pivot6, label %NodeBlock, label %NodeBlock3

NodeBlock3:                                       ; preds = %NodeBlock5
  %Pivot4 = icmp slt i32 %13, 4
  br i1 %Pivot4, label %20, label %LeafBlock1

LeafBlock1:                                       ; preds = %NodeBlock3
  %SwitchLeaf2 = icmp eq i32 %13, 4
  br i1 %SwitchLeaf2, label %23, label %24

NodeBlock:                                        ; preds = %NodeBlock5
  %Pivot = icmp slt i32 %13, 2
  br i1 %Pivot, label %LeafBlock, label %17

LeafBlock:                                        ; preds = %NodeBlock
  %SwitchLeaf = icmp eq i32 %13, 1
  br i1 %SwitchLeaf, label %14, label %24

14:                                               ; preds = %LeafBlock
  %15 = load i32, ptr %4, align 4
  %16 = getelementptr inbounds nuw [6 x %struct.student], ptr %2, i64 0, i64 0
  call void @sortName(ptr noundef %16, i32 noundef %15)
  br label %26

17:                                               ; preds = %NodeBlock
  %18 = load i32, ptr %4, align 4
  %19 = getelementptr inbounds nuw [6 x %struct.student], ptr %2, i64 0, i64 0
  call void @sortDob(ptr noundef %19, i32 noundef %18)
  br label %26

20:                                               ; preds = %NodeBlock3
  %21 = load i32, ptr %4, align 4
  %22 = getelementptr inbounds nuw [6 x %struct.student], ptr %2, i64 0, i64 0
  call void @sortGrade(ptr noundef %22, i32 noundef %21)
  br label %26

23:                                               ; preds = %LeafBlock1
  ret i32 0

24:                                               ; preds = %LeafBlock1, %LeafBlock
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %26

26:                                               ; preds = %24, %20, %17, %14
  store i32 0, ptr %3, align 4
  br label %27

27:                                               ; preds = %63, %26
  %28 = load i32, ptr %3, align 4
  %29 = load i32, ptr %4, align 4
  %30 = icmp slt i32 %28, %29
  br i1 %30, label %31, label %66

31:                                               ; preds = %27
  %32 = load i32, ptr %3, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %33
  %35 = getelementptr inbounds nuw %struct.student, ptr %34, i32 0, i32 0
  %36 = getelementptr inbounds nuw [20 x i8], ptr %35, i64 0, i64 0
  %37 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@", ptr noundef %36)
  %38 = load i32, ptr %3, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %39
  %41 = getelementptr inbounds nuw %struct.student, ptr %40, i32 0, i32 1
  %42 = getelementptr inbounds nuw %struct.date, ptr %41, i32 0, i32 2
  %43 = load i32, ptr %42, align 4
  %44 = load i32, ptr %3, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %45
  %47 = getelementptr inbounds nuw %struct.student, ptr %46, i32 0, i32 1
  %48 = getelementptr inbounds nuw %struct.date, ptr %47, i32 0, i32 1
  %49 = load i32, ptr %48, align 4
  %50 = load i32, ptr %3, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %51
  %53 = getelementptr inbounds nuw %struct.student, ptr %52, i32 0, i32 1
  %54 = getelementptr inbounds nuw %struct.date, ptr %53, i32 0, i32 0
  %55 = load i32, ptr %54, align 4
  %56 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@", i32 noundef %55, i32 noundef %49, i32 noundef %43)
  %57 = load i32, ptr %3, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [6 x %struct.student], ptr %2, i64 0, i64 %58
  %60 = getelementptr inbounds nuw %struct.student, ptr %59, i32 0, i32 2
  %61 = load i32, ptr %60, align 4
  %62 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@", i32 noundef %61)
  br label %63

63:                                               ; preds = %31
  %64 = load i32, ptr %3, align 4
  %65 = add nsw i32 %64, 1
  store i32 %65, ptr %3, align 4
  br label %27, !llvm.loop !8

66:                                               ; preds = %27
  %67 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %6
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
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

11:                                               ; preds = %74, %2
  %12 = load i32, ptr %6, align 4
  %13 = icmp sge i32 %12, 0
  br i1 %13, label %14, label %._crit_edge

._crit_edge:                                      ; preds = %11
  br label %77

14:                                               ; preds = %11
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %15

15:                                               ; preds = %66, %14
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %6, align 4
  %18 = icmp sle i32 %16, %17
  br i1 %18, label %19, label %69

19:                                               ; preds = %15
  %20 = load ptr, ptr %4, align 8
  %21 = load i32, ptr %7, align 4
  %22 = sext i32 %21 to i64
  %23 = ptrtoint ptr %20 to i64
  %24 = mul i64 %22, 36
  %25 = add i64 %23, %24
  %26 = add i64 %25, 36
  %27 = inttoptr i64 %26 to ptr
  %28 = getelementptr inbounds nuw %struct.student, ptr %27, i32 0, i32 0
  %29 = getelementptr inbounds nuw [20 x i8], ptr %28, i64 0, i64 0
  %30 = load ptr, ptr %4, align 8
  %31 = load i32, ptr %7, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds %struct.student, ptr %30, i64 %32
  %34 = getelementptr inbounds nuw %struct.student, ptr %33, i32 0, i32 0
  %35 = getelementptr inbounds nuw [20 x i8], ptr %34, i64 0, i64 0
  %36 = call i32 @strcmp(ptr noundef %35, ptr noundef %29) #5
  %37 = icmp sgt i32 %36, 0
  br i1 %37, label %38, label %._crit_edge1

._crit_edge1:                                     ; preds = %19
  br label %65

38:                                               ; preds = %19
  %39 = load ptr, ptr %4, align 8
  %40 = load i32, ptr %7, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds %struct.student, ptr %39, i64 %41
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %42, i64 36, i1 false)
  %43 = load ptr, ptr %4, align 8
  %44 = load i32, ptr %7, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds %struct.student, ptr %43, i64 %45
  %47 = load ptr, ptr %4, align 8
  %48 = load i32, ptr %7, align 4
  %49 = sext i32 %48 to i64
  %50 = ptrtoint ptr %47 to i64
  %51 = mul i64 %49, 36
  %52 = add i64 %50, %51
  %53 = add i64 %52, 36
  %54 = inttoptr i64 %53 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %46, ptr align 4 %54, i64 36, i1 false)
  %55 = load ptr, ptr %4, align 8
  %56 = load i32, ptr %7, align 4
  %57 = sext i32 %56 to i64
  %58 = ptrtoint ptr %55 to i64
  %59 = mul i64 %57, 36
  %60 = add i64 %58, %59
  %61 = add i64 %60, 36
  %62 = inttoptr i64 %61 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %62, ptr align 4 %5, i64 36, i1 false)
  %63 = load i32, ptr %8, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, ptr %8, align 4
  br label %65

65:                                               ; preds = %._crit_edge1, %38
  br label %66

66:                                               ; preds = %65
  %67 = load i32, ptr %7, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %7, align 4
  br label %15, !llvm.loop !10

69:                                               ; preds = %15
  %70 = load i32, ptr %8, align 4
  %71 = icmp eq i32 %70, 0
  br i1 %71, label %72, label %73

72:                                               ; preds = %69
  br label %77

73:                                               ; preds = %69
  br label %74

74:                                               ; preds = %73
  %75 = load i32, ptr %6, align 4
  %76 = add nsw i32 %75, -1
  store i32 %76, ptr %6, align 4
  br label %11, !llvm.loop !11

77:                                               ; preds = %._crit_edge, %72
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

13:                                               ; preds = %74, %2
  %14 = load i32, ptr %6, align 4
  %15 = icmp sge i32 %14, 0
  br i1 %15, label %16, label %._crit_edge

._crit_edge:                                      ; preds = %13
  br label %77

16:                                               ; preds = %13
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %17

17:                                               ; preds = %66, %16
  %18 = load i32, ptr %7, align 4
  %19 = load i32, ptr %6, align 4
  %20 = icmp sle i32 %18, %19
  br i1 %20, label %21, label %69

21:                                               ; preds = %17
  %22 = load ptr, ptr %4, align 8
  %23 = load i32, ptr %7, align 4
  %24 = sext i32 %23 to i64
  %25 = ptrtoint ptr %22 to i64
  %26 = mul i64 %24, 36
  %27 = add i64 %25, %26
  %28 = add i64 %27, 36
  %29 = inttoptr i64 %28 to ptr
  %30 = getelementptr inbounds nuw %struct.student, ptr %29, i32 0, i32 1
  %31 = load ptr, ptr %4, align 8
  %32 = load i32, ptr %7, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds %struct.student, ptr %31, i64 %33
  %35 = getelementptr inbounds nuw %struct.student, ptr %34, i32 0, i32 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %9, ptr align 4 %35, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %10, ptr align 4 %30, i64 12, i1 false)
  %36 = call i32 @dateCmp(ptr noundef %9, ptr noundef %10)
  %37 = icmp sgt i32 %36, 0
  br i1 %37, label %38, label %._crit_edge1

._crit_edge1:                                     ; preds = %21
  br label %65

38:                                               ; preds = %21
  %39 = load ptr, ptr %4, align 8
  %40 = load i32, ptr %7, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds %struct.student, ptr %39, i64 %41
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %42, i64 36, i1 false)
  %43 = load ptr, ptr %4, align 8
  %44 = load i32, ptr %7, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds %struct.student, ptr %43, i64 %45
  %47 = load ptr, ptr %4, align 8
  %48 = load i32, ptr %7, align 4
  %49 = sext i32 %48 to i64
  %50 = ptrtoint ptr %47 to i64
  %51 = mul i64 %49, 36
  %52 = add i64 %50, %51
  %53 = add i64 %52, 36
  %54 = inttoptr i64 %53 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %46, ptr align 4 %54, i64 36, i1 false)
  %55 = load ptr, ptr %4, align 8
  %56 = load i32, ptr %7, align 4
  %57 = sext i32 %56 to i64
  %58 = ptrtoint ptr %55 to i64
  %59 = mul i64 %57, 36
  %60 = add i64 %58, %59
  %61 = add i64 %60, 36
  %62 = inttoptr i64 %61 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %62, ptr align 4 %5, i64 36, i1 false)
  %63 = load i32, ptr %8, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, ptr %8, align 4
  br label %65

65:                                               ; preds = %._crit_edge1, %38
  br label %66

66:                                               ; preds = %65
  %67 = load i32, ptr %7, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %7, align 4
  br label %17, !llvm.loop !12

69:                                               ; preds = %17
  %70 = load i32, ptr %8, align 4
  %71 = icmp eq i32 %70, 0
  br i1 %71, label %72, label %73

72:                                               ; preds = %69
  br label %77

73:                                               ; preds = %69
  br label %74

74:                                               ; preds = %73
  %75 = load i32, ptr %6, align 4
  %76 = add nsw i32 %75, -1
  store i32 %76, ptr %6, align 4
  br label %13, !llvm.loop !13

77:                                               ; preds = %._crit_edge, %72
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

11:                                               ; preds = %73, %2
  %12 = load i32, ptr %6, align 4
  %13 = icmp sge i32 %12, 0
  br i1 %13, label %14, label %._crit_edge

._crit_edge:                                      ; preds = %11
  br label %76

14:                                               ; preds = %11
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %15

15:                                               ; preds = %65, %14
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %6, align 4
  %18 = icmp sle i32 %16, %17
  br i1 %18, label %19, label %68

19:                                               ; preds = %15
  %20 = load ptr, ptr %4, align 8
  %21 = load i32, ptr %7, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds %struct.student, ptr %20, i64 %22
  %24 = getelementptr inbounds nuw %struct.student, ptr %23, i32 0, i32 2
  %25 = load i32, ptr %24, align 4
  %26 = load ptr, ptr %4, align 8
  %27 = load i32, ptr %7, align 4
  %28 = sext i32 %27 to i64
  %29 = ptrtoint ptr %26 to i64
  %30 = mul i64 %28, 36
  %31 = add i64 %29, %30
  %32 = add i64 %31, 36
  %33 = inttoptr i64 %32 to ptr
  %34 = getelementptr inbounds nuw %struct.student, ptr %33, i32 0, i32 2
  %35 = load i32, ptr %34, align 4
  %36 = icmp sgt i32 %25, %35
  br i1 %36, label %37, label %._crit_edge1

._crit_edge1:                                     ; preds = %19
  br label %64

37:                                               ; preds = %19
  %38 = load ptr, ptr %4, align 8
  %39 = load i32, ptr %7, align 4
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds %struct.student, ptr %38, i64 %40
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %41, i64 36, i1 false)
  %42 = load ptr, ptr %4, align 8
  %43 = load i32, ptr %7, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds %struct.student, ptr %42, i64 %44
  %46 = load ptr, ptr %4, align 8
  %47 = load i32, ptr %7, align 4
  %48 = sext i32 %47 to i64
  %49 = ptrtoint ptr %46 to i64
  %50 = mul i64 %48, 36
  %51 = add i64 %49, %50
  %52 = add i64 %51, 36
  %53 = inttoptr i64 %52 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %45, ptr align 4 %53, i64 36, i1 false)
  %54 = load ptr, ptr %4, align 8
  %55 = load i32, ptr %7, align 4
  %56 = sext i32 %55 to i64
  %57 = ptrtoint ptr %54 to i64
  %58 = mul i64 %56, 36
  %59 = add i64 %57, %58
  %60 = add i64 %59, 36
  %61 = inttoptr i64 %60 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %61, ptr align 4 %5, i64 36, i1 false)
  %62 = load i32, ptr %8, align 4
  %63 = add nsw i32 %62, 1
  store i32 %63, ptr %8, align 4
  br label %64

64:                                               ; preds = %._crit_edge1, %37
  br label %65

65:                                               ; preds = %64
  %66 = load i32, ptr %7, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, ptr %7, align 4
  br label %15, !llvm.loop !14

68:                                               ; preds = %15
  %69 = load i32, ptr %8, align 4
  %70 = icmp eq i32 %69, 0
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  br label %76

72:                                               ; preds = %68
  br label %73

73:                                               ; preds = %72
  %74 = load i32, ptr %6, align 4
  %75 = add nsw i32 %74, -1
  store i32 %75, ptr %6, align 4
  br label %11, !llvm.loop !15

76:                                               ; preds = %._crit_edge, %71
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @dateCmp(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %1, ptr %4, align 8
  store ptr %0, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 2
  %7 = load i32, ptr %6, align 4
  %8 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 2
  %9 = load i32, ptr %8, align 4
  %10 = icmp slt i32 %7, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %2
  store i32 1, ptr %3, align 4
  br label %48

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 2
  %14 = load i32, ptr %13, align 4
  %15 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 2
  %16 = load i32, ptr %15, align 4
  %17 = icmp sgt i32 %14, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %12
  store i32 -1, ptr %3, align 4
  br label %48

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  %22 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 1
  %23 = load i32, ptr %22, align 4
  %24 = icmp slt i32 %21, %23
  br i1 %24, label %25, label %26

25:                                               ; preds = %19
  store i32 1, ptr %3, align 4
  br label %48

26:                                               ; preds = %19
  %27 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 1
  %28 = load i32, ptr %27, align 4
  %29 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 1
  %30 = load i32, ptr %29, align 4
  %31 = icmp sgt i32 %28, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %26
  store i32 -1, ptr %3, align 4
  br label %48

33:                                               ; preds = %26
  %34 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 0
  %35 = load i32, ptr %34, align 4
  %36 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 0
  %37 = load i32, ptr %36, align 4
  %38 = icmp slt i32 %35, %37
  br i1 %38, label %39, label %40

39:                                               ; preds = %33
  store i32 1, ptr %3, align 4
  br label %48

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw %struct.date, ptr %0, i32 0, i32 0
  %42 = load i32, ptr %41, align 4
  %43 = getelementptr inbounds nuw %struct.date, ptr %1, i32 0, i32 0
  %44 = load i32, ptr %43, align 4
  %45 = icmp sgt i32 %42, %44
  br i1 %45, label %46, label %47

46:                                               ; preds = %40
  store i32 -1, ptr %3, align 4
  br label %48

47:                                               ; preds = %40
  store i32 0, ptr %3, align 4
  br label %48

48:                                               ; preds = %47, %46, %39, %32, %25, %18, %11
  %49 = load i32, ptr %3, align 4
  ret i32 %49
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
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
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn }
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
