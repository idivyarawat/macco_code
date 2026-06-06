; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_16_vu3_b\input.ll'
source_filename = "benchmarks\\doubly-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = comdat any

$"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@" = comdat any

$"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@" = comdat any

$"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@" = comdat any

$"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@" = comdat any

$"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@" = comdat any

$"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@" = comdat any

$"??_C@_07IGAEAOGD@9?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display List\0A\00", comdat, align 1
@"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"2.Insert in empty list\0A\00", comdat, align 1
@"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"3.Insert a node in beginning of the list\0A\00", comdat, align 1
@"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"4.Insert a node at the end of the list\0A\00", comdat, align 1
@"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"5.Insert a node after a specified node\0A\00", comdat, align 1
@"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"6.Insert a node before a specified node\0A\00", comdat, align 1
@"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"7.Delete a node\0A\00", comdat, align 1
@"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"8.Reverse the list\0A\00", comdat, align 1
@"??_C@_07IGAEAOGD@9?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"9.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"List is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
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
  store ptr null, ptr %5, align 8, !sandboxvec !24
  %6 = load ptr, ptr %5, align 8
  %7 = call ptr @createList(ptr noundef %6)
  store ptr %7, ptr %5, align 8, !sandboxvec !24
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %8

8:                                                ; preds = %73, %0
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@")
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@")
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IGAEAOGD@9?4Quit?6?$AA@")
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %20 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %21 = load i32, ptr %2, align 4
  %22 = icmp eq i32 %21, 9
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br i1 %22, label %23, label %24

23:                                               ; preds = %8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  br label %74

24:                                               ; preds = %8
  %25 = load i32, ptr %2, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 17, i32 0, i64 -1)
  br label %NodeBlock13

NodeBlock13:                                      ; preds = %24
  %Pivot14 = icmp slt i32 %25, 5
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 18, i32 0, i64 -1)
  br i1 %Pivot14, label %NodeBlock3, label %NodeBlock11

NodeBlock11:                                      ; preds = %NodeBlock13
  %Pivot12 = icmp slt i32 %25, 7
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 19, i32 0, i64 -1)
  br i1 %Pivot12, label %NodeBlock5, label %NodeBlock9

NodeBlock9:                                       ; preds = %NodeBlock11
  %Pivot10 = icmp slt i32 %25, 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br i1 %Pivot10, label %62, label %LeafBlock7

LeafBlock7:                                       ; preds = %NodeBlock9
  %SwitchLeaf8 = icmp eq i32 %25, 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 21, i32 0, i64 -1)
  br i1 %SwitchLeaf8, label %68, label %71

NodeBlock5:                                       ; preds = %NodeBlock11
  %Pivot6 = icmp slt i32 %25, 6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  br i1 %Pivot6, label %45, label %53

NodeBlock3:                                       ; preds = %NodeBlock13
  %Pivot4 = icmp slt i32 %25, 3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 23, i32 0, i64 -1)
  br i1 %Pivot4, label %NodeBlock, label %NodeBlock1

NodeBlock1:                                       ; preds = %NodeBlock3
  %Pivot2 = icmp slt i32 %25, 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 24, i32 0, i64 -1)
  br i1 %Pivot2, label %34, label %40

NodeBlock:                                        ; preds = %NodeBlock3
  %Pivot = icmp slt i32 %25, 2
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 25, i32 0, i64 -1)
  br i1 %Pivot, label %LeafBlock, label %28

LeafBlock:                                        ; preds = %NodeBlock
  %SwitchLeaf = icmp eq i32 %25, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 26, i32 0, i64 -1)
  br i1 %SwitchLeaf, label %26, label %71

26:                                               ; preds = %LeafBlock
  %27 = load ptr, ptr %5, align 8
  call void @displayList(ptr noundef %27)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 27, i32 0, i64 -1)
  br label %73

28:                                               ; preds = %NodeBlock
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %30 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %31 = load i32, ptr %3, align 4
  %32 = load ptr, ptr %5, align 8
  %33 = call ptr @insertInEmptyList(ptr noundef %32, i32 noundef %31)
  store ptr %33, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 29, i32 0, i64 -1)
  br label %73

34:                                               ; preds = %NodeBlock1
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %36 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %37 = load i32, ptr %3, align 4
  %38 = load ptr, ptr %5, align 8
  %39 = call ptr @insertInBeginning(ptr noundef %38, i32 noundef %37)
  store ptr %39, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 33, i32 0, i64 -1)
  br label %73

40:                                               ; preds = %NodeBlock1
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %42 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %43 = load i32, ptr %3, align 4
  %44 = load ptr, ptr %5, align 8
  call void @insertAtEnd(ptr noundef %44, i32 noundef %43)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 37, i32 0, i64 -1)
  br label %73

45:                                               ; preds = %NodeBlock5
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %47 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %48 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %49 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %50 = load i32, ptr %4, align 4
  %51 = load i32, ptr %3, align 4
  %52 = load ptr, ptr %5, align 8
  call void @insertAfter(ptr noundef %52, i32 noundef %51, i32 noundef %50)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 41, i32 0, i64 -1)
  br label %73

53:                                               ; preds = %NodeBlock5
  %54 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %55 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %56 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %57 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %58 = load i32, ptr %4, align 4
  %59 = load i32, ptr %3, align 4
  %60 = load ptr, ptr %5, align 8
  %61 = call ptr @insertBefore(ptr noundef %60, i32 noundef %59, i32 noundef %58)
  store ptr %61, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 47, i32 0, i64 -1)
  br label %73

62:                                               ; preds = %NodeBlock9
  %63 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %64 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %65 = load i32, ptr %3, align 4
  %66 = load ptr, ptr %5, align 8
  %67 = call ptr @deleteNode(ptr noundef %66, i32 noundef %65)
  store ptr %67, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 53, i32 0, i64 -1)
  br label %73

68:                                               ; preds = %LeafBlock7
  %69 = load ptr, ptr %5, align 8
  %70 = call ptr @reverseList(ptr noundef %69)
  store ptr %70, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 57, i32 0, i64 -1)
  br label %73

71:                                               ; preds = %LeafBlock7, %LeafBlock
  %72 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 59, i32 0, i64 -1)
  br label %73

73:                                               ; preds = %71, %68, %62, %53, %45, %40, %34, %28, %26
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 61, i32 0, i64 -1)
  br label %8

74:                                               ; preds = %23
  %75 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 62, i32 0, i64 -1)
  ret i32 %75
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8, !sandboxvec !25
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  store ptr null, ptr %3, align 8, !sandboxvec !25
  %9 = load i32, ptr %5, align 4
  %10 = icmp eq i32 %9, 0
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 1, i32 0, i64 -1)
  br i1 %10, label %11, label %13

11:                                               ; preds = %1
  %12 = load ptr, ptr %3, align 8
  store ptr %12, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 4, i32 0, i64 -1)
  br label %33

13:                                               ; preds = %1
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %16 = load i32, ptr %6, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = call ptr @insertInEmptyList(ptr noundef %17, i32 noundef %16)
  store ptr %18, ptr %3, align 8
  store i32 2, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 5, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %28, %13
  %20 = load i32, ptr %4, align 4
  %21 = load i32, ptr %5, align 4
  %22 = icmp sle i32 %20, %21
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 9, i32 0, i64 -1)
  br i1 %22, label %23, label %31

23:                                               ; preds = %19
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %26 = load i32, ptr %6, align 4
  %27 = load ptr, ptr %3, align 8
  call void @insertAtEnd(ptr noundef %27, i32 noundef %26)
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 10, i32 0, i64 -1)
  br label %28

28:                                               ; preds = %23
  %29 = load i32, ptr %4, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 14, i32 0, i64 -1)
  br label %19, !llvm.loop !26

31:                                               ; preds = %19
  %32 = load ptr, ptr %3, align 8
  store ptr %32, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 15, i32 0, i64 -1)
  br label %33

33:                                               ; preds = %31, %11
  %34 = load ptr, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 16, i32 0, i64 -1)
  ret ptr %34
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
  br label %24

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8
  store ptr %9, ptr %3, align 8
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 4, i32 0, i64 -1)
  br label %11

11:                                               ; preds = %14, %8
  %12 = load ptr, ptr %3, align 8
  %13 = icmp ne ptr %12, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 6, i32 0, i64 -1)
  br i1 %13, label %14, label %22

14:                                               ; preds = %11
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 1
  %17 = load i32, ptr %16, align 8
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %17)
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 2
  %21 = load ptr, ptr %20, align 8
  store ptr %21, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 7, i32 0, i64 -1)
  br label %11, !llvm.loop !28

22:                                               ; preds = %11
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 9, i32 0, i64 -1)
  br label %24

24:                                               ; preds = %22, %6
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 11, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8, !sandboxvec !29
  %6 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  store ptr null, ptr %13, align 8
  %14 = load ptr, ptr %5, align 8
  store ptr %14, ptr %4, align 8, !sandboxvec !29
  %15 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 6218662787341196528, i64 1, i32 0, i64 -1)
  ret ptr %15
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8, !sandboxvec !30
  %6 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 2
  store ptr %12, ptr %14, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 0
  store ptr %15, ptr %17, align 8
  %18 = load ptr, ptr %5, align 8
  store ptr %18, ptr %4, align 8, !sandboxvec !30
  %19 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8832586404703937423, i64 1, i32 0, i64 -1)
  ret ptr %19
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %7, ptr %5, align 8
  %8 = load i32, ptr %3, align 4
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  store i32 %8, ptr %10, align 8
  %11 = load ptr, ptr %4, align 8
  store ptr %11, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 1, i32 0, i64 -1)
  br label %12

12:                                               ; preds = %17, %2
  %13 = load ptr, ptr %6, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 2
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 3, i32 0, i64 -1)
  br i1 %16, label %17, label %21

17:                                               ; preds = %12
  %18 = load ptr, ptr %6, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 2
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 4, i32 0, i64 -1)
  br label %12, !llvm.loop !31

21:                                               ; preds = %12
  %22 = load ptr, ptr %5, align 8
  %23 = load ptr, ptr %6, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 2
  store ptr %22, ptr %24, align 8
  %25 = load ptr, ptr %5, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 2
  store ptr null, ptr %26, align 8
  %27 = load ptr, ptr %6, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds nuw %struct.node, ptr %28, i32 0, i32 0
  store ptr %27, ptr %29, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 5, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAfter(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %9 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %9, ptr %7, align 8
  %10 = load i32, ptr %5, align 4
  %11 = load ptr, ptr %7, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  store i32 %10, ptr %12, align 8
  %13 = load ptr, ptr %6, align 8
  store ptr %13, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 1, i32 0, i64 -1)
  br label %14

14:                                               ; preds = %24, %3
  %15 = load ptr, ptr %8, align 8
  %16 = icmp ne ptr %15, null
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 3, i32 0, i64 -1)
  br i1 %16, label %17, label %loop.exit.guard

._crit_edge:                                      ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 4, i32 0, i64 -1)
  br label %28

17:                                               ; preds = %14
  %18 = load ptr, ptr %8, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  %20 = load i32, ptr %19, align 8
  %21 = load i32, ptr %4, align 4
  %22 = icmp eq i32 %20, %21
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 5, i32 0, i64 -1)
  br i1 %22, label %loop.exit.guard, label %24

23:                                               ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 6, i32 0, i64 -1)
  br label %28

24:                                               ; preds = %17
  %25 = load ptr, ptr %8, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 2
  %27 = load ptr, ptr %26, align 8
  store ptr %27, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 7, i32 0, i64 -1)
  br label %14, !llvm.loop !32

28:                                               ; preds = %._crit_edge, %23
  %29 = load ptr, ptr %8, align 8
  %30 = icmp eq ptr %29, null
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 8, i32 0, i64 -1)
  br i1 %30, label %31, label %34

31:                                               ; preds = %28
  %32 = load i32, ptr %4, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %32)
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 9, i32 0, i64 -1)
  br label %57

34:                                               ; preds = %28
  %35 = load ptr, ptr %8, align 8
  %36 = load ptr, ptr %7, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %36, i32 0, i32 0
  store ptr %35, ptr %37, align 8
  %38 = load ptr, ptr %8, align 8
  %39 = getelementptr inbounds nuw %struct.node, ptr %38, i32 0, i32 2
  %40 = load ptr, ptr %39, align 8
  %41 = load ptr, ptr %7, align 8
  %42 = getelementptr inbounds nuw %struct.node, ptr %41, i32 0, i32 2
  store ptr %40, ptr %42, align 8
  %43 = load ptr, ptr %8, align 8
  %44 = getelementptr inbounds nuw %struct.node, ptr %43, i32 0, i32 2
  %45 = load ptr, ptr %44, align 8
  %46 = icmp ne ptr %45, null
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 11, i32 0, i64 -1)
  br i1 %46, label %47, label %._crit_edge1

._crit_edge1:                                     ; preds = %34
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 12, i32 0, i64 -1)
  br label %53

47:                                               ; preds = %34
  %48 = load ptr, ptr %7, align 8
  %49 = load ptr, ptr %8, align 8
  %50 = getelementptr inbounds nuw %struct.node, ptr %49, i32 0, i32 2
  %51 = load ptr, ptr %50, align 8
  %52 = getelementptr inbounds nuw %struct.node, ptr %51, i32 0, i32 0
  store ptr %48, ptr %52, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 13, i32 0, i64 -1)
  br label %53

53:                                               ; preds = %._crit_edge1, %47
  %54 = load ptr, ptr %7, align 8
  %55 = load ptr, ptr %8, align 8
  %56 = getelementptr inbounds nuw %struct.node, ptr %55, i32 0, i32 2
  store ptr %54, ptr %56, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 14, i32 0, i64 -1)
  br label %57

57:                                               ; preds = %53, %31
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 15, i32 0, i64 -1)
  ret void

loop.exit.guard:                                  ; preds = %17, %14
  %Guard.._crit_edge = phi i1 [ true, %14 ], [ false, %17 ]
  br i1 %Guard.._crit_edge, label %._crit_edge, label %23
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertBefore(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store i32 %2, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store ptr %0, ptr %7, align 8
  %10 = load ptr, ptr %7, align 8
  %11 = icmp eq ptr %10, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 1, i32 0, i64 -1)
  br i1 %11, label %12, label %15

12:                                               ; preds = %3
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %14 = load ptr, ptr %7, align 8
  store ptr %14, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 2, i32 0, i64 -1)
  br label %81

15:                                               ; preds = %3
  %16 = load ptr, ptr %7, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = load i32, ptr %5, align 4
  %20 = icmp eq i32 %18, %19
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 4, i32 0, i64 -1)
  br i1 %20, label %21, label %36

21:                                               ; preds = %15
  %22 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %22, ptr %8, align 8
  %23 = load i32, ptr %6, align 4
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %24, i32 0, i32 1
  store i32 %23, ptr %25, align 8
  %26 = load ptr, ptr %8, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %26, i32 0, i32 0
  store ptr null, ptr %27, align 8
  %28 = load ptr, ptr %7, align 8
  %29 = load ptr, ptr %8, align 8
  %30 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 2
  store ptr %28, ptr %30, align 8
  %31 = load ptr, ptr %8, align 8
  %32 = load ptr, ptr %7, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %32, i32 0, i32 0
  store ptr %31, ptr %33, align 8
  %34 = load ptr, ptr %8, align 8
  store ptr %34, ptr %7, align 8
  %35 = load ptr, ptr %7, align 8
  store ptr %35, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 5, i32 0, i64 -1)
  br label %81

36:                                               ; preds = %15
  %37 = load ptr, ptr %7, align 8
  store ptr %37, ptr %9, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 7, i32 0, i64 -1)
  br label %38

38:                                               ; preds = %48, %36
  %39 = load ptr, ptr %9, align 8
  %40 = icmp ne ptr %39, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 8, i32 0, i64 -1)
  br i1 %40, label %41, label %loop.exit.guard

._crit_edge:                                      ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 9, i32 0, i64 -1)
  br label %52

41:                                               ; preds = %38
  %42 = load ptr, ptr %9, align 8
  %43 = getelementptr inbounds nuw %struct.node, ptr %42, i32 0, i32 1
  %44 = load i32, ptr %43, align 8
  %45 = load i32, ptr %5, align 4
  %46 = icmp eq i32 %44, %45
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 10, i32 0, i64 -1)
  br i1 %46, label %loop.exit.guard, label %48

47:                                               ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 11, i32 0, i64 -1)
  br label %52

48:                                               ; preds = %41
  %49 = load ptr, ptr %9, align 8
  %50 = getelementptr inbounds nuw %struct.node, ptr %49, i32 0, i32 2
  %51 = load ptr, ptr %50, align 8
  store ptr %51, ptr %9, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 12, i32 0, i64 -1)
  br label %38, !llvm.loop !33

52:                                               ; preds = %._crit_edge, %47
  %53 = load ptr, ptr %9, align 8
  %54 = icmp eq ptr %53, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 13, i32 0, i64 -1)
  br i1 %54, label %55, label %58

55:                                               ; preds = %52
  %56 = load i32, ptr %5, align 4
  %57 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %56)
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 14, i32 0, i64 -1)
  br label %79

58:                                               ; preds = %52
  %59 = call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %59, ptr %8, align 8
  %60 = load i32, ptr %6, align 4
  %61 = load ptr, ptr %8, align 8
  %62 = getelementptr inbounds nuw %struct.node, ptr %61, i32 0, i32 1
  store i32 %60, ptr %62, align 8
  %63 = load ptr, ptr %9, align 8
  %64 = getelementptr inbounds nuw %struct.node, ptr %63, i32 0, i32 0
  %65 = load ptr, ptr %64, align 8
  %66 = load ptr, ptr %8, align 8
  %67 = getelementptr inbounds nuw %struct.node, ptr %66, i32 0, i32 0
  store ptr %65, ptr %67, align 8
  %68 = load ptr, ptr %9, align 8
  %69 = load ptr, ptr %8, align 8
  %70 = getelementptr inbounds nuw %struct.node, ptr %69, i32 0, i32 2
  store ptr %68, ptr %70, align 8
  %71 = load ptr, ptr %8, align 8
  %72 = load ptr, ptr %9, align 8
  %73 = getelementptr inbounds nuw %struct.node, ptr %72, i32 0, i32 0
  %74 = load ptr, ptr %73, align 8
  %75 = getelementptr inbounds nuw %struct.node, ptr %74, i32 0, i32 2
  store ptr %71, ptr %75, align 8
  %76 = load ptr, ptr %8, align 8
  %77 = load ptr, ptr %9, align 8
  %78 = getelementptr inbounds nuw %struct.node, ptr %77, i32 0, i32 0
  store ptr %76, ptr %78, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 16, i32 0, i64 -1)
  br label %79

79:                                               ; preds = %58, %55
  %80 = load ptr, ptr %7, align 8
  store ptr %80, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 18, i32 0, i64 -1)
  br label %81

81:                                               ; preds = %79, %21, %12
  %82 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 19, i32 0, i64 -1)
  ret ptr %82

loop.exit.guard:                                  ; preds = %41, %38
  %Guard.._crit_edge = phi i1 [ true, %38 ], [ false, %41 ]
  br i1 %Guard.._crit_edge, label %._crit_edge, label %47
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = icmp eq ptr %7, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 1, i32 0, i64 -1)
  br i1 %8, label %9, label %12

9:                                                ; preds = %2
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 2, i32 0, i64 -1)
  br label %105

12:                                               ; preds = %2
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 2
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 4, i32 0, i64 -1)
  br i1 %16, label %17, label %31

17:                                               ; preds = %12
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  %20 = load i32, ptr %19, align 8
  %21 = load i32, ptr %4, align 4
  %22 = icmp eq i32 %20, %21
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 5, i32 0, i64 -1)
  br i1 %22, label %23, label %26

23:                                               ; preds = %17
  %24 = load ptr, ptr %5, align 8
  store ptr %24, ptr %6, align 8
  store ptr null, ptr %5, align 8
  %25 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %25)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 6, i32 0, i64 -1)
  br label %29

26:                                               ; preds = %17
  %27 = load i32, ptr %4, align 4
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %27)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 8, i32 0, i64 -1)
  br label %29

29:                                               ; preds = %26, %23
  %30 = load ptr, ptr %5, align 8
  store ptr %30, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 10, i32 0, i64 -1)
  br label %105

31:                                               ; preds = %12
  %32 = load ptr, ptr %5, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %32, i32 0, i32 1
  %34 = load i32, ptr %33, align 8
  %35 = load i32, ptr %4, align 4
  %36 = icmp eq i32 %34, %35
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 11, i32 0, i64 -1)
  br i1 %36, label %37, label %46

37:                                               ; preds = %31
  %38 = load ptr, ptr %5, align 8
  store ptr %38, ptr %6, align 8
  %39 = load ptr, ptr %5, align 8
  %40 = getelementptr inbounds nuw %struct.node, ptr %39, i32 0, i32 2
  %41 = load ptr, ptr %40, align 8
  store ptr %41, ptr %5, align 8
  %42 = load ptr, ptr %5, align 8
  %43 = getelementptr inbounds nuw %struct.node, ptr %42, i32 0, i32 0
  store ptr null, ptr %43, align 8
  %44 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %44)
  %45 = load ptr, ptr %5, align 8
  store ptr %45, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 12, i32 0, i64 -1)
  br label %105

46:                                               ; preds = %31
  %47 = load ptr, ptr %5, align 8
  %48 = getelementptr inbounds nuw %struct.node, ptr %47, i32 0, i32 2
  %49 = load ptr, ptr %48, align 8
  store ptr %49, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 14, i32 0, i64 -1)
  br label %50

50:                                               ; preds = %62, %46
  %51 = load ptr, ptr %6, align 8
  %52 = getelementptr inbounds nuw %struct.node, ptr %51, i32 0, i32 2
  %53 = load ptr, ptr %52, align 8
  %54 = icmp ne ptr %53, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 15, i32 0, i64 -1)
  br i1 %54, label %55, label %loop.exit.guard

._crit_edge:                                      ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 16, i32 0, i64 -1)
  br label %66

55:                                               ; preds = %50
  %56 = load ptr, ptr %6, align 8
  %57 = getelementptr inbounds nuw %struct.node, ptr %56, i32 0, i32 1
  %58 = load i32, ptr %57, align 8
  %59 = load i32, ptr %4, align 4
  %60 = icmp eq i32 %58, %59
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 17, i32 0, i64 -1)
  br i1 %60, label %loop.exit.guard, label %62

61:                                               ; preds = %loop.exit.guard
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 18, i32 0, i64 -1)
  br label %66

62:                                               ; preds = %55
  %63 = load ptr, ptr %6, align 8
  %64 = getelementptr inbounds nuw %struct.node, ptr %63, i32 0, i32 2
  %65 = load ptr, ptr %64, align 8
  store ptr %65, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 19, i32 0, i64 -1)
  br label %50, !llvm.loop !34

66:                                               ; preds = %._crit_edge, %61
  %67 = load ptr, ptr %6, align 8
  %68 = getelementptr inbounds nuw %struct.node, ptr %67, i32 0, i32 2
  %69 = load ptr, ptr %68, align 8
  %70 = icmp ne ptr %69, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 20, i32 0, i64 -1)
  br i1 %70, label %71, label %87

71:                                               ; preds = %66
  %72 = load ptr, ptr %6, align 8
  %73 = getelementptr inbounds nuw %struct.node, ptr %72, i32 0, i32 2
  %74 = load ptr, ptr %73, align 8
  %75 = load ptr, ptr %6, align 8
  %76 = getelementptr inbounds nuw %struct.node, ptr %75, i32 0, i32 0
  %77 = load ptr, ptr %76, align 8
  %78 = getelementptr inbounds nuw %struct.node, ptr %77, i32 0, i32 2
  store ptr %74, ptr %78, align 8
  %79 = load ptr, ptr %6, align 8
  %80 = getelementptr inbounds nuw %struct.node, ptr %79, i32 0, i32 0
  %81 = load ptr, ptr %80, align 8
  %82 = load ptr, ptr %6, align 8
  %83 = getelementptr inbounds nuw %struct.node, ptr %82, i32 0, i32 2
  %84 = load ptr, ptr %83, align 8
  %85 = getelementptr inbounds nuw %struct.node, ptr %84, i32 0, i32 0
  store ptr %81, ptr %85, align 8
  %86 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %86)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 21, i32 0, i64 -1)
  br label %103

87:                                               ; preds = %66
  %88 = load ptr, ptr %6, align 8
  %89 = getelementptr inbounds nuw %struct.node, ptr %88, i32 0, i32 1
  %90 = load i32, ptr %89, align 8
  %91 = load i32, ptr %4, align 4
  %92 = icmp eq i32 %90, %91
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 23, i32 0, i64 -1)
  br i1 %92, label %93, label %99

93:                                               ; preds = %87
  %94 = load ptr, ptr %6, align 8
  %95 = getelementptr inbounds nuw %struct.node, ptr %94, i32 0, i32 0
  %96 = load ptr, ptr %95, align 8
  %97 = getelementptr inbounds nuw %struct.node, ptr %96, i32 0, i32 2
  store ptr null, ptr %97, align 8
  %98 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %98)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 24, i32 0, i64 -1)
  br label %102

99:                                               ; preds = %87
  %100 = load i32, ptr %4, align 4
  %101 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %100)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 26, i32 0, i64 -1)
  br label %102

102:                                              ; preds = %99, %93
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 28, i32 0, i64 -1)
  br label %103

103:                                              ; preds = %102, %71
  %104 = load ptr, ptr %5, align 8
  store ptr %104, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 29, i32 0, i64 -1)
  br label %105

105:                                              ; preds = %103, %37, %29, %9
  %106 = load ptr, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 30, i32 0, i64 -1)
  ret ptr %106

loop.exit.guard:                                  ; preds = %55, %50
  %Guard.._crit_edge = phi i1 [ true, %50 ], [ false, %55 ]
  br i1 %Guard.._crit_edge, label %._crit_edge, label %61
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @reverseList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = icmp eq ptr %6, null
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 1, i32 0, i64 -1)
  br i1 %7, label %8, label %10

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  store ptr %9, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 2, i32 0, i64 -1)
  br label %39

10:                                               ; preds = %1
  %11 = load ptr, ptr %3, align 8
  store ptr %11, ptr %4, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %5, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 2
  store ptr null, ptr %16, align 8
  %17 = load ptr, ptr %5, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 0
  store ptr %17, ptr %19, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 3, i32 0, i64 -1)
  br label %20

20:                                               ; preds = %23, %10
  %21 = load ptr, ptr %5, align 8
  %22 = icmp ne ptr %21, null
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 4, i32 0, i64 -1)
  br i1 %22, label %23, label %36

23:                                               ; preds = %20
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %24, i32 0, i32 2
  %26 = load ptr, ptr %25, align 8
  %27 = load ptr, ptr %5, align 8
  %28 = getelementptr inbounds nuw %struct.node, ptr %27, i32 0, i32 0
  store ptr %26, ptr %28, align 8
  %29 = load ptr, ptr %4, align 8
  %30 = load ptr, ptr %5, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 2
  store ptr %29, ptr %31, align 8
  %32 = load ptr, ptr %5, align 8
  store ptr %32, ptr %4, align 8
  %33 = load ptr, ptr %5, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 0
  %35 = load ptr, ptr %34, align 8
  store ptr %35, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 5, i32 0, i64 -1)
  br label %20, !llvm.loop !35

36:                                               ; preds = %20
  %37 = load ptr, ptr %4, align 8
  store ptr %37, ptr %3, align 8
  %38 = load ptr, ptr %3, align 8
  store ptr %38, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 6, i32 0, i64 -1)
  br label %39

39:                                               ; preds = %36, %8
  %40 = load ptr, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 7, i32 0, i64 -1)
  ret ptr %40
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
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\doubly-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2624081020897602054, i64 10696617856206907, !"main"}
!9 = !{i64 -579796838798805386, i64 2251954879650522, !"createList"}
!10 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!11 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!12 = !{i64 3153621217108028480, i64 1126040162866962, !"displayList"}
!13 = !{i64 6218662787341196528, i64 281479271677951, !"insertInEmptyList"}
!14 = !{i64 -8832586404703937423, i64 281479271677951, !"insertInBeginning"}
!15 = !{i64 2513028884163909665, i64 281545371785901, !"insertAtEnd"}
!16 = !{i64 -9015482139287053774, i64 563225219047344, !"insertAfter"}
!17 = !{i64 -8686580269943458519, i64 1126228631584612, !"insertBefore"}
!18 = !{i64 8137270386883048695, i64 1970843303421009, !"deleteNode"}
!19 = !{i64 8973317739345246896, i64 138242306811, !"reverseList"}
!20 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!21 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!22 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!23 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!24 = distinct !{!"sandboxregion"}
!25 = distinct !{!"sandboxregion"}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!"sandboxregion"}
!30 = distinct !{!"sandboxregion"}
!31 = distinct !{!31, !27}
!32 = distinct !{!32, !27}
!33 = distinct !{!33, !27}
!34 = distinct !{!34, !27}
!35 = distinct !{!35, !27}
