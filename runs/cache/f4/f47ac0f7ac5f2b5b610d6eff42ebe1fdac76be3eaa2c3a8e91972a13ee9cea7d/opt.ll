; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_8_efj61h\input.ll'
source_filename = "benchmarks\\separate-chaining.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.student = type { i32, [20 x i8] }
%struct.Node = type { %struct.student, ptr }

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
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %arg, ptr noundef %arg1, ...) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  %i4 = alloca ptr, align 8
  store ptr %arg1, ptr %i, align 8
  store ptr %arg, ptr %i2, align 8
  call void @llvm.va_start.p0(ptr %i4)
  %i5 = load ptr, ptr %i4, align 8
  %i8 = call i32 @_vsprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef null, ptr noundef %i5)
  store i32 %i8, ptr %i3, align 4
  call void @llvm.va_end.p0(ptr %i4)
  ret i32 %i8
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  store ptr %arg2, ptr %i, align 8
  store ptr %arg1, ptr %i3, align 8
  store ptr %arg, ptr %i4, align 8
  %i8 = tail call i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef -1, ptr noundef %arg1, ptr noundef null, ptr noundef %arg2)
  ret i32 %i8
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ...) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i3 = alloca i64, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca i32, align 4
  %i6 = alloca ptr, align 8
  store ptr %arg2, ptr %i, align 8
  store i64 %arg1, ptr %i3, align 8
  store ptr %arg, ptr %i4, align 8
  call void @llvm.va_start.p0(ptr %i6)
  %i7 = load ptr, ptr %i6, align 8
  %i11 = call i32 @_vsnprintf(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef %i7)
  store i32 %i11, ptr %i5, align 4
  call void @llvm.va_end.p0(ptr %i6)
  ret i32 %i11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca i64, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store i64 %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i11 = tail call i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef null, ptr noundef %arg3)
  ret i32 %i11
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca [7 x ptr], align 16
  %i2 = alloca %struct.student, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  %i5 = alloca i32, align 4
  %i6 = alloca %struct.student, align 4
  store i32 0, ptr %i, align 4
  store i32 0, ptr %i3, align 4
  br label %bb7

bb7:                                              ; preds = %bb10, %bb
  %i8 = load i32, ptr %i3, align 4
  %i9 = icmp sle i32 %i8, 6
  br i1 %i9, label %bb10, label %bb16

bb10:                                             ; preds = %bb7
  %i12 = sext i32 %i8 to i64
  %i13 = getelementptr inbounds [7 x ptr], ptr %i1, i64 0, i64 %i12
  store ptr null, ptr %i13, align 8
  %i15 = add nsw i32 %i8, 1
  store i32 %i15, ptr %i3, align 4
  br label %bb7, !llvm.loop !8

bb16:                                             ; preds = %bb7
  br label %bb17

bb17:                                             ; preds = %bb57, %bb16
  %i18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@")
  %i19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@")
  %i20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@")
  %i21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@")
  %i22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07LBHMJPBA@5?4Exit?6?$AA@")
  %i23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %i24 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i5)
  %i25 = load i32, ptr %i5, align 4
  switch i32 %i25, label %bb57 [
    i32 1, label %bb26
    i32 2, label %bb35
    i32 3, label %bb49
    i32 4, label %bb54
    i32 5, label %bb56
  ]

bb26:                                             ; preds = %bb17
  %i27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %i29 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i2)
  %i30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %i31 = getelementptr inbounds %struct.student, ptr %i2, i32 0, i32 1
  %i33 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef %i31)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %i6, ptr align 4 %i2, i64 24, i1 false)
  call void @insert(ptr noundef %i6, ptr noundef %i1)
  br label %bb57

bb35:                                             ; preds = %bb17
  %i36 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %i37 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i39 = load i32, ptr %i4, align 4
  %i40 = call i32 @search(i32 noundef %i39, ptr noundef %i1)
  store i32 %i40, ptr %i3, align 4
  %i42 = icmp eq i32 %i40, -1
  br i1 %i42, label %bb43, label %bb45

bb43:                                             ; preds = %bb35
  %i44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %bb48

bb45:                                             ; preds = %bb35
  %i47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@", i32 noundef %i40)
  br label %bb48

bb48:                                             ; preds = %bb45, %bb43
  br label %bb57

bb49:                                             ; preds = %bb17
  %i50 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@")
  %i51 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i53 = load i32, ptr %i4, align 4
  call void @del(i32 noundef %i53, ptr noundef %i1)
  br label %bb57

bb54:                                             ; preds = %bb17
  call void @displayTable(ptr noundef %i1)
  br label %bb57

bb56:                                             ; preds = %bb17
  ret i32 0

bb57:                                             ; preds = %bb54, %bb49, %bb48, %bb26, %bb17
  br label %bb17
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %arg, ...) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca i32, align 4
  %i2 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  call void @llvm.va_start.p0(ptr %i2)
  %i3 = load ptr, ptr %i2, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 1)
  %i6 = call i32 @_vfprintf_l(ptr noundef %i5, ptr noundef %arg, ptr noundef null, ptr noundef %i3)
  store i32 %i6, ptr %i1, align 4
  call void @llvm.va_end.p0(ptr %i2)
  ret i32 %i6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %arg, ...) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca i32, align 4
  %i2 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  call void @llvm.va_start.p0(ptr %i2)
  %i3 = load ptr, ptr %i2, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %i6 = call i32 @_vfscanf_l(ptr noundef %i5, ptr noundef %arg, ptr noundef null, ptr noundef %i3)
  store i32 %i6, ptr %i1, align 4
  call void @llvm.va_end.p0(ptr %i2)
  ret i32 %i6
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(ptr noundef %arg, ptr noundef %arg1) #0 {
bb:
  %i = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  %i5 = alloca ptr, align 8
  store ptr %arg1, ptr %i, align 8
  store ptr %arg, ptr %i2, align 8
  %i7 = load i32, ptr %arg, align 4
  store i32 %i7, ptr %i4, align 4
  %i10 = tail call i32 @search(i32 noundef %i7, ptr noundef %arg1)
  %i11 = icmp ne i32 %i10, -1
  br i1 %i11, label %bb12, label %bb14

bb12:                                             ; preds = %bb
  %i13 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@")
  br label %bb32

bb14:                                             ; preds = %bb
  %i16 = tail call i32 @hash(i32 noundef %i7)
  store i32 %i16, ptr %i3, align 4
  %i17 = tail call noalias ptr @malloc(i64 noundef 32) #6
  store ptr %i17, ptr %i5, align 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %i17, ptr align 4 %arg, i64 24, i1 false)
  %i22 = sext i32 %i16 to i64
  %i23 = getelementptr inbounds ptr, ptr %arg1, i64 %i22
  %i24 = load ptr, ptr %i23, align 8
  %i26 = getelementptr inbounds nuw %struct.Node, ptr %i17, i32 0, i32 1
  store ptr %i24, ptr %i26, align 8
  store ptr %i17, ptr %i23, align 8
  br label %bb32

bb32:                                             ; preds = %bb14, %bb12
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @search(i32 noundef %arg, ptr noundef %arg1) #0 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  %i5 = alloca ptr, align 8
  store ptr %arg1, ptr %i2, align 8
  store i32 %arg, ptr %i3, align 4
  %i7 = tail call i32 @hash(i32 noundef %arg)
  store i32 %i7, ptr %i4, align 4
  %i10 = sext i32 %i7 to i64
  %i11 = getelementptr inbounds ptr, ptr %arg1, i64 %i10
  %i12 = load ptr, ptr %i11, align 8
  store ptr %i12, ptr %i5, align 8
  br label %bb13

bb13:                                             ; preds = %bb34, %bb
  %i14 = load ptr, ptr %i5, align 8
  %i15 = icmp ne ptr %i14, null
  br i1 %i15, label %bb16, label %bb38

bb16:                                             ; preds = %bb13
  %i20 = load i32, ptr %i14, align 8
  %i22 = icmp eq i32 %i20, %arg
  br i1 %i22, label %bb23, label %bb34

bb23:                                             ; preds = %bb16
  %i20.lcssa = phi i32 [ %i20, %bb16 ]
  %i14.lcssa41 = phi ptr [ %i14, %bb16 ]
  %i26 = getelementptr inbounds %struct.student, ptr %i14.lcssa41, i32 0, i32 1
  %i32 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@", i32 noundef %i20.lcssa, ptr noundef %i26)
  store i32 %i7, ptr %i, align 4
  br label %bb39

bb34:                                             ; preds = %bb16
  %i36 = getelementptr inbounds nuw %struct.Node, ptr %i14, i32 0, i32 1
  %i37 = load ptr, ptr %i36, align 8
  store ptr %i37, ptr %i5, align 8
  br label %bb13, !llvm.loop !10

bb38:                                             ; preds = %bb13
  store i32 -1, ptr %i, align 4
  br label %bb39

bb39:                                             ; preds = %bb38, %bb23
  %i40 = load i32, ptr %i, align 4
  ret i32 %i40
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @del(i32 noundef %arg, ptr noundef %arg1) #0 {
bb:
  %i = alloca ptr, align 8
  %i2 = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  store ptr %arg1, ptr %i, align 8
  store i32 %arg, ptr %i2, align 4
  %i7 = tail call i32 @hash(i32 noundef %arg)
  store i32 %i7, ptr %i3, align 4
  %i10 = sext i32 %i7 to i64
  %i11 = getelementptr inbounds ptr, ptr %arg1, i64 %i10
  %i12 = load ptr, ptr %i11, align 8
  %i13 = icmp eq ptr %i12, null
  br i1 %i13, label %bb14, label %bb17

bb14:                                             ; preds = %bb
  %i16 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %arg)
  br label %bb83

bb17:                                             ; preds = %bb
  %i25 = load i32, ptr %i12, align 8
  %i27 = icmp eq i32 %i25, %arg
  br i1 %i27, label %bb28, label %bb46

bb28:                                             ; preds = %bb17
  store ptr %i12, ptr %i4, align 8
  %i39 = getelementptr inbounds nuw %struct.Node, ptr %i12, i32 0, i32 1
  %i40 = load ptr, ptr %i39, align 8
  store ptr %i40, ptr %i11, align 8
  tail call void @free(ptr noundef %i12)
  br label %bb83

bb46:                                             ; preds = %bb17
  store ptr %i12, ptr %i5, align 8
  br label %bb52

bb52:                                             ; preds = %bb76, %bb46
  %i53 = load ptr, ptr %i5, align 8
  %i54 = getelementptr inbounds nuw %struct.Node, ptr %i53, i32 0, i32 1
  %i55 = load ptr, ptr %i54, align 8
  %i56 = icmp ne ptr %i55, null
  br i1 %i56, label %bb57, label %bb80

bb57:                                             ; preds = %bb52
  %i63 = load i32, ptr %i55, align 8
  %i65 = icmp eq i32 %i63, %arg
  br i1 %i65, label %bb66, label %bb76

bb66:                                             ; preds = %bb57
  %i54.lcssa85 = phi ptr [ %i54, %bb57 ]
  %i55.lcssa84 = phi ptr [ %i55, %bb57 ]
  store ptr %i55.lcssa84, ptr %i4, align 8
  %i71 = getelementptr inbounds nuw %struct.Node, ptr %i55.lcssa84, i32 0, i32 1
  %i72 = load ptr, ptr %i71, align 8
  store ptr %i72, ptr %i54.lcssa85, align 8
  tail call void @free(ptr noundef %i55.lcssa84)
  br label %bb83

bb76:                                             ; preds = %bb57
  store ptr %i55, ptr %i5, align 8
  br label %bb52, !llvm.loop !11

bb80:                                             ; preds = %bb52
  %i82 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@", i32 noundef %arg)
  br label %bb83

bb83:                                             ; preds = %bb80, %bb66, %bb28, %bb14
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayTable(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca i32, align 4
  %i2 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  store i32 0, ptr %i1, align 4
  br label %bb3

bb3:                                              ; preds = %bb38, %bb
  %i4 = load i32, ptr %i1, align 4
  %i5 = icmp slt i32 %i4, 7
  br i1 %i5, label %bb6, label %bb41

bb6:                                              ; preds = %bb3
  %i8 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@", i32 noundef %i4)
  %i11 = sext i32 %i4 to i64
  %i12 = getelementptr inbounds ptr, ptr %arg, i64 %i11
  %i13 = load ptr, ptr %i12, align 8
  %i14 = icmp ne ptr %i13, null
  br i1 %i14, label %bb15, label %bb38

bb15:                                             ; preds = %bb6
  store ptr %i13, ptr %i2, align 8
  br label %bb21

bb21:                                             ; preds = %bb24, %bb15
  %i22 = load ptr, ptr %i2, align 8
  %i23 = icmp ne ptr %i22, null
  br i1 %i23, label %bb24, label %bb37

bb24:                                             ; preds = %bb21
  %i27 = getelementptr inbounds %struct.student, ptr %i22, i32 0, i32 1
  %i32 = load i32, ptr %i22, align 8
  %i33 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@", i32 noundef %i32, ptr noundef %i27)
  %i35 = getelementptr inbounds nuw %struct.Node, ptr %i22, i32 0, i32 1
  %i36 = load ptr, ptr %i35, align 8
  store ptr %i36, ptr %i2, align 8
  br label %bb21, !llvm.loop !12

bb37:                                             ; preds = %bb21
  br label %bb38

bb38:                                             ; preds = %bb37, %bb6
  %i40 = add nsw i32 %i4, 1
  store i32 %i40, ptr %i1, align 4
  br label %bb3, !llvm.loop !13

bb41:                                             ; preds = %bb3
  %i42 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hash(i32 noundef %arg) #0 {
bb:
  %i = alloca i32, align 4
  store i32 %arg, ptr %i, align 4
  %i2 = srem i32 %arg, 7
  ret i32 %i2
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store ptr %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i11 = tail call i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef -1, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3)
  ret i32 %i11
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef %arg3, ptr noundef %arg4) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  %i7 = alloca i64, align 8
  %i8 = alloca ptr, align 8
  %i9 = alloca i32, align 4
  store ptr %arg4, ptr %i, align 8
  store ptr %arg3, ptr %i5, align 8
  store ptr %arg2, ptr %i6, align 8
  store i64 %arg1, ptr %i7, align 8
  store ptr %arg, ptr %i8, align 8
  %i15 = tail call ptr @__local_stdio_printf_options()
  %i16 = load i64, ptr %i15, align 8
  %i17 = or i64 %i16, 1
  %i18 = tail call i32 @__stdio_common_vsprintf(i64 noundef %i17, ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef %arg3, ptr noundef %arg4)
  store i32 %i18, ptr %i9, align 4
  %i20 = icmp slt i32 %i18, 0
  br i1 %i20, label %bb21, label %bb22

bb21:                                             ; preds = %bb
  br label %bb24

bb22:                                             ; preds = %bb
  br label %bb24

bb24:                                             ; preds = %bb22, %bb21
  %i25 = phi i32 [ -1, %bb21 ], [ %i18, %bb22 ]
  ret i32 %i25
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
bb:
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store ptr %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i11 = tail call ptr @__local_stdio_printf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = tail call i32 @__stdio_common_vfprintf(i64 noundef %i12, ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3)
  ret i32 %i13
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store ptr %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i11 = tail call ptr @__local_stdio_scanf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = tail call i32 @__stdio_common_vfscanf(i64 noundef %i12, ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3)
  ret i32 %i13
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
bb:
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noreturn
declare void @llvm.wasm.throw(i32 immarg, ptr) #5

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { noreturn }
attributes #6 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\separate-chaining.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
