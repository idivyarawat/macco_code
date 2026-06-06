; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco__pmtgz8n\input.ll'
source_filename = "benchmarks\\separate-chaining.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { i32, [20 x i8] }
%1 = type { %0, ptr }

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
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat !guid !6 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = bitcast i32 0 to i32
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.va_start.p0(ptr %6)
  %8 = load ptr, ptr %6, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = call i32 @_vsprintf_l(ptr noundef %10, ptr noundef %9, ptr noundef null, ptr noundef %8)
  store i32 %11, ptr %5, align 4
  call void @llvm.va_end.p0(ptr %6)
  %12 = load i32, ptr %5, align 4
  ret i32 %12
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat !guid !7 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = bitcast i32 0 to i32
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = call i32 @_vsnprintf_l(ptr noundef %10, i64 noundef -1, ptr noundef %9, ptr noundef null, ptr noundef %8)
  ret i32 %11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat !guid !8 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = bitcast i32 0 to i32
  store ptr %2, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  call void @llvm.va_start.p0(ptr %8)
  %10 = load ptr, ptr %8, align 8
  %11 = load ptr, ptr %4, align 8
  %12 = load i64, ptr %5, align 8
  %13 = load ptr, ptr %6, align 8
  %14 = call i32 @_vsnprintf(ptr noundef %13, i64 noundef %12, ptr noundef %11, ptr noundef %10)
  store i32 %14, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  %15 = load i32, ptr %7, align 4
  ret i32 %15
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !9 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load i64, ptr %7, align 8
  %13 = load ptr, ptr %8, align 8
  %14 = call i32 @_vsnprintf_l(ptr noundef %13, i64 noundef %12, ptr noundef %11, ptr noundef null, ptr noundef %10)
  ret i32 %14
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !guid !10 {
  %1 = alloca [7 x ptr], align 16
  %2 = alloca %0, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca %0, align 4
  %7 = bitcast i32 0 to i32
  store i32 0, ptr %3, align 4
  br label %8

8:                                                ; preds = %15, %0
  %9 = load i32, ptr %3, align 4
  %10 = icmp sle i32 %9, 6
  br i1 %10, label %11, label %18, !structurizecfg.uniform !11

11:                                               ; preds = %8
  %12 = load i32, ptr %3, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [7 x ptr], ptr %1, i64 0, i64 %13
  store ptr null, ptr %14, align 8
  br label %15, !structurizecfg.uniform !11

15:                                               ; preds = %11
  %16 = load i32, ptr %3, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, ptr %3, align 4
  br label %8, !llvm.loop !12, !structurizecfg.uniform !11

18:                                               ; preds = %8
  br label %19

19:                                               ; preds = %60, %18
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@")
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@")
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@")
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@")
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07LBHMJPBA@5?4Exit?6?$AA@")
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %27 = load i32, ptr %5, align 4
  switch i32 %27, label %28 [
    i32 1, label %29
    i32 2, label %38
    i32 3, label %52
    i32 4, label %57
    i32 5, label %59
  ], !structurizecfg.uniform !11

28:                                               ; preds = %19
  br label %60, !structurizecfg.uniform !11

29:                                               ; preds = %19
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %31 = getelementptr inbounds nuw %0, ptr %2, i32 0, i32 0
  %32 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %31)
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %34 = getelementptr inbounds nuw %0, ptr %2, i32 0, i32 1
  %35 = getelementptr inbounds [20 x i8], ptr %34, i64 0, i64 0
  %36 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %35)
  %37 = getelementptr inbounds [7 x ptr], ptr %1, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %2, i64 24, i1 false)
  call void @insert(ptr noundef %6, ptr noundef %37)
  br label %60, !structurizecfg.uniform !11

38:                                               ; preds = %19
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %40 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %41 = getelementptr inbounds [7 x ptr], ptr %1, i64 0, i64 0
  %42 = load i32, ptr %4, align 4
  %43 = call i32 @search(i32 noundef %42, ptr noundef %41)
  store i32 %43, ptr %3, align 4
  %44 = load i32, ptr %3, align 4
  %45 = icmp eq i32 %44, -1
  br i1 %45, label %46, label %48, !structurizecfg.uniform !11

46:                                               ; preds = %38
  %47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %51, !structurizecfg.uniform !11

48:                                               ; preds = %38
  %49 = load i32, ptr %3, align 4
  %50 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@", i32 noundef %49)
  br label %51, !structurizecfg.uniform !11

51:                                               ; preds = %48, %46
  br label %60, !structurizecfg.uniform !11

52:                                               ; preds = %19
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@")
  %54 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %55 = getelementptr inbounds [7 x ptr], ptr %1, i64 0, i64 0
  %56 = load i32, ptr %4, align 4
  call void @del(i32 noundef %56, ptr noundef %55)
  br label %60, !structurizecfg.uniform !11

57:                                               ; preds = %19
  %58 = getelementptr inbounds [7 x ptr], ptr %1, i64 0, i64 0
  call void @displayTable(ptr noundef %58)
  br label %60, !structurizecfg.uniform !11

59:                                               ; preds = %19
  ret i32 0

60:                                               ; preds = %28, %57, %52, %51, %29
  br label %19, !structurizecfg.uniform !11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat !guid !14 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %6 = load ptr, ptr %4, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = call ptr @__acrt_iob_func(i32 noundef 1)
  %9 = call i32 @_vfprintf_l(ptr noundef %8, ptr noundef %7, ptr noundef null, ptr noundef %6)
  store i32 %9, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %10 = load i32, ptr %3, align 4
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat !guid !15 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %6 = load ptr, ptr %4, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = call ptr @__acrt_iob_func(i32 noundef 0)
  %9 = call i32 @_vfscanf_l(ptr noundef %8, ptr noundef %7, ptr noundef null, ptr noundef %6)
  store i32 %9, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %10 = load i32, ptr %3, align 4
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(ptr noundef %0, ptr noundef %1) #0 !guid !16 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = bitcast i32 0 to i32
  store ptr %1, ptr %3, align 8
  %8 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 0
  %9 = load i32, ptr %8, align 4
  store i32 %9, ptr %5, align 4
  %10 = load ptr, ptr %3, align 8
  %11 = load i32, ptr %5, align 4
  %12 = call i32 @search(i32 noundef %11, ptr noundef %10)
  %13 = icmp ne i32 %12, -1
  br i1 %13, label %14, label %16, !structurizecfg.uniform !11

14:                                               ; preds = %2
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@")
  br label %34, !structurizecfg.uniform !11

16:                                               ; preds = %2
  %17 = load i32, ptr %5, align 4
  %18 = call i32 @hash(i32 noundef %17)
  store i32 %18, ptr %4, align 4
  %19 = call noalias ptr @malloc(i64 noundef 32) #5
  store ptr %19, ptr %6, align 8
  %20 = load ptr, ptr %6, align 8
  %21 = getelementptr inbounds nuw %1, ptr %20, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %21, ptr align 4 %0, i64 24, i1 false)
  %22 = load ptr, ptr %3, align 8
  %23 = load i32, ptr %4, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds ptr, ptr %22, i64 %24
  %26 = load ptr, ptr %25, align 8
  %27 = load ptr, ptr %6, align 8
  %28 = getelementptr inbounds nuw %1, ptr %27, i32 0, i32 1
  store ptr %26, ptr %28, align 8
  %29 = load ptr, ptr %6, align 8
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %4, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds ptr, ptr %30, i64 %32
  store ptr %29, ptr %33, align 8
  br label %34, !structurizecfg.uniform !11

34:                                               ; preds = %16, %14
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @search(i32 noundef %0, ptr noundef %1) #0 !guid !17 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = bitcast i32 0 to i32
  store ptr %1, ptr %4, align 8
  store i32 %0, ptr %5, align 4
  %9 = load i32, ptr %5, align 4
  %10 = call i32 @hash(i32 noundef %9)
  store i32 %10, ptr %6, align 4
  %11 = load ptr, ptr %4, align 8
  %12 = load i32, ptr %6, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds ptr, ptr %11, i64 %13
  %15 = load ptr, ptr %14, align 8
  store ptr %15, ptr %7, align 8
  br label %16

16:                                               ; preds = %37, %2
  %17 = load ptr, ptr %7, align 8
  %18 = icmp ne ptr %17, null
  br i1 %18, label %19, label %41, !structurizecfg.uniform !11

19:                                               ; preds = %16
  %20 = load ptr, ptr %7, align 8
  %21 = getelementptr inbounds nuw %1, ptr %20, i32 0, i32 0
  %22 = getelementptr inbounds nuw %0, ptr %21, i32 0, i32 0
  %23 = load i32, ptr %22, align 8
  %24 = load i32, ptr %5, align 4
  %25 = icmp eq i32 %23, %24
  br i1 %25, label %26, label %37, !structurizecfg.uniform !11

26:                                               ; preds = %19
  %27 = load ptr, ptr %7, align 8
  %28 = getelementptr inbounds nuw %1, ptr %27, i32 0, i32 0
  %29 = getelementptr inbounds nuw %0, ptr %28, i32 0, i32 1
  %30 = getelementptr inbounds [20 x i8], ptr %29, i64 0, i64 0
  %31 = load ptr, ptr %7, align 8
  %32 = getelementptr inbounds nuw %1, ptr %31, i32 0, i32 0
  %33 = getelementptr inbounds nuw %0, ptr %32, i32 0, i32 0
  %34 = load i32, ptr %33, align 8
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@", i32 noundef %34, ptr noundef %30)
  %36 = load i32, ptr %6, align 4
  store i32 %36, ptr %3, align 4
  br label %42, !structurizecfg.uniform !11

37:                                               ; preds = %19
  %38 = load ptr, ptr %7, align 8
  %39 = getelementptr inbounds nuw %1, ptr %38, i32 0, i32 1
  %40 = load ptr, ptr %39, align 8
  store ptr %40, ptr %7, align 8
  br label %16, !llvm.loop !18, !structurizecfg.uniform !11

41:                                               ; preds = %16
  store i32 -1, ptr %3, align 4
  br label %42, !structurizecfg.uniform !11

42:                                               ; preds = %41, %26
  %43 = load i32, ptr %3, align 4
  ret i32 %43
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @del(i32 noundef %0, ptr noundef %1) #0 !guid !19 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = bitcast i32 0 to i32
  store ptr %1, ptr %3, align 8
  store i32 %0, ptr %4, align 4
  %9 = load i32, ptr %4, align 4
  %10 = call i32 @hash(i32 noundef %9)
  store i32 %10, ptr %5, align 4
  %11 = load ptr, ptr %3, align 8
  %12 = load i32, ptr %5, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds ptr, ptr %11, i64 %13
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %20, !structurizecfg.uniform !11

17:                                               ; preds = %2
  %18 = load i32, ptr %4, align 4
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %18)
  br label %86, !structurizecfg.uniform !11

20:                                               ; preds = %2
  %21 = load ptr, ptr %3, align 8
  %22 = load i32, ptr %5, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds ptr, ptr %21, i64 %23
  %25 = load ptr, ptr %24, align 8
  %26 = getelementptr inbounds nuw %1, ptr %25, i32 0, i32 0
  %27 = getelementptr inbounds nuw %0, ptr %26, i32 0, i32 0
  %28 = load i32, ptr %27, align 8
  %29 = load i32, ptr %4, align 4
  %30 = icmp eq i32 %28, %29
  br i1 %30, label %31, label %49, !structurizecfg.uniform !11

31:                                               ; preds = %20
  %32 = load ptr, ptr %3, align 8
  %33 = load i32, ptr %5, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds ptr, ptr %32, i64 %34
  %36 = load ptr, ptr %35, align 8
  store ptr %36, ptr %6, align 8
  %37 = load ptr, ptr %3, align 8
  %38 = load i32, ptr %5, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds ptr, ptr %37, i64 %39
  %41 = load ptr, ptr %40, align 8
  %42 = getelementptr inbounds nuw %1, ptr %41, i32 0, i32 1
  %43 = load ptr, ptr %42, align 8
  %44 = load ptr, ptr %3, align 8
  %45 = load i32, ptr %5, align 4
  %46 = sext i32 %45 to i64
  %47 = getelementptr inbounds ptr, ptr %44, i64 %46
  store ptr %43, ptr %47, align 8
  %48 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %48)
  br label %86, !structurizecfg.uniform !11

49:                                               ; preds = %20
  %50 = load ptr, ptr %3, align 8
  %51 = load i32, ptr %5, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds ptr, ptr %50, i64 %52
  %54 = load ptr, ptr %53, align 8
  store ptr %54, ptr %7, align 8
  br label %55, !structurizecfg.uniform !11

55:                                               ; preds = %79, %49
  %56 = load ptr, ptr %7, align 8
  %57 = getelementptr inbounds nuw %1, ptr %56, i32 0, i32 1
  %58 = load ptr, ptr %57, align 8
  %59 = icmp ne ptr %58, null
  br i1 %59, label %60, label %83, !structurizecfg.uniform !11

60:                                               ; preds = %55
  %61 = load ptr, ptr %7, align 8
  %62 = getelementptr inbounds nuw %1, ptr %61, i32 0, i32 1
  %63 = load ptr, ptr %62, align 8
  %64 = getelementptr inbounds nuw %1, ptr %63, i32 0, i32 0
  %65 = getelementptr inbounds nuw %0, ptr %64, i32 0, i32 0
  %66 = load i32, ptr %65, align 8
  %67 = load i32, ptr %4, align 4
  %68 = icmp eq i32 %66, %67
  br i1 %68, label %69, label %79, !structurizecfg.uniform !11

69:                                               ; preds = %60
  %70 = load ptr, ptr %7, align 8
  %71 = getelementptr inbounds nuw %1, ptr %70, i32 0, i32 1
  %72 = load ptr, ptr %71, align 8
  store ptr %72, ptr %6, align 8
  %73 = load ptr, ptr %6, align 8
  %74 = getelementptr inbounds nuw %1, ptr %73, i32 0, i32 1
  %75 = load ptr, ptr %74, align 8
  %76 = load ptr, ptr %7, align 8
  %77 = getelementptr inbounds nuw %1, ptr %76, i32 0, i32 1
  store ptr %75, ptr %77, align 8
  %78 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %78)
  br label %86, !structurizecfg.uniform !11

79:                                               ; preds = %60
  %80 = load ptr, ptr %7, align 8
  %81 = getelementptr inbounds nuw %1, ptr %80, i32 0, i32 1
  %82 = load ptr, ptr %81, align 8
  store ptr %82, ptr %7, align 8
  br label %55, !llvm.loop !20, !structurizecfg.uniform !11

83:                                               ; preds = %55
  %84 = load i32, ptr %4, align 4
  %85 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %84)
  br label %86, !structurizecfg.uniform !11

86:                                               ; preds = %83, %69, %31, %17
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayTable(ptr noundef %0) #0 !guid !21 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %3, align 4
  br label %6

6:                                                ; preds = %43, %1
  %7 = load i32, ptr %3, align 4
  %8 = icmp slt i32 %7, 7
  br i1 %8, label %9, label %46, !structurizecfg.uniform !11

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@", i32 noundef %10)
  %12 = load ptr, ptr %2, align 8
  %13 = load i32, ptr %3, align 4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds ptr, ptr %12, i64 %14
  %16 = load ptr, ptr %15, align 8
  %17 = icmp ne ptr %16, null
  br i1 %17, label %19, label %18, !structurizecfg.uniform !11

18:                                               ; preds = %9
  br label %42, !structurizecfg.uniform !11

19:                                               ; preds = %9
  %20 = load ptr, ptr %2, align 8
  %21 = load i32, ptr %3, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds ptr, ptr %20, i64 %22
  %24 = load ptr, ptr %23, align 8
  store ptr %24, ptr %4, align 8
  br label %25, !structurizecfg.uniform !11

25:                                               ; preds = %28, %19
  %26 = load ptr, ptr %4, align 8
  %27 = icmp ne ptr %26, null
  br i1 %27, label %28, label %41, !structurizecfg.uniform !11

28:                                               ; preds = %25
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds nuw %1, ptr %29, i32 0, i32 0
  %31 = getelementptr inbounds nuw %0, ptr %30, i32 0, i32 1
  %32 = getelementptr inbounds [20 x i8], ptr %31, i64 0, i64 0
  %33 = load ptr, ptr %4, align 8
  %34 = getelementptr inbounds nuw %1, ptr %33, i32 0, i32 0
  %35 = getelementptr inbounds nuw %0, ptr %34, i32 0, i32 0
  %36 = load i32, ptr %35, align 8
  %37 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@", i32 noundef %36, ptr noundef %32)
  %38 = load ptr, ptr %4, align 8
  %39 = getelementptr inbounds nuw %1, ptr %38, i32 0, i32 1
  %40 = load ptr, ptr %39, align 8
  store ptr %40, ptr %4, align 8
  br label %25, !llvm.loop !22, !structurizecfg.uniform !11

41:                                               ; preds = %25
  br label %42, !structurizecfg.uniform !11

42:                                               ; preds = %18, %41
  br label %43, !structurizecfg.uniform !11

43:                                               ; preds = %42
  %44 = load i32, ptr %3, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %3, align 4
  br label %6, !llvm.loop !23, !structurizecfg.uniform !11

46:                                               ; preds = %6
  %47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hash(i32 noundef %0) #0 !guid !24 {
  %2 = alloca i32, align 4
  %3 = bitcast i32 0 to i32
  store i32 %0, ptr %2, align 4
  %4 = load i32, ptr %2, align 4
  %5 = srem i32 %4, 7
  ret i32 %5
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !25 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load ptr, ptr %7, align 8
  %13 = load ptr, ptr %8, align 8
  %14 = call i32 @_vsnprintf_l(ptr noundef %13, i64 noundef -1, ptr noundef %12, ptr noundef %11, ptr noundef %10)
  ret i32 %14
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat !guid !26 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = bitcast i32 0 to i32
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %15 = load ptr, ptr %6, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = load ptr, ptr %8, align 8
  %18 = load i64, ptr %9, align 8
  %19 = load ptr, ptr %10, align 8
  %20 = call ptr @__local_stdio_printf_options()
  %21 = load i64, ptr %20, align 8
  %22 = or i64 %21, 1
  %23 = call i32 @__stdio_common_vsprintf(i64 noundef %22, ptr noundef %19, i64 noundef %18, ptr noundef %17, ptr noundef %16, ptr noundef %15)
  store i32 %23, ptr %11, align 4
  %24 = load i32, ptr %11, align 4
  %25 = icmp slt i32 %24, 0
  br i1 %25, label %26, label %27, !structurizecfg.uniform !11

26:                                               ; preds = %5
  store i32 -1, ptr %13, align 4
  br label %30, !structurizecfg.uniform !11

27:                                               ; preds = %5
  %28 = load i32, ptr %11, align 4
  store i32 %28, ptr %12, align 4
  %29 = load i32, ptr %12, align 4
  store i32 %29, ptr %13, align 4
  br label %30, !structurizecfg.uniform !11

30:                                               ; preds = %27, %26
  %31 = load i32, ptr %13, align 4
  ret i32 %31
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat !guid !27 {
  %1 = bitcast i32 0 to i32
  ret ptr @0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !28 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load ptr, ptr %7, align 8
  %13 = load ptr, ptr %8, align 8
  %14 = call ptr @__local_stdio_printf_options()
  %15 = load i64, ptr %14, align 8
  %16 = call i32 @__stdio_common_vfprintf(i64 noundef %15, ptr noundef %13, ptr noundef %12, ptr noundef %11, ptr noundef %10)
  ret i32 %16
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !29 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load ptr, ptr %7, align 8
  %13 = load ptr, ptr %8, align 8
  %14 = call ptr @__local_stdio_scanf_options()
  %15 = load i64, ptr %14, align 8
  %16 = call i32 @__stdio_common_vfscanf(i64 noundef %15, ptr noundef %13, ptr noundef %12, ptr noundef %11, ptr noundef %10)
  ret i32 %16
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat !guid !30 {
  %1 = bitcast i32 0 to i32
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
!6 = !{i64 -2178657047614540164}
!7 = !{i64 -6033521565664902890}
!8 = !{i64 1240600777177905098}
!9 = !{i64 5230459023540845933}
!10 = !{i64 -2624081020897602054}
!11 = !{}
!12 = distinct !{!12, !13}
!13 = !{!"llvm.loop.mustprogress"}
!14 = !{i64 7383291119112528047}
!15 = !{i64 4001416940554001468}
!16 = !{i64 -5886161843874963488}
!17 = !{i64 5450256735350794502}
!18 = distinct !{!18, !13}
!19 = !{i64 -2235884286123000622}
!20 = distinct !{!20, !13}
!21 = !{i64 1727066739086522783}
!22 = distinct !{!22, !13}
!23 = distinct !{!23, !13}
!24 = !{i64 5675543174240272392}
!25 = !{i64 4600520502581911801}
!26 = !{i64 1897431810639763529}
!27 = !{i64 -2737992687029287256}
!28 = !{i64 3267398248104778570}
!29 = !{i64 4531308752831133499}
!30 = !{i64 -2414486288874940241}
