; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_nbz4taqw\input.ll'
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
define dso_local noundef i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store ptr null, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %6, i32 noundef 70)
  store ptr %7, ptr %2, align 8
  %8 = load ptr, ptr %2, align 8
  %9 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %8, i32 noundef 80)
  store ptr %9, ptr %2, align 8
  %10 = load ptr, ptr %2, align 8
  %11 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %10, i32 noundef 75)
  store ptr %11, ptr %2, align 8
  %12 = load ptr, ptr %2, align 8
  %13 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %12, i32 noundef 89)
  store ptr %13, ptr %2, align 8
  %14 = load ptr, ptr %2, align 8
  %15 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %14, i32 noundef 82)
  store ptr %15, ptr %2, align 8
  %16 = load ptr, ptr %2, align 8
  %17 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %16, i32 noundef 93)
  store ptr %17, ptr %2, align 8
  %18 = load ptr, ptr %2, align 8
  %19 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %18, i32 noundef 83)
  store ptr %19, ptr %2, align 8
  %20 = load ptr, ptr %2, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %20, i32 noundef 0)
  %21 = load ptr, ptr %2, align 8
  %22 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %21, i32 noundef 80)
  store ptr %22, ptr %2, align 8
  %23 = load ptr, ptr %2, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %23, i32 noundef 0)
  br label %24

24:                                               ; preds = %107, %0
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@")
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09ONGFEOHF@2?4Search?6?$AA@")
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@")
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@")
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@")
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@")
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@")
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@")
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@")
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@")
  %36 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08OPIAAKIA@11?4Quit?6?$AA@")
  %37 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %38 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %39 = load i32, ptr %4, align 4
  %40 = icmp eq i32 %39, 11
  br i1 %40, label %41, label %42

41:                                               ; preds = %24
  br label %108

42:                                               ; preds = %24
  %43 = load i32, ptr %4, align 4
  switch i32 %43, label %._crit_edge [
    i32 1, label %44
    i32 2, label %46
    i32 3, label %59
    i32 4, label %65
    i32 5, label %71
    i32 6, label %73
    i32 7, label %75
    i32 8, label %77
    i32 9, label %81
    i32 10, label %94
  ]

._crit_edge:                                      ; preds = %42
  br label %107

44:                                               ; preds = %42
  %45 = load ptr, ptr %2, align 8
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %45, i32 noundef 0)
  br label %107

46:                                               ; preds = %42
  %47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@")
  %48 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %49 = load i32, ptr %5, align 4
  %50 = load ptr, ptr %2, align 8
  %51 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %50, i32 noundef %49)
  store ptr %51, ptr %3, align 8
  %52 = load ptr, ptr %3, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %54, label %56

54:                                               ; preds = %46
  %55 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %58

56:                                               ; preds = %46
  %57 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@")
  br label %58

58:                                               ; preds = %56, %54
  br label %107

59:                                               ; preds = %42
  %60 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@")
  %61 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %62 = load i32, ptr %5, align 4
  %63 = load ptr, ptr %2, align 8
  %64 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %63, i32 noundef %62)
  store ptr %64, ptr %2, align 8
  br label %107

65:                                               ; preds = %42
  %66 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@")
  %67 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %68 = load i32, ptr %5, align 4
  %69 = load ptr, ptr %2, align 8
  %70 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %69, i32 noundef %68)
  store ptr %70, ptr %2, align 8
  br label %107

71:                                               ; preds = %42
  %72 = load ptr, ptr %2, align 8
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %72)
  br label %107

73:                                               ; preds = %42
  %74 = load ptr, ptr %2, align 8
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %74)
  br label %107

75:                                               ; preds = %42
  %76 = load ptr, ptr %2, align 8
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %76)
  br label %107

77:                                               ; preds = %42
  %78 = load ptr, ptr %2, align 8
  %79 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %78)
  %80 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %79)
  br label %107

81:                                               ; preds = %42
  %82 = load ptr, ptr %2, align 8
  %83 = call noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %82)
  store ptr %83, ptr %3, align 8
  %84 = load ptr, ptr %3, align 8
  %85 = icmp eq ptr %84, null
  br i1 %85, label %86, label %88

86:                                               ; preds = %81
  %87 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %93

88:                                               ; preds = %81
  %89 = load ptr, ptr %3, align 8
  %90 = getelementptr inbounds nuw %struct.node, ptr %89, i32 0, i32 1
  %91 = load i32, ptr %90, align 8
  %92 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %91)
  br label %93

93:                                               ; preds = %88, %86
  br label %107

94:                                               ; preds = %42
  %95 = load ptr, ptr %2, align 8
  %96 = call noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %95)
  store ptr %96, ptr %3, align 8
  %97 = load ptr, ptr %3, align 8
  %98 = icmp eq ptr %97, null
  br i1 %98, label %99, label %101

99:                                               ; preds = %94
  %100 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %106

101:                                              ; preds = %94
  %102 = load ptr, ptr %3, align 8
  %103 = getelementptr inbounds nuw %struct.node, ptr %102, i32 0, i32 1
  %104 = load i32, ptr %103, align 8
  %105 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %104)
  br label %106

106:                                              ; preds = %101, %99
  br label %107

107:                                              ; preds = %._crit_edge, %106, %93, %77, %75, %73, %71, %65, %59, %58, %44
  br label %24, !llvm.loop !9

108:                                              ; preds = %41
  %109 = load i32, ptr %1, align 4
  ret i32 %109
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %10

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  %9 = call noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %8)
  store ptr %9, ptr %4, align 8
  br label %43

10:                                               ; preds = %2
  %11 = load i32, ptr %3, align 4
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  %14 = load i32, ptr %13, align 8
  %15 = icmp slt i32 %11, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %10
  %17 = load i32, ptr %3, align 4
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19, align 8
  %21 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %20, i32 noundef %17)
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 0
  store ptr %21, ptr %23, align 8
  br label %42

24:                                               ; preds = %10
  %25 = load i32, ptr %3, align 4
  %26 = load ptr, ptr %4, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %26, i32 0, i32 1
  %28 = load i32, ptr %27, align 8
  %29 = icmp sgt i32 %25, %28
  br i1 %29, label %30, label %38

30:                                               ; preds = %24
  %31 = load i32, ptr %3, align 4
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %32, i32 0, i32 2
  %34 = load ptr, ptr %33, align 8
  %35 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %34, i32 noundef %31)
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %36, i32 0, i32 2
  store ptr %35, ptr %37, align 8
  br label %41

38:                                               ; preds = %24
  %39 = load i32, ptr %3, align 4
  %40 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@", i32 noundef %39)
  br label %41

41:                                               ; preds = %38, %30
  br label %42

42:                                               ; preds = %41, %16
  br label %43

43:                                               ; preds = %42, %7
  %44 = load ptr, ptr %4, align 8
  ret ptr %44
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %0, i32 noundef %1) #1 {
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
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %14, i32 noundef %11)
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
  br label %16, !llvm.loop !11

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
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %34, i32 noundef %31)
  br label %35

35:                                               ; preds = %25, %8
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %2
  %11 = load i32, ptr %4, align 4
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %11)
  %13 = load ptr, ptr %5, align 8
  store ptr %13, ptr %3, align 8
  br label %100

14:                                               ; preds = %2
  %15 = load i32, ptr %4, align 4
  %16 = load ptr, ptr %5, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = icmp slt i32 %15, %18
  br i1 %19, label %20, label %28

20:                                               ; preds = %14
  %21 = load i32, ptr %4, align 4
  %22 = load ptr, ptr %5, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 0
  %24 = load ptr, ptr %23, align 8
  %25 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %24, i32 noundef %21)
  %26 = load ptr, ptr %5, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %26, i32 0, i32 0
  store ptr %25, ptr %27, align 8
  br label %98

28:                                               ; preds = %14
  %29 = load i32, ptr %4, align 4
  %30 = load ptr, ptr %5, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  %32 = load i32, ptr %31, align 8
  %33 = icmp sgt i32 %29, %32
  br i1 %33, label %34, label %42

34:                                               ; preds = %28
  %35 = load i32, ptr %4, align 4
  %36 = load ptr, ptr %5, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %36, i32 0, i32 2
  %38 = load ptr, ptr %37, align 8
  %39 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %38, i32 noundef %35)
  %40 = load ptr, ptr %5, align 8
  %41 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 2
  store ptr %39, ptr %41, align 8
  br label %97

42:                                               ; preds = %28
  %43 = load ptr, ptr %5, align 8
  %44 = getelementptr inbounds nuw %struct.node, ptr %43, i32 0, i32 0
  %45 = load ptr, ptr %44, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %._crit_edge

._crit_edge:                                      ; preds = %42
  br label %80

47:                                               ; preds = %42
  %48 = load ptr, ptr %5, align 8
  %49 = getelementptr inbounds nuw %struct.node, ptr %48, i32 0, i32 2
  %50 = load ptr, ptr %49, align 8
  %51 = icmp ne ptr %50, null
  br i1 %51, label %52, label %._crit_edge1

._crit_edge1:                                     ; preds = %47
  br label %80

52:                                               ; preds = %47
  %53 = load ptr, ptr %5, align 8
  %54 = getelementptr inbounds nuw %struct.node, ptr %53, i32 0, i32 2
  %55 = load ptr, ptr %54, align 8
  store ptr %55, ptr %7, align 8
  br label %56

56:                                               ; preds = %61, %52
  %57 = load ptr, ptr %7, align 8
  %58 = getelementptr inbounds nuw %struct.node, ptr %57, i32 0, i32 0
  %59 = load ptr, ptr %58, align 8
  %60 = icmp ne ptr %59, null
  br i1 %60, label %61, label %65

61:                                               ; preds = %56
  %62 = load ptr, ptr %7, align 8
  %63 = getelementptr inbounds nuw %struct.node, ptr %62, i32 0, i32 0
  %64 = load ptr, ptr %63, align 8
  store ptr %64, ptr %7, align 8
  br label %56, !llvm.loop !12

65:                                               ; preds = %56
  %66 = load ptr, ptr %7, align 8
  %67 = getelementptr inbounds nuw %struct.node, ptr %66, i32 0, i32 1
  %68 = load i32, ptr %67, align 8
  %69 = load ptr, ptr %5, align 8
  %70 = getelementptr inbounds nuw %struct.node, ptr %69, i32 0, i32 1
  store i32 %68, ptr %70, align 8
  %71 = load ptr, ptr %7, align 8
  %72 = getelementptr inbounds nuw %struct.node, ptr %71, i32 0, i32 1
  %73 = load i32, ptr %72, align 8
  %74 = load ptr, ptr %5, align 8
  %75 = getelementptr inbounds nuw %struct.node, ptr %74, i32 0, i32 2
  %76 = load ptr, ptr %75, align 8
  %77 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %76, i32 noundef %73)
  %78 = load ptr, ptr %5, align 8
  %79 = getelementptr inbounds nuw %struct.node, ptr %78, i32 0, i32 2
  store ptr %77, ptr %79, align 8
  br label %96

80:                                               ; preds = %._crit_edge1, %._crit_edge
  %81 = load ptr, ptr %5, align 8
  %82 = getelementptr inbounds nuw %struct.node, ptr %81, i32 0, i32 0
  %83 = load ptr, ptr %82, align 8
  %84 = icmp ne ptr %83, null
  br i1 %84, label %85, label %89

85:                                               ; preds = %80
  %86 = load ptr, ptr %5, align 8
  %87 = getelementptr inbounds nuw %struct.node, ptr %86, i32 0, i32 0
  %88 = load ptr, ptr %87, align 8
  store ptr %88, ptr %6, align 8
  br label %93

89:                                               ; preds = %80
  %90 = load ptr, ptr %5, align 8
  %91 = getelementptr inbounds nuw %struct.node, ptr %90, i32 0, i32 2
  %92 = load ptr, ptr %91, align 8
  store ptr %92, ptr %6, align 8
  br label %93

93:                                               ; preds = %89, %85
  %94 = load ptr, ptr %5, align 8
  call void @free(ptr noundef %94)
  %95 = load ptr, ptr %6, align 8
  store ptr %95, ptr %5, align 8
  br label %96

96:                                               ; preds = %93, %65
  br label %97

97:                                               ; preds = %96, %34
  br label %98

98:                                               ; preds = %97, %20
  %99 = load ptr, ptr %5, align 8
  store ptr %99, ptr %3, align 8
  br label %100

100:                                              ; preds = %98, %10
  %101 = load ptr, ptr %3, align 8
  ret ptr %101
}

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #1 comdat {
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

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #1 comdat {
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

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  store ptr null, ptr %3, align 8
  br label %35

9:                                                ; preds = %2
  %10 = load i32, ptr %4, align 4
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load i32, ptr %12, align 8
  %14 = icmp slt i32 %10, %13
  br i1 %14, label %15, label %21

15:                                               ; preds = %9
  %16 = load i32, ptr %4, align 4
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18, align 8
  %20 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %19, i32 noundef %16)
  store ptr %20, ptr %3, align 8
  br label %35

21:                                               ; preds = %9
  %22 = load i32, ptr %4, align 4
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 1
  %25 = load i32, ptr %24, align 8
  %26 = icmp sgt i32 %22, %25
  br i1 %26, label %27, label %33

27:                                               ; preds = %21
  %28 = load i32, ptr %4, align 4
  %29 = load ptr, ptr %5, align 8
  %30 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 2
  %31 = load ptr, ptr %30, align 8
  %32 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %31, i32 noundef %28)
  store ptr %32, ptr %3, align 8
  br label %35

33:                                               ; preds = %21
  %34 = load ptr, ptr %5, align 8
  store ptr %34, ptr %3, align 8
  br label %35

35:                                               ; preds = %33, %27, %15, %8
  %36 = load ptr, ptr %3, align 8
  ret ptr %36
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %17

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load i32, ptr %8, align 8
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %9)
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12, align 8
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %13)
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %16)
  br label %17

17:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %17

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %9)
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load i32, ptr %11, align 8
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %12)
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %16)
  br label %17

17:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %17

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %9)
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %12)
  %13 = load ptr, ptr %2, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %15)
  br label %17

17:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %0) #1 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %27

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %12)
  store i32 %13, ptr %4, align 4
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  %17 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %16)
  store i32 %17, ptr %5, align 4
  %18 = load i32, ptr %4, align 4
  %19 = load i32, ptr %5, align 4
  %20 = icmp sgt i32 %18, %19
  br i1 %20, label %21, label %24

21:                                               ; preds = %9
  %22 = load i32, ptr %4, align 4
  %23 = add nsw i32 1, %22
  store i32 %23, ptr %2, align 4
  br label %27

24:                                               ; preds = %9
  %25 = load i32, ptr %5, align 4
  %26 = add nsw i32 1, %25
  store i32 %26, ptr %2, align 4
  br label %27

27:                                               ; preds = %24, %21, %8
  %28 = load i32, ptr %2, align 4
  ret i32 %28
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %19

7:                                                ; preds = %1
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %14

12:                                               ; preds = %7
  %13 = load ptr, ptr %3, align 8
  store ptr %13, ptr %2, align 8
  br label %19

14:                                               ; preds = %7
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 0
  %17 = load ptr, ptr %16, align 8
  %18 = call noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %17)
  store ptr %18, ptr %2, align 8
  br label %19

19:                                               ; preds = %14, %12, %6
  %20 = load ptr, ptr %2, align 8
  ret ptr %20
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %0) #1 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %19

7:                                                ; preds = %1
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 2
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %14

12:                                               ; preds = %7
  %13 = load ptr, ptr %3, align 8
  store ptr %13, ptr %2, align 8
  br label %19

14:                                               ; preds = %7
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  %18 = call noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %17)
  store ptr %18, ptr %2, align 8
  br label %19

19:                                               ; preds = %14, %12, %6
  %20 = load ptr, ptr %2, align 8
  ret ptr %20
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %0) #1 {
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

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #1 comdat {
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

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: mustprogress noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #5 comdat {
  ret ptr @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
}

; Function Attrs: mustprogress noinline uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #1 comdat {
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

; Function Attrs: mustprogress noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #5 comdat {
  ret ptr @"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
}

declare void @acosf(...)

declare void @acos(...)

declare void @acosl(...)

declare void @__addsf3(...)

declare void @__adddf3(...)

declare void @__addxf3(...)

declare void @__addtf3(...)

declare void @asinf(...)

declare void @asin(...)

declare void @asinl(...)

declare void @atan2f(...)

declare void @atan2(...)

declare void @atan2l(...)

declare void @atanf(...)

declare void @atan(...)

declare void @atanl(...)

declare void @__atomic_compare_exchange(...)

declare void @__atomic_compare_exchange_1(...)

declare void @__atomic_compare_exchange_2(...)

declare void @__atomic_compare_exchange_4(...)

declare void @__atomic_compare_exchange_8(...)

declare void @__atomic_compare_exchange_16(...)

declare void @__atomic_exchange(...)

declare void @__atomic_exchange_1(...)

declare void @__atomic_exchange_2(...)

declare void @__atomic_exchange_4(...)

declare void @__atomic_exchange_8(...)

declare void @__atomic_exchange_16(...)

declare void @__atomic_fetch_add_1(...)

declare void @__atomic_fetch_add_2(...)

declare void @__atomic_fetch_add_4(...)

declare void @__atomic_fetch_add_8(...)

declare void @__atomic_fetch_add_16(...)

declare void @__atomic_fetch_and_1(...)

declare void @__atomic_fetch_and_2(...)

declare void @__atomic_fetch_and_4(...)

declare void @__atomic_fetch_and_8(...)

declare void @__atomic_fetch_and_16(...)

declare void @__atomic_fetch_nand_1(...)

declare void @__atomic_fetch_nand_2(...)

declare void @__atomic_fetch_nand_4(...)

declare void @__atomic_fetch_nand_8(...)

declare void @__atomic_fetch_nand_16(...)

declare void @__atomic_fetch_or_1(...)

declare void @__atomic_fetch_or_2(...)

declare void @__atomic_fetch_or_4(...)

declare void @__atomic_fetch_or_8(...)

declare void @__atomic_fetch_or_16(...)

declare void @__atomic_fetch_sub_1(...)

declare void @__atomic_fetch_sub_2(...)

declare void @__atomic_fetch_sub_4(...)

declare void @__atomic_fetch_sub_8(...)

declare void @__atomic_fetch_sub_16(...)

declare void @__atomic_fetch_xor_1(...)

declare void @__atomic_fetch_xor_2(...)

declare void @__atomic_fetch_xor_4(...)

declare void @__atomic_fetch_xor_8(...)

declare void @__atomic_fetch_xor_16(...)

declare void @__atomic_load(...)

declare void @__atomic_load_1(...)

declare void @__atomic_load_2(...)

declare void @__atomic_load_4(...)

declare void @__atomic_load_8(...)

declare void @__atomic_load_16(...)

declare void @__atomic_store(...)

declare void @__atomic_store_1(...)

declare void @__atomic_store_2(...)

declare void @__atomic_store_4(...)

declare void @__atomic_store_8(...)

declare void @__atomic_store_16(...)

declare void @calloc(...)

declare void @cbrtf(...)

declare void @cbrt(...)

declare void @cbrtl(...)

declare void @ceilf(...)

declare void @ceil(...)

declare void @ceill(...)

declare void @__clear_cache(...)

declare void @copysignf(...)

declare void @copysign(...)

declare void @copysignl(...)

declare void @coshf(...)

declare void @cosh(...)

declare void @coshl(...)

declare void @cosf(...)

declare void @cos(...)

declare void @cosl(...)

declare void @__clzsi2(...)

declare void @__clzdi2(...)

declare void @__clzti2(...)

declare void @__popcountsi2(...)

declare void @__popcountdi2(...)

declare void @__popcountti2(...)

declare void @__cxa_end_cleanup(...)

declare void @__llvm_deoptimize(...)

declare void @__divsf3(...)

declare void @__divdf3(...)

declare void @__divxf3(...)

declare void @__divtf3(...)

declare void @exp2f(...)

declare void @exp2(...)

declare void @exp2l(...)

declare void @__exp2f_finite(...)

declare void @__exp2_finite(...)

declare void @__exp2l_finite(...)

declare void @exp10f(...)

declare void @exp10(...)

declare void @exp10l(...)

declare void @expf(...)

declare void @exp(...)

declare void @expl(...)

declare void @__expf_finite(...)

declare void @__exp_finite(...)

declare void @__expl_finite(...)

declare void @fegetenv(...)

declare void @fegetmode(...)

declare void @fesetenv(...)

declare void @fesetmode(...)

declare void @floorf(...)

declare void @floor(...)

declare void @floorl(...)

declare void @fmaximumf(...)

declare void @fmaximum(...)

declare void @fmaximuml(...)

declare void @fmaximum_numf(...)

declare void @fmaximum_num(...)

declare void @fmaximum_numl(...)

declare void @fmaxf(...)

declare void @fmax(...)

declare void @fmaxl(...)

declare void @fmaf(...)

declare void @fma(...)

declare void @fmal(...)

declare void @fminimumf(...)

declare void @fminimum(...)

declare void @fminimuml(...)

declare void @fminimum_numf(...)

declare void @fminimum_num(...)

declare void @fminimum_numl(...)

declare void @fminf(...)

declare void @fmin(...)

declare void @fminl(...)

declare void @__extendbfsf2(...)

declare void @__extendhfsf2(...)

declare void @__extendhfdf2(...)

declare void @__extendhfxf2(...)

declare void @__extendhftf2(...)

declare void @__extendsfdf2(...)

declare void @__extendsftf2(...)

declare void @__extenddftf2(...)

declare void @__extendxftf2(...)

declare void @__truncsfbf2(...)

declare void @__truncsfhf2(...)

declare void @__truncdfbf2(...)

declare void @__truncdfhf2(...)

declare void @__truncdfsf2(...)

declare void @__truncxfbf2(...)

declare void @__truncxfhf2(...)

declare void @__truncxfsf2(...)

declare void @__truncxfdf2(...)

declare void @__trunctfbf2(...)

declare void @__trunctfhf2(...)

declare void @__trunctfsf2(...)

declare void @__trunctfdf2(...)

declare void @__trunctfxf2(...)

declare void @__fixhfsi(...)

declare void @__fixhfdi(...)

declare void @__fixhfti(...)

declare void @__fixsfsi(...)

declare void @__fixsfdi(...)

declare void @__fixsfti(...)

declare void @__fixdfsi(...)

declare void @__fixdfdi(...)

declare void @__fixdfti(...)

declare void @__fixxfsi(...)

declare void @__fixxfdi(...)

declare void @__fixxfti(...)

declare void @__fixtfsi(...)

declare void @__fixtfdi(...)

declare void @__fixtfti(...)

declare void @__fixunshfsi(...)

declare void @__fixunshfdi(...)

declare void @__fixunshfti(...)

declare void @__fixunssfsi(...)

declare void @__fixunssfdi(...)

declare void @__fixunssfti(...)

declare void @__fixunsdfsi(...)

declare void @__fixunsdfdi(...)

declare void @__fixunsdfti(...)

declare void @__fixunsxfsi(...)

declare void @__fixunsxfdi(...)

declare void @__fixunsxfti(...)

declare void @__fixunstfsi(...)

declare void @__fixunstfdi(...)

declare void @__fixunstfti(...)

declare void @frexp(...)

declare void @ldexp(...)

declare void @llrintf(...)

declare void @llrint(...)

declare void @llrintl(...)

declare void @llroundf(...)

declare void @llround(...)

declare void @llroundl(...)

declare void @log2f(...)

declare void @log2(...)

declare void @log2l(...)

declare void @__log2f_finite(...)

declare void @__log2_finite(...)

declare void @__log2l_finite(...)

declare void @log10f(...)

declare void @log10(...)

declare void @log10l(...)

declare void @__log10f_finite(...)

declare void @__log10_finite(...)

declare void @__log10l_finite(...)

declare void @logf(...)

declare void @log(...)

declare void @logl(...)

declare void @__logf_finite(...)

declare void @__log_finite(...)

declare void @__logl_finite(...)

declare void @lrintf(...)

declare void @lrint(...)

declare void @lrintl(...)

declare void @lroundf(...)

declare void @lround(...)

declare void @lroundl(...)

declare void @memcpy(...)

declare void @__llvm_memcpy_element_unordered_atomic_1(...)

declare void @__llvm_memcpy_element_unordered_atomic_2(...)

declare void @__llvm_memcpy_element_unordered_atomic_4(...)

declare void @__llvm_memcpy_element_unordered_atomic_8(...)

declare void @__llvm_memcpy_element_unordered_atomic_16(...)

declare void @memmove(...)

declare void @__llvm_memmove_element_unordered_atomic_1(...)

declare void @__llvm_memmove_element_unordered_atomic_2(...)

declare void @__llvm_memmove_element_unordered_atomic_4(...)

declare void @__llvm_memmove_element_unordered_atomic_8(...)

declare void @__llvm_memmove_element_unordered_atomic_16(...)

declare void @memset(...)

declare void @__llvm_memset_element_unordered_atomic_1(...)

declare void @__llvm_memset_element_unordered_atomic_2(...)

declare void @__llvm_memset_element_unordered_atomic_4(...)

declare void @__llvm_memset_element_unordered_atomic_8(...)

declare void @__llvm_memset_element_unordered_atomic_16(...)

declare void @modff(...)

declare void @modf(...)

declare void @modfl(...)

declare void @__mulosi4(...)

declare void @__mulsf3(...)

declare void @__muldf3(...)

declare void @__mulxf3(...)

declare void @__multf3(...)

declare void @__mulqi3(...)

declare void @__mulhi3(...)

declare void @__mulsi3(...)

declare void @__muldi3(...)

declare void @__multi3(...)

declare void @nearbyintf(...)

declare void @nearbyint(...)

declare void @nearbyintl(...)

declare void @__negsi2(...)

declare void @__negdi2(...)

declare void @__eqsf2(...)

declare void @__eqdf2(...)

declare void @__eqtf2(...)

declare void @__gesf2(...)

declare void @__gedf2(...)

declare void @__getf2(...)

declare void @__gtsf2(...)

declare void @__gtdf2(...)

declare void @__gttf2(...)

declare void @__lesf2(...)

declare void @__ledf2(...)

declare void @__letf2(...)

declare void @__ltsf2(...)

declare void @__ltdf2(...)

declare void @__lttf2(...)

declare void @__powitf2(...)

declare void @powf(...)

declare void @pow(...)

declare void @powl(...)

declare void @__powf_finite(...)

declare void @__pow_finite(...)

declare void @__powl_finite(...)

declare void @fmodf(...)

declare void @fmod(...)

declare void @fmodl(...)

declare void @rintf(...)

declare void @rint(...)

declare void @rintl(...)

declare void @roundevenf(...)

declare void @roundeven(...)

declare void @roundevenl(...)

declare void @roundf(...)

declare void @round(...)

declare void @roundl(...)

declare void @__safestack_pointer_address(...)

declare void @__divqi3(...)

declare void @__divhi3(...)

declare void @__divsi3(...)

declare void @__divdi3(...)

declare void @__divti3(...)

declare void @__ashlhi3(...)

declare void @__ashlsi3(...)

declare void @__ashldi3(...)

declare void @__ashlti3(...)

declare void @sincospif(...)

declare void @sincospi(...)

declare void @sincospil(...)

declare void @sinhf(...)

declare void @sinh(...)

declare void @sinhl(...)

declare void @__floatsihf(...)

declare void @__floatsisf(...)

declare void @__floatsidf(...)

declare void @__floatsixf(...)

declare void @__floatsitf(...)

declare void @__floatdibf(...)

declare void @__floatdihf(...)

declare void @__floatdisf(...)

declare void @__floatdidf(...)

declare void @__floatdixf(...)

declare void @__floatditf(...)

declare void @__floattihf(...)

declare void @__floattisf(...)

declare void @__floattidf(...)

declare void @__floattixf(...)

declare void @__floattitf(...)

declare void @sinf(...)

declare void @sin(...)

declare void @sinl(...)

declare void @sqrtf(...)

declare void @sqrt(...)

declare void @sqrtl(...)

declare void @__ashrhi3(...)

declare void @__ashrsi3(...)

declare void @__ashrdi3(...)

declare void @__ashrti3(...)

declare void @__modqi3(...)

declare void @__modhi3(...)

declare void @__modsi3(...)

declare void @__moddi3(...)

declare void @__modti3(...)

declare void @__lshrhi3(...)

declare void @__lshrsi3(...)

declare void @__lshrdi3(...)

declare void @__lshrti3(...)

declare void @__stack_chk_fail(...)

declare void @__subsf3(...)

declare void @__subdf3(...)

declare void @__subxf3(...)

declare void @__subtf3(...)

declare void @__sync_fetch_and_add_1(...)

declare void @__sync_fetch_and_add_2(...)

declare void @__sync_fetch_and_add_4(...)

declare void @__sync_fetch_and_add_8(...)

declare void @__sync_fetch_and_add_16(...)

declare void @__sync_fetch_and_and_1(...)

declare void @__sync_fetch_and_and_2(...)

declare void @__sync_fetch_and_and_4(...)

declare void @__sync_fetch_and_and_8(...)

declare void @__sync_fetch_and_and_16(...)

declare void @__sync_fetch_and_max_1(...)

declare void @__sync_fetch_and_max_2(...)

declare void @__sync_fetch_and_max_4(...)

declare void @__sync_fetch_and_max_8(...)

declare void @__sync_fetch_and_max_16(...)

declare void @__sync_fetch_and_min_1(...)

declare void @__sync_fetch_and_min_2(...)

declare void @__sync_fetch_and_min_4(...)

declare void @__sync_fetch_and_min_8(...)

declare void @__sync_fetch_and_min_16(...)

declare void @__sync_fetch_and_nand_1(...)

declare void @__sync_fetch_and_nand_2(...)

declare void @__sync_fetch_and_nand_4(...)

declare void @__sync_fetch_and_nand_8(...)

declare void @__sync_fetch_and_nand_16(...)

declare void @__sync_fetch_and_or_1(...)

declare void @__sync_fetch_and_or_2(...)

declare void @__sync_fetch_and_or_4(...)

declare void @__sync_fetch_and_or_8(...)

declare void @__sync_fetch_and_or_16(...)

declare void @__sync_fetch_and_sub_1(...)

declare void @__sync_fetch_and_sub_2(...)

declare void @__sync_fetch_and_sub_4(...)

declare void @__sync_fetch_and_sub_8(...)

declare void @__sync_fetch_and_sub_16(...)

declare void @__sync_fetch_and_umax_1(...)

declare void @__sync_fetch_and_umax_2(...)

declare void @__sync_fetch_and_umax_4(...)

declare void @__sync_fetch_and_umax_8(...)

declare void @__sync_fetch_and_umax_16(...)

declare void @__sync_fetch_and_umin_1(...)

declare void @__sync_fetch_and_umin_2(...)

declare void @__sync_fetch_and_umin_4(...)

declare void @__sync_fetch_and_umin_8(...)

declare void @__sync_fetch_and_umin_16(...)

declare void @__sync_fetch_and_xor_1(...)

declare void @__sync_fetch_and_xor_2(...)

declare void @__sync_fetch_and_xor_4(...)

declare void @__sync_fetch_and_xor_8(...)

declare void @__sync_fetch_and_xor_16(...)

declare void @__sync_lock_test_and_set_1(...)

declare void @__sync_lock_test_and_set_2(...)

declare void @__sync_lock_test_and_set_4(...)

declare void @__sync_lock_test_and_set_8(...)

declare void @__sync_lock_test_and_set_16(...)

declare void @__sync_val_compare_and_swap_1(...)

declare void @__sync_val_compare_and_swap_2(...)

declare void @__sync_val_compare_and_swap_4(...)

declare void @__sync_val_compare_and_swap_8(...)

declare void @__sync_val_compare_and_swap_16(...)

declare void @tanhf(...)

declare void @tanh(...)

declare void @tanhl(...)

declare void @tanf(...)

declare void @tan(...)

declare void @tanl(...)

declare void @truncf(...)

declare void @trunc(...)

declare void @truncl(...)

declare void @__udivqi3(...)

declare void @__udivhi3(...)

declare void @__udivsi3(...)

declare void @__udivdi3(...)

declare void @__udivti3(...)

declare void @__floatunsihf(...)

declare void @__floatunsisf(...)

declare void @__floatunsidf(...)

declare void @__floatunsixf(...)

declare void @__floatunsitf(...)

declare void @__floatundibf(...)

declare void @__floatundihf(...)

declare void @__floatundisf(...)

declare void @__floatundidf(...)

declare void @__floatundixf(...)

declare void @__floatunditf(...)

declare void @__floatuntihf(...)

declare void @__floatuntisf(...)

declare void @__floatuntidf(...)

declare void @__floatuntixf(...)

declare void @__floatuntitf(...)

declare void @__nesf2(...)

declare void @__nedf2(...)

declare void @__netf2(...)

declare void @_Unwind_Resume(...)

declare void @__unordsf2(...)

declare void @__unorddf2(...)

declare void @__unordtf2(...)

declare void @__umodqi3(...)

declare void @__umodhi3(...)

declare void @__umodsi3(...)

declare void @__umoddi3(...)

declare void @__umodti3(...)

attributes #0 = { mustprogress noinline norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { mustprogress noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { allocsize(0) }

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
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
