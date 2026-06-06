; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_va067sbi\input.ll'
source_filename = "benchmarks\\circular-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = comdat any

$"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@" = comdat any

$"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@" = comdat any

$"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@" = comdat any

$"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@" = comdat any

$"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display List\0A\00", comdat, align 1
@"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"2.Insert in  empty list\0A\00", comdat, align 1
@"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"3.Insert in the beginning\0A\00", comdat, align 1
@"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"4.Insert at the end\0A\00", comdat, align 1
@"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"5.Insert after a node\0A\00", comdat, align 1
@"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"6.Delete a node\0A\00", comdat, align 1
@"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"7.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Element %d not found\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
  store ptr null, ptr %5, align 8, !sandboxvec !22
  %6 = load ptr, ptr %5, align 8
  %7 = call ptr @createList(ptr noundef %6)
  store ptr %7, ptr %5, align 8, !sandboxvec !22
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %8

8:                                                ; preds = %60, %0
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07JDIOBMFB@7?4Quit?6?$AA@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %17 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %18 = load i32, ptr %2, align 4
  %19 = icmp eq i32 %18, 7
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br i1 %19, label %20, label %21

20:                                               ; preds = %8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 13, i32 0, i64 -1)
  br label %61

21:                                               ; preds = %8
  %22 = load i32, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 14, i32 0, i64 -1)
  br label %NodeBlock9

NodeBlock9:                                       ; preds = %21
  %Pivot10 = icmp slt i32 %22, 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 15, i32 0, i64 -1)
  br i1 %Pivot10, label %NodeBlock1, label %NodeBlock7

NodeBlock7:                                       ; preds = %NodeBlock9
  %Pivot8 = icmp slt i32 %22, 5
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  br i1 %Pivot8, label %37, label %NodeBlock5

NodeBlock5:                                       ; preds = %NodeBlock7
  %Pivot6 = icmp slt i32 %22, 6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 17, i32 0, i64 -1)
  br i1 %Pivot6, label %43, label %LeafBlock3

LeafBlock3:                                       ; preds = %NodeBlock5
  %SwitchLeaf4 = icmp eq i32 %22, 6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 18, i32 0, i64 -1)
  br i1 %SwitchLeaf4, label %52, label %58

NodeBlock1:                                       ; preds = %NodeBlock9
  %Pivot2 = icmp slt i32 %22, 2
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 19, i32 0, i64 -1)
  br i1 %Pivot2, label %LeafBlock, label %NodeBlock

NodeBlock:                                        ; preds = %NodeBlock1
  %Pivot = icmp slt i32 %22, 3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br i1 %Pivot, label %25, label %31

LeafBlock:                                        ; preds = %NodeBlock1
  %SwitchLeaf = icmp eq i32 %22, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 21, i32 0, i64 -1)
  br i1 %SwitchLeaf, label %23, label %58

23:                                               ; preds = %LeafBlock
  %24 = load ptr, ptr %5, align 8
  call void @displayList(ptr noundef %24)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  br label %60

25:                                               ; preds = %NodeBlock
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %27 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %28 = load i32, ptr %3, align 4
  %29 = load ptr, ptr %5, align 8
  %30 = call ptr @insertInEmptyList(ptr noundef %29, i32 noundef %28)
  store ptr %30, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 24, i32 0, i64 -1)
  br label %60

31:                                               ; preds = %NodeBlock
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %33 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %34 = load i32, ptr %3, align 4
  %35 = load ptr, ptr %5, align 8
  %36 = call ptr @insertInBeginning(ptr noundef %35, i32 noundef %34)
  store ptr %36, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 28, i32 0, i64 -1)
  br label %60

37:                                               ; preds = %NodeBlock7
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %39 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %40 = load i32, ptr %3, align 4
  %41 = load ptr, ptr %5, align 8
  %42 = call ptr @insertAtEnd(ptr noundef %41, i32 noundef %40)
  store ptr %42, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 32, i32 0, i64 -1)
  br label %60

43:                                               ; preds = %NodeBlock5
  %44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %45 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %47 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %48 = load i32, ptr %4, align 4
  %49 = load i32, ptr %3, align 4
  %50 = load ptr, ptr %5, align 8
  %51 = call ptr @insertAfter(ptr noundef %50, i32 noundef %49, i32 noundef %48)
  store ptr %51, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 36, i32 0, i64 -1)
  br label %60

52:                                               ; preds = %LeafBlock3
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %54 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %55 = load i32, ptr %3, align 4
  %56 = load ptr, ptr %5, align 8
  %57 = call ptr @deleteNode(ptr noundef %56, i32 noundef %55)
  store ptr %57, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 42, i32 0, i64 -1)
  br label %60

58:                                               ; preds = %LeafBlock3, %LeafBlock
  %59 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 46, i32 0, i64 -1)
  br label %60

60:                                               ; preds = %58, %52, %43, %37, %31, %25, %23
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 48, i32 0, i64 -1)
  br label %8

61:                                               ; preds = %20
  %62 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 49, i32 0, i64 -1)
  ret i32 %62
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8, !sandboxvec !23
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  store ptr null, ptr %3, align 8, !sandboxvec !23
  %9 = load i32, ptr %5, align 4
  %10 = icmp eq i32 %9, 0
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 1, i32 0, i64 -1)
  br i1 %10, label %11, label %13

11:                                               ; preds = %1
  %12 = load ptr, ptr %3, align 8
  store ptr %12, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 4, i32 0, i64 -1)
  br label %34

13:                                               ; preds = %1
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %16 = load i32, ptr %6, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = call ptr @insertInEmptyList(ptr noundef %17, i32 noundef %16)
  store ptr %18, ptr %3, align 8
  store i32 2, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 5, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %29, %13
  %20 = load i32, ptr %4, align 4
  %21 = load i32, ptr %5, align 4
  %22 = icmp sle i32 %20, %21
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 9, i32 0, i64 -1)
  br i1 %22, label %23, label %32

23:                                               ; preds = %19
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %26 = load i32, ptr %6, align 4
  %27 = load ptr, ptr %3, align 8
  %28 = call ptr @insertAtEnd(ptr noundef %27, i32 noundef %26)
  store ptr %28, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 10, i32 0, i64 -1)
  br label %29

29:                                               ; preds = %23
  %30 = load i32, ptr %4, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 14, i32 0, i64 -1)
  br label %19, !llvm.loop !24

32:                                               ; preds = %19
  %33 = load ptr, ptr %3, align 8
  store ptr %33, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 15, i32 0, i64 -1)
  br label %34

34:                                               ; preds = %32, %11
  %35 = load ptr, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 16, i32 0, i64 -1)
  ret ptr %35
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
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = icmp eq ptr %4, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 1, i32 0, i64 -1)
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 2, i32 0, i64 -1)
  br label %28

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  store ptr %11, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 4, i32 0, i64 -1)
  br label %12

12:                                               ; preds = %._crit_edge, %8
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  %15 = load i32, ptr %14, align 8
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %15)
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  store ptr %19, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 5, i32 0, i64 -1)
  br label %20

20:                                               ; preds = %12
  %21 = load ptr, ptr %3, align 8
  %22 = load ptr, ptr %2, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  %24 = load ptr, ptr %23, align 8
  %25 = icmp ne ptr %21, %24
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 7, i32 0, i64 -1)
  br i1 %25, label %._crit_edge, label %26, !llvm.loop !26

._crit_edge:                                      ; preds = %20
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 8, i32 0, i64 -1)
  br label %12, !llvm.loop !27

26:                                               ; preds = %20
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 9, i32 0, i64 -1)
  br label %28

28:                                               ; preds = %26, %6
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 11, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8, !sandboxvec !28
  %6 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %5, align 8
  store ptr %10, ptr %4, align 8, !sandboxvec !28
  %11 = load ptr, ptr %4, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  store ptr %11, ptr %13, align 8
  %14 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 6218662787341196528, i64 1, i32 0, i64 -1)
  ret ptr %14
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  store ptr %12, ptr %14, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  store ptr %15, ptr %17, align 8
  %18 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8832586404703937423, i64 1, i32 0, i64 -1)
  ret ptr %18
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8, !sandboxvec !29
  %6 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  store ptr %12, ptr %14, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  store ptr %15, ptr %17, align 8
  %18 = load ptr, ptr %5, align 8
  store ptr %18, ptr %4, align 8, !sandboxvec !29
  %19 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 1, i32 0, i64 -1)
  ret ptr %19
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAfter(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  store ptr %11, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 1, i32 0, i64 -1)
  br label %12

12:                                               ; preds = %._crit_edge, %3
  %13 = load ptr, ptr %8, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  %15 = load i32, ptr %14, align 8
  %16 = load i32, ptr %4, align 4
  %17 = icmp eq i32 %15, %16
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 2, i32 0, i64 -1)
  br i1 %17, label %loop.exit.guard, label %19

18:                                               ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 3, i32 0, i64 -1)
  br label %29

19:                                               ; preds = %12
  %20 = load ptr, ptr %8, align 8
  %21 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  store ptr %22, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 4, i32 0, i64 -1)
  br label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr %8, align 8
  %25 = load ptr, ptr %6, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  %28 = icmp ne ptr %24, %27
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 5, i32 0, i64 -1)
  br i1 %28, label %._crit_edge, label %loop.exit.guard, !llvm.loop !30

._crit_edge1:                                     ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 6, i32 0, i64 -1)
  br label %29, !llvm.loop !31

._crit_edge:                                      ; preds = %23
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 7, i32 0, i64 -1)
  br label %12, !llvm.loop !32

29:                                               ; preds = %._crit_edge1, %18
  %30 = load ptr, ptr %8, align 8
  %31 = load ptr, ptr %6, align 8
  %32 = getelementptr inbounds nuw %struct.node, ptr %31, i32 0, i32 1
  %33 = load ptr, ptr %32, align 8
  %34 = icmp eq ptr %30, %33
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 8, i32 0, i64 -1)
  br i1 %34, label %35, label %._crit_edge2

._crit_edge2:                                     ; preds = %29
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 9, i32 0, i64 -1)
  br label %44

35:                                               ; preds = %29
  %36 = load ptr, ptr %8, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %36, i32 0, i32 0
  %38 = load i32, ptr %37, align 8
  %39 = load i32, ptr %4, align 4
  %40 = icmp ne i32 %38, %39
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 10, i32 0, i64 -1)
  br i1 %40, label %41, label %._crit_edge3

._crit_edge3:                                     ; preds = %35
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 11, i32 0, i64 -1)
  br label %44

41:                                               ; preds = %35
  %42 = load i32, ptr %4, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %42)
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 12, i32 0, i64 -1)
  br label %63

44:                                               ; preds = %._crit_edge3, %._crit_edge2
  %45 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %45, ptr %7, align 8
  %46 = load i32, ptr %5, align 4
  %47 = load ptr, ptr %7, align 8
  %48 = getelementptr inbounds nuw %struct.node, ptr %47, i32 0, i32 0
  store i32 %46, ptr %48, align 8
  %49 = load ptr, ptr %8, align 8
  %50 = getelementptr inbounds nuw %struct.node, ptr %49, i32 0, i32 1
  %51 = load ptr, ptr %50, align 8
  %52 = load ptr, ptr %7, align 8
  %53 = getelementptr inbounds nuw %struct.node, ptr %52, i32 0, i32 1
  store ptr %51, ptr %53, align 8
  %54 = load ptr, ptr %7, align 8
  %55 = load ptr, ptr %8, align 8
  %56 = getelementptr inbounds nuw %struct.node, ptr %55, i32 0, i32 1
  store ptr %54, ptr %56, align 8
  %57 = load ptr, ptr %8, align 8
  %58 = load ptr, ptr %6, align 8
  %59 = icmp eq ptr %57, %58
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 14, i32 0, i64 -1)
  br i1 %59, label %60, label %._crit_edge4

._crit_edge4:                                     ; preds = %44
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 16, i32 0, i64 -1)
  br label %62

60:                                               ; preds = %44
  %61 = load ptr, ptr %7, align 8
  store ptr %61, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 17, i32 0, i64 -1)
  br label %62

62:                                               ; preds = %._crit_edge4, %60
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 18, i32 0, i64 -1)
  br label %63

63:                                               ; preds = %62, %41
  %64 = load ptr, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 19, i32 0, i64 -1)
  ret ptr %64

loop.exit.guard:                                  ; preds = %23, %12
  %Guard. = phi i1 [ true, %12 ], [ false, %23 ]
  br i1 %Guard., label %18, label %._crit_edge1
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp eq ptr %8, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 1, i32 0, i64 -1)
  br i1 %9, label %10, label %13

10:                                               ; preds = %2
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %12 = load ptr, ptr %5, align 8
  store ptr %12, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 2, i32 0, i64 -1)
  br label %108

13:                                               ; preds = %2
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  %17 = load ptr, ptr %5, align 8
  %18 = icmp eq ptr %16, %17
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 4, i32 0, i64 -1)
  br i1 %18, label %19, label %._crit_edge

._crit_edge:                                      ; preds = %13
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 5, i32 0, i64 -1)
  br label %29

19:                                               ; preds = %13
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 0
  %22 = load i32, ptr %21, align 8
  %23 = load i32, ptr %4, align 4
  %24 = icmp eq i32 %22, %23
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 6, i32 0, i64 -1)
  br i1 %24, label %25, label %._crit_edge1

._crit_edge1:                                     ; preds = %19
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 7, i32 0, i64 -1)
  br label %29

25:                                               ; preds = %19
  %26 = load ptr, ptr %5, align 8
  store ptr %26, ptr %6, align 8
  store ptr null, ptr %5, align 8
  %27 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %27)
  %28 = load ptr, ptr %5, align 8
  store ptr %28, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 8, i32 0, i64 -1)
  br label %108

29:                                               ; preds = %._crit_edge1, %._crit_edge
  %30 = load ptr, ptr %5, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %32, i32 0, i32 0
  %34 = load i32, ptr %33, align 8
  %35 = load i32, ptr %4, align 4
  %36 = icmp eq i32 %34, %35
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 10, i32 0, i64 -1)
  br i1 %36, label %37, label %48

37:                                               ; preds = %29
  %38 = load ptr, ptr %5, align 8
  %39 = getelementptr inbounds nuw %struct.node, ptr %38, i32 0, i32 1
  %40 = load ptr, ptr %39, align 8
  store ptr %40, ptr %6, align 8
  %41 = load ptr, ptr %6, align 8
  %42 = getelementptr inbounds nuw %struct.node, ptr %41, i32 0, i32 1
  %43 = load ptr, ptr %42, align 8
  %44 = load ptr, ptr %5, align 8
  %45 = getelementptr inbounds nuw %struct.node, ptr %44, i32 0, i32 1
  store ptr %43, ptr %45, align 8
  %46 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %46)
  %47 = load ptr, ptr %5, align 8
  store ptr %47, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 11, i32 0, i64 -1)
  br label %108

48:                                               ; preds = %29
  %49 = load ptr, ptr %5, align 8
  %50 = getelementptr inbounds nuw %struct.node, ptr %49, i32 0, i32 1
  %51 = load ptr, ptr %50, align 8
  store ptr %51, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 13, i32 0, i64 -1)
  br label %52

52:                                               ; preds = %67, %48
  %53 = load ptr, ptr %7, align 8
  %54 = getelementptr inbounds nuw %struct.node, ptr %53, i32 0, i32 1
  %55 = load ptr, ptr %54, align 8
  %56 = load ptr, ptr %5, align 8
  %57 = icmp ne ptr %55, %56
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 14, i32 0, i64 -1)
  br i1 %57, label %58, label %loop.exit.guard

._crit_edge2:                                     ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 15, i32 0, i64 -1)
  br label %71

58:                                               ; preds = %52
  %59 = load ptr, ptr %7, align 8
  %60 = getelementptr inbounds nuw %struct.node, ptr %59, i32 0, i32 1
  %61 = load ptr, ptr %60, align 8
  %62 = getelementptr inbounds nuw %struct.node, ptr %61, i32 0, i32 0
  %63 = load i32, ptr %62, align 8
  %64 = load i32, ptr %4, align 4
  %65 = icmp eq i32 %63, %64
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 16, i32 0, i64 -1)
  br i1 %65, label %loop.exit.guard, label %67

66:                                               ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 17, i32 0, i64 -1)
  br label %71

67:                                               ; preds = %58
  %68 = load ptr, ptr %7, align 8
  %69 = getelementptr inbounds nuw %struct.node, ptr %68, i32 0, i32 1
  %70 = load ptr, ptr %69, align 8
  store ptr %70, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 18, i32 0, i64 -1)
  br label %52, !llvm.loop !33

71:                                               ; preds = %._crit_edge2, %66
  %72 = load ptr, ptr %7, align 8
  %73 = getelementptr inbounds nuw %struct.node, ptr %72, i32 0, i32 1
  %74 = load ptr, ptr %73, align 8
  %75 = load ptr, ptr %5, align 8
  %76 = icmp ne ptr %74, %75
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 19, i32 0, i64 -1)
  br i1 %76, label %77, label %87

77:                                               ; preds = %71
  %78 = load ptr, ptr %7, align 8
  %79 = getelementptr inbounds nuw %struct.node, ptr %78, i32 0, i32 1
  %80 = load ptr, ptr %79, align 8
  store ptr %80, ptr %6, align 8
  %81 = load ptr, ptr %6, align 8
  %82 = getelementptr inbounds nuw %struct.node, ptr %81, i32 0, i32 1
  %83 = load ptr, ptr %82, align 8
  %84 = load ptr, ptr %7, align 8
  %85 = getelementptr inbounds nuw %struct.node, ptr %84, i32 0, i32 1
  store ptr %83, ptr %85, align 8
  %86 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %86)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 20, i32 0, i64 -1)
  br label %106

87:                                               ; preds = %71
  %88 = load ptr, ptr %5, align 8
  %89 = getelementptr inbounds nuw %struct.node, ptr %88, i32 0, i32 0
  %90 = load i32, ptr %89, align 8
  %91 = load i32, ptr %4, align 4
  %92 = icmp eq i32 %90, %91
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 22, i32 0, i64 -1)
  br i1 %92, label %93, label %102

93:                                               ; preds = %87
  %94 = load ptr, ptr %5, align 8
  store ptr %94, ptr %6, align 8
  %95 = load ptr, ptr %5, align 8
  %96 = getelementptr inbounds nuw %struct.node, ptr %95, i32 0, i32 1
  %97 = load ptr, ptr %96, align 8
  %98 = load ptr, ptr %7, align 8
  %99 = getelementptr inbounds nuw %struct.node, ptr %98, i32 0, i32 1
  store ptr %97, ptr %99, align 8
  %100 = load ptr, ptr %7, align 8
  store ptr %100, ptr %5, align 8
  %101 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %101)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 23, i32 0, i64 -1)
  br label %105

102:                                              ; preds = %87
  %103 = load i32, ptr %4, align 4
  %104 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %103)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 25, i32 0, i64 -1)
  br label %105

105:                                              ; preds = %102, %93
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 27, i32 0, i64 -1)
  br label %106

106:                                              ; preds = %105, %77
  %107 = load ptr, ptr %5, align 8
  store ptr %107, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 28, i32 0, i64 -1)
  br label %108

108:                                              ; preds = %106, %37, %25, %10
  %109 = load ptr, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 29, i32 0, i64 -1)
  ret ptr %109

loop.exit.guard:                                  ; preds = %58, %52
  %Guard.._crit_edge2 = phi i1 [ true, %52 ], [ false, %58 ]
  br i1 %Guard.._crit_edge2, label %._crit_edge2, label %66
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

declare dso_local void @free(ptr noundef) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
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

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\circular-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2624081020897602054, i64 8163239982779298, !"main"}
!9 = !{i64 -579796838798805386, i64 2251954879650522, !"createList"}
!10 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!11 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!12 = !{i64 3153621217108028480, i64 844581195114228, !"displayList"}
!13 = !{i64 6218662787341196528, i64 281479271677951, !"insertInEmptyList"}
!14 = !{i64 -8832586404703937423, i64 281479271677951, !"insertInBeginning"}
!15 = !{i64 2513028884163909665, i64 281479271677951, !"insertAtEnd"}
!16 = !{i64 -9015482139287053774, i64 563313194145320, !"insertAfter"}
!17 = !{i64 8137270386883048695, i64 1689369545603978, !"deleteNode"}
!18 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!19 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!20 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!21 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!22 = distinct !{!"sandboxregion"}
!23 = distinct !{!"sandboxregion"}
!24 = distinct !{!24, !25}
!25 = !{!"llvm.loop.mustprogress"}
!26 = distinct !{!26, !25}
!27 = distinct !{!27, !25}
!28 = distinct !{!"sandboxregion"}
!29 = distinct !{!"sandboxregion"}
!30 = distinct !{!30, !25}
!31 = distinct !{!31, !25}
!32 = distinct !{!32, !25}
!33 = distinct !{!33, !25}
