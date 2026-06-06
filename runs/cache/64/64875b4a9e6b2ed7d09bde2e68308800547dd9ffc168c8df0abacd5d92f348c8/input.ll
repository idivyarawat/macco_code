; ModuleID = 'benchmarks\linear-probing.c'
source_filename = "benchmarks\\linear-probing.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.Record = type { %struct.student, i32 }
%struct.student = type { i32, [20 x i8] }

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
  ret i32 %13
}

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

8:                                                ; preds = %16, %0
  %9 = load i32, ptr %4, align 4
  %10 = icmp sle i32 %9, 18
  br i1 %10, label %11, label %19

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 %13
  %15 = getelementptr inbounds nuw %struct.Record, ptr %14, i32 0, i32 1
  store i32 0, ptr %15, align 4
  br label %16

16:                                               ; preds = %11
  %17 = load i32, ptr %4, align 4
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr %4, align 4
  br label %8, !llvm.loop !8

19:                                               ; preds = %8
  br label %20

20:                                               ; preds = %19, %73
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@")
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@")
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@")
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@")
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@")
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@")
  %27 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %28 = load i32, ptr %6, align 4
  switch i32 %28, label %73 [
    i32 1, label %29
    i32 2, label %38
    i32 3, label %65
    i32 4, label %70
    i32 5, label %72
  ]

29:                                               ; preds = %20
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %31 = getelementptr inbounds nuw %struct.student, ptr %3, i32 0, i32 0
  %32 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %31)
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %34 = getelementptr inbounds nuw %struct.student, ptr %3, i32 0, i32 1
  %35 = getelementptr inbounds [20 x i8], ptr %34, i64 0, i64 0
  %36 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %35)
  %37 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 4 %3, i64 24, i1 false)
  call void @insert(ptr noundef %7, ptr noundef %37)
  br label %73

38:                                               ; preds = %20
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %40 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %41 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  %42 = load i32, ptr %5, align 4
  %43 = call i32 @search(i32 noundef %42, ptr noundef %41)
  store i32 %43, ptr %4, align 4
  %44 = load i32, ptr %4, align 4
  %45 = icmp eq i32 %44, -1
  br i1 %45, label %46, label %48

46:                                               ; preds = %38
  %47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %64

48:                                               ; preds = %38
  %49 = load i32, ptr %4, align 4
  %50 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %49)
  %51 = load i32, ptr %4, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 %52
  %54 = getelementptr inbounds nuw %struct.Record, ptr %53, i32 0, i32 0
  %55 = getelementptr inbounds nuw %struct.student, ptr %54, i32 0, i32 1
  %56 = getelementptr inbounds [20 x i8], ptr %55, i64 0, i64 0
  %57 = load i32, ptr %4, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 %58
  %60 = getelementptr inbounds nuw %struct.Record, ptr %59, i32 0, i32 0
  %61 = getelementptr inbounds nuw %struct.student, ptr %60, i32 0, i32 0
  %62 = load i32, ptr %61, align 4
  %63 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@", i32 noundef %62, ptr noundef %56)
  br label %64

64:                                               ; preds = %48, %46
  br label %73

65:                                               ; preds = %20
  %66 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@")
  %67 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %68 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  %69 = load i32, ptr %5, align 4
  call void @del(i32 noundef %69, ptr noundef %68)
  br label %73

70:                                               ; preds = %20
  %71 = getelementptr inbounds [19 x %struct.Record], ptr %2, i64 0, i64 0
  call void @displayTable(ptr noundef %71)
  br label %73

72:                                               ; preds = %20
  ret i32 0

73:                                               ; preds = %20, %70, %65, %64, %29
  br label %20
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

14:                                               ; preds = %62, %2
  %15 = load i32, ptr %5, align 4
  %16 = icmp slt i32 %15, 19
  br i1 %16, label %17, label %65

17:                                               ; preds = %14
  %18 = load ptr, ptr %3, align 8
  %19 = load i32, ptr %6, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds %struct.Record, ptr %18, i64 %20
  %22 = getelementptr inbounds nuw %struct.Record, ptr %21, i32 0, i32 1
  %23 = load i32, ptr %22, align 4
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %33, label %25

25:                                               ; preds = %17
  %26 = load ptr, ptr %3, align 8
  %27 = load i32, ptr %6, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds %struct.Record, ptr %26, i64 %28
  %30 = getelementptr inbounds nuw %struct.Record, ptr %29, i32 0, i32 1
  %31 = load i32, ptr %30, align 4
  %32 = icmp eq i32 %31, 1
  br i1 %32, label %33, label %45

33:                                               ; preds = %25, %17
  %34 = load ptr, ptr %3, align 8
  %35 = load i32, ptr %6, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds %struct.Record, ptr %34, i64 %36
  %38 = getelementptr inbounds nuw %struct.Record, ptr %37, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %38, ptr align 4 %0, i64 24, i1 false)
  %39 = load ptr, ptr %3, align 8
  %40 = load i32, ptr %6, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds %struct.Record, ptr %39, i64 %41
  %43 = getelementptr inbounds nuw %struct.Record, ptr %42, i32 0, i32 1
  store i32 2, ptr %43, align 4
  %44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@")
  br label %67

45:                                               ; preds = %25
  %46 = load ptr, ptr %3, align 8
  %47 = load i32, ptr %6, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds %struct.Record, ptr %46, i64 %48
  %50 = getelementptr inbounds nuw %struct.Record, ptr %49, i32 0, i32 0
  %51 = getelementptr inbounds nuw %struct.student, ptr %50, i32 0, i32 0
  %52 = load i32, ptr %51, align 4
  %53 = load i32, ptr %8, align 4
  %54 = icmp eq i32 %52, %53
  br i1 %54, label %55, label %57

55:                                               ; preds = %45
  %56 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@")
  br label %67

57:                                               ; preds = %45
  %58 = load i32, ptr %7, align 4
  %59 = load i32, ptr %5, align 4
  %60 = add nsw i32 %58, %59
  %61 = srem i32 %60, 19
  store i32 %61, ptr %6, align 4
  br label %62

62:                                               ; preds = %57
  %63 = load i32, ptr %5, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, ptr %5, align 4
  br label %14, !llvm.loop !10

65:                                               ; preds = %14
  %66 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@")
  br label %67

67:                                               ; preds = %65, %55, %33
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

12:                                               ; preds = %41, %2
  %13 = load i32, ptr %6, align 4
  %14 = icmp slt i32 %13, 19
  br i1 %14, label %15, label %44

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
  br label %45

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
  br label %45

36:                                               ; preds = %24
  %37 = load i32, ptr %7, align 4
  %38 = load i32, ptr %6, align 4
  %39 = add nsw i32 %37, %38
  %40 = srem i32 %39, 19
  store i32 %40, ptr %8, align 4
  br label %41

41:                                               ; preds = %36
  %42 = load i32, ptr %6, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, ptr %6, align 4
  br label %12, !llvm.loop !11

44:                                               ; preds = %12
  store i32 -1, ptr %3, align 4
  br label %45

45:                                               ; preds = %44, %34, %23
  %46 = load i32, ptr %3, align 4
  ret i32 %46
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

4:                                                ; preds = %47, %1
  %5 = load i32, ptr %3, align 4
  %6 = icmp slt i32 %5, 19
  br i1 %6, label %7, label %50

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
  br i1 %16, label %17, label %33

17:                                               ; preds = %7
  %18 = load ptr, ptr %2, align 8
  %19 = load i32, ptr %3, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds %struct.Record, ptr %18, i64 %20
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
  br label %46

33:                                               ; preds = %7
  %34 = load ptr, ptr %2, align 8
  %35 = load i32, ptr %3, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds %struct.Record, ptr %34, i64 %36
  %38 = getelementptr inbounds nuw %struct.Record, ptr %37, i32 0, i32 1
  %39 = load i32, ptr %38, align 4
  %40 = icmp eq i32 %39, 1
  br i1 %40, label %41, label %43

41:                                               ; preds = %33
  %42 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08KDDHGFLF@Deleted?6?$AA@")
  br label %45

43:                                               ; preds = %33
  %44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_06HMIKAKIK@Empty?6?$AA@")
  br label %45

45:                                               ; preds = %43, %41
  br label %46

46:                                               ; preds = %45, %17
  br label %47

47:                                               ; preds = %46
  %48 = load i32, ptr %3, align 4
  %49 = add nsw i32 %48, 1
  store i32 %49, ptr %3, align 4
  br label %4, !llvm.loop !12

50:                                               ; preds = %4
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
  ret i32 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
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
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  br label %26

26:                                               ; preds = %24, %23
  %27 = phi i32 [ -1, %23 ], [ %25, %24 ]
  ret i32 %27
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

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
