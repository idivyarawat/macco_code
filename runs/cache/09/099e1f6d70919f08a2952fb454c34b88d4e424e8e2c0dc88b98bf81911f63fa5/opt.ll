; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_mzr6vx7b\input.ll'
source_filename = "benchmarks\\binary-search-tree-non-recursive-op.c"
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

$"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" = comdat any

$"??_C@_09ONGFEOHF@2?4Search?6?$AA@" = comdat any

$"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" = comdat any

$"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@" = comdat any

$"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@" = comdat any

$"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = comdat any

$"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" = comdat any

$"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = comdat any

$"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = comdat any

$"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = comdat any

$"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display Tree\0A\00", comdat, align 1
@"??_C@_09ONGFEOHF@2?4Search?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"2.Search\0A\00", comdat, align 1
@"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"3.Insert a new node\0A\00", comdat, align 1
@"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"4.Delete a node\0A\00", comdat, align 1
@"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"5.Find minimum\0A\00", comdat, align 1
@"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"6.Find maximum\0A\00", comdat, align 1
@"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"7.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be searched : \00", comdat, align 1
@"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Key not found\0A\00", comdat, align 1
@"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"Key found\0A\00", comdat, align 1
@"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be inserted : \00", comdat, align 1
@"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Enter the key to be deleted : \00", comdat, align 1
@"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Tree is empty\0A\00", comdat, align 1
@"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Minimum key is %d\0A\00", comdat, align 1
@"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Maximum key is %d\0A\00", comdat, align 1
@"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"%d already present in the tree\0A\00", comdat, align 1
@"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"%d not found\0A\00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store ptr null, ptr %2, align 8
  br label %6

6:                                                ; preds = %75, %0
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09ONGFEOHF@2?4Search?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07JDIOBMFB@7?4Quit?6?$AA@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %16 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %17 = load i32, ptr %4, align 4
  %18 = icmp eq i32 %17, 7
  br i1 %18, label %19, label %20

19:                                               ; preds = %6
  br label %76

20:                                               ; preds = %6
  %21 = load i32, ptr %4, align 4
  br label %NodeBlock9

NodeBlock9:                                       ; preds = %20
  %Pivot10 = icmp slt i32 %21, 4
  br i1 %Pivot10, label %NodeBlock1, label %NodeBlock7

NodeBlock7:                                       ; preds = %NodeBlock9
  %Pivot8 = icmp slt i32 %21, 5
  br i1 %Pivot8, label %43, label %NodeBlock5

NodeBlock5:                                       ; preds = %NodeBlock7
  %Pivot6 = icmp slt i32 %21, 6
  br i1 %Pivot6, label %49, label %LeafBlock3

LeafBlock3:                                       ; preds = %NodeBlock5
  %SwitchLeaf4 = icmp eq i32 %21, 6
  br i1 %SwitchLeaf4, label %62, label %._crit_edge

NodeBlock1:                                       ; preds = %NodeBlock9
  %Pivot2 = icmp slt i32 %21, 2
  br i1 %Pivot2, label %LeafBlock, label %NodeBlock

NodeBlock:                                        ; preds = %NodeBlock1
  %Pivot = icmp slt i32 %21, 3
  br i1 %Pivot, label %24, label %37

LeafBlock:                                        ; preds = %NodeBlock1
  %SwitchLeaf = icmp eq i32 %21, 1
  br i1 %SwitchLeaf, label %22, label %._crit_edge

._crit_edge:                                      ; preds = %LeafBlock3, %LeafBlock
  br label %75

22:                                               ; preds = %LeafBlock
  %23 = load ptr, ptr %2, align 8
  call void @display(ptr noundef %23, i32 noundef 0)
  br label %75

24:                                               ; preds = %NodeBlock
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %27 = load i32, ptr %5, align 4
  %28 = load ptr, ptr %2, align 8
  %29 = call ptr @search(ptr noundef %28, i32 noundef %27)
  store ptr %29, ptr %3, align 8
  %30 = load ptr, ptr %3, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %34

32:                                               ; preds = %24
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %36

34:                                               ; preds = %24
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@")
  br label %36

36:                                               ; preds = %34, %32
  br label %75

37:                                               ; preds = %NodeBlock
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@")
  %39 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %40 = load i32, ptr %5, align 4
  %41 = load ptr, ptr %2, align 8
  %42 = call ptr @insertNode(ptr noundef %41, i32 noundef %40)
  store ptr %42, ptr %2, align 8
  br label %75

43:                                               ; preds = %NodeBlock7
  %44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@")
  %45 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %46 = load i32, ptr %5, align 4
  %47 = load ptr, ptr %2, align 8
  %48 = call ptr @deleteNode(ptr noundef %47, i32 noundef %46)
  store ptr %48, ptr %2, align 8
  br label %75

49:                                               ; preds = %NodeBlock5
  %50 = load ptr, ptr %2, align 8
  %51 = call ptr @Min(ptr noundef %50)
  store ptr %51, ptr %3, align 8
  %52 = load ptr, ptr %3, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %54, label %56

54:                                               ; preds = %49
  %55 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %61

56:                                               ; preds = %49
  %57 = load ptr, ptr %3, align 8
  %58 = getelementptr inbounds nuw %struct.node, ptr %57, i32 0, i32 1
  %59 = load i32, ptr %58, align 8
  %60 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %59)
  br label %61

61:                                               ; preds = %56, %54
  br label %75

62:                                               ; preds = %LeafBlock3
  %63 = load ptr, ptr %2, align 8
  %64 = call ptr @Max(ptr noundef %63)
  store ptr %64, ptr %3, align 8
  %65 = load ptr, ptr %3, align 8
  %66 = icmp eq ptr %65, null
  br i1 %66, label %67, label %69

67:                                               ; preds = %62
  %68 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %74

69:                                               ; preds = %62
  %70 = load ptr, ptr %3, align 8
  %71 = getelementptr inbounds nuw %struct.node, ptr %70, i32 0, i32 1
  %72 = load i32, ptr %71, align 8
  %73 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %72)
  br label %74

74:                                               ; preds = %69, %67
  br label %75

75:                                               ; preds = %._crit_edge, %74, %61, %43, %37, %36, %22
  br label %6

76:                                               ; preds = %19
  %77 = load i32, ptr %1, align 4
  ret i32 %77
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
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  br label %35

9:                                                ; preds = %2
  %10 = load i32, ptr %3, align 4
  %11 = add nsw i32 %10, 1
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  call void @display(ptr noundef %14, i32 noundef %11)
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  store i32 0, ptr %5, align 4
  br label %16

16:                                               ; preds = %22, %9
  %17 = load i32, ptr %5, align 4
  %18 = load i32, ptr %3, align 4
  %19 = icmp slt i32 %17, %18
  br i1 %19, label %20, label %25

20:                                               ; preds = %16
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  br label %22

22:                                               ; preds = %20
  %23 = load i32, ptr %5, align 4
  %24 = add nsw i32 %23, 1
  store i32 %24, ptr %5, align 4
  br label %16, !llvm.loop !8

25:                                               ; preds = %16
  %26 = load ptr, ptr %4, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %26, i32 0, i32 1
  %28 = load i32, ptr %27, align 8
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %28)
  %30 = load i32, ptr %3, align 4
  %31 = add nsw i32 %30, 1
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %32, i32 0, i32 0
  %34 = load ptr, ptr %33, align 8
  call void @display(ptr noundef %34, i32 noundef %31)
  br label %35

35:                                               ; preds = %25, %8
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @search(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  br label %6

6:                                                ; preds = %30, %2
  %7 = load ptr, ptr %5, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %31

9:                                                ; preds = %6
  %10 = load i32, ptr %4, align 4
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load i32, ptr %12, align 8
  %14 = icmp slt i32 %10, %13
  %15 = load ptr, ptr %5, align 8
  br i1 %14, label %16, label %19

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 0
  %18 = load ptr, ptr %17, align 8
  store ptr %18, ptr %5, align 8
  br label %30

19:                                               ; preds = %9
  %20 = load i32, ptr %4, align 4
  %21 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 1
  %22 = load i32, ptr %21, align 8
  %23 = icmp sgt i32 %20, %22
  %24 = load ptr, ptr %5, align 8
  br i1 %23, label %25, label %28

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw %struct.node, ptr %24, i32 0, i32 2
  %27 = load ptr, ptr %26, align 8
  store ptr %27, ptr %5, align 8
  br label %29

28:                                               ; preds = %19
  store ptr %24, ptr %3, align 8
  br label %32

29:                                               ; preds = %25
  br label %30

30:                                               ; preds = %29, %16
  br label %6, !llvm.loop !10

31:                                               ; preds = %6
  store ptr null, ptr %3, align 8
  br label %32

32:                                               ; preds = %31, %28
  %33 = load ptr, ptr %3, align 8
  ret ptr %33
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %9 = load ptr, ptr %5, align 8
  store ptr %9, ptr %8, align 8
  store ptr null, ptr %7, align 8
  br label %10

10:                                               ; preds = %38, %2
  %11 = load ptr, ptr %8, align 8
  %12 = icmp ne ptr %11, null
  %13 = load i32, ptr %4, align 4
  br i1 %12, label %14, label %39

14:                                               ; preds = %10
  %15 = load ptr, ptr %8, align 8
  store ptr %15, ptr %7, align 8
  %16 = load ptr, ptr %8, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = icmp slt i32 %13, %18
  %20 = load ptr, ptr %8, align 8
  br i1 %19, label %21, label %24

21:                                               ; preds = %14
  %22 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 0
  %23 = load ptr, ptr %22, align 8
  store ptr %23, ptr %8, align 8
  br label %38

24:                                               ; preds = %14
  %25 = load i32, ptr %4, align 4
  %26 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 1
  %27 = load i32, ptr %26, align 8
  %28 = icmp sgt i32 %25, %27
  br i1 %28, label %29, label %33

29:                                               ; preds = %24
  %30 = load ptr, ptr %8, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 2
  %32 = load ptr, ptr %31, align 8
  store ptr %32, ptr %8, align 8
  br label %37

33:                                               ; preds = %24
  %34 = load i32, ptr %4, align 4
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@", i32 noundef %34)
  %36 = load ptr, ptr %5, align 8
  store ptr %36, ptr %3, align 8
  br label %59

37:                                               ; preds = %29
  br label %38

38:                                               ; preds = %37, %21
  br label %10, !llvm.loop !11

39:                                               ; preds = %10
  %40 = call ptr @getnode(i32 noundef %13)
  store ptr %40, ptr %6, align 8
  %41 = load ptr, ptr %7, align 8
  %42 = icmp eq ptr %41, null
  %43 = load ptr, ptr %6, align 8
  br i1 %42, label %44, label %45

44:                                               ; preds = %39
  store ptr %43, ptr %5, align 8
  br label %57

45:                                               ; preds = %39
  %46 = load i32, ptr %4, align 4
  %47 = load ptr, ptr %7, align 8
  %48 = getelementptr inbounds nuw %struct.node, ptr %47, i32 0, i32 1
  %49 = load i32, ptr %48, align 8
  %50 = icmp slt i32 %46, %49
  %51 = load ptr, ptr %7, align 8
  br i1 %50, label %52, label %54

52:                                               ; preds = %45
  %53 = getelementptr inbounds nuw %struct.node, ptr %51, i32 0, i32 0
  store ptr %43, ptr %53, align 8
  br label %56

54:                                               ; preds = %45
  %55 = getelementptr inbounds nuw %struct.node, ptr %51, i32 0, i32 2
  store ptr %43, ptr %55, align 8
  br label %56

56:                                               ; preds = %54, %52
  br label %57

57:                                               ; preds = %56, %44
  %58 = load ptr, ptr %5, align 8
  store ptr %58, ptr %3, align 8
  br label %59

59:                                               ; preds = %57, %33
  %60 = load ptr, ptr %3, align 8
  ret ptr %60
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %7, align 8
  store ptr null, ptr %6, align 8
  br label %12

12:                                               ; preds = %36, %2
  %13 = load ptr, ptr %7, align 8
  %14 = icmp ne ptr %13, null
  br i1 %14, label %15, label %._crit_edge

._crit_edge:                                      ; preds = %12
  br label %37

15:                                               ; preds = %12
  %16 = load i32, ptr %4, align 4
  %17 = load ptr, ptr %7, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load i32, ptr %18, align 8
  %20 = icmp eq i32 %16, %19
  br i1 %20, label %21, label %22

21:                                               ; preds = %15
  br label %37

22:                                               ; preds = %15
  %23 = load ptr, ptr %7, align 8
  store ptr %23, ptr %6, align 8
  %24 = load i32, ptr %4, align 4
  %25 = load ptr, ptr %7, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  %27 = load i32, ptr %26, align 8
  %28 = icmp slt i32 %24, %27
  %29 = load ptr, ptr %7, align 8
  br i1 %28, label %30, label %33

30:                                               ; preds = %22
  %31 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 0
  %32 = load ptr, ptr %31, align 8
  store ptr %32, ptr %7, align 8
  br label %36

33:                                               ; preds = %22
  %34 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 2
  %35 = load ptr, ptr %34, align 8
  store ptr %35, ptr %7, align 8
  br label %36

36:                                               ; preds = %33, %30
  br label %12, !llvm.loop !12

37:                                               ; preds = %._crit_edge, %21
  %38 = load ptr, ptr %7, align 8
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %44

40:                                               ; preds = %37
  %41 = load i32, ptr %4, align 4
  %42 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %41)
  %43 = load ptr, ptr %5, align 8
  store ptr %43, ptr %3, align 8
  br label %107

44:                                               ; preds = %37
  %45 = load ptr, ptr %7, align 8
  %46 = getelementptr inbounds nuw %struct.node, ptr %45, i32 0, i32 0
  %47 = load ptr, ptr %46, align 8
  %48 = icmp ne ptr %47, null
  br i1 %48, label %49, label %._crit_edge1

._crit_edge1:                                     ; preds = %44
  br label %75

49:                                               ; preds = %44
  %50 = load ptr, ptr %7, align 8
  %51 = getelementptr inbounds nuw %struct.node, ptr %50, i32 0, i32 2
  %52 = load ptr, ptr %51, align 8
  %53 = icmp ne ptr %52, null
  br i1 %53, label %54, label %._crit_edge2

._crit_edge2:                                     ; preds = %49
  br label %75

54:                                               ; preds = %49
  %55 = load ptr, ptr %7, align 8
  store ptr %55, ptr %10, align 8
  %56 = load ptr, ptr %7, align 8
  %57 = getelementptr inbounds nuw %struct.node, ptr %56, i32 0, i32 2
  %58 = load ptr, ptr %57, align 8
  store ptr %58, ptr %9, align 8
  br label %59

59:                                               ; preds = %66, %54
  %60 = load ptr, ptr %9, align 8
  %61 = getelementptr inbounds nuw %struct.node, ptr %60, i32 0, i32 0
  %62 = load ptr, ptr %61, align 8
  %63 = icmp ne ptr %62, null
  %64 = load ptr, ptr %9, align 8
  %65 = load ptr, ptr %9, align 8
  br i1 %63, label %66, label %69

66:                                               ; preds = %59
  store ptr %64, ptr %10, align 8
  %67 = getelementptr inbounds nuw %struct.node, ptr %65, i32 0, i32 0
  %68 = load ptr, ptr %67, align 8
  store ptr %68, ptr %9, align 8
  br label %59, !llvm.loop !13

69:                                               ; preds = %59
  %70 = getelementptr inbounds nuw %struct.node, ptr %64, i32 0, i32 1
  %71 = load i32, ptr %70, align 8
  %72 = load ptr, ptr %7, align 8
  %73 = getelementptr inbounds nuw %struct.node, ptr %72, i32 0, i32 1
  store i32 %71, ptr %73, align 8
  store ptr %65, ptr %7, align 8
  %74 = load ptr, ptr %10, align 8
  store ptr %74, ptr %6, align 8
  br label %75

75:                                               ; preds = %._crit_edge2, %._crit_edge1, %69
  %76 = load ptr, ptr %7, align 8
  %77 = getelementptr inbounds nuw %struct.node, ptr %76, i32 0, i32 0
  %78 = load ptr, ptr %77, align 8
  %79 = icmp ne ptr %78, null
  %80 = load ptr, ptr %7, align 8
  br i1 %79, label %81, label %84

81:                                               ; preds = %75
  %82 = getelementptr inbounds nuw %struct.node, ptr %80, i32 0, i32 0
  %83 = load ptr, ptr %82, align 8
  store ptr %83, ptr %8, align 8
  br label %87

84:                                               ; preds = %75
  %85 = getelementptr inbounds nuw %struct.node, ptr %80, i32 0, i32 2
  %86 = load ptr, ptr %85, align 8
  store ptr %86, ptr %8, align 8
  br label %87

87:                                               ; preds = %84, %81
  %88 = load ptr, ptr %6, align 8
  %89 = icmp eq ptr %88, null
  %90 = load ptr, ptr %8, align 8
  br i1 %89, label %91, label %92

91:                                               ; preds = %87
  store ptr %90, ptr %5, align 8
  br label %104

92:                                               ; preds = %87
  %93 = load ptr, ptr %7, align 8
  %94 = load ptr, ptr %6, align 8
  %95 = getelementptr inbounds nuw %struct.node, ptr %94, i32 0, i32 0
  %96 = load ptr, ptr %95, align 8
  %97 = icmp eq ptr %93, %96
  %98 = load ptr, ptr %6, align 8
  br i1 %97, label %99, label %101

99:                                               ; preds = %92
  %100 = getelementptr inbounds nuw %struct.node, ptr %98, i32 0, i32 0
  store ptr %90, ptr %100, align 8
  br label %103

101:                                              ; preds = %92
  %102 = getelementptr inbounds nuw %struct.node, ptr %98, i32 0, i32 2
  store ptr %90, ptr %102, align 8
  br label %103

103:                                              ; preds = %101, %99
  br label %104

104:                                              ; preds = %103, %91
  %105 = load ptr, ptr %7, align 8
  call void @free(ptr noundef %105)
  %106 = load ptr, ptr %5, align 8
  store ptr %106, ptr %3, align 8
  br label %107

107:                                              ; preds = %104, %40
  %108 = load ptr, ptr %3, align 8
  ret ptr %108
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @Min(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %18

7:                                                ; preds = %1
  br label %8

8:                                                ; preds = %14, %7
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 0
  %11 = load ptr, ptr %10, align 8
  %12 = icmp ne ptr %11, null
  %13 = load ptr, ptr %3, align 8
  br i1 %12, label %14, label %17

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %3, align 8
  br label %8, !llvm.loop !14

17:                                               ; preds = %8
  store ptr %13, ptr %2, align 8
  br label %18

18:                                               ; preds = %17, %6
  %19 = load ptr, ptr %2, align 8
  ret ptr %19
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @Max(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %18

7:                                                ; preds = %1
  br label %8

8:                                                ; preds = %14, %7
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 2
  %11 = load ptr, ptr %10, align 8
  %12 = icmp ne ptr %11, null
  %13 = load ptr, ptr %3, align 8
  br i1 %12, label %14, label %17

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %3, align 8
  br label %8, !llvm.loop !15

17:                                               ; preds = %8
  store ptr %13, ptr %2, align 8
  br label %18

18:                                               ; preds = %17, %6
  %19 = load ptr, ptr %2, align 8
  ret ptr %19
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @getnode(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  %4 = call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %4, ptr %3, align 8
  %5 = load i32, ptr %2, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 1
  store i32 %5, ptr %7, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  store ptr null, ptr %9, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 2
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %3, align 8
  ret ptr %12
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) #2

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #5

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #5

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-search-tree-non-recursive-op.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!14 = distinct !{!14, !9}
!15 = distinct !{!15, !9}
