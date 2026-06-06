; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_8_mjln43\input.ll'
source_filename = "benchmarks\\separate-chaining.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { i32, [20 x i8] }
%1 = type { %0, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@" = comdat any

$"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@" = comdat any

$"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@" = comdat any

$"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@" = comdat any

$"??_C@_07LBHMJPBA@5?4Exit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" = comdat any

$"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = comdat any

$"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@" = comdat any

$"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@" = comdat any

$"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@" = comdat any

$"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@" = comdat any

$"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"1.Insert a record\0A\00", comdat, align 1
@"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"2.Search a record\0A\00", comdat, align 1
@"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"3.Delete a record\0A\00", comdat, align 1
@"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"4.Display table\0A\00", comdat, align 1
@"??_C@_07LBHMJPBA@5?4Exit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"5.Exit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter studentId  : \00", comdat, align 1
@"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Enter student name : \00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Enter a key to be searched : \00", comdat, align 1
@"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Key not found\0A\00", comdat, align 1
@"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"Key found in chain %d\0A\00", comdat, align 1
@"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"Enter a key to be deleted\0A\00", comdat, align 1
@"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Duplicate key\0A\00", comdat, align 1
@"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"%d %s \0A\00", comdat, align 1
@"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"\0A[%d]  \00", comdat, align 1
@"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@" = linkonce_odr dso_local unnamed_addr constant [7 x i8] c"%d %s\09\00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Key %d not found\0A\00", comdat, align 1
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !guid !6 {
  %1 = alloca [7 x ptr], align 16
  %2 = alloca %0, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca %0, align 4
  store i32 0, ptr %3, align 4
  br label %7

7:                                                ; preds = %14, %0
  %8 = load i32, ptr %3, align 4
  %9 = icmp sle i32 %8, 6
  br i1 %9, label %10, label %17, !structurizecfg.uniform !7

10:                                               ; preds = %7
  %11 = load i32, ptr %3, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds [7 x ptr], ptr %1, i64 0, i64 %12
  store ptr null, ptr %13, align 8
  br label %14, !structurizecfg.uniform !7

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4
  %16 = add nsw i32 %15, 1
  store i32 %16, ptr %3, align 4
  br label %7, !llvm.loop !8, !structurizecfg.uniform !7

17:                                               ; preds = %7
  br label %18

18:                                               ; preds = %59, %17
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@")
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@")
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@")
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@")
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07LBHMJPBA@5?4Exit?6?$AA@")
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %26 = load i32, ptr %5, align 4
  switch i32 %26, label %27 [
    i32 1, label %28
    i32 2, label %37
    i32 3, label %51
    i32 4, label %56
    i32 5, label %58
  ], !structurizecfg.uniform !7

27:                                               ; preds = %18
  br label %59, !structurizecfg.uniform !7

28:                                               ; preds = %18
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %30 = getelementptr inbounds nuw %0, ptr %2, i32 0, i32 0
  %31 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %30)
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %33 = getelementptr inbounds nuw %0, ptr %2, i32 0, i32 1
  %34 = getelementptr inbounds nuw [20 x i8], ptr %33, i64 0, i64 0
  %35 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %34)
  %36 = getelementptr inbounds nuw [7 x ptr], ptr %1, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %2, i64 24, i1 false)
  call void @insert(ptr noundef %6, ptr noundef %36)
  br label %59, !structurizecfg.uniform !7

37:                                               ; preds = %18
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %39 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %40 = getelementptr inbounds nuw [7 x ptr], ptr %1, i64 0, i64 0
  %41 = load i32, ptr %4, align 4
  %42 = call i32 @search(i32 noundef %41, ptr noundef %40)
  store i32 %42, ptr %3, align 4
  %43 = load i32, ptr %3, align 4
  %44 = icmp eq i32 %43, -1
  br i1 %44, label %45, label %47, !structurizecfg.uniform !7

45:                                               ; preds = %37
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %50, !structurizecfg.uniform !7

47:                                               ; preds = %37
  %48 = load i32, ptr %3, align 4
  %49 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@", i32 noundef %48)
  br label %50, !structurizecfg.uniform !7

50:                                               ; preds = %47, %45
  br label %59, !structurizecfg.uniform !7

51:                                               ; preds = %18
  %52 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@")
  %53 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %54 = getelementptr inbounds nuw [7 x ptr], ptr %1, i64 0, i64 0
  %55 = load i32, ptr %4, align 4
  call void @del(i32 noundef %55, ptr noundef %54)
  br label %59, !structurizecfg.uniform !7

56:                                               ; preds = %18
  %57 = getelementptr inbounds nuw [7 x ptr], ptr %1, i64 0, i64 0
  call void @displayTable(ptr noundef %57)
  br label %59, !structurizecfg.uniform !7

58:                                               ; preds = %18
  ret i32 0

59:                                               ; preds = %27, %56, %51, %50, %28
  br label %18, !structurizecfg.uniform !7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat !guid !10 {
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
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat !guid !11 {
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
define dso_local void @insert(ptr noundef %0, ptr noundef %1) #0 !guid !12 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  %7 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 0
  %8 = load i32, ptr %7, align 4
  store i32 %8, ptr %5, align 4
  %9 = load ptr, ptr %3, align 8
  %10 = load i32, ptr %5, align 4
  %11 = call i32 @search(i32 noundef %10, ptr noundef %9)
  %12 = icmp ne i32 %11, -1
  br i1 %12, label %13, label %15, !structurizecfg.uniform !7

13:                                               ; preds = %2
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@")
  br label %33, !structurizecfg.uniform !7

15:                                               ; preds = %2
  %16 = load i32, ptr %5, align 4
  %17 = call i32 @hash(i32 noundef %16)
  store i32 %17, ptr %4, align 4
  %18 = call noalias ptr @malloc(i64 noundef 32) #5
  store ptr %18, ptr %6, align 8
  %19 = load ptr, ptr %6, align 8
  %20 = getelementptr inbounds nuw %1, ptr %19, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %20, ptr align 4 %0, i64 24, i1 false)
  %21 = load ptr, ptr %3, align 8
  %22 = load i32, ptr %4, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds ptr, ptr %21, i64 %23
  %25 = load ptr, ptr %24, align 8
  %26 = load ptr, ptr %6, align 8
  %27 = getelementptr inbounds nuw %1, ptr %26, i32 0, i32 1
  store ptr %25, ptr %27, align 8
  %28 = load ptr, ptr %6, align 8
  %29 = load ptr, ptr %3, align 8
  %30 = load i32, ptr %4, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds ptr, ptr %29, i64 %31
  store ptr %28, ptr %32, align 8
  br label %33, !structurizecfg.uniform !7

33:                                               ; preds = %15, %13
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @search(i32 noundef %0, ptr noundef %1) #0 !guid !13 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %1, ptr %4, align 8
  store i32 %0, ptr %5, align 4
  %8 = load i32, ptr %5, align 4
  %9 = call i32 @hash(i32 noundef %8)
  store i32 %9, ptr %6, align 4
  %10 = load ptr, ptr %4, align 8
  %11 = load i32, ptr %6, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds ptr, ptr %10, i64 %12
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %7, align 8
  br label %15

15:                                               ; preds = %36, %2
  %16 = load ptr, ptr %7, align 8
  %17 = icmp ne ptr %16, null
  br i1 %17, label %18, label %40, !structurizecfg.uniform !7

18:                                               ; preds = %15
  %19 = load ptr, ptr %7, align 8
  %20 = getelementptr inbounds nuw %1, ptr %19, i32 0, i32 0
  %21 = getelementptr inbounds nuw %0, ptr %20, i32 0, i32 0
  %22 = load i32, ptr %21, align 8
  %23 = load i32, ptr %5, align 4
  %24 = icmp eq i32 %22, %23
  br i1 %24, label %25, label %36, !structurizecfg.uniform !7

25:                                               ; preds = %18
  %26 = load ptr, ptr %7, align 8
  %27 = getelementptr inbounds nuw %1, ptr %26, i32 0, i32 0
  %28 = getelementptr inbounds nuw %0, ptr %27, i32 0, i32 1
  %29 = getelementptr inbounds nuw [20 x i8], ptr %28, i64 0, i64 0
  %30 = load ptr, ptr %7, align 8
  %31 = getelementptr inbounds nuw %1, ptr %30, i32 0, i32 0
  %32 = getelementptr inbounds nuw %0, ptr %31, i32 0, i32 0
  %33 = load i32, ptr %32, align 8
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@", i32 noundef %33, ptr noundef %29)
  %35 = load i32, ptr %6, align 4
  store i32 %35, ptr %3, align 4
  br label %41, !structurizecfg.uniform !7

36:                                               ; preds = %18
  %37 = load ptr, ptr %7, align 8
  %38 = getelementptr inbounds nuw %1, ptr %37, i32 0, i32 1
  %39 = load ptr, ptr %38, align 8
  store ptr %39, ptr %7, align 8
  br label %15, !llvm.loop !14, !structurizecfg.uniform !7

40:                                               ; preds = %15
  store i32 -1, ptr %3, align 4
  br label %41, !structurizecfg.uniform !7

41:                                               ; preds = %40, %25
  %42 = load i32, ptr %3, align 4
  ret i32 %42
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @del(i32 noundef %0, ptr noundef %1) #0 !guid !15 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  store i32 %0, ptr %4, align 4
  %8 = load i32, ptr %4, align 4
  %9 = call i32 @hash(i32 noundef %8)
  store i32 %9, ptr %5, align 4
  %10 = load ptr, ptr %3, align 8
  %11 = load i32, ptr %5, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds ptr, ptr %10, i64 %12
  %14 = load ptr, ptr %13, align 8
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %19, !structurizecfg.uniform !7

16:                                               ; preds = %2
  %17 = load i32, ptr %4, align 4
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %17)
  br label %85, !structurizecfg.uniform !7

19:                                               ; preds = %2
  %20 = load ptr, ptr %3, align 8
  %21 = load i32, ptr %5, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds ptr, ptr %20, i64 %22
  %24 = load ptr, ptr %23, align 8
  %25 = getelementptr inbounds nuw %1, ptr %24, i32 0, i32 0
  %26 = getelementptr inbounds nuw %0, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 8
  %28 = load i32, ptr %4, align 4
  %29 = icmp eq i32 %27, %28
  br i1 %29, label %30, label %48, !structurizecfg.uniform !7

30:                                               ; preds = %19
  %31 = load ptr, ptr %3, align 8
  %32 = load i32, ptr %5, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds ptr, ptr %31, i64 %33
  %35 = load ptr, ptr %34, align 8
  store ptr %35, ptr %6, align 8
  %36 = load ptr, ptr %3, align 8
  %37 = load i32, ptr %5, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds ptr, ptr %36, i64 %38
  %40 = load ptr, ptr %39, align 8
  %41 = getelementptr inbounds nuw %1, ptr %40, i32 0, i32 1
  %42 = load ptr, ptr %41, align 8
  %43 = load ptr, ptr %3, align 8
  %44 = load i32, ptr %5, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds ptr, ptr %43, i64 %45
  store ptr %42, ptr %46, align 8
  %47 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %47)
  br label %85, !structurizecfg.uniform !7

48:                                               ; preds = %19
  %49 = load ptr, ptr %3, align 8
  %50 = load i32, ptr %5, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds ptr, ptr %49, i64 %51
  %53 = load ptr, ptr %52, align 8
  store ptr %53, ptr %7, align 8
  br label %54, !structurizecfg.uniform !7

54:                                               ; preds = %78, %48
  %55 = load ptr, ptr %7, align 8
  %56 = getelementptr inbounds nuw %1, ptr %55, i32 0, i32 1
  %57 = load ptr, ptr %56, align 8
  %58 = icmp ne ptr %57, null
  br i1 %58, label %59, label %82, !structurizecfg.uniform !7

59:                                               ; preds = %54
  %60 = load ptr, ptr %7, align 8
  %61 = getelementptr inbounds nuw %1, ptr %60, i32 0, i32 1
  %62 = load ptr, ptr %61, align 8
  %63 = getelementptr inbounds nuw %1, ptr %62, i32 0, i32 0
  %64 = getelementptr inbounds nuw %0, ptr %63, i32 0, i32 0
  %65 = load i32, ptr %64, align 8
  %66 = load i32, ptr %4, align 4
  %67 = icmp eq i32 %65, %66
  br i1 %67, label %68, label %78, !structurizecfg.uniform !7

68:                                               ; preds = %59
  %69 = load ptr, ptr %7, align 8
  %70 = getelementptr inbounds nuw %1, ptr %69, i32 0, i32 1
  %71 = load ptr, ptr %70, align 8
  store ptr %71, ptr %6, align 8
  %72 = load ptr, ptr %6, align 8
  %73 = getelementptr inbounds nuw %1, ptr %72, i32 0, i32 1
  %74 = load ptr, ptr %73, align 8
  %75 = load ptr, ptr %7, align 8
  %76 = getelementptr inbounds nuw %1, ptr %75, i32 0, i32 1
  store ptr %74, ptr %76, align 8
  %77 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %77)
  br label %85, !structurizecfg.uniform !7

78:                                               ; preds = %59
  %79 = load ptr, ptr %7, align 8
  %80 = getelementptr inbounds nuw %1, ptr %79, i32 0, i32 1
  %81 = load ptr, ptr %80, align 8
  store ptr %81, ptr %7, align 8
  br label %54, !llvm.loop !16, !structurizecfg.uniform !7

82:                                               ; preds = %54
  %83 = load i32, ptr %4, align 4
  %84 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %83)
  br label %85, !structurizecfg.uniform !7

85:                                               ; preds = %82, %68, %30, %16
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayTable(ptr noundef %0) #0 !guid !17 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %42, %1
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 7
  br i1 %7, label %8, label %45, !structurizecfg.uniform !7

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@", i32 noundef %9)
  %11 = load ptr, ptr %2, align 8
  %12 = load i32, ptr %3, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds ptr, ptr %11, i64 %13
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %18, label %17, !structurizecfg.uniform !7

17:                                               ; preds = %8
  br label %41, !structurizecfg.uniform !7

18:                                               ; preds = %8
  %19 = load ptr, ptr %2, align 8
  %20 = load i32, ptr %3, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds ptr, ptr %19, i64 %21
  %23 = load ptr, ptr %22, align 8
  store ptr %23, ptr %4, align 8
  br label %24, !structurizecfg.uniform !7

24:                                               ; preds = %27, %18
  %25 = load ptr, ptr %4, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %27, label %40, !structurizecfg.uniform !7

27:                                               ; preds = %24
  %28 = load ptr, ptr %4, align 8
  %29 = getelementptr inbounds nuw %1, ptr %28, i32 0, i32 0
  %30 = getelementptr inbounds nuw %0, ptr %29, i32 0, i32 1
  %31 = getelementptr inbounds nuw [20 x i8], ptr %30, i64 0, i64 0
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds nuw %1, ptr %32, i32 0, i32 0
  %34 = getelementptr inbounds nuw %0, ptr %33, i32 0, i32 0
  %35 = load i32, ptr %34, align 8
  %36 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@", i32 noundef %35, ptr noundef %31)
  %37 = load ptr, ptr %4, align 8
  %38 = getelementptr inbounds nuw %1, ptr %37, i32 0, i32 1
  %39 = load ptr, ptr %38, align 8
  store ptr %39, ptr %4, align 8
  br label %24, !llvm.loop !18, !structurizecfg.uniform !7

40:                                               ; preds = %24
  br label %41, !structurizecfg.uniform !7

41:                                               ; preds = %17, %40
  br label %42, !structurizecfg.uniform !7

42:                                               ; preds = %41
  %43 = load i32, ptr %3, align 4
  %44 = add nsw i32 %43, 1
  store i32 %44, ptr %3, align 4
  br label %5, !llvm.loop !19, !structurizecfg.uniform !7

45:                                               ; preds = %5
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local range(i32 -6, 7) i32 @hash(i32 noundef %0) #0 !guid !20 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = srem i32 %3, 7
  ret i32 %4
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat !guid !21 {
  ret ptr @0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !22 {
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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !23 {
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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat !guid !24 {
  ret ptr @1
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { allocsize(0) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !{i32 1, !"wchar_size", i32 2}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 1, !"MaxTLSAlign", i32 65536}
!5 = !{!"clang version 21.1.8"}
!6 = !{i64 -2624081020897602054}
!7 = !{}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{i64 7383291119112528047}
!11 = !{i64 4001416940554001468}
!12 = !{i64 -5886161843874963488}
!13 = !{i64 5450256735350794502}
!14 = distinct !{!14, !9}
!15 = !{i64 -2235884286123000622}
!16 = distinct !{!16, !9}
!17 = !{i64 1727066739086522783}
!18 = distinct !{!18, !9}
!19 = distinct !{!19, !9}
!20 = !{i64 5675543174240272392}
!21 = !{i64 -2737992687029287256}
!22 = !{i64 3267398248104778570}
!23 = !{i64 4531308752831133499}
!24 = !{i64 -2414486288874940241}
