; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_pdmwhbud\input.ll'
source_filename = "benchmarks\\binary-tree-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" = comdat any

$"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"\0ASorted list is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Tree is empty\0A\00", comdat, align 1
@top = dso_local global i32 0, align 4
@"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Stack Overflow\0A\00", comdat, align 1
@stack = dso_local global [100 x ptr] zeroinitializer, align 16
@"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Stack Underflow\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
bb:
  %i = alloca i32, align 4
  %i3 = alloca ptr, align 8
  %i4 = alloca [100 x i32], align 16
  %i5 = alloca i32, align 4
  %i6 = alloca i32, align 4
  store i32 0, ptr %i, align 4
  store ptr null, ptr %i3, align 8
  %i7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %i8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i5)
  store i32 0, ptr %i6, align 4
  br label %bb9

bb9:                                              ; preds = %Flow2, %bb
  %i10 = load i32, ptr %i6, align 4
  %i11 = load i32, ptr %i5, align 4
  %i12 = icmp slt i32 %i10, %i11
  br i1 %i12, label %bb13, label %Flow2, !structurizecfg.uniform !8

bb13:                                             ; preds = %bb9
  %i14 = load i32, ptr %i6, align 4
  %i15 = add nsw i32 %i14, 1
  %i16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %i15)
  %i17 = load i32, ptr %i6, align 4
  %i18 = sext i32 %i17 to i64
  %i19 = getelementptr inbounds [100 x i32], ptr %i4, i64 0, i64 %i18
  %i20 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i19)
  %i21 = load i32, ptr %i6, align 4
  %i22 = add nsw i32 %i21, 1
  store i32 %i22, ptr %i6, align 4
  br label %Flow2, !structurizecfg.uniform !8

Flow2:                                            ; preds = %bb13, %bb9
  %i23 = phi i1 [ false, %bb13 ], [ true, %bb9 ]
  br i1 %i23, label %bb24, label %bb9, !structurizecfg.uniform !8

bb24:                                             ; preds = %Flow2
  store i32 0, ptr %i6, align 4
  br label %bb25

bb25:                                             ; preds = %Flow1, %bb24
  %i26 = load i32, ptr %i6, align 4
  %i27 = load i32, ptr %i5, align 4
  %i28 = icmp slt i32 %i26, %i27
  br i1 %i28, label %bb29, label %Flow1, !structurizecfg.uniform !8

bb29:                                             ; preds = %bb25
  %i30 = load i32, ptr %i6, align 4
  %i31 = sext i32 %i30 to i64
  %i32 = getelementptr inbounds [100 x i32], ptr %i4, i64 0, i64 %i31
  %i33 = load i32, ptr %i32, align 4
  %i34 = load ptr, ptr %i3, align 8
  %i35 = call ptr @insertNode(ptr noundef %i34, i32 noundef %i33)
  store ptr %i35, ptr %i3, align 8
  %i36 = load i32, ptr %i6, align 4
  %i37 = add nsw i32 %i36, 1
  store i32 %i37, ptr %i6, align 4
  br label %Flow1, !structurizecfg.uniform !8

Flow1:                                            ; preds = %bb29, %bb25
  %i38 = phi i1 [ false, %bb29 ], [ true, %bb25 ]
  br i1 %i38, label %bb39, label %bb25, !structurizecfg.uniform !8

bb39:                                             ; preds = %Flow1
  %i40 = load ptr, ptr %i3, align 8
  call void @inorder(ptr noundef %i40, ptr noundef %i4)
  %i41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@")
  store i32 0, ptr %i6, align 4
  br label %bb42

bb42:                                             ; preds = %Flow, %bb39
  %i43 = load i32, ptr %i6, align 4
  %i44 = load i32, ptr %i5, align 4
  %i45 = icmp slt i32 %i43, %i44
  br i1 %i45, label %bb46, label %Flow, !structurizecfg.uniform !8

bb46:                                             ; preds = %bb42
  %i47 = load i32, ptr %i6, align 4
  %i48 = sext i32 %i47 to i64
  %i49 = getelementptr inbounds [100 x i32], ptr %i4, i64 0, i64 %i48
  %i50 = load i32, ptr %i49, align 4
  %i51 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %i50)
  %i52 = load i32, ptr %i6, align 4
  %i53 = add nsw i32 %i52, 1
  store i32 %i53, ptr %i6, align 4
  br label %Flow, !structurizecfg.uniform !8

Flow:                                             ; preds = %bb46, %bb42
  %i54 = phi i1 [ false, %bb46 ], [ true, %bb42 ]
  br i1 %i54, label %bb55, label %bb42, !structurizecfg.uniform !8

bb55:                                             ; preds = %Flow
  %i56 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %i57 = load ptr, ptr %i3, align 8
  %i58 = call ptr @Destroy(ptr noundef %i57)
  store ptr %i58, ptr %i3, align 8
  %i59 = load i32, ptr %i, align 4
  ret i32 %i59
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
define dso_local ptr @insertNode(ptr noundef %arg, i32 noundef %arg4) #0 {
bb:
  %i = alloca i32, align 4
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  %i7 = alloca ptr, align 8
  %i8 = alloca ptr, align 8
  store i32 %arg4, ptr %i, align 4
  store ptr %arg, ptr %i5, align 8
  %i9 = load ptr, ptr %i5, align 8
  store ptr %i9, ptr %i8, align 8
  store ptr null, ptr %i7, align 8
  br label %bb10

bb10:                                             ; preds = %Flow3, %bb
  %i11 = load ptr, ptr %i8, align 8
  %i12 = icmp ne ptr %i11, null
  br i1 %i12, label %bb13, label %Flow3, !structurizecfg.uniform !8

bb13:                                             ; preds = %bb10
  %i14 = load ptr, ptr %i8, align 8
  store ptr %i14, ptr %i7, align 8
  %i15 = load i32, ptr %i, align 4
  %i16 = load ptr, ptr %i8, align 8
  %i17 = getelementptr inbounds nuw %struct.node, ptr %i16, i32 0, i32 1
  %i18 = load i32, ptr %i17, align 8
  %i19 = icmp sge i32 %i15, %i18
  br i1 %i19, label %bb24, label %Flow2, !structurizecfg.uniform !8

Flow2:                                            ; preds = %bb24, %bb13
  %i20 = phi i1 [ false, %bb24 ], [ true, %bb13 ]
  br i1 %i20, label %bb21, label %bb29, !structurizecfg.uniform !8

bb21:                                             ; preds = %Flow2
  %i22 = load ptr, ptr %i8, align 8
  %i23 = load ptr, ptr %i22, align 8
  store ptr %i23, ptr %i8, align 8
  br label %bb29, !structurizecfg.uniform !8

bb24:                                             ; preds = %bb13
  %i25 = load ptr, ptr %i8, align 8
  %i26 = getelementptr inbounds nuw %struct.node, ptr %i25, i32 0, i32 2
  %i27 = load ptr, ptr %i26, align 8
  store ptr %i27, ptr %i8, align 8
  br label %Flow2, !structurizecfg.uniform !8

Flow3:                                            ; preds = %bb29, %bb10
  %i28 = phi i1 [ false, %bb29 ], [ true, %bb10 ]
  br i1 %i28, label %bb30, label %bb10, !structurizecfg.uniform !8

bb29:                                             ; preds = %bb21, %Flow2
  br label %Flow3, !structurizecfg.uniform !8

bb30:                                             ; preds = %Flow3
  %i31 = load i32, ptr %i, align 4
  %i32 = call ptr @getnode(i32 noundef %i31)
  store ptr %i32, ptr %i6, align 8
  %i33 = load ptr, ptr %i7, align 8
  %i34 = icmp ne ptr %i33, null
  br i1 %i34, label %bb37, label %Flow1, !structurizecfg.uniform !8

bb35:                                             ; preds = %Flow1
  %i36 = load ptr, ptr %i6, align 8
  store ptr %i36, ptr %i5, align 8
  br label %bb53, !structurizecfg.uniform !8

bb37:                                             ; preds = %bb30
  %i38 = load i32, ptr %i, align 4
  %i39 = load ptr, ptr %i7, align 8
  %i40 = getelementptr inbounds nuw %struct.node, ptr %i39, i32 0, i32 1
  %i41 = load i32, ptr %i40, align 8
  %i42 = icmp sge i32 %i38, %i41
  br i1 %i42, label %bb47, label %Flow, !structurizecfg.uniform !8

Flow:                                             ; preds = %bb47, %bb37
  %i43 = phi i1 [ false, %bb47 ], [ true, %bb37 ]
  br i1 %i43, label %bb44, label %bb52, !structurizecfg.uniform !8

bb44:                                             ; preds = %Flow
  %i45 = load ptr, ptr %i6, align 8
  %i46 = load ptr, ptr %i7, align 8
  store ptr %i45, ptr %i46, align 8
  br label %bb52, !structurizecfg.uniform !8

bb47:                                             ; preds = %bb37
  %i48 = load ptr, ptr %i6, align 8
  %i49 = load ptr, ptr %i7, align 8
  %i50 = getelementptr inbounds nuw %struct.node, ptr %i49, i32 0, i32 2
  store ptr %i48, ptr %i50, align 8
  br label %Flow, !structurizecfg.uniform !8

Flow1:                                            ; preds = %bb52, %bb30
  %i51 = phi i1 [ false, %bb52 ], [ true, %bb30 ]
  br i1 %i51, label %bb35, label %bb53, !structurizecfg.uniform !8

bb52:                                             ; preds = %bb44, %Flow
  br label %Flow1, !structurizecfg.uniform !8

bb53:                                             ; preds = %bb35, %Flow1
  %i54 = load ptr, ptr %i5, align 8
  ret ptr %i54
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @inorder(ptr noundef %arg, ptr noundef %arg6) #0 {
bb:
  %i = alloca ptr, align 8
  %i7 = alloca ptr, align 8
  %i8 = alloca ptr, align 8
  %i9 = alloca i32, align 4
  store ptr %arg6, ptr %i, align 8
  store ptr %arg, ptr %i7, align 8
  %i10 = load ptr, ptr %i7, align 8
  %i11 = icmp ne ptr %i10, null
  br i1 %i11, label %bb14, label %Flow5, !structurizecfg.uniform !8

bb12:                                             ; preds = %Flow5
  %i13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %bb63, !structurizecfg.uniform !8

bb14:                                             ; preds = %bb
  call void @initializeStack()
  %i15 = load ptr, ptr %i7, align 8
  store ptr %i15, ptr %i8, align 8
  store i32 0, ptr %i9, align 4
  br label %bb17, !structurizecfg.uniform !8

Flow5:                                            ; preds = %bb45, %bb
  %i16 = phi i1 [ false, %bb45 ], [ true, %bb ]
  br i1 %i16, label %bb12, label %bb63, !structurizecfg.uniform !8

bb17:                                             ; preds = %bb14, %Flow4
  br label %bb18, !structurizecfg.uniform !8

bb18:                                             ; preds = %bb17, %Flow
  %i19 = load ptr, ptr %i8, align 8
  %i20 = load ptr, ptr %i19, align 8
  %i21 = icmp ne ptr %i20, null
  br i1 %i21, label %bb22, label %Flow, !structurizecfg.uniform !8

bb22:                                             ; preds = %bb18
  %i23 = load ptr, ptr %i8, align 8
  call void @push(ptr noundef %i23)
  %i24 = load ptr, ptr %i8, align 8
  %i25 = load ptr, ptr %i24, align 8
  store ptr %i25, ptr %i8, align 8
  br label %Flow, !structurizecfg.uniform !8

Flow:                                             ; preds = %bb22, %bb18
  %i26 = phi i1 [ false, %bb22 ], [ true, %bb18 ]
  br i1 %i26, label %bb27, label %bb18, !structurizecfg.uniform !8

bb27:                                             ; preds = %Flow
  br label %bb28, !structurizecfg.uniform !8

bb28:                                             ; preds = %Flow1, %bb27
  %i29 = load ptr, ptr %i8, align 8
  %i30 = getelementptr inbounds nuw %struct.node, ptr %i29, i32 0, i32 2
  %i31 = load ptr, ptr %i30, align 8
  %i32 = icmp eq ptr %i31, null
  br i1 %i32, label %bb33, label %Flow1, !structurizecfg.uniform !8

bb33:                                             ; preds = %bb28
  %i34 = load ptr, ptr %i8, align 8
  %i35 = getelementptr inbounds nuw %struct.node, ptr %i34, i32 0, i32 1
  %i36 = load i32, ptr %i35, align 8
  %i37 = load ptr, ptr %i, align 8
  %i38 = load i32, ptr %i9, align 4
  %i39 = add nsw i32 %i38, 1
  store i32 %i39, ptr %i9, align 4
  %i40 = sext i32 %i38 to i64
  %i41 = getelementptr inbounds i32, ptr %i37, i64 %i40
  store i32 %i36, ptr %i41, align 4
  %i42 = call i32 @empty()
  %i43 = icmp eq i32 %i42, 0
  br i1 %i43, label %bb48, label %Flow2, !structurizecfg.uniform !8

Flow4:                                            ; preds = %bb51, %Flow3
  %i44 = phi i1 [ false, %bb51 ], [ true, %Flow3 ]
  br i1 %i44, label %bb45, label %bb17, !structurizecfg.uniform !8

bb45:                                             ; preds = %Flow4
  br label %Flow5, !structurizecfg.uniform !8

Flow1:                                            ; preds = %Flow2, %bb28
  %i46 = phi i1 [ %i50, %Flow2 ], [ true, %bb28 ]
  %i47 = phi i1 [ false, %Flow2 ], [ true, %bb28 ]
  br i1 %i46, label %Flow3, label %bb28, !structurizecfg.uniform !8

bb48:                                             ; preds = %bb33
  %i49 = call ptr @pop()
  store ptr %i49, ptr %i8, align 8
  br label %Flow2, !structurizecfg.uniform !8

Flow2:                                            ; preds = %bb48, %bb33
  %i50 = phi i1 [ false, %bb48 ], [ true, %bb33 ]
  br label %Flow1, !structurizecfg.uniform !8

Flow3:                                            ; preds = %Flow1
  %.lcssa = phi i1 [ %i47, %Flow1 ]
  br i1 %.lcssa, label %bb51, label %Flow4, !structurizecfg.uniform !8

bb51:                                             ; preds = %Flow3
  %i52 = load ptr, ptr %i8, align 8
  %i53 = getelementptr inbounds nuw %struct.node, ptr %i52, i32 0, i32 1
  %i54 = load i32, ptr %i53, align 8
  %i55 = load ptr, ptr %i, align 8
  %i56 = load i32, ptr %i9, align 4
  %i57 = add nsw i32 %i56, 1
  store i32 %i57, ptr %i9, align 4
  %i58 = sext i32 %i56 to i64
  %i59 = getelementptr inbounds i32, ptr %i55, i64 %i58
  store i32 %i54, ptr %i59, align 4
  %i60 = load ptr, ptr %i8, align 8
  %i61 = getelementptr inbounds nuw %struct.node, ptr %i60, i32 0, i32 2
  %i62 = load ptr, ptr %i61, align 8
  store ptr %i62, ptr %i8, align 8
  br label %Flow4, !structurizecfg.uniform !8

bb63:                                             ; preds = %bb12, %Flow5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local noalias noundef ptr @Destroy(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i1 = load ptr, ptr %i, align 8
  %i2 = icmp ne ptr %i1, null
  br i1 %i2, label %bb3, label %bb12, !structurizecfg.uniform !8

bb3:                                              ; preds = %bb
  %i4 = load ptr, ptr %i, align 8
  %i5 = load ptr, ptr %i4, align 8
  %i6 = call ptr @Destroy(ptr noundef %i5)
  %i7 = load ptr, ptr %i, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 2
  %i9 = load ptr, ptr %i8, align 8
  %i10 = call ptr @Destroy(ptr noundef %i9)
  %i11 = load ptr, ptr %i, align 8
  call void @free(ptr noundef %i11)
  br label %bb12, !structurizecfg.uniform !8

bb12:                                             ; preds = %bb3, %bb
  ret ptr null
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @getnode(i32 noundef %arg) #0 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca ptr, align 8
  store i32 %arg, ptr %i, align 4
  %i2 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %i2, ptr %i1, align 8
  %i3 = load i32, ptr %i, align 4
  %i4 = load ptr, ptr %i1, align 8
  %i5 = getelementptr inbounds nuw %struct.node, ptr %i4, i32 0, i32 1
  store i32 %i3, ptr %i5, align 8
  %i6 = load ptr, ptr %i1, align 8
  store ptr null, ptr %i6, align 8
  %i7 = load ptr, ptr %i1, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 2
  store ptr null, ptr %i8, align 8
  %i9 = load ptr, ptr %i1, align 8
  ret ptr %i9
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i1 = load i32, ptr @top, align 4
  %i2 = icmp ne i32 %i1, 99
  br i1 %i2, label %bb6, label %Flow, !structurizecfg.uniform !8

Flow:                                             ; preds = %bb6, %bb
  %i3 = phi i1 [ false, %bb6 ], [ true, %bb ]
  br i1 %i3, label %bb4, label %bb12, !structurizecfg.uniform !8

bb4:                                              ; preds = %Flow
  %i5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@")
  br label %bb12, !structurizecfg.uniform !8

bb6:                                              ; preds = %bb
  %i7 = load ptr, ptr %i, align 8
  %i8 = load i32, ptr @top, align 4
  %i9 = add nsw i32 %i8, 1
  store i32 %i9, ptr @top, align 4
  %i10 = sext i32 %i9 to i64
  %i11 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %i10
  store ptr %i7, ptr %i11, align 8
  br label %Flow, !structurizecfg.uniform !8

bb12:                                             ; preds = %bb4, %Flow
  ret void
}

declare dso_local void @free(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeStack() #0 {
bb:
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @pop() #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = load i32, ptr @top, align 4
  %i2 = icmp eq i32 %i1, -1
  br i1 %i2, label %bb3, label %bb5

bb3:                                              ; preds = %bb
  %i4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

bb5:                                              ; preds = %bb
  %i6 = load i32, ptr @top, align 4
  %i7 = add nsw i32 %i6, -1
  store i32 %i7, ptr @top, align 4
  %i8 = sext i32 %i6 to i64
  %i9 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %i8
  %i10 = load ptr, ptr %i9, align 8
  store ptr %i10, ptr %i, align 8
  %i11 = load ptr, ptr %i, align 8
  ret ptr %i11
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @empty() #0 {
bb:
  %i = alloca i32, align 4
  %i1 = load i32, ptr @top, align 4
  %i2 = icmp ne i32 %i1, -1
  br i1 %i2, label %bb5, label %Flow, !structurizecfg.uniform !8

Flow:                                             ; preds = %bb5, %bb
  %i3 = phi i1 [ false, %bb5 ], [ true, %bb ]
  br i1 %i3, label %bb4, label %bb6, !structurizecfg.uniform !8

bb4:                                              ; preds = %Flow
  store i32 1, ptr %i, align 4
  br label %bb6, !structurizecfg.uniform !8

bb5:                                              ; preds = %bb
  store i32 0, ptr %i, align 4
  br label %Flow, !structurizecfg.uniform !8

bb6:                                              ; preds = %bb4, %Flow
  %i7 = load i32, ptr %i, align 4
  ret i32 %i7
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
bb:
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { allocsize(0) }
attributes #6 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-tree-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{}
