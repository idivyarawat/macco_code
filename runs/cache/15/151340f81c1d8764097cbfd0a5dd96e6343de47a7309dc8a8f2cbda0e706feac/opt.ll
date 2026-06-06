; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_n20qx5s6\input.ll'
source_filename = "benchmarks\\cycle-in-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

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

$"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@" = comdat any

$"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@" = comdat any

$"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@" = comdat any

$"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@" = comdat any

$"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_02PHMGELLB@?6?6?$AA@" = comdat any

@"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"List is NULL terminated\0A\00", comdat, align 1
@"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Cycle found in the list\0A\00", comdat, align 1
@"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Cycle Removed, now list is NULL terminated\0A\00", comdat, align 1
@"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Node at which the cycle was detected is %d\0A\00", comdat, align 1
@"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Length of cycle is : %d\0A\00", comdat, align 1
@"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@" = linkonce_odr dso_local unnamed_addr constant [52 x i8] c"Number of nodes not included in the cycle are : %d\0A\00", comdat, align 1
@"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Length of the list is : %d\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"List is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_02PHMGELLB@?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0A\0A\00", comdat, align 1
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
  %i6 = load ptr, ptr %i, align 8
  %i7 = load ptr, ptr %i2, align 8
  %i8 = call i32 @_vsprintf_l(ptr noundef %i7, ptr noundef %i6, ptr noundef null, ptr noundef %i5)
  store i32 %i8, ptr %i3, align 4
  call void @llvm.va_end.p0(ptr %i4)
  %i9 = load i32, ptr %i3, align 4
  ret i32 %i9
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
  %i5 = load ptr, ptr %i, align 8
  %i6 = load ptr, ptr %i3, align 8
  %i7 = load ptr, ptr %i4, align 8
  %i8 = call i32 @_vsnprintf_l(ptr noundef %i7, i64 noundef -1, ptr noundef %i6, ptr noundef null, ptr noundef %i5)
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
  %i8 = load ptr, ptr %i, align 8
  %i9 = load i64, ptr %i3, align 8
  %i10 = load ptr, ptr %i4, align 8
  %i11 = call i32 @_vsnprintf(ptr noundef %i10, i64 noundef %i9, ptr noundef %i8, ptr noundef %i7)
  store i32 %i11, ptr %i5, align 4
  call void @llvm.va_end.p0(ptr %i6)
  %i12 = load i32, ptr %i5, align 4
  ret i32 %i12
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
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load i64, ptr %i5, align 8
  %i10 = load ptr, ptr %i6, align 8
  %i11 = call i32 @_vsnprintf_l(ptr noundef %i10, i64 noundef %i9, ptr noundef %i8, ptr noundef null, ptr noundef %i7)
  ret i32 %i11
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  store i32 0, ptr %i, align 4
  store ptr null, ptr %i1, align 8
  %i4 = load ptr, ptr %i1, align 8
  %i5 = call ptr @createList(ptr noundef %i4)
  store ptr %i5, ptr %i1, align 8
  %i6 = load ptr, ptr %i1, align 8
  %i7 = icmp eq ptr %i6, null
  br i1 %i7, label %bb8, label %bb9

bb8:                                              ; preds = %bb
  call void @exit(i32 noundef 1) #5
  unreachable

bb9:                                              ; preds = %bb
  store i32 40, ptr %i3, align 4
  %i10 = load i32, ptr %i3, align 4
  %i11 = load ptr, ptr %i1, align 8
  call void @insertCycle(ptr noundef %i11, i32 noundef %i10)
  %i12 = load ptr, ptr %i1, align 8
  %i13 = call ptr @findCycle(ptr noundef %i12)
  store ptr %i13, ptr %i2, align 8
  %i14 = load ptr, ptr %i2, align 8
  %i15 = icmp eq ptr %i14, null
  br i1 %i15, label %bb16, label %bb18, !structurizecfg.uniform !8

bb16:                                             ; preds = %bb9
  %i17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@")
  br label %bb23, !structurizecfg.uniform !8

bb18:                                             ; preds = %bb9
  %i19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@")
  %i20 = load ptr, ptr %i2, align 8
  %i21 = load ptr, ptr %i1, align 8
  call void @removeCycle(ptr noundef %i21, ptr noundef %i20)
  %i22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@")
  br label %bb23, !structurizecfg.uniform !8

bb23:                                             ; preds = %bb18, %bb16
  %i24 = load ptr, ptr %i1, align 8
  call void @displayList(ptr noundef %i24)
  %i25 = load i32, ptr %i, align 4
  ret i32 %i25
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca ptr, align 8
  %i2 = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  store ptr %arg, ptr %i1, align 8
  %i5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %i6 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i3)
  store ptr null, ptr %i1, align 8
  %i7 = load i32, ptr %i3, align 4
  %i8 = icmp eq i32 %i7, 0
  br i1 %i8, label %bb9, label %bb11, !structurizecfg.uniform !8

bb9:                                              ; preds = %bb
  %i10 = load ptr, ptr %i1, align 8
  store ptr %i10, ptr %i, align 8
  br label %bb31, !structurizecfg.uniform !8

bb11:                                             ; preds = %bb
  %i12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i14 = load i32, ptr %i4, align 4
  %i15 = load ptr, ptr %i1, align 8
  %i16 = call ptr @insertInBeginning(ptr noundef %i15, i32 noundef %i14)
  store ptr %i16, ptr %i1, align 8
  store i32 2, ptr %i2, align 4
  br label %bb17, !structurizecfg.uniform !8

bb17:                                             ; preds = %bb21, %bb11
  %i18 = load i32, ptr %i2, align 4
  %i19 = load i32, ptr %i3, align 4
  %i20 = icmp sle i32 %i18, %i19
  br i1 %i20, label %bb21, label %bb29, !structurizecfg.uniform !8

bb21:                                             ; preds = %bb17
  %i22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i23 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i24 = load i32, ptr %i4, align 4
  %i25 = load ptr, ptr %i1, align 8
  %i26 = call ptr @insertAtEnd(ptr noundef %i25, i32 noundef %i24)
  store ptr %i26, ptr %i1, align 8
  %i27 = load i32, ptr %i2, align 4
  %i28 = add nsw i32 %i27, 1
  store i32 %i28, ptr %i2, align 4
  br label %bb17, !llvm.loop !9, !structurizecfg.uniform !8

bb29:                                             ; preds = %bb17
  %i30 = load ptr, ptr %i1, align 8
  store ptr %i30, ptr %i, align 8
  br label %bb31, !structurizecfg.uniform !8

bb31:                                             ; preds = %bb29, %bb9
  %i32 = load ptr, ptr %i, align 8
  ret ptr %i32
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertCycle(ptr noundef %arg, i32 noundef %arg2) #0 {
bb:
  %i = alloca i32, align 4
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store i32 %arg2, ptr %i, align 4
  store ptr %arg, ptr %i3, align 8
  store ptr null, ptr %i5, align 8
  %i7 = load ptr, ptr %i3, align 8
  store ptr %i7, ptr %i4, align 8
  br label %bb8

bb8:                                              ; preds = %bb18, %bb
  %i9 = load ptr, ptr %i4, align 8
  %i10 = icmp ne ptr %i9, null
  br i1 %i10, label %bb11, label %bb23, !structurizecfg.uniform !8

bb11:                                             ; preds = %bb8
  %i12 = load ptr, ptr %i4, align 8
  %i13 = load i32, ptr %i12, align 8
  %i14 = load i32, ptr %i, align 4
  %i15 = icmp eq i32 %i13, %i14
  br i1 %i15, label %bb16, label %._crit_edge, !structurizecfg.uniform !8

._crit_edge:                                      ; preds = %bb11
  br label %bb18, !structurizecfg.uniform !8

bb16:                                             ; preds = %bb11
  %i17 = load ptr, ptr %i4, align 8
  store ptr %i17, ptr %i5, align 8
  br label %bb18, !structurizecfg.uniform !8

bb18:                                             ; preds = %._crit_edge, %bb16
  %i19 = load ptr, ptr %i4, align 8
  store ptr %i19, ptr %i6, align 8
  %i20 = load ptr, ptr %i4, align 8
  %i21 = getelementptr inbounds nuw %struct.node, ptr %i20, i32 0, i32 1
  %i22 = load ptr, ptr %i21, align 8
  store ptr %i22, ptr %i4, align 8
  br label %bb8, !llvm.loop !11, !structurizecfg.uniform !8

bb23:                                             ; preds = %bb8
  %i24 = load ptr, ptr %i5, align 8
  %i25 = icmp ne ptr %i24, null
  br i1 %i25, label %bb26, label %._crit_edge1, !structurizecfg.uniform !8

._crit_edge1:                                     ; preds = %bb23
  br label %bb30, !structurizecfg.uniform !8

bb26:                                             ; preds = %bb23
  %i27 = load ptr, ptr %i5, align 8
  %i28 = load ptr, ptr %i6, align 8
  %i29 = getelementptr inbounds nuw %struct.node, ptr %i28, i32 0, i32 1
  store ptr %i27, ptr %i29, align 8
  br label %bb30, !structurizecfg.uniform !8

bb30:                                             ; preds = %._crit_edge1, %bb26
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @findCycle(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %.reg2mem = alloca i1, align 1
  %.reg2mem1 = alloca i1, align 1
  store ptr %arg, ptr %i3, align 8
  %i6 = load ptr, ptr %i3, align 8
  %i7 = getelementptr inbounds nuw %struct.node, ptr %i6, i32 0, i32 1
  %i8 = load ptr, ptr %i7, align 8
  %i9 = icmp eq ptr %i8, null
  br i1 %i9, label %bb10, label %bb11, !structurizecfg.uniform !8

bb10:                                             ; preds = %bb
  store ptr null, ptr %i, align 8
  br label %bb38, !structurizecfg.uniform !8

bb11:                                             ; preds = %bb
  %i12 = load ptr, ptr %i3, align 8
  store ptr %i12, ptr %i5, align 8
  store ptr %i12, ptr %i4, align 8
  br label %bb13, !structurizecfg.uniform !8

bb13:                                             ; preds = %bb36, %bb11
  %i14 = load ptr, ptr %i5, align 8
  %i15 = icmp ne ptr %i14, null
  br i1 %i15, label %bb16, label %._crit_edge, !structurizecfg.uniform !8

._crit_edge:                                      ; preds = %bb13
  store i1 false, ptr %.reg2mem1, align 1
  br label %bb21, !structurizecfg.uniform !8

bb16:                                             ; preds = %bb13
  %i17 = load ptr, ptr %i5, align 8
  %i18 = getelementptr inbounds nuw %struct.node, ptr %i17, i32 0, i32 1
  %i19 = load ptr, ptr %i18, align 8
  %i20 = icmp ne ptr %i19, null
  store i1 %i20, ptr %.reg2mem, align 1
  %.reload = load i1, ptr %.reg2mem, align 1
  store i1 %.reload, ptr %.reg2mem1, align 1
  br label %bb21, !structurizecfg.uniform !8

bb21:                                             ; preds = %._crit_edge, %bb16
  %.reload2 = load i1, ptr %.reg2mem1, align 1
  br i1 %.reload2, label %bb22, label %bb37, !structurizecfg.uniform !8

bb22:                                             ; preds = %bb21
  %i23 = load ptr, ptr %i4, align 8
  %i24 = getelementptr inbounds nuw %struct.node, ptr %i23, i32 0, i32 1
  %i25 = load ptr, ptr %i24, align 8
  store ptr %i25, ptr %i4, align 8
  %i26 = load ptr, ptr %i5, align 8
  %i27 = getelementptr inbounds nuw %struct.node, ptr %i26, i32 0, i32 1
  %i28 = load ptr, ptr %i27, align 8
  %i29 = getelementptr inbounds nuw %struct.node, ptr %i28, i32 0, i32 1
  %i30 = load ptr, ptr %i29, align 8
  store ptr %i30, ptr %i5, align 8
  %i31 = load ptr, ptr %i4, align 8
  %i32 = load ptr, ptr %i5, align 8
  %i33 = icmp eq ptr %i31, %i32
  br i1 %i33, label %bb34, label %bb36, !structurizecfg.uniform !8

bb34:                                             ; preds = %bb22
  %i35 = load ptr, ptr %i4, align 8
  store ptr %i35, ptr %i, align 8
  br label %bb38, !structurizecfg.uniform !8

bb36:                                             ; preds = %bb22
  br label %bb13, !llvm.loop !12, !structurizecfg.uniform !8

bb37:                                             ; preds = %bb21
  store ptr null, ptr %i, align 8
  br label %bb38, !structurizecfg.uniform !8

bb38:                                             ; preds = %bb37, %bb34, %bb10
  %i39 = load ptr, ptr %i, align 8
  ret ptr %i39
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
  %i4 = load ptr, ptr %i, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 1)
  %i6 = call i32 @_vfprintf_l(ptr noundef %i5, ptr noundef %i4, ptr noundef null, ptr noundef %i3)
  store i32 %i6, ptr %i1, align 4
  call void @llvm.va_end.p0(ptr %i2)
  %i7 = load i32, ptr %i1, align 4
  ret i32 %i7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @removeCycle(ptr noundef %arg, ptr noundef %arg1) #0 {
bb:
  %i = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca i32, align 4
  %i6 = alloca i32, align 4
  %i7 = alloca i32, align 4
  %i8 = alloca i32, align 4
  store ptr %arg1, ptr %i, align 8
  store ptr %arg, ptr %i2, align 8
  %i9 = load ptr, ptr %i, align 8
  %i10 = load i32, ptr %i9, align 8
  %i11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@", i32 noundef %i10)
  %i12 = load ptr, ptr %i, align 8
  store ptr %i12, ptr %i4, align 8
  store ptr %i12, ptr %i3, align 8
  store i32 0, ptr %i6, align 4
  br label %bb13

bb13:                                             ; preds = %._crit_edge, %bb
  %i14 = load i32, ptr %i6, align 4
  %i15 = add nsw i32 %i14, 1
  store i32 %i15, ptr %i6, align 4
  %i16 = load ptr, ptr %i4, align 8
  %i17 = getelementptr inbounds nuw %struct.node, ptr %i16, i32 0, i32 1
  %i18 = load ptr, ptr %i17, align 8
  store ptr %i18, ptr %i4, align 8
  %i19 = load ptr, ptr %i3, align 8
  %i20 = load ptr, ptr %i4, align 8
  %i21 = icmp ne ptr %i19, %i20
  br i1 %i21, label %._crit_edge, label %bb22, !llvm.loop !13, !structurizecfg.uniform !8

._crit_edge:                                      ; preds = %bb13
  br label %bb13, !llvm.loop !14, !structurizecfg.uniform !8

bb22:                                             ; preds = %bb13
  %i23 = load i32, ptr %i6, align 4
  %i24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@", i32 noundef %i23)
  store i32 0, ptr %i7, align 4
  %i25 = load ptr, ptr %i2, align 8
  store ptr %i25, ptr %i3, align 8
  br label %bb26

bb26:                                             ; preds = %bb30, %bb22
  %i27 = load ptr, ptr %i3, align 8
  %i28 = load ptr, ptr %i4, align 8
  %i29 = icmp ne ptr %i27, %i28
  br i1 %i29, label %bb30, label %bb39, !structurizecfg.uniform !8

bb30:                                             ; preds = %bb26
  %i31 = load i32, ptr %i7, align 4
  %i32 = add nsw i32 %i31, 1
  store i32 %i32, ptr %i7, align 4
  %i33 = load ptr, ptr %i3, align 8
  %i34 = getelementptr inbounds nuw %struct.node, ptr %i33, i32 0, i32 1
  %i35 = load ptr, ptr %i34, align 8
  store ptr %i35, ptr %i3, align 8
  %i36 = load ptr, ptr %i4, align 8
  %i37 = getelementptr inbounds nuw %struct.node, ptr %i36, i32 0, i32 1
  %i38 = load ptr, ptr %i37, align 8
  store ptr %i38, ptr %i4, align 8
  br label %bb26, !llvm.loop !15, !structurizecfg.uniform !8

bb39:                                             ; preds = %bb26
  %i40 = load i32, ptr %i7, align 4
  %i41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@", i32 noundef %i40)
  %i42 = load i32, ptr %i6, align 4
  %i43 = load i32, ptr %i7, align 4
  %i44 = add nsw i32 %i42, %i43
  store i32 %i44, ptr %i8, align 4
  %i45 = load i32, ptr %i8, align 4
  %i46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@", i32 noundef %i45)
  %i47 = load ptr, ptr %i2, align 8
  store ptr %i47, ptr %i3, align 8
  store i32 1, ptr %i5, align 4
  br label %bb48

bb48:                                             ; preds = %bb53, %bb39
  %i49 = load i32, ptr %i5, align 4
  %i50 = load i32, ptr %i8, align 4
  %i51 = sub nsw i32 %i50, 1
  %i52 = icmp sle i32 %i49, %i51
  br i1 %i52, label %bb53, label %bb59, !structurizecfg.uniform !8

bb53:                                             ; preds = %bb48
  %i54 = load ptr, ptr %i3, align 8
  %i55 = getelementptr inbounds nuw %struct.node, ptr %i54, i32 0, i32 1
  %i56 = load ptr, ptr %i55, align 8
  store ptr %i56, ptr %i3, align 8
  %i57 = load i32, ptr %i5, align 4
  %i58 = add nsw i32 %i57, 1
  store i32 %i58, ptr %i5, align 4
  br label %bb48, !llvm.loop !16, !structurizecfg.uniform !8

bb59:                                             ; preds = %bb48
  %i60 = load ptr, ptr %i3, align 8
  %i61 = getelementptr inbounds nuw %struct.node, ptr %i60, i32 0, i32 1
  store ptr null, ptr %i61, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i2 = load ptr, ptr %i, align 8
  %i3 = icmp eq ptr %i2, null
  br i1 %i3, label %bb4, label %bb6, !structurizecfg.uniform !8

bb4:                                              ; preds = %bb
  %i5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %bb21, !structurizecfg.uniform !8

bb6:                                              ; preds = %bb
  %i7 = load ptr, ptr %i, align 8
  store ptr %i7, ptr %i1, align 8
  %i8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@")
  br label %bb9, !structurizecfg.uniform !8

bb9:                                              ; preds = %bb12, %bb6
  %i10 = load ptr, ptr %i1, align 8
  %i11 = icmp ne ptr %i10, null
  br i1 %i11, label %bb12, label %bb19, !structurizecfg.uniform !8

bb12:                                             ; preds = %bb9
  %i13 = load ptr, ptr %i1, align 8
  %i14 = load i32, ptr %i13, align 8
  %i15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %i14)
  %i16 = load ptr, ptr %i1, align 8
  %i17 = getelementptr inbounds nuw %struct.node, ptr %i16, i32 0, i32 1
  %i18 = load ptr, ptr %i17, align 8
  store ptr %i18, ptr %i1, align 8
  br label %bb9, !llvm.loop !17, !structurizecfg.uniform !8

bb19:                                             ; preds = %bb9
  %i20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %bb21, !structurizecfg.uniform !8

bb21:                                             ; preds = %bb19, %bb4
  ret void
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
  %i4 = load ptr, ptr %i, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %i6 = call i32 @_vfscanf_l(ptr noundef %i5, ptr noundef %i4, ptr noundef null, ptr noundef %i3)
  store i32 %i6, ptr %i1, align 4
  call void @llvm.va_end.p0(ptr %i2)
  %i7 = load i32, ptr %i1, align 4
  ret i32 %i7
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %arg, i32 noundef %arg1) #0 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  store i32 %arg1, ptr %i, align 4
  store ptr %arg, ptr %i2, align 8
  %i4 = call noalias ptr @malloc(i64 noundef 16) #6
  store ptr %i4, ptr %i3, align 8
  %i5 = load i32, ptr %i, align 4
  %i6 = load ptr, ptr %i3, align 8
  store i32 %i5, ptr %i6, align 8
  %i7 = load ptr, ptr %i2, align 8
  %i8 = load ptr, ptr %i3, align 8
  %i9 = getelementptr inbounds nuw %struct.node, ptr %i8, i32 0, i32 1
  store ptr %i7, ptr %i9, align 8
  %i10 = load ptr, ptr %i3, align 8
  store ptr %i10, ptr %i2, align 8
  %i11 = load ptr, ptr %i2, align 8
  ret ptr %i11
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAtEnd(ptr noundef %arg, i32 noundef %arg1) #0 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  store i32 %arg1, ptr %i, align 4
  store ptr %arg, ptr %i2, align 8
  %i5 = call noalias ptr @malloc(i64 noundef 16) #6
  store ptr %i5, ptr %i4, align 8
  %i6 = load i32, ptr %i, align 4
  %i7 = load ptr, ptr %i4, align 8
  store i32 %i6, ptr %i7, align 8
  %i8 = load ptr, ptr %i2, align 8
  store ptr %i8, ptr %i3, align 8
  br label %bb9

bb9:                                              ; preds = %bb14, %bb
  %i10 = load ptr, ptr %i3, align 8
  %i11 = getelementptr inbounds nuw %struct.node, ptr %i10, i32 0, i32 1
  %i12 = load ptr, ptr %i11, align 8
  %i13 = icmp ne ptr %i12, null
  br i1 %i13, label %bb14, label %bb18, !structurizecfg.uniform !8

bb14:                                             ; preds = %bb9
  %i15 = load ptr, ptr %i3, align 8
  %i16 = getelementptr inbounds nuw %struct.node, ptr %i15, i32 0, i32 1
  %i17 = load ptr, ptr %i16, align 8
  store ptr %i17, ptr %i3, align 8
  br label %bb9, !llvm.loop !18, !structurizecfg.uniform !8

bb18:                                             ; preds = %bb9
  %i19 = load ptr, ptr %i4, align 8
  %i20 = load ptr, ptr %i3, align 8
  %i21 = getelementptr inbounds nuw %struct.node, ptr %i20, i32 0, i32 1
  store ptr %i19, ptr %i21, align 8
  %i22 = load ptr, ptr %i4, align 8
  %i23 = getelementptr inbounds nuw %struct.node, ptr %i22, i32 0, i32 1
  store ptr null, ptr %i23, align 8
  %i24 = load ptr, ptr %i2, align 8
  ret ptr %i24
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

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
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load ptr, ptr %i5, align 8
  %i10 = load ptr, ptr %i6, align 8
  %i11 = call i32 @_vsnprintf_l(ptr noundef %i10, i64 noundef -1, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i11
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef %arg3, ptr noundef %arg4, ptr noundef %arg5, ptr noundef %arg6) #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i7 = alloca ptr, align 8
  %i8 = alloca ptr, align 8
  %i9 = alloca i64, align 8
  %i10 = alloca ptr, align 8
  %i11 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem1 = alloca i32, align 4
  store ptr %arg6, ptr %i, align 8
  store ptr %arg5, ptr %i7, align 8
  store ptr %arg4, ptr %i8, align 8
  store i64 %arg3, ptr %i9, align 8
  store ptr %arg, ptr %i10, align 8
  %i12 = load ptr, ptr %i, align 8
  %i13 = load ptr, ptr %i7, align 8
  %i14 = load ptr, ptr %i8, align 8
  %i15 = load i64, ptr %i9, align 8
  %i16 = load ptr, ptr %i10, align 8
  %i17 = call ptr @__local_stdio_printf_options()
  %i18 = load i64, ptr %i17, align 8
  %i19 = or i64 %i18, 1
  %i20 = call i32 @__stdio_common_vsprintf(i64 noundef %i19, ptr noundef %i16, i64 noundef %i15, ptr noundef %i14, ptr noundef %i13, ptr noundef %i12)
  store i32 %i20, ptr %i11, align 4
  %i21 = load i32, ptr %i11, align 4
  %i22 = icmp slt i32 %i21, 0
  br i1 %i22, label %bb23, label %bb24, !structurizecfg.uniform !8

bb23:                                             ; preds = %bb
  store i32 -1, ptr %.reg2mem1, align 4
  br label %bb26, !structurizecfg.uniform !8

bb24:                                             ; preds = %bb
  %i25 = load i32, ptr %i11, align 4
  store i32 %i25, ptr %.reg2mem, align 4
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %.reg2mem1, align 4
  br label %bb26, !structurizecfg.uniform !8

bb26:                                             ; preds = %bb24, %bb23
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #4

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
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load ptr, ptr %i5, align 8
  %i10 = load ptr, ptr %i6, align 8
  %i11 = call ptr @__local_stdio_printf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 @__stdio_common_vfprintf(i64 noundef %i12, ptr noundef %i10, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i13
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #4

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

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
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load ptr, ptr %i5, align 8
  %i10 = load ptr, ptr %i6, align 8
  %i11 = call ptr @__local_stdio_scanf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 @__stdio_common_vfscanf(i64 noundef %i12, ptr noundef %i10, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i13
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
bb:
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { noreturn }
attributes #6 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\cycle-in-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
!13 = distinct !{!13, !10}
!14 = distinct !{!14, !10}
!15 = distinct !{!15, !10}
!16 = distinct !{!16, !10}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !10}
