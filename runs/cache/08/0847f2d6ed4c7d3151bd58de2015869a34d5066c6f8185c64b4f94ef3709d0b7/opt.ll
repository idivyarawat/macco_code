; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_2f2gxpjj\input.ll'
source_filename = "benchmarks\\linear-probing.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.Record = type { %struct.student, i32 }
%struct.student = type { i32, [20 x i8] }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@" = comdat any

$"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@" = comdat any

$"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@" = comdat any

$"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@" = comdat any

$"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@" = comdat any

$"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" = comdat any

$"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = comdat any

$"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" = comdat any

$"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" = comdat any

$"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@" = comdat any

$"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@" = comdat any

$"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@" = comdat any

$"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@" = comdat any

$"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" = comdat any

$"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" = comdat any

$"??_C@_08KDDHGFLF@Deleted?6?$AA@" = comdat any

$"??_C@_06HMIKAKIK@Empty?6?$AA@" = comdat any

@"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"1. Insert a record\0A\00", comdat, align 1
@"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"2. Search a record\0A\00", comdat, align 1
@"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"3. Delete a record\0A\00", comdat, align 1
@"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"4. Display table\0A\00", comdat, align 1
@"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"5. Exit\0A\00", comdat, align 1
@"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Enter your choice\0A\00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter studentId  : \00", comdat, align 1
@"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Enter student name : \00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Enter a key to be searched : \00", comdat, align 1
@"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Key not found\0A\00", comdat, align 1
@"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"Key found at index %d\0A\00", comdat, align 1
@"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [6 x i8] c"%d %s\00", comdat, align 1
@"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"Enter a key to be deleted\0A\00", comdat, align 1
@"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Record inserted\0A\0A\00", comdat, align 1
@"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Duplicate key\0A\0A\00", comdat, align 1
@"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Record can't be inserted : Table overFlow\0A\0A\00", comdat, align 1
@"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"[%d]  : \00", comdat, align 1
@"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Occupied : %d   %s\0A\00", comdat, align 1
@"??_C@_08KDDHGFLF@Deleted?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"Deleted\0A\00", comdat, align 1
@"??_C@_06HMIKAKIK@Empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [7 x i8] c"Empty\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [19 x %struct.Record], align 16
  %3 = alloca %struct.student, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %struct.student, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %4, align 4
  br label %8

8:                                                ; preds = %11, %0
  %9 = phi i32 [ %17, %11 ], [ 0, %0 ]
  %10 = icmp sle i32 %9, 18
  br i1 %10, label %11, label %18

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 %13
  %15 = getelementptr inbounds nuw %struct.Record, ptr %14, i32 0, i32 1
  store i32 0, ptr %15, align 4
  %16 = load i32, ptr %4, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, ptr %4, align 4
  br label %8, !llvm.loop !8

18:                                               ; preds = %8
  br label %19

19:                                               ; preds = %71, %18
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@")
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@")
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@")
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@")
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@")
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %27 = load i32, ptr %6, align 4
  br label %NodeBlock7

NodeBlock7:                                       ; preds = %19
  %Pivot8 = icmp slt i32 %27, 3
  br i1 %Pivot8, label %NodeBlock, label %NodeBlock5

NodeBlock5:                                       ; preds = %NodeBlock7
  %Pivot6 = icmp slt i32 %27, 4
  br i1 %Pivot6, label %63, label %NodeBlock3

NodeBlock3:                                       ; preds = %NodeBlock5
  %Pivot4 = icmp slt i32 %27, 5
  br i1 %Pivot4, label %68, label %LeafBlock1

LeafBlock1:                                       ; preds = %NodeBlock3
  %SwitchLeaf2 = icmp eq i32 %27, 5
  br i1 %SwitchLeaf2, label %70, label %71

NodeBlock:                                        ; preds = %NodeBlock7
  %Pivot = icmp slt i32 %27, 2
  br i1 %Pivot, label %LeafBlock, label %37

LeafBlock:                                        ; preds = %NodeBlock
  %SwitchLeaf = icmp eq i32 %27, 1
  br i1 %SwitchLeaf, label %28, label %71

28:                                               ; preds = %LeafBlock
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %30 = getelementptr inbounds nuw %struct.student, ptr %3, i32 0, i32 0
  %31 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %30)
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %33 = getelementptr inbounds nuw %struct.student, ptr %3, i32 0, i32 1
  %34 = getelementptr inbounds [20 x i8], ptr %33, i64 0, i64 0
  %35 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %34)
  %36 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 4 %3, i64 24, i1 false)
  call void @insert(ptr noundef %7, ptr noundef %36)
  br label %71

37:                                               ; preds = %NodeBlock
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %39 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %40 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  %41 = load i32, ptr %5, align 4
  %42 = call i32 @search(i32 noundef %41, ptr noundef %40)
  store i32 %42, ptr %4, align 4
  %43 = load i32, ptr %4, align 4
  %44 = icmp eq i32 %43, -1
  br i1 %44, label %45, label %47

45:                                               ; preds = %37
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %71

47:                                               ; preds = %37
  %48 = load i32, ptr %4, align 4
  %49 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %48)
  %50 = load i32, ptr %4, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 %51
  %53 = getelementptr inbounds nuw %struct.Record, ptr %52, i32 0, i32 0
  %54 = getelementptr inbounds nuw %struct.student, ptr %53, i32 0, i32 1
  %55 = getelementptr inbounds [20 x i8], ptr %54, i64 0, i64 0
  %56 = load i32, ptr %4, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 %57
  %59 = getelementptr inbounds nuw %struct.Record, ptr %58, i32 0, i32 0
  %60 = getelementptr inbounds nuw %struct.student, ptr %59, i32 0, i32 0
  %61 = load i32, ptr %60, align 4
  %62 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@", i32 noundef %61, ptr noundef %55)
  br label %71

63:                                               ; preds = %NodeBlock5
  %64 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@")
  %65 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %66 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  %67 = load i32, ptr %5, align 4
  call void @del(i32 noundef %67, ptr noundef %66)
  br label %71

68:                                               ; preds = %NodeBlock3
  %69 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  call void @displayTable(ptr noundef %69)
  br label %71

70:                                               ; preds = %LeafBlock1
  ret i32 0

71:                                               ; preds = %LeafBlock1, %LeafBlock, %45, %47, %68, %63, %28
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
define dso_local void @insert(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  %9 = getelementptr inbounds nuw %struct.student, ptr %0, i32 0, i32 0
  %10 = load i32, ptr %9, align 4
  store i32 %10, ptr %8, align 4
  %11 = load i32, ptr %8, align 4
  %12 = call i32 @hash(i32 noundef %11)
  store i32 %12, ptr %7, align 4
  %13 = load i32, ptr %7, align 4
  store i32 %13, ptr %6, align 4
  store i32 1, ptr %5, align 4
  br label %14

14:                                               ; preds = %54, %2
  %15 = phi i32 [ %60, %54 ], [ 1, %2 ]
  %16 = icmp slt i32 %15, 19
  br i1 %16, label %17, label %61

17:                                               ; preds = %14
  %18 = load ptr, ptr %3, align 8
  %19 = load i32, ptr %6, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds %struct.Record, ptr %18, i64 %20
  %22 = getelementptr inbounds nuw %struct.Record, ptr %21, i32 0, i32 1
  %23 = load i32, ptr %22, align 4
  %24 = icmp eq i32 %23, 0
  %25 = load ptr, ptr %3, align 8
  %26 = load i32, ptr %6, align 4
  %27 = sext i32 %26 to i64
  br i1 %24, label %33, label %28

28:                                               ; preds = %17
  %29 = getelementptr inbounds %struct.Record, ptr %25, i64 %27
  %30 = getelementptr inbounds nuw %struct.Record, ptr %29, i32 0, i32 1
  %31 = load i32, ptr %30, align 4
  %32 = icmp eq i32 %31, 1
  br i1 %32, label %33, label %42

33:                                               ; preds = %28, %17
  %.lcssa2 = phi ptr [ %25, %28 ], [ %25, %17 ]
  %.lcssa = phi i64 [ %27, %28 ], [ %27, %17 ]
  %34 = getelementptr inbounds %struct.Record, ptr %.lcssa2, i64 %.lcssa
  %35 = getelementptr inbounds nuw %struct.Record, ptr %34, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %35, ptr align 4 %0, i64 24, i1 false)
  %36 = load ptr, ptr %3, align 8
  %37 = load i32, ptr %6, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds %struct.Record, ptr %36, i64 %38
  %40 = getelementptr inbounds nuw %struct.Record, ptr %39, i32 0, i32 1
  store i32 2, ptr %40, align 4
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@")
  br label %63

42:                                               ; preds = %28
  %43 = load ptr, ptr %3, align 8
  %44 = load i32, ptr %6, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds %struct.Record, ptr %43, i64 %45
  %47 = getelementptr inbounds nuw %struct.Record, ptr %46, i32 0, i32 0
  %48 = getelementptr inbounds nuw %struct.student, ptr %47, i32 0, i32 0
  %49 = load i32, ptr %48, align 4
  %50 = load i32, ptr %8, align 4
  %51 = icmp eq i32 %49, %50
  br i1 %51, label %52, label %54

52:                                               ; preds = %42
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@")
  br label %63

54:                                               ; preds = %42
  %55 = load i32, ptr %7, align 4
  %56 = load i32, ptr %5, align 4
  %57 = add nsw i32 %55, %56
  %58 = srem i32 %57, 19
  store i32 %58, ptr %6, align 4
  %59 = load i32, ptr %5, align 4
  %60 = add nsw i32 %59, 1
  store i32 %60, ptr %5, align 4
  br label %14, !llvm.loop !10

61:                                               ; preds = %14
  %62 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@")
  br label %63

63:                                               ; preds = %61, %52, %33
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
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %1, ptr %4, align 8
  store i32 %0, ptr %5, align 4
  %9 = load i32, ptr %5, align 4
  %10 = call i32 @hash(i32 noundef %9)
  store i32 %10, ptr %7, align 4
  %11 = load i32, ptr %7, align 4
  store i32 %11, ptr %8, align 4
  store i32 1, ptr %6, align 4
  br label %12

12:                                               ; preds = %36, %2
  %13 = phi i32 [ %42, %36 ], [ 1, %2 ]
  %14 = icmp slt i32 %13, 19
  br i1 %14, label %15, label %43

15:                                               ; preds = %12
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %8, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds %struct.Record, ptr %16, i64 %18
  %20 = getelementptr inbounds nuw %struct.Record, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  %22 = icmp eq i32 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  store i32 -1, ptr %3, align 4
  br label %44

24:                                               ; preds = %15
  %25 = load ptr, ptr %4, align 8
  %26 = load i32, ptr %8, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds %struct.Record, ptr %25, i64 %27
  %29 = getelementptr inbounds nuw %struct.Record, ptr %28, i32 0, i32 0
  %30 = getelementptr inbounds nuw %struct.student, ptr %29, i32 0, i32 0
  %31 = load i32, ptr %30, align 4
  %32 = load i32, ptr %5, align 4
  %33 = icmp eq i32 %31, %32
  br i1 %33, label %34, label %36

34:                                               ; preds = %24
  %35 = load i32, ptr %8, align 4
  store i32 %35, ptr %3, align 4
  br label %44

36:                                               ; preds = %24
  %37 = load i32, ptr %7, align 4
  %38 = load i32, ptr %6, align 4
  %39 = add nsw i32 %37, %38
  %40 = srem i32 %39, 19
  store i32 %40, ptr %8, align 4
  %41 = load i32, ptr %6, align 4
  %42 = add nsw i32 %41, 1
  store i32 %42, ptr %6, align 4
  br label %12, !llvm.loop !11

43:                                               ; preds = %12
  store i32 -1, ptr %3, align 4
  br label %44

44:                                               ; preds = %43, %34, %23
  %45 = load i32, ptr %3, align 4
  ret i32 %45
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @del(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %1, ptr %3, align 8
  store i32 %0, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr %4, align 4
  %8 = call i32 @search(i32 noundef %7, ptr noundef %6)
  store i32 %8, ptr %5, align 4
  %9 = load i32, ptr %5, align 4
  %10 = icmp eq i32 %9, -1
  br i1 %10, label %11, label %13

11:                                               ; preds = %2
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %19

13:                                               ; preds = %2
  %14 = load ptr, ptr %3, align 8
  %15 = load i32, ptr %5, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds %struct.Record, ptr %14, i64 %16
  %18 = getelementptr inbounds nuw %struct.Record, ptr %17, i32 0, i32 1
  store i32 1, ptr %18, align 4
  br label %19

19:                                               ; preds = %13, %11
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayTable(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %3, align 4
  br label %4

4:                                                ; preds = %42, %1
  %5 = phi i32 [ %44, %42 ], [ 0, %1 ]
  %6 = icmp slt i32 %5, 19
  br i1 %6, label %7, label %45

7:                                                ; preds = %4
  %8 = load i32, ptr %3, align 4
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@", i32 noundef %8)
  %10 = load ptr, ptr %2, align 8
  %11 = load i32, ptr %3, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds %struct.Record, ptr %10, i64 %12
  %14 = getelementptr inbounds nuw %struct.Record, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 4
  %16 = icmp eq i32 %15, 2
  %17 = load ptr, ptr %2, align 8
  %18 = load i32, ptr %3, align 4
  %19 = sext i32 %18 to i64
  br i1 %16, label %20, label %33

20:                                               ; preds = %7
  %21 = getelementptr inbounds %struct.Record, ptr %17, i64 %19
  %22 = getelementptr inbounds nuw %struct.Record, ptr %21, i32 0, i32 0
  %23 = getelementptr inbounds nuw %struct.student, ptr %22, i32 0, i32 1
  %24 = getelementptr inbounds [20 x i8], ptr %23, i64 0, i64 0
  %25 = load ptr, ptr %2, align 8
  %26 = load i32, ptr %3, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds %struct.Record, ptr %25, i64 %27
  %29 = getelementptr inbounds nuw %struct.Record, ptr %28, i32 0, i32 0
  %30 = getelementptr inbounds nuw %struct.student, ptr %29, i32 0, i32 0
  %31 = load i32, ptr %30, align 4
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@", i32 noundef %31, ptr noundef %24)
  br label %42

33:                                               ; preds = %7
  %34 = getelementptr inbounds %struct.Record, ptr %17, i64 %19
  %35 = getelementptr inbounds nuw %struct.Record, ptr %34, i32 0, i32 1
  %36 = load i32, ptr %35, align 4
  %37 = icmp eq i32 %36, 1
  br i1 %37, label %38, label %40

38:                                               ; preds = %33
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08KDDHGFLF@Deleted?6?$AA@")
  br label %42

40:                                               ; preds = %33
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_06HMIKAKIK@Empty?6?$AA@")
  br label %42

42:                                               ; preds = %20, %40, %38
  %43 = load i32, ptr %3, align 4
  %44 = add nsw i32 %43, 1
  store i32 %44, ptr %3, align 4
  br label %4, !llvm.loop !12

45:                                               ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hash(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = srem i32 %3, 19
  ret i32 %4
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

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
  ret i32 %15
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\linear-probing.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
