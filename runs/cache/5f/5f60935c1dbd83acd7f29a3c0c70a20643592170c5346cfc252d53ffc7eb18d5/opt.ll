; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ge2fsq_w\input.ll'
source_filename = "benchmarks\\binary-search-tree-recursive-op.C"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i32, ptr }

$printf = comdat any

$scanf = comdat any

$_vfprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" = comdat any

$"??_C@_09ONGFEOHF@2?4Search?6?$AA@" = comdat any

$"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" = comdat any

$"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@" = comdat any

$"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@" = comdat any

$"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@" = comdat any

$"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@" = comdat any

$"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@" = comdat any

$"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@" = comdat any

$"??_C@_08OPIAAKIA@11?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = comdat any

$"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" = comdat any

$"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = comdat any

$"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = comdat any

$"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@" = comdat any

$"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

$"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" = comdat any

$"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA" = comdat any

@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display Tree\0A\00", comdat, align 1
@"??_C@_09ONGFEOHF@2?4Search?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"2.Search\0A\00", comdat, align 1
@"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"3.Insert a new node\0A\00", comdat, align 1
@"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"4.Delete a node\0A\00", comdat, align 1
@"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"5.Preorder Traversal\0A\00", comdat, align 1
@"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"6.Inorder Traversal\0A\00", comdat, align 1
@"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"7.Postorder Traversal\0A\00", comdat, align 1
@"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"8.Height of tree\0A\00", comdat, align 1
@"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"9.Find Minimum key\0A\00", comdat, align 1
@"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"10.Find Maximum key\0A\00", comdat, align 1
@"??_C@_08OPIAAKIA@11?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"11.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be searched : \00", comdat, align 1
@"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Key not found\0A\00", comdat, align 1
@"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"Key found\0A\00", comdat, align 1
@"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be inserted : \00", comdat, align 1
@"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Enter the key to be deleted : \00", comdat, align 1
@"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Height of tree is %d\0A\00", comdat, align 1
@"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Tree is empty\0A\00", comdat, align 1
@"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Minimum key is %d\0A\00", comdat, align 1
@"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Maximum key is %d\0A\00", comdat, align 1
@"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d already present in tree\0A\00", comdat, align 1
@"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"%d not found\0A\00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" = linkonce_odr dso_local global i64 0, comdat, align 8
@"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA" = linkonce_odr dso_local global i64 0, comdat, align 8

; Function Attrs: mustprogress noinline norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  store i32 0, ptr %i, align 4
  store ptr null, ptr %i1, align 8
  %i6 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef null, i32 noundef 70)
  store ptr %i6, ptr %i1, align 8
  %i8 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i6, i32 noundef 80)
  store ptr %i8, ptr %i1, align 8
  %i10 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i8, i32 noundef 75)
  store ptr %i10, ptr %i1, align 8
  %i12 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i10, i32 noundef 89)
  store ptr %i12, ptr %i1, align 8
  %i14 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i12, i32 noundef 82)
  store ptr %i14, ptr %i1, align 8
  %i16 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i14, i32 noundef 93)
  store ptr %i16, ptr %i1, align 8
  %i18 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i16, i32 noundef 83)
  store ptr %i18, ptr %i1, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %i18, i32 noundef 0)
  %i20 = load ptr, ptr %i1, align 8
  %i21 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i20, i32 noundef 80)
  store ptr %i21, ptr %i1, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %i21, i32 noundef 0)
  br label %codeRepl

codeRepl:                                         ; preds = %bb
  call void @main.bb23(ptr %i3, ptr %i1, ptr %i2, ptr %i4)
  br label %bb40

bb40:                                             ; preds = %codeRepl
  br label %bb107

bb107:                                            ; preds = %bb40
  %i108 = load i32, ptr %i, align 4
  ret i32 %i108
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %arg, i32 noundef %arg1) local_unnamed_addr #1 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  store i32 %arg1, ptr %i, align 4
  store ptr %arg, ptr %i2, align 8
  %i4 = icmp eq ptr %arg, null
  br i1 %i4, label %bb5, label %bb8, !structurizecfg.uniform !9

bb5:                                              ; preds = %bb
  %i6 = load i32, ptr %i, align 4
  %i7 = call noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %i6)
  store ptr %i7, ptr %i2, align 8
  br label %bb41, !structurizecfg.uniform !9

bb8:                                              ; preds = %bb
  %i9 = load i32, ptr %i, align 4
  %i11 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 1
  %i12 = load i32, ptr %i11, align 8
  %i13 = icmp slt i32 %i9, %i12
  br i1 %i13, label %bb14, label %bb22, !structurizecfg.uniform !9

bb14:                                             ; preds = %bb8
  %i18 = load ptr, ptr %arg, align 8
  %i19 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i18, i32 noundef %i9)
  %i20 = load ptr, ptr %i2, align 8
  store ptr %i19, ptr %i20, align 8
  br label %bb40, !structurizecfg.uniform !9

bb22:                                             ; preds = %bb8
  %i27 = icmp sgt i32 %i9, %i12
  br i1 %i27, label %bb28, label %bb36, !structurizecfg.uniform !9

bb28:                                             ; preds = %bb22
  %i31 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 2
  %i32 = load ptr, ptr %i31, align 8
  %i33 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i32, i32 noundef %i9)
  %i34 = load ptr, ptr %i2, align 8
  %i35 = getelementptr inbounds nuw %struct.node, ptr %i34, i32 0, i32 2
  store ptr %i33, ptr %i35, align 8
  br label %bb39, !structurizecfg.uniform !9

bb36:                                             ; preds = %bb22
  %i38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@", i32 noundef %i9)
  br label %bb39, !structurizecfg.uniform !9

bb39:                                             ; preds = %bb36, %bb28
  br label %bb40, !structurizecfg.uniform !9

bb40:                                             ; preds = %bb39, %bb14
  br label %bb41, !structurizecfg.uniform !9

bb41:                                             ; preds = %bb40, %bb5
  %i42 = load ptr, ptr %i2, align 8
  ret ptr %i42
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %arg, i32 noundef %arg1) local_unnamed_addr #1 {
bb:
  %i = alloca i32, align 4
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  store i32 %arg1, ptr %i, align 4
  store ptr %arg, ptr %i2, align 8
  %i5 = icmp eq ptr %arg, null
  br i1 %i5, label %bb6, label %bb7, !structurizecfg.uniform !9

bb6:                                              ; preds = %bb
  br label %bb33, !structurizecfg.uniform !9

bb7:                                              ; preds = %bb
  %i8 = load i32, ptr %i, align 4
  %i9 = add nsw i32 %i8, 1
  %i11 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 2
  %i12 = load ptr, ptr %i11, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %i12, i32 noundef %i9)
  %i13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  store i32 0, ptr %i3, align 4
  br label %bb14, !structurizecfg.uniform !9

bb14:                                             ; preds = %bb20, %bb7
  %i15 = load i32, ptr %i3, align 4
  %i16 = load i32, ptr %i, align 4
  %i17 = icmp slt i32 %i15, %i16
  br i1 %i17, label %bb18, label %bb23, !structurizecfg.uniform !9

bb18:                                             ; preds = %bb14
  %i19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  br label %bb20, !structurizecfg.uniform !9

bb20:                                             ; preds = %bb18
  %i21 = load i32, ptr %i3, align 4
  %i22 = add nsw i32 %i21, 1
  store i32 %i22, ptr %i3, align 4
  br label %bb14, !llvm.loop !10, !structurizecfg.uniform !9

bb23:                                             ; preds = %bb14
  %i24 = load ptr, ptr %i2, align 8
  %i25 = getelementptr inbounds nuw %struct.node, ptr %i24, i32 0, i32 1
  %i26 = load i32, ptr %i25, align 8
  %i27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %i26)
  %i28 = load i32, ptr %i, align 4
  %i29 = add nsw i32 %i28, 1
  %i30 = load ptr, ptr %i2, align 8
  %i32 = load ptr, ptr %i30, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %i32, i32 noundef %i29)
  br label %bb33, !structurizecfg.uniform !9

bb33:                                             ; preds = %bb23, %bb6
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %arg, i32 noundef %arg2) local_unnamed_addr #1 {
bb:
  %i = alloca ptr, align 8
  %i3 = alloca i32, align 4
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store i32 %arg2, ptr %i3, align 4
  store ptr %arg, ptr %i4, align 8
  %i8 = icmp eq ptr %arg, null
  br i1 %i8, label %bb9, label %bb13, !structurizecfg.uniform !9

bb9:                                              ; preds = %bb
  %i10 = load i32, ptr %i3, align 4
  %i11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %i10)
  %i12 = load ptr, ptr %i4, align 8
  store ptr %i12, ptr %i, align 8
  br label %bb99, !structurizecfg.uniform !9

bb13:                                             ; preds = %bb
  %i14 = load i32, ptr %i3, align 4
  %i16 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 1
  %i17 = load i32, ptr %i16, align 8
  %i18 = icmp slt i32 %i14, %i17
  br i1 %i18, label %bb19, label %bb27, !structurizecfg.uniform !9

bb19:                                             ; preds = %bb13
  %i23 = load ptr, ptr %arg, align 8
  %i24 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i23, i32 noundef %i14)
  %i25 = load ptr, ptr %i4, align 8
  store ptr %i24, ptr %i25, align 8
  br label %bb97, !structurizecfg.uniform !9

bb27:                                             ; preds = %bb13
  %i32 = icmp sgt i32 %i14, %i17
  br i1 %i32, label %bb33, label %bb41, !structurizecfg.uniform !9

bb33:                                             ; preds = %bb27
  %i36 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 2
  %i37 = load ptr, ptr %i36, align 8
  %i38 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i37, i32 noundef %i14)
  %i39 = load ptr, ptr %i4, align 8
  %i40 = getelementptr inbounds nuw %struct.node, ptr %i39, i32 0, i32 2
  store ptr %i38, ptr %i40, align 8
  br label %bb96, !structurizecfg.uniform !9

bb41:                                             ; preds = %bb27
  %i44 = load ptr, ptr %arg, align 8
  %i45 = icmp ne ptr %i44, null
  br i1 %i45, label %bb46, label %._crit_edge, !structurizecfg.uniform !9

._crit_edge:                                      ; preds = %bb41
  br label %bb79, !structurizecfg.uniform !9

bb46:                                             ; preds = %bb41
  %i48 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 2
  %i49 = load ptr, ptr %i48, align 8
  %i50 = icmp ne ptr %i49, null
  br i1 %i50, label %bb51, label %._crit_edge1, !structurizecfg.uniform !9

._crit_edge1:                                     ; preds = %bb46
  br label %bb79, !structurizecfg.uniform !9

bb51:                                             ; preds = %bb46
  store ptr %i49, ptr %i6, align 8
  br label %bb55, !structurizecfg.uniform !9

bb55:                                             ; preds = %bb60, %bb51
  %i56 = load ptr, ptr %i6, align 8
  %i58 = load ptr, ptr %i56, align 8
  %i59 = icmp ne ptr %i58, null
  br i1 %i59, label %bb60, label %bb64, !structurizecfg.uniform !9

bb60:                                             ; preds = %bb55
  store ptr %i58, ptr %i6, align 8
  br label %bb55, !llvm.loop !12, !structurizecfg.uniform !9

bb64:                                             ; preds = %bb55
  %i66 = getelementptr inbounds nuw %struct.node, ptr %i56, i32 0, i32 1
  %i67 = load i32, ptr %i66, align 8
  %i68 = load ptr, ptr %i4, align 8
  %i69 = getelementptr inbounds nuw %struct.node, ptr %i68, i32 0, i32 1
  store i32 %i67, ptr %i69, align 8
  %i70 = load ptr, ptr %i6, align 8
  %i71 = getelementptr inbounds nuw %struct.node, ptr %i70, i32 0, i32 1
  %i72 = load i32, ptr %i71, align 8
  %i73 = load ptr, ptr %i4, align 8
  %i74 = getelementptr inbounds nuw %struct.node, ptr %i73, i32 0, i32 2
  %i75 = load ptr, ptr %i74, align 8
  %i76 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i75, i32 noundef %i72)
  %i77 = load ptr, ptr %i4, align 8
  %i78 = getelementptr inbounds nuw %struct.node, ptr %i77, i32 0, i32 2
  store ptr %i76, ptr %i78, align 8
  br label %bb95, !structurizecfg.uniform !9

bb79:                                             ; preds = %._crit_edge1, %._crit_edge
  %i80 = load ptr, ptr %i4, align 8
  %i82 = load ptr, ptr %i80, align 8
  %i83 = icmp ne ptr %i82, null
  br i1 %i83, label %bb84, label %bb88, !structurizecfg.uniform !9

bb84:                                             ; preds = %bb79
  store ptr %i82, ptr %i5, align 8
  br label %bb92, !structurizecfg.uniform !9

bb88:                                             ; preds = %bb79
  %i90 = getelementptr inbounds nuw %struct.node, ptr %i80, i32 0, i32 2
  %i91 = load ptr, ptr %i90, align 8
  store ptr %i91, ptr %i5, align 8
  br label %bb92, !structurizecfg.uniform !9

bb92:                                             ; preds = %bb88, %bb84
  %i93 = load ptr, ptr %i4, align 8
  call void @free(ptr noundef %i93)
  %i94 = load ptr, ptr %i5, align 8
  store ptr %i94, ptr %i4, align 8
  br label %bb95, !structurizecfg.uniform !9

bb95:                                             ; preds = %bb92, %bb64
  br label %bb96, !structurizecfg.uniform !9

bb96:                                             ; preds = %bb95, %bb33
  br label %bb97, !structurizecfg.uniform !9

bb97:                                             ; preds = %bb96, %bb19
  %i98 = load ptr, ptr %i4, align 8
  store ptr %i98, ptr %i, align 8
  br label %bb99, !structurizecfg.uniform !9

bb99:                                             ; preds = %bb97, %bb9
  %i100 = load ptr, ptr %i, align 8
  ret ptr %i100
}

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %arg, ...) local_unnamed_addr #1 comdat {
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

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %arg, ...) local_unnamed_addr #1 comdat {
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

; Function Attrs: mustprogress nofree noinline nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %arg, i32 noundef %arg1) local_unnamed_addr #2 {
bb:
  %i = alloca ptr, align 8
  %i2 = alloca i32, align 4
  %i3 = alloca ptr, align 8
  store i32 %arg1, ptr %i2, align 4
  store ptr %arg, ptr %i3, align 8
  %i5 = icmp eq ptr %arg, null
  br i1 %i5, label %bb6, label %bb7, !structurizecfg.uniform !9

bb6:                                              ; preds = %bb
  store ptr null, ptr %i, align 8
  br label %bb33, !structurizecfg.uniform !9

bb7:                                              ; preds = %bb
  %i8 = load i32, ptr %i2, align 4
  %i10 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 1
  %i11 = load i32, ptr %i10, align 8
  %i12 = icmp slt i32 %i8, %i11
  br i1 %i12, label %bb13, label %bb19, !structurizecfg.uniform !9

bb13:                                             ; preds = %bb7
  %i17 = load ptr, ptr %arg, align 8
  %i18 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i17, i32 noundef %i8)
  store ptr %i18, ptr %i, align 8
  br label %bb33, !structurizecfg.uniform !9

bb19:                                             ; preds = %bb7
  %i24 = icmp sgt i32 %i8, %i11
  br i1 %i24, label %bb25, label %bb31, !structurizecfg.uniform !9

bb25:                                             ; preds = %bb19
  %i28 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 2
  %i29 = load ptr, ptr %i28, align 8
  %i30 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i29, i32 noundef %i8)
  store ptr %i30, ptr %i, align 8
  br label %bb33, !structurizecfg.uniform !9

bb31:                                             ; preds = %bb19
  store ptr %arg, ptr %i, align 8
  br label %bb33, !structurizecfg.uniform !9

bb33:                                             ; preds = %bb31, %bb25, %bb13, %bb6
  %i34 = load ptr, ptr %i, align 8
  ret ptr %i34
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %arg) local_unnamed_addr #1 {
bb:
  %i = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i2 = icmp eq ptr %arg, null
  br i1 %i2, label %bb3, label %bb4, !structurizecfg.uniform !9

bb3:                                              ; preds = %bb
  br label %bb15, !structurizecfg.uniform !9

bb4:                                              ; preds = %bb
  %i6 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 1
  %i7 = load i32, ptr %i6, align 8
  %i8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %i7)
  %i9 = load ptr, ptr %i, align 8
  %i11 = load ptr, ptr %i9, align 8
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %i11)
  %i12 = load ptr, ptr %i, align 8
  %i13 = getelementptr inbounds nuw %struct.node, ptr %i12, i32 0, i32 2
  %i14 = load ptr, ptr %i13, align 8
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %i14)
  br label %bb15, !structurizecfg.uniform !9

bb15:                                             ; preds = %bb4, %bb3
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %arg) local_unnamed_addr #1 {
bb:
  %i = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i2 = icmp eq ptr %arg, null
  br i1 %i2, label %bb3, label %bb4, !structurizecfg.uniform !9

bb3:                                              ; preds = %bb
  br label %bb15, !structurizecfg.uniform !9

bb4:                                              ; preds = %bb
  %i7 = load ptr, ptr %arg, align 8
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %i7)
  %i8 = load ptr, ptr %i, align 8
  %i9 = getelementptr inbounds nuw %struct.node, ptr %i8, i32 0, i32 1
  %i10 = load i32, ptr %i9, align 8
  %i11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %i10)
  %i12 = load ptr, ptr %i, align 8
  %i13 = getelementptr inbounds nuw %struct.node, ptr %i12, i32 0, i32 2
  %i14 = load ptr, ptr %i13, align 8
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %i14)
  br label %bb15, !structurizecfg.uniform !9

bb15:                                             ; preds = %bb4, %bb3
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %arg) local_unnamed_addr #1 {
bb:
  %i = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  %i2 = icmp eq ptr %arg, null
  br i1 %i2, label %bb3, label %bb4, !structurizecfg.uniform !9

bb3:                                              ; preds = %bb
  br label %bb15, !structurizecfg.uniform !9

bb4:                                              ; preds = %bb
  %i7 = load ptr, ptr %arg, align 8
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %i7)
  %i8 = load ptr, ptr %i, align 8
  %i9 = getelementptr inbounds nuw %struct.node, ptr %i8, i32 0, i32 2
  %i10 = load ptr, ptr %i9, align 8
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %i10)
  %i11 = load ptr, ptr %i, align 8
  %i12 = getelementptr inbounds nuw %struct.node, ptr %i11, i32 0, i32 1
  %i13 = load i32, ptr %i12, align 8
  %i14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %i13)
  br label %bb15, !structurizecfg.uniform !9

bb15:                                             ; preds = %bb4, %bb3
  ret void
}

; Function Attrs: mustprogress nofree noinline nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %arg) local_unnamed_addr #2 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca ptr, align 8
  %i2 = alloca i32, align 4
  %i3 = alloca i32, align 4
  store ptr %arg, ptr %i1, align 8
  %i5 = icmp eq ptr %arg, null
  br i1 %i5, label %bb6, label %bb7, !structurizecfg.uniform !9

bb6:                                              ; preds = %bb
  store i32 0, ptr %i, align 4
  br label %bb25, !structurizecfg.uniform !9

bb7:                                              ; preds = %bb
  %i10 = load ptr, ptr %arg, align 8
  %i11 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %i10)
  store i32 %i11, ptr %i2, align 4
  %i12 = load ptr, ptr %i1, align 8
  %i13 = getelementptr inbounds nuw %struct.node, ptr %i12, i32 0, i32 2
  %i14 = load ptr, ptr %i13, align 8
  %i15 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %i14)
  store i32 %i15, ptr %i3, align 4
  %i16 = load i32, ptr %i2, align 4
  %i18 = icmp sgt i32 %i16, %i15
  br i1 %i18, label %bb19, label %bb22, !structurizecfg.uniform !9

bb19:                                             ; preds = %bb7
  %i21 = add nsw i32 %i16, 1
  store i32 %i21, ptr %i, align 4
  br label %bb25, !structurizecfg.uniform !9

bb22:                                             ; preds = %bb7
  %i24 = add nsw i32 %i15, 1
  store i32 %i24, ptr %i, align 4
  br label %bb25, !structurizecfg.uniform !9

bb25:                                             ; preds = %bb22, %bb19, %bb6
  %i26 = load i32, ptr %i, align 4
  ret i32 %i26
}

; Function Attrs: mustprogress nofree noinline nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %arg) local_unnamed_addr #2 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca ptr, align 8
  store ptr %arg, ptr %i1, align 8
  %i3 = icmp eq ptr %arg, null
  br i1 %i3, label %bb4, label %bb5, !structurizecfg.uniform !9

bb4:                                              ; preds = %bb
  store ptr null, ptr %i, align 8
  br label %bb17, !structurizecfg.uniform !9

bb5:                                              ; preds = %bb
  %i8 = load ptr, ptr %arg, align 8
  %i9 = icmp eq ptr %i8, null
  br i1 %i9, label %bb10, label %bb12, !structurizecfg.uniform !9

bb10:                                             ; preds = %bb5
  store ptr %arg, ptr %i, align 8
  br label %bb17, !structurizecfg.uniform !9

bb12:                                             ; preds = %bb5
  %i16 = call noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %i8)
  store ptr %i16, ptr %i, align 8
  br label %bb17, !structurizecfg.uniform !9

bb17:                                             ; preds = %bb12, %bb10, %bb4
  %i18 = load ptr, ptr %i, align 8
  ret ptr %i18
}

; Function Attrs: mustprogress nofree noinline nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %arg) local_unnamed_addr #2 {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca ptr, align 8
  store ptr %arg, ptr %i1, align 8
  %i3 = icmp eq ptr %arg, null
  br i1 %i3, label %bb4, label %bb5, !structurizecfg.uniform !9

bb4:                                              ; preds = %bb
  store ptr null, ptr %i, align 8
  br label %bb17, !structurizecfg.uniform !9

bb5:                                              ; preds = %bb
  %i7 = getelementptr inbounds nuw %struct.node, ptr %arg, i32 0, i32 2
  %i8 = load ptr, ptr %i7, align 8
  %i9 = icmp eq ptr %i8, null
  br i1 %i9, label %bb10, label %bb12, !structurizecfg.uniform !9

bb10:                                             ; preds = %bb5
  store ptr %arg, ptr %i, align 8
  br label %bb17, !structurizecfg.uniform !9

bb12:                                             ; preds = %bb5
  %i16 = call noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %i8)
  store ptr %i16, ptr %i, align 8
  br label %bb17, !structurizecfg.uniform !9

bb17:                                             ; preds = %bb12, %bb10, %bb4
  %i18 = load ptr, ptr %i, align 8
  ret ptr %i18
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %arg) local_unnamed_addr #1 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca ptr, align 8
  store i32 %arg, ptr %i, align 4
  %i2 = call noalias ptr @malloc(i64 noundef 24) #8
  store ptr %i2, ptr %i1, align 8
  %i3 = load i32, ptr %i, align 4
  %i5 = getelementptr inbounds nuw %struct.node, ptr %i2, i32 0, i32 1
  store i32 %i3, ptr %i5, align 8
  %i6 = load ptr, ptr %i1, align 8
  store ptr null, ptr %i6, align 8
  %i8 = load ptr, ptr %i1, align 8
  %i9 = getelementptr inbounds nuw %struct.node, ptr %i8, i32 0, i32 2
  store ptr null, ptr %i9, align 8
  %i10 = load ptr, ptr %i1, align 8
  ret ptr %i10
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) local_unnamed_addr #3

declare dso_local void @free(ptr noundef) local_unnamed_addr #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #5

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) local_unnamed_addr #1 comdat {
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
  %i11 = call ptr @__local_stdio_printf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 @__stdio_common_vfprintf(i64 noundef %i12, ptr noundef %arg, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i13
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #5

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #6 comdat {
bb:
  ret ptr @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
}

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) local_unnamed_addr #1 comdat {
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
  %i11 = call ptr @__local_stdio_scanf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 @__stdio_common_vfscanf(i64 noundef %i12, ptr noundef %arg, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i13
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #6 comdat {
bb:
  ret ptr @"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
}

; Function Attrs: noreturn
declare void @llvm.wasm.throw(i32 immarg, ptr) #7

; Function Attrs: mustprogress noinline norecurse uwtable
define internal void @main.bb23(ptr %i3, ptr %i1, ptr %i2, ptr %i4) #0 {
newFuncRoot:
  br label %bb23

bb23:                                             ; preds = %newFuncRoot, %bb106
  %i24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %i25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@")
  %i26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09ONGFEOHF@2?4Search?6?$AA@")
  %i27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@")
  %i28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@")
  %i29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@")
  %i30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@")
  %i31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@")
  %i32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@")
  %i33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@")
  %i34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@")
  %i35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08OPIAAKIA@11?4Quit?6?$AA@")
  %i36 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %i37 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i3)
  %i38 = load i32, ptr %i3, align 4
  %i39 = icmp eq i32 %i38, 11
  br i1 %i39, label %bb40.exitStub, label %bb41, !structurizecfg.uniform !9

bb41:                                             ; preds = %bb23
  switch i32 %i38, label %._crit_edge [
    i32 1, label %bb43
    i32 2, label %bb45
    i32 3, label %bb58
    i32 4, label %bb64
    i32 5, label %bb70
    i32 6, label %bb72
    i32 7, label %bb74
    i32 8, label %bb76
    i32 9, label %bb80
    i32 10, label %bb93
  ], !structurizecfg.uniform !9

bb93:                                             ; preds = %bb41
  %i94 = load ptr, ptr %i1, align 8
  %i95 = call noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %i94)
  store ptr %i95, ptr %i2, align 8
  %i97 = icmp eq ptr %i95, null
  br i1 %i97, label %bb98, label %bb100, !structurizecfg.uniform !9

bb100:                                            ; preds = %bb93
  %i102 = getelementptr inbounds nuw %struct.node, ptr %i95, i32 0, i32 1
  %i103 = load i32, ptr %i102, align 8
  %i104 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %i103)
  br label %bb105, !structurizecfg.uniform !9

bb98:                                             ; preds = %bb93
  %i99 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %bb105, !structurizecfg.uniform !9

bb105:                                            ; preds = %bb100, %bb98
  br label %bb106, !structurizecfg.uniform !9

bb80:                                             ; preds = %bb41
  %i81 = load ptr, ptr %i1, align 8
  %i82 = call noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %i81)
  store ptr %i82, ptr %i2, align 8
  %i84 = icmp eq ptr %i82, null
  br i1 %i84, label %bb85, label %bb87, !structurizecfg.uniform !9

bb87:                                             ; preds = %bb80
  %i89 = getelementptr inbounds nuw %struct.node, ptr %i82, i32 0, i32 1
  %i90 = load i32, ptr %i89, align 8
  %i91 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %i90)
  br label %bb92, !structurizecfg.uniform !9

bb85:                                             ; preds = %bb80
  %i86 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %bb92, !structurizecfg.uniform !9

bb92:                                             ; preds = %bb87, %bb85
  br label %bb106, !structurizecfg.uniform !9

bb76:                                             ; preds = %bb41
  %i77 = load ptr, ptr %i1, align 8
  %i78 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %i77)
  %i79 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %i78)
  br label %bb106, !structurizecfg.uniform !9

bb74:                                             ; preds = %bb41
  %i75 = load ptr, ptr %i1, align 8
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %i75)
  br label %bb106, !structurizecfg.uniform !9

bb72:                                             ; preds = %bb41
  %i73 = load ptr, ptr %i1, align 8
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %i73)
  br label %bb106, !structurizecfg.uniform !9

bb70:                                             ; preds = %bb41
  %i71 = load ptr, ptr %i1, align 8
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %i71)
  br label %bb106, !structurizecfg.uniform !9

bb64:                                             ; preds = %bb41
  %i65 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@")
  %i66 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i67 = load i32, ptr %i4, align 4
  %i68 = load ptr, ptr %i1, align 8
  %i69 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i68, i32 noundef %i67)
  store ptr %i69, ptr %i1, align 8
  br label %bb106, !structurizecfg.uniform !9

bb58:                                             ; preds = %bb41
  %i59 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@")
  %i60 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i61 = load i32, ptr %i4, align 4
  %i62 = load ptr, ptr %i1, align 8
  %i63 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i62, i32 noundef %i61)
  store ptr %i63, ptr %i1, align 8
  br label %bb106, !structurizecfg.uniform !9

bb45:                                             ; preds = %bb41
  %i46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@")
  %i47 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  %i48 = load i32, ptr %i4, align 4
  %i49 = load ptr, ptr %i1, align 8
  %i50 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %i49, i32 noundef %i48)
  store ptr %i50, ptr %i2, align 8
  %i52 = icmp eq ptr %i50, null
  br i1 %i52, label %bb53, label %bb55, !structurizecfg.uniform !9

bb55:                                             ; preds = %bb45
  %i56 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@")
  br label %bb57, !structurizecfg.uniform !9

bb53:                                             ; preds = %bb45
  %i54 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %bb57, !structurizecfg.uniform !9

bb57:                                             ; preds = %bb55, %bb53
  br label %bb106, !structurizecfg.uniform !9

bb43:                                             ; preds = %bb41
  %i44 = load ptr, ptr %i1, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %i44, i32 noundef 0)
  br label %bb106, !structurizecfg.uniform !9

._crit_edge:                                      ; preds = %bb41
  br label %bb106, !structurizecfg.uniform !9

bb106:                                            ; preds = %._crit_edge, %bb105, %bb92, %bb76, %bb74, %bb72, %bb70, %bb64, %bb58, %bb57, %bb43
  br label %bb23, !llvm.loop !13, !structurizecfg.uniform !9

bb40.exitStub:                                    ; preds = %bb23
  ret void
}

attributes #0 = { mustprogress noinline norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noinline nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nocallback nofree nosync nounwind willreturn }
attributes #6 = { mustprogress noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { noreturn }
attributes #8 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{!2}
!llvm.module.flags = !{!3, !4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-search-tree-recursive-op.C", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{!"/FAILIFMISMATCH:\22_CRT_STDIO_ISO_WIDE_SPECIFIERS=0\22"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{!"clang version 21.1.8"}
!9 = !{}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.mustprogress"}
!12 = distinct !{!12, !11}
!13 = distinct !{!13, !11}
