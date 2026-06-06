; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_iig0ubsy\input.ll'
source_filename = "benchmarks\\separate-chaining.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.student = type { i32, [20 x i8] }
%struct.Node = type { %struct.student, ptr }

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
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [7 x ptr], align 16
  %3 = alloca %struct.student, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %struct.student, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %8

8:                                                ; preds = %15, %0
  %9 = load i32, ptr %4, align 4
  %10 = icmp sle i32 %9, 6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 2, i32 0, i64 -1)
  br i1 %10, label %11, label %18

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [7 x ptr], ptr %2, i64 0, i64 %13
  store ptr null, ptr %14, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br label %15

15:                                               ; preds = %11
  %16 = load i32, ptr %4, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 4, i32 0, i64 -1)
  br label %8, !llvm.loop !20

18:                                               ; preds = %8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 5, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %59, %18
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@")
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@")
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@")
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@")
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07LBHMJPBA@5?4Exit?6?$AA@")
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %27 = load i32, ptr %6, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 6, i32 0, i64 -1)
  br label %NodeBlock7

NodeBlock7:                                       ; preds = %19
  %Pivot8 = icmp slt i32 %27, 3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 14, i32 0, i64 -1)
  br i1 %Pivot8, label %NodeBlock, label %NodeBlock5

NodeBlock5:                                       ; preds = %NodeBlock7
  %Pivot6 = icmp slt i32 %27, 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 15, i32 0, i64 -1)
  br i1 %Pivot6, label %51, label %NodeBlock3

NodeBlock3:                                       ; preds = %NodeBlock5
  %Pivot4 = icmp slt i32 %27, 5
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  br i1 %Pivot4, label %56, label %LeafBlock1

LeafBlock1:                                       ; preds = %NodeBlock3
  %SwitchLeaf2 = icmp eq i32 %27, 5
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 17, i32 0, i64 -1)
  br i1 %SwitchLeaf2, label %58, label %._crit_edge

NodeBlock:                                        ; preds = %NodeBlock7
  %Pivot = icmp slt i32 %27, 2
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 18, i32 0, i64 -1)
  br i1 %Pivot, label %LeafBlock, label %37

LeafBlock:                                        ; preds = %NodeBlock
  %SwitchLeaf = icmp eq i32 %27, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 19, i32 0, i64 -1)
  br i1 %SwitchLeaf, label %28, label %._crit_edge

._crit_edge:                                      ; preds = %LeafBlock1, %LeafBlock
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br label %59

28:                                               ; preds = %LeafBlock
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %30 = getelementptr inbounds nuw %struct.student, ptr %3, i32 0, i32 0
  %31 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %30)
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %33 = getelementptr inbounds nuw %struct.student, ptr %3, i32 0, i32 1
  %34 = getelementptr inbounds nuw [20 x i8], ptr %33, i64 0, i64 0
  %35 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %34)
  %36 = getelementptr inbounds nuw [7 x ptr], ptr %2, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 4 %3, i64 24, i1 false)
  call void @insert(ptr noundef %7, ptr noundef %36)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 21, i32 0, i64 -1)
  br label %59

37:                                               ; preds = %NodeBlock
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %39 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %40 = getelementptr inbounds nuw [7 x ptr], ptr %2, i64 0, i64 0
  %41 = load i32, ptr %5, align 4
  %42 = call i32 @search(i32 noundef %41, ptr noundef %40)
  store i32 %42, ptr %4, align 4
  %43 = load i32, ptr %4, align 4
  %44 = icmp eq i32 %43, -1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 27, i32 0, i64 -1)
  br i1 %44, label %45, label %47

45:                                               ; preds = %37
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 31, i32 0, i64 -1)
  br label %50

47:                                               ; preds = %37
  %48 = load i32, ptr %4, align 4
  %49 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@", i32 noundef %48)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 33, i32 0, i64 -1)
  br label %50

50:                                               ; preds = %47, %45
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 35, i32 0, i64 -1)
  br label %59

51:                                               ; preds = %NodeBlock5
  %52 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@")
  %53 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %54 = getelementptr inbounds nuw [7 x ptr], ptr %2, i64 0, i64 0
  %55 = load i32, ptr %5, align 4
  call void @del(i32 noundef %55, ptr noundef %54)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 36, i32 0, i64 -1)
  br label %59

56:                                               ; preds = %NodeBlock3
  %57 = getelementptr inbounds nuw [7 x ptr], ptr %2, i64 0, i64 0
  call void @displayTable(ptr noundef %57)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 40, i32 0, i64 -1)
  br label %59

58:                                               ; preds = %LeafBlock1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 42, i32 0, i64 -1)
  ret i32 0

59:                                               ; preds = %._crit_edge, %56, %51, %50, %28
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 43, i32 0, i64 -1)
  br label %19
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

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  %8 = getelementptr inbounds nuw %struct.student, ptr %0, i32 0, i32 0
  %9 = load i32, ptr %8, align 4
  store i32 %9, ptr %6, align 4
  %10 = load ptr, ptr %3, align 8
  %11 = load i32, ptr %6, align 4
  %12 = call i32 @search(i32 noundef %11, ptr noundef %10)
  %13 = icmp ne i32 %12, -1
  call void @llvm.pseudoprobe(i64 -5886161843874963488, i64 1, i32 0, i64 -1)
  br i1 %13, label %14, label %16

14:                                               ; preds = %2
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@")
  call void @llvm.pseudoprobe(i64 -5886161843874963488, i64 3, i32 0, i64 -1)
  br label %34

16:                                               ; preds = %2
  %17 = load i32, ptr %6, align 4
  %18 = call i32 @hash(i32 noundef %17)
  store i32 %18, ptr %5, align 4
  %19 = call noalias ptr @malloc(i64 noundef 32) #6
  store ptr %19, ptr %7, align 8
  %20 = load ptr, ptr %7, align 8
  %21 = getelementptr inbounds nuw %struct.Node, ptr %20, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %21, ptr align 4 %0, i64 24, i1 false)
  %22 = load ptr, ptr %3, align 8
  %23 = load i32, ptr %5, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds ptr, ptr %22, i64 %24
  %26 = load ptr, ptr %25, align 8
  %27 = load ptr, ptr %7, align 8
  %28 = getelementptr inbounds nuw %struct.Node, ptr %27, i32 0, i32 1
  store ptr %26, ptr %28, align 8
  %29 = load ptr, ptr %7, align 8
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %5, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds ptr, ptr %30, i64 %32
  store ptr %29, ptr %33, align 8
  call void @llvm.pseudoprobe(i64 -5886161843874963488, i64 5, i32 0, i64 -1)
  br label %34

34:                                               ; preds = %16, %14
  call void @llvm.pseudoprobe(i64 -5886161843874963488, i64 8, i32 0, i64 -1)
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @search(i32 noundef %0, ptr noundef %1) #0 {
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
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 1, i32 0, i64 -1)
  br label %15

15:                                               ; preds = %36, %2
  %16 = load ptr, ptr %7, align 8
  %17 = icmp ne ptr %16, null
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 3, i32 0, i64 -1)
  br i1 %17, label %18, label %loop.exit.guard

18:                                               ; preds = %15
  %19 = load ptr, ptr %7, align 8
  %20 = getelementptr inbounds nuw %struct.Node, ptr %19, i32 0, i32 0
  %21 = getelementptr inbounds nuw %struct.student, ptr %20, i32 0, i32 0
  %22 = load i32, ptr %21, align 8
  %23 = load i32, ptr %5, align 4
  %24 = icmp eq i32 %22, %23
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 4, i32 0, i64 -1)
  br i1 %24, label %loop.exit.guard, label %36

25:                                               ; preds = %loop.exit.guard
  %26 = load ptr, ptr %7, align 8
  %27 = getelementptr inbounds nuw %struct.Node, ptr %26, i32 0, i32 0
  %28 = getelementptr inbounds nuw %struct.student, ptr %27, i32 0, i32 1
  %29 = getelementptr inbounds nuw [20 x i8], ptr %28, i64 0, i64 0
  %30 = load ptr, ptr %7, align 8
  %31 = getelementptr inbounds nuw %struct.Node, ptr %30, i32 0, i32 0
  %32 = getelementptr inbounds nuw %struct.student, ptr %31, i32 0, i32 0
  %33 = load i32, ptr %32, align 8
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@", i32 noundef %33, ptr noundef %29)
  %35 = load i32, ptr %6, align 4
  store i32 %35, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 5, i32 0, i64 -1)
  br label %41

36:                                               ; preds = %18
  %37 = load ptr, ptr %7, align 8
  %38 = getelementptr inbounds nuw %struct.Node, ptr %37, i32 0, i32 1
  %39 = load ptr, ptr %38, align 8
  store ptr %39, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 7, i32 0, i64 -1)
  br label %15, !llvm.loop !22

40:                                               ; preds = %loop.exit.guard
  store i32 -1, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 8, i32 0, i64 -1)
  br label %41

41:                                               ; preds = %40, %25
  %42 = load i32, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 5450256735350794502, i64 9, i32 0, i64 -1)
  ret i32 %42

loop.exit.guard:                                  ; preds = %18, %15
  %Guard. = phi i1 [ true, %15 ], [ false, %18 ]
  br i1 %Guard., label %40, label %25
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @del(i32 noundef %0, ptr noundef %1) #0 {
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
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 1, i32 0, i64 -1)
  br i1 %15, label %16, label %19

16:                                               ; preds = %2
  %17 = load i32, ptr %4, align 4
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %17)
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 3, i32 0, i64 -1)
  br label %85

19:                                               ; preds = %2
  %20 = load ptr, ptr %3, align 8
  %21 = load i32, ptr %5, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds ptr, ptr %20, i64 %22
  %24 = load ptr, ptr %23, align 8
  %25 = getelementptr inbounds nuw %struct.Node, ptr %24, i32 0, i32 0
  %26 = getelementptr inbounds nuw %struct.student, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 8
  %28 = load i32, ptr %4, align 4
  %29 = icmp eq i32 %27, %28
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 5, i32 0, i64 -1)
  br i1 %29, label %30, label %48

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
  %41 = getelementptr inbounds nuw %struct.Node, ptr %40, i32 0, i32 1
  %42 = load ptr, ptr %41, align 8
  %43 = load ptr, ptr %3, align 8
  %44 = load i32, ptr %5, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds ptr, ptr %43, i64 %45
  store ptr %42, ptr %46, align 8
  %47 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %47)
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 6, i32 0, i64 -1)
  br label %85

48:                                               ; preds = %19
  %49 = load ptr, ptr %3, align 8
  %50 = load i32, ptr %5, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds ptr, ptr %49, i64 %51
  %53 = load ptr, ptr %52, align 8
  store ptr %53, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 8, i32 0, i64 -1)
  br label %54

54:                                               ; preds = %78, %48
  %55 = load ptr, ptr %7, align 8
  %56 = getelementptr inbounds nuw %struct.Node, ptr %55, i32 0, i32 1
  %57 = load ptr, ptr %56, align 8
  %58 = icmp ne ptr %57, null
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 9, i32 0, i64 -1)
  br i1 %58, label %59, label %loop.exit.guard

59:                                               ; preds = %54
  %60 = load ptr, ptr %7, align 8
  %61 = getelementptr inbounds nuw %struct.Node, ptr %60, i32 0, i32 1
  %62 = load ptr, ptr %61, align 8
  %63 = getelementptr inbounds nuw %struct.Node, ptr %62, i32 0, i32 0
  %64 = getelementptr inbounds nuw %struct.student, ptr %63, i32 0, i32 0
  %65 = load i32, ptr %64, align 8
  %66 = load i32, ptr %4, align 4
  %67 = icmp eq i32 %65, %66
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 10, i32 0, i64 -1)
  br i1 %67, label %loop.exit.guard, label %78

68:                                               ; preds = %loop.exit.guard
  %69 = load ptr, ptr %7, align 8
  %70 = getelementptr inbounds nuw %struct.Node, ptr %69, i32 0, i32 1
  %71 = load ptr, ptr %70, align 8
  store ptr %71, ptr %6, align 8
  %72 = load ptr, ptr %6, align 8
  %73 = getelementptr inbounds nuw %struct.Node, ptr %72, i32 0, i32 1
  %74 = load ptr, ptr %73, align 8
  %75 = load ptr, ptr %7, align 8
  %76 = getelementptr inbounds nuw %struct.Node, ptr %75, i32 0, i32 1
  store ptr %74, ptr %76, align 8
  %77 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %77)
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 11, i32 0, i64 -1)
  br label %85

78:                                               ; preds = %59
  %79 = load ptr, ptr %7, align 8
  %80 = getelementptr inbounds nuw %struct.Node, ptr %79, i32 0, i32 1
  %81 = load ptr, ptr %80, align 8
  store ptr %81, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 13, i32 0, i64 -1)
  br label %54, !llvm.loop !23

82:                                               ; preds = %loop.exit.guard
  %83 = load i32, ptr %4, align 4
  %84 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %83)
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 14, i32 0, i64 -1)
  br label %85

85:                                               ; preds = %82, %68, %30, %16
  call void @llvm.pseudoprobe(i64 -2235884286123000622, i64 16, i32 0, i64 -1)
  ret void

loop.exit.guard:                                  ; preds = %59, %54
  %Guard. = phi i1 [ true, %54 ], [ false, %59 ]
  br i1 %Guard., label %82, label %68
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayTable(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 1, i32 0, i64 -1)
  br label %5

5:                                                ; preds = %41, %1
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 7
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 2, i32 0, i64 -1)
  br i1 %7, label %8, label %44

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@", i32 noundef %9)
  %11 = load ptr, ptr %2, align 8
  %12 = load i32, ptr %3, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds ptr, ptr %11, i64 %13
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 3, i32 0, i64 -1)
  br i1 %16, label %17, label %._crit_edge

._crit_edge:                                      ; preds = %8
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 5, i32 0, i64 -1)
  br label %40

17:                                               ; preds = %8
  %18 = load ptr, ptr %2, align 8
  %19 = load i32, ptr %3, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds ptr, ptr %18, i64 %20
  %22 = load ptr, ptr %21, align 8
  store ptr %22, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 6, i32 0, i64 -1)
  br label %23

23:                                               ; preds = %26, %17
  %24 = load ptr, ptr %4, align 8
  %25 = icmp ne ptr %24, null
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 7, i32 0, i64 -1)
  br i1 %25, label %26, label %39

26:                                               ; preds = %23
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds nuw %struct.Node, ptr %27, i32 0, i32 0
  %29 = getelementptr inbounds nuw %struct.student, ptr %28, i32 0, i32 1
  %30 = getelementptr inbounds nuw [20 x i8], ptr %29, i64 0, i64 0
  %31 = load ptr, ptr %4, align 8
  %32 = getelementptr inbounds nuw %struct.Node, ptr %31, i32 0, i32 0
  %33 = getelementptr inbounds nuw %struct.student, ptr %32, i32 0, i32 0
  %34 = load i32, ptr %33, align 8
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@", i32 noundef %34, ptr noundef %30)
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds nuw %struct.Node, ptr %36, i32 0, i32 1
  %38 = load ptr, ptr %37, align 8
  store ptr %38, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 8, i32 0, i64 -1)
  br label %23, !llvm.loop !24

39:                                               ; preds = %23
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 10, i32 0, i64 -1)
  br label %40

40:                                               ; preds = %._crit_edge, %39
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 11, i32 0, i64 -1)
  br label %41

41:                                               ; preds = %40
  %42 = load i32, ptr %3, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, ptr %3, align 4
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 12, i32 0, i64 -1)
  br label %5, !llvm.loop !25

44:                                               ; preds = %5
  %45 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 1727066739086522783, i64 13, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local range(i32 -6, 7) i32 @hash(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = srem i32 %3, 7
  call void @llvm.pseudoprobe(i64 5675543174240272392, i64 1, i32 0, i64 -1)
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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #5

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #6 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\separate-chaining.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2624081020897602054, i64 5911475120905260, !"main"}
!9 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!10 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!11 = !{i64 -5886161843874963488, i64 1125971654493202, !"insert"}
!12 = !{i64 5450256735350794502, i64 563088523604149, !"search"}
!13 = !{i64 -2235884286123000622, i64 1407615728149169, !"del"}
!14 = !{i64 1727066739086522783, i64 844650628324895, !"displayTable"}
!15 = !{i64 5675543174240272392, i64 4294967295, !"hash"}
!16 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!17 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!18 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!19 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!20 = distinct !{!20, !21}
!21 = !{!"llvm.loop.mustprogress"}
!22 = distinct !{!22, !21}
!23 = distinct !{!23, !21}
!24 = distinct !{!24, !21}
!25 = distinct !{!25, !21}
