; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_5tgmxqvn\input.ll'
source_filename = "benchmarks\\single-linked-list-header-node.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@" = comdat any

$"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@" = comdat any

$"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@" = comdat any

$"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@" = comdat any

$"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@" = comdat any

$"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = comdat any

$"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display list\0A\00", comdat, align 1
@"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"2.Insert a node at the end of the list\0A\00", comdat, align 1
@"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"3.Insert a new node before a node\0A\00", comdat, align 1
@"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"4.Insert at a given position\0A\00", comdat, align 1
@"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"5.Delete a node\0A\00", comdat, align 1
@"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"6.Reverse the list\0A\00", comdat, align 1
@"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"7.Quit\0A\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the position at which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Wrong choice\0A\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"List is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"You can insert only upto %dth position\0A\0A\00", comdat, align 1
@"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Element %d not found\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
bb:
  %i = alloca i32, align 4
  %i11 = alloca i32, align 4
  %i12 = alloca i32, align 4
  %i13 = alloca i32, align 4
  %i14 = alloca i32, align 4
  %i15 = alloca ptr, align 8
  store i32 0, ptr %i, align 4
  %i16 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %i16, ptr %i15, align 8
  %i17 = load ptr, ptr %i15, align 8
  %i18 = getelementptr inbounds nuw %struct.node, ptr %i17, i32 0, i32 0
  store i32 0, ptr %i18, align 8
  %i19 = load ptr, ptr %i15, align 8
  %i20 = getelementptr inbounds nuw %struct.node, ptr %i19, i32 0, i32 1
  store ptr null, ptr %i20, align 8
  %i21 = load ptr, ptr %i15, align 8
  call void @createList(ptr noundef %i21)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %bb22

bb22:                                             ; preds = %bb69, %bb
  %i23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@")
  %i24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@")
  %i25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@")
  %i26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@")
  %i27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@")
  %i28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@")
  %i29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@")
  %i30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %i31 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i11)
  %i32 = load i32, ptr %i11, align 4
  %i33 = icmp eq i32 %i32, 7
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 4, i32 0, i64 -1)
  br i1 %i33, label %bb34, label %bb35

bb34:                                             ; preds = %bb22
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 14, i32 0, i64 -1)
  br label %bb70

bb35:                                             ; preds = %bb22
  %i36 = load i32, ptr %i11, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 15, i32 0, i64 -1)
  br label %NodeBlock9

NodeBlock9:                                       ; preds = %bb35
  %Pivot10 = icmp slt i32 %i36, 4
  br i1 %Pivot10, label %NodeBlock1, label %NodeBlock7

NodeBlock7:                                       ; preds = %NodeBlock9
  %Pivot8 = icmp slt i32 %i36, 5
  br i1 %Pivot8, label %bb52, label %NodeBlock5

NodeBlock5:                                       ; preds = %NodeBlock7
  %Pivot6 = icmp slt i32 %i36, 6
  br i1 %Pivot6, label %bb60, label %LeafBlock3

LeafBlock3:                                       ; preds = %NodeBlock5
  %SwitchLeaf4 = icmp eq i32 %i36, 6
  br i1 %SwitchLeaf4, label %bb65, label %bb67

NodeBlock1:                                       ; preds = %NodeBlock9
  %Pivot2 = icmp slt i32 %i36, 2
  br i1 %Pivot2, label %LeafBlock, label %NodeBlock

NodeBlock:                                        ; preds = %NodeBlock1
  %Pivot = icmp slt i32 %i36, 3
  br i1 %Pivot, label %bb39, label %bb44

LeafBlock:                                        ; preds = %NodeBlock1
  %SwitchLeaf = icmp eq i32 %i36, 1
  br i1 %SwitchLeaf, label %bb37, label %bb67

bb37:                                             ; preds = %LeafBlock
  %i38 = load ptr, ptr %i15, align 8
  call void @displayList(ptr noundef %i38)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  br label %bb69

bb39:                                             ; preds = %NodeBlock
  %i40 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i41 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i12)
  %i42 = load i32, ptr %i12, align 4
  %i43 = load ptr, ptr %i15, align 8
  call void @insertAtEnd(ptr noundef %i43, i32 noundef %i42)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 18, i32 0, i64 -1)
  br label %bb69

bb44:                                             ; preds = %NodeBlock
  %i45 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i46 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i12)
  %i47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %i48 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i13)
  %i49 = load i32, ptr %i13, align 4
  %i50 = load i32, ptr %i12, align 4
  %i51 = load ptr, ptr %i15, align 8
  call void @insertBefore(ptr noundef %i51, i32 noundef %i50, i32 noundef %i49)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  br label %bb69

bb52:                                             ; preds = %NodeBlock7
  %i53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i54 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i12)
  %i55 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@")
  %i56 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i14)
  %i57 = load i32, ptr %i14, align 4
  %i58 = load i32, ptr %i12, align 4
  %i59 = load ptr, ptr %i15, align 8
  call void @insertAtPosition(ptr noundef %i59, i32 noundef %i58, i32 noundef %i57)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 28, i32 0, i64 -1)
  br label %bb69

bb60:                                             ; preds = %NodeBlock5
  %i61 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %i62 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i12)
  %i63 = load i32, ptr %i12, align 4
  %i64 = load ptr, ptr %i15, align 8
  call void @deleteNode(ptr noundef %i64, i32 noundef %i63)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 34, i32 0, i64 -1)
  br label %bb69

bb65:                                             ; preds = %LeafBlock3
  %i66 = load ptr, ptr %i15, align 8
  call void @reverse(ptr noundef %i66)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 38, i32 0, i64 -1)
  br label %bb69

bb67:                                             ; preds = %LeafBlock3, %LeafBlock
  %i68 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 40, i32 0, i64 -1)
  br label %bb69

bb69:                                             ; preds = %bb67, %bb65, %bb60, %bb52, %bb44, %bb39, %bb37
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 42, i32 0, i64 -1)
  br label %bb22

bb70:                                             ; preds = %bb34
  %i71 = load i32, ptr %i, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 43, i32 0, i64 -1)
  ret i32 %i71
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @createList(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca i32, align 4
  %i2 = alloca i32, align 4
  %i3 = alloca i32, align 4
  store ptr %arg, ptr %i, align 8
  %i4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %i5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i2)
  store i32 1, ptr %i1, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 1, i32 0, i64 -1)
  br label %bb6

bb6:                                              ; preds = %bb15, %bb
  %i7 = load i32, ptr %i1, align 4
  %i8 = load i32, ptr %i2, align 4
  %i9 = icmp sle i32 %i7, %i8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 4, i32 0, i64 -1)
  br i1 %i9, label %bb10, label %bb18

bb10:                                             ; preds = %bb6
  %i11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i12 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i3)
  %i13 = load i32, ptr %i3, align 4
  %i14 = load ptr, ptr %i, align 8
  call void @insertAtEnd(ptr noundef %i14, i32 noundef %i13)
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 5, i32 0, i64 -1)
  br label %bb15

bb15:                                             ; preds = %bb10
  %i16 = load i32, ptr %i1, align 4
  %i17 = add nsw i32 %i16, 1
  store i32 %i17, ptr %i1, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 9, i32 0, i64 -1)
  br label %bb6, !llvm.loop !22

bb18:                                             ; preds = %bb6
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 10, i32 0, i64 -1)
  ret void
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
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %i7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i2 = load ptr, ptr %i, align 8
  %i3 = getelementptr inbounds nuw %struct.node, ptr %i2, i32 0, i32 1
  %i4 = load ptr, ptr %i3, align 8
  %i5 = icmp eq ptr %i4, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 1, i32 0, i64 -1)
  br i1 %i5, label %bb6, label %bb8

bb6:                                              ; preds = %bb
  %i7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 2, i32 0, i64 -1)
  br label %bb26

bb8:                                              ; preds = %bb
  %i9 = load ptr, ptr %i, align 8
  %i10 = getelementptr inbounds nuw %struct.node, ptr %i9, i32 0, i32 1
  %i11 = load ptr, ptr %i10, align 8
  store ptr %i11, ptr %i1, align 8
  %i12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 4, i32 0, i64 -1)
  br label %bb13

bb13:                                             ; preds = %bb16, %bb8
  %i14 = load ptr, ptr %i1, align 8
  %i15 = icmp ne ptr %i14, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 6, i32 0, i64 -1)
  br i1 %i15, label %bb16, label %bb24

bb16:                                             ; preds = %bb13
  %i17 = load ptr, ptr %i1, align 8
  %i18 = getelementptr inbounds nuw %struct.node, ptr %i17, i32 0, i32 0
  %i19 = load i32, ptr %i18, align 8
  %i20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %i19)
  %i21 = load ptr, ptr %i1, align 8
  %i22 = getelementptr inbounds nuw %struct.node, ptr %i21, i32 0, i32 1
  %i23 = load ptr, ptr %i22, align 8
  store ptr %i23, ptr %i1, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 7, i32 0, i64 -1)
  br label %bb13, !llvm.loop !24

bb24:                                             ; preds = %bb13
  %i25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 9, i32 0, i64 -1)
  br label %bb26

bb26:                                             ; preds = %bb24, %bb6
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 11, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %arg, i32 noundef %arg1) #0 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  store i32 %arg1, ptr %i, align 4
  store ptr %arg, ptr %i2, align 8
  %i5 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %i5, ptr %i4, align 8
  %i6 = load i32, ptr %i, align 4
  %i7 = load ptr, ptr %i4, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 0
  store i32 %i6, ptr %i8, align 8
  %i9 = load ptr, ptr %i2, align 8
  store ptr %i9, ptr %i3, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 1, i32 0, i64 -1)
  br label %bb10

bb10:                                             ; preds = %bb15, %bb
  %i11 = load ptr, ptr %i3, align 8
  %i12 = getelementptr inbounds nuw %struct.node, ptr %i11, i32 0, i32 1
  %i13 = load ptr, ptr %i12, align 8
  %i14 = icmp ne ptr %i13, null
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 3, i32 0, i64 -1)
  br i1 %i14, label %bb15, label %bb19

bb15:                                             ; preds = %bb10
  %i16 = load ptr, ptr %i3, align 8
  %i17 = getelementptr inbounds nuw %struct.node, ptr %i16, i32 0, i32 1
  %i18 = load ptr, ptr %i17, align 8
  store ptr %i18, ptr %i3, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 4, i32 0, i64 -1)
  br label %bb10, !llvm.loop !25

bb19:                                             ; preds = %bb10
  %i20 = load ptr, ptr %i4, align 8
  %i21 = load ptr, ptr %i3, align 8
  %i22 = getelementptr inbounds nuw %struct.node, ptr %i21, i32 0, i32 1
  store ptr %i20, ptr %i22, align 8
  %i23 = load ptr, ptr %i4, align 8
  %i24 = getelementptr inbounds nuw %struct.node, ptr %i23, i32 0, i32 1
  store ptr null, ptr %i24, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 5, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertBefore(ptr noundef %arg, i32 noundef %arg1, i32 noundef %arg2) #0 {
bb:
  %i = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store i32 %arg2, ptr %i, align 4
  store i32 %arg1, ptr %i3, align 4
  store ptr %arg, ptr %i4, align 8
  %i7 = load ptr, ptr %i4, align 8
  store ptr %i7, ptr %i6, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 1, i32 0, i64 -1)
  br label %bb8

bb8:                                              ; preds = %bb22, %bb
  %i9 = load ptr, ptr %i6, align 8
  %i10 = getelementptr inbounds nuw %struct.node, ptr %i9, i32 0, i32 1
  %i11 = load ptr, ptr %i10, align 8
  %i12 = icmp ne ptr %i11, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 2, i32 0, i64 -1)
  br i1 %i12, label %bb13, label %.loopexit

bb13:                                             ; preds = %bb8
  %i14 = load ptr, ptr %i6, align 8
  %i15 = getelementptr inbounds nuw %struct.node, ptr %i14, i32 0, i32 1
  %i16 = load ptr, ptr %i15, align 8
  %i17 = getelementptr inbounds nuw %struct.node, ptr %i16, i32 0, i32 0
  %i18 = load i32, ptr %i17, align 8
  %i19 = load i32, ptr %i, align 4
  %i20 = icmp eq i32 %i18, %i19
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 3, i32 0, i64 -1)
  br i1 %i20, label %bb21, label %bb22

bb21:                                             ; preds = %bb13
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 4, i32 0, i64 -1)
  br label %bb26

bb22:                                             ; preds = %bb13
  %i23 = load ptr, ptr %i6, align 8
  %i24 = getelementptr inbounds nuw %struct.node, ptr %i23, i32 0, i32 1
  %i25 = load ptr, ptr %i24, align 8
  store ptr %i25, ptr %i6, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 5, i32 0, i64 -1)
  br label %bb8, !llvm.loop !26

.loopexit:                                        ; preds = %bb8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 6, i32 0, i64 -1)
  br label %bb26

bb26:                                             ; preds = %.loopexit, %bb21
  %i27 = load ptr, ptr %i6, align 8
  %i28 = getelementptr inbounds nuw %struct.node, ptr %i27, i32 0, i32 1
  %i29 = load ptr, ptr %i28, align 8
  %i30 = icmp eq ptr %i29, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 7, i32 0, i64 -1)
  br i1 %i30, label %bb31, label %bb34

bb31:                                             ; preds = %bb26
  %i32 = load i32, ptr %i, align 4
  %i33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %i32)
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 8, i32 0, i64 -1)
  br label %bb47

bb34:                                             ; preds = %bb26
  %i35 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %i35, ptr %i5, align 8
  %i36 = load i32, ptr %i3, align 4
  %i37 = load ptr, ptr %i5, align 8
  %i38 = getelementptr inbounds nuw %struct.node, ptr %i37, i32 0, i32 0
  store i32 %i36, ptr %i38, align 8
  %i39 = load ptr, ptr %i6, align 8
  %i40 = getelementptr inbounds nuw %struct.node, ptr %i39, i32 0, i32 1
  %i41 = load ptr, ptr %i40, align 8
  %i42 = load ptr, ptr %i5, align 8
  %i43 = getelementptr inbounds nuw %struct.node, ptr %i42, i32 0, i32 1
  store ptr %i41, ptr %i43, align 8
  %i44 = load ptr, ptr %i5, align 8
  %i45 = load ptr, ptr %i6, align 8
  %i46 = getelementptr inbounds nuw %struct.node, ptr %i45, i32 0, i32 1
  store ptr %i44, ptr %i46, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 10, i32 0, i64 -1)
  br label %bb47

bb47:                                             ; preds = %bb34, %bb31
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 12, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtPosition(ptr noundef %arg, i32 noundef %arg1, i32 noundef %arg2) #0 {
bb:
  %i = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  %i7 = alloca i32, align 4
  store i32 %arg2, ptr %i, align 4
  store i32 %arg1, ptr %i3, align 4
  store ptr %arg, ptr %i4, align 8
  %i8 = load ptr, ptr %i4, align 8
  store ptr %i8, ptr %i6, align 8
  store i32 1, ptr %i7, align 4
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 1, i32 0, i64 -1)
  br label %bb9

bb9:                                              ; preds = %bb23, %bb
  %i10 = load i32, ptr %i7, align 4
  %i11 = load i32, ptr %i, align 4
  %i12 = sub nsw i32 %i11, 1
  %i13 = icmp sle i32 %i10, %i12
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 2, i32 0, i64 -1)
  br i1 %i13, label %bb14, label %bb17

bb14:                                             ; preds = %bb9
  %i15 = load ptr, ptr %i6, align 8
  %i16 = icmp ne ptr %i15, null
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 3, i32 0, i64 -1)
  br label %bb17

bb17:                                             ; preds = %bb14, %bb9
  %i18 = phi i1 [ false, %bb9 ], [ %i16, %bb14 ]
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 4, i32 0, i64 -1)
  br i1 %i18, label %bb19, label %bb26

bb19:                                             ; preds = %bb17
  %i20 = load ptr, ptr %i6, align 8
  %i21 = getelementptr inbounds nuw %struct.node, ptr %i20, i32 0, i32 1
  %i22 = load ptr, ptr %i21, align 8
  store ptr %i22, ptr %i6, align 8
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 5, i32 0, i64 -1)
  br label %bb23

bb23:                                             ; preds = %bb19
  %i24 = load i32, ptr %i7, align 4
  %i25 = add nsw i32 %i24, 1
  store i32 %i25, ptr %i7, align 4
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 6, i32 0, i64 -1)
  br label %bb9, !llvm.loop !27

bb26:                                             ; preds = %bb17
  %i27 = load ptr, ptr %i6, align 8
  %i28 = icmp eq ptr %i27, null
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 7, i32 0, i64 -1)
  br i1 %i28, label %bb29, label %bb33

bb29:                                             ; preds = %bb26
  %i30 = load i32, ptr %i7, align 4
  %i31 = sub nsw i32 %i30, 1
  %i32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@", i32 noundef %i31)
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 8, i32 0, i64 -1)
  br label %bb46

bb33:                                             ; preds = %bb26
  %i34 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %i34, ptr %i5, align 8
  %i35 = load i32, ptr %i3, align 4
  %i36 = load ptr, ptr %i5, align 8
  %i37 = getelementptr inbounds nuw %struct.node, ptr %i36, i32 0, i32 0
  store i32 %i35, ptr %i37, align 8
  %i38 = load ptr, ptr %i6, align 8
  %i39 = getelementptr inbounds nuw %struct.node, ptr %i38, i32 0, i32 1
  %i40 = load ptr, ptr %i39, align 8
  %i41 = load ptr, ptr %i5, align 8
  %i42 = getelementptr inbounds nuw %struct.node, ptr %i41, i32 0, i32 1
  store ptr %i40, ptr %i42, align 8
  %i43 = load ptr, ptr %i5, align 8
  %i44 = load ptr, ptr %i6, align 8
  %i45 = getelementptr inbounds nuw %struct.node, ptr %i44, i32 0, i32 1
  store ptr %i43, ptr %i45, align 8
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 10, i32 0, i64 -1)
  br label %bb46

bb46:                                             ; preds = %bb33, %bb29
  call void @llvm.pseudoprobe(i64 -1022724417390281692, i64 12, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @deleteNode(ptr noundef %arg, i32 noundef %arg1) #0 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  store i32 %arg1, ptr %i, align 4
  store ptr %arg, ptr %i2, align 8
  %i5 = load ptr, ptr %i2, align 8
  store ptr %i5, ptr %i4, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 1, i32 0, i64 -1)
  br label %bb6

bb6:                                              ; preds = %bb20, %bb
  %i7 = load ptr, ptr %i4, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 1
  %i9 = load ptr, ptr %i8, align 8
  %i10 = icmp ne ptr %i9, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 2, i32 0, i64 -1)
  br i1 %i10, label %bb11, label %.loopexit

bb11:                                             ; preds = %bb6
  %i12 = load ptr, ptr %i4, align 8
  %i13 = getelementptr inbounds nuw %struct.node, ptr %i12, i32 0, i32 1
  %i14 = load ptr, ptr %i13, align 8
  %i15 = getelementptr inbounds nuw %struct.node, ptr %i14, i32 0, i32 0
  %i16 = load i32, ptr %i15, align 8
  %i17 = load i32, ptr %i, align 4
  %i18 = icmp eq i32 %i16, %i17
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 3, i32 0, i64 -1)
  br i1 %i18, label %bb19, label %bb20

bb19:                                             ; preds = %bb11
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 4, i32 0, i64 -1)
  br label %bb24

bb20:                                             ; preds = %bb11
  %i21 = load ptr, ptr %i4, align 8
  %i22 = getelementptr inbounds nuw %struct.node, ptr %i21, i32 0, i32 1
  %i23 = load ptr, ptr %i22, align 8
  store ptr %i23, ptr %i4, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 5, i32 0, i64 -1)
  br label %bb6, !llvm.loop !28

.loopexit:                                        ; preds = %bb6
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 6, i32 0, i64 -1)
  br label %bb24

bb24:                                             ; preds = %.loopexit, %bb19
  %i25 = load ptr, ptr %i4, align 8
  %i26 = getelementptr inbounds nuw %struct.node, ptr %i25, i32 0, i32 1
  %i27 = load ptr, ptr %i26, align 8
  %i28 = icmp eq ptr %i27, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 7, i32 0, i64 -1)
  br i1 %i28, label %bb29, label %bb32

bb29:                                             ; preds = %bb24
  %i30 = load i32, ptr %i, align 4
  %i31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %i30)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 8, i32 0, i64 -1)
  br label %bb42

bb32:                                             ; preds = %bb24
  %i33 = load ptr, ptr %i4, align 8
  %i34 = getelementptr inbounds nuw %struct.node, ptr %i33, i32 0, i32 1
  %i35 = load ptr, ptr %i34, align 8
  store ptr %i35, ptr %i3, align 8
  %i36 = load ptr, ptr %i3, align 8
  %i37 = getelementptr inbounds nuw %struct.node, ptr %i36, i32 0, i32 1
  %i38 = load ptr, ptr %i37, align 8
  %i39 = load ptr, ptr %i4, align 8
  %i40 = getelementptr inbounds nuw %struct.node, ptr %i39, i32 0, i32 1
  store ptr %i38, ptr %i40, align 8
  %i41 = load ptr, ptr %i3, align 8
  call void @free(ptr noundef %i41)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 10, i32 0, i64 -1)
  br label %bb42

bb42:                                             ; preds = %bb32, %bb29
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 12, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @reverse(ptr noundef %arg) #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  store ptr null, ptr %i1, align 8
  %i4 = load ptr, ptr %i, align 8
  %i5 = getelementptr inbounds nuw %struct.node, ptr %i4, i32 0, i32 1
  %i6 = load ptr, ptr %i5, align 8
  store ptr %i6, ptr %i2, align 8
  call void @llvm.pseudoprobe(i64 -6070109373795886003, i64 1, i32 0, i64 -1)
  br label %bb7

bb7:                                              ; preds = %bb10, %bb
  %i8 = load ptr, ptr %i2, align 8
  %i9 = icmp ne ptr %i8, null
  call void @llvm.pseudoprobe(i64 -6070109373795886003, i64 2, i32 0, i64 -1)
  br i1 %i9, label %bb10, label %bb19

bb10:                                             ; preds = %bb7
  %i11 = load ptr, ptr %i2, align 8
  %i12 = getelementptr inbounds nuw %struct.node, ptr %i11, i32 0, i32 1
  %i13 = load ptr, ptr %i12, align 8
  store ptr %i13, ptr %i3, align 8
  %i14 = load ptr, ptr %i1, align 8
  %i15 = load ptr, ptr %i2, align 8
  %i16 = getelementptr inbounds nuw %struct.node, ptr %i15, i32 0, i32 1
  store ptr %i14, ptr %i16, align 8
  %i17 = load ptr, ptr %i2, align 8
  store ptr %i17, ptr %i1, align 8
  %i18 = load ptr, ptr %i3, align 8
  store ptr %i18, ptr %i2, align 8
  call void @llvm.pseudoprobe(i64 -6070109373795886003, i64 3, i32 0, i64 -1)
  br label %bb7, !llvm.loop !29

bb19:                                             ; preds = %bb7
  %i20 = load ptr, ptr %i1, align 8
  %i21 = load ptr, ptr %i, align 8
  %i22 = getelementptr inbounds nuw %struct.node, ptr %i21, i32 0, i32 1
  store ptr %i20, ptr %i22, align 8
  call void @llvm.pseudoprobe(i64 -6070109373795886003, i64 4, i32 0, i64 -1)
  ret void
}

declare dso_local void @free(ptr noundef) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
bb:
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %i13
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
bb:
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #5 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\single-linked-list-header-node.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2624081020897602054, i64 8444579091344506, !"main"}
!9 = !{i64 -579796838798805386, i64 1407463979234848, !"createList"}
!10 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!11 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!12 = !{i64 3153621217108028480, i64 1126040162866962, !"displayList"}
!13 = !{i64 2513028884163909665, i64 281545371785901, !"insertAtEnd"}
!14 = !{i64 -8686580269943458519, i64 563157676244837, !"insertBefore"}
!15 = !{i64 -1022724417390281692, i64 563158700446698, !"insertAtPosition"}
!16 = !{i64 8137270386883048695, i64 563157676244837, !"deleteNode"}
!17 = !{i64 -6070109373795886003, i64 72162575688, !"reverse"}
!18 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!19 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!20 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!21 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!22 = distinct !{!22, !23}
!23 = !{!"llvm.loop.mustprogress"}
!24 = distinct !{!24, !23}
!25 = distinct !{!25, !23}
!26 = distinct !{!26, !23}
!27 = distinct !{!27, !23}
!28 = distinct !{!28, !23}
!29 = distinct !{!29, !23}
