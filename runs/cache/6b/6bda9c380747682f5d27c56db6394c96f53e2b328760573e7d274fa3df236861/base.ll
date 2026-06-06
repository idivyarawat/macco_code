; ModuleID = 'benchmarks\binary-search-tree-recursive-op.C'
source_filename = "benchmarks\\binary-search-tree-recursive-op.C"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = comdat any

$"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = comdat any

$"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@" = comdat any

$"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

$"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" = comdat any

$"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be searched : \00", comdat, align 1
@"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be inserted : \00", comdat, align 1
@"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Enter the key to be deleted : \00", comdat, align 1
@"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Height of tree is %d\0A\00", comdat, align 1
@"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Minimum key is %d\0A\00", comdat, align 1
@"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Maximum key is %d\0A\00", comdat, align 1
@"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d already present in tree\0A\00", comdat, align 1
@"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"%d not found\0A\00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" = linkonce_odr dso_local global i64 0, comdat, align 8
@"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA" = linkonce_odr dso_local global i64 0, comdat, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display Tree\00", align 1
@str.1 = private unnamed_addr constant [9 x i8] c"2.Search\00", align 1
@str.2 = private unnamed_addr constant [20 x i8] c"3.Insert a new node\00", align 1
@str.3 = private unnamed_addr constant [16 x i8] c"4.Delete a node\00", align 1
@str.4 = private unnamed_addr constant [21 x i8] c"5.Preorder Traversal\00", align 1
@str.5 = private unnamed_addr constant [20 x i8] c"6.Inorder Traversal\00", align 1
@str.6 = private unnamed_addr constant [22 x i8] c"7.Postorder Traversal\00", align 1
@str.7 = private unnamed_addr constant [17 x i8] c"8.Height of tree\00", align 1
@str.8 = private unnamed_addr constant [19 x i8] c"9.Find Minimum key\00", align 1
@str.9 = private unnamed_addr constant [20 x i8] c"10.Find Maximum key\00", align 1
@str.10 = private unnamed_addr constant [8 x i8] c"11.Quit\00", align 1
@str.12 = private unnamed_addr constant [14 x i8] c"Tree is empty\00", align 1
@str.13 = private unnamed_addr constant [10 x i8] c"Key found\00", align 1
@str.14 = private unnamed_addr constant [14 x i8] c"Key not found\00", align 1

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  %3 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i32 70, ptr %4, align 8
  store ptr null, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store ptr null, ptr %5, align 8
  %6 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef nonnull %3, i32 noundef 80)
  %7 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %6, i32 noundef 75)
  %8 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %7, i32 noundef 89)
  %9 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %8, i32 noundef 82)
  %10 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %9, i32 noundef 93)
  %11 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %10, i32 noundef 83)
  tail call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %11, i32 noundef 0)
  %12 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %11, i32 noundef 80)
  tail call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %12, i32 noundef 0)
  br label %13

13:                                               ; preds = %30, %0
  %14 = phi ptr [ %12, %0 ], [ %31, %30 ]
  %15 = call i32 @putchar(i32 10)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %17 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %18 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %21 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %22 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %23 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %24 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %25 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %27 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %28 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %29 = load i32, ptr %1, align 4
  switch i32 %29, label %30 [
    i32 11, label %77
    i32 1, label %32
    i32 2, label %33
    i32 3, label %43
    i32 4, label %48
    i32 5, label %53
    i32 6, label %54
    i32 7, label %55
    i32 8, label %56
    i32 9, label %59
    i32 10, label %68
  ]

30:                                               ; preds = %13, %71, %73, %62, %64, %39, %41, %56, %55, %54, %53, %48, %43, %32
  %31 = phi ptr [ %14, %32 ], [ %14, %39 ], [ %14, %41 ], [ %47, %43 ], [ %52, %48 ], [ %14, %53 ], [ %14, %54 ], [ %14, %55 ], [ %14, %56 ], [ %14, %62 ], [ %14, %64 ], [ %14, %71 ], [ %14, %73 ], [ %14, %13 ]
  br label %13, !llvm.loop !9

32:                                               ; preds = %13
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %14, i32 noundef 0)
  br label %30

33:                                               ; preds = %13
  %34 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@")
  %35 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %36 = load i32, ptr %2, align 4
  %37 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %14, i32 noundef %36)
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %41

39:                                               ; preds = %33
  %40 = call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %30

41:                                               ; preds = %33
  %42 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %30

43:                                               ; preds = %13
  %44 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@")
  %45 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %46 = load i32, ptr %2, align 4
  %47 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %14, i32 noundef %46)
  br label %30

48:                                               ; preds = %13
  %49 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@")
  %50 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %51 = load i32, ptr %2, align 4
  %52 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %14, i32 noundef %51)
  br label %30

53:                                               ; preds = %13
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %14)
  br label %30

54:                                               ; preds = %13
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %14)
  br label %30

55:                                               ; preds = %13
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %14)
  br label %30

56:                                               ; preds = %13
  %57 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %14)
  %58 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %57)
  br label %30

59:                                               ; preds = %13
  %60 = call noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %14)
  %61 = icmp eq ptr %60, null
  br i1 %61, label %62, label %64

62:                                               ; preds = %59
  %63 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %30

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 8
  %66 = load i32, ptr %65, align 8
  %67 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %66)
  br label %30

68:                                               ; preds = %13
  %69 = call noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %14)
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %73

71:                                               ; preds = %68
  %72 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %30

73:                                               ; preds = %68
  %74 = getelementptr inbounds nuw i8, ptr %69, i64 8
  %75 = load i32, ptr %74, align 8
  %76 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %75)
  br label %30

77:                                               ; preds = %13
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress uwtable
define dso_local noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %8

4:                                                ; preds = %2
  %5 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i32 %1, ptr %6, align 8
  store ptr null, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store ptr null, ptr %7, align 8
  br label %12

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = icmp slt i32 %1, %10
  br i1 %11, label %14, label %17

12:                                               ; preds = %4, %23, %19, %14
  %13 = phi ptr [ %0, %14 ], [ %0, %19 ], [ %5, %4 ], [ %0, %23 ]
  ret ptr %13

14:                                               ; preds = %8
  %15 = load ptr, ptr %0, align 8
  %16 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %15, i32 noundef %1)
  store ptr %16, ptr %0, align 8
  br label %12

17:                                               ; preds = %8
  %18 = icmp sgt i32 %1, %10
  br i1 %18, label %19, label %23

19:                                               ; preds = %17
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %21 = load ptr, ptr %20, align 8
  %22 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %21, i32 noundef %1)
  store ptr %22, ptr %20, align 8
  br label %12

23:                                               ; preds = %17
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@", i32 noundef %1)
  br label %12
}

; Function Attrs: mustprogress uwtable
define dso_local void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #2 {
  br label %3

3:                                                ; preds = %18, %2
  %4 = phi ptr [ %0, %2 ], [ %22, %18 ]
  %5 = phi i32 [ %1, %2 ], [ %8, %18 ]
  %6 = icmp eq ptr %4, null
  br i1 %6, label %23, label %7

7:                                                ; preds = %3
  %8 = add nsw i32 %5, 1
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = load ptr, ptr %9, align 8
  tail call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %10, i32 noundef %8)
  %11 = tail call i32 @putchar(i32 10)
  %12 = icmp sgt i32 %5, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %7, %13
  %14 = phi i32 [ %16, %13 ], [ 0, %7 ]
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  %16 = add nuw nsw i32 %14, 1
  %17 = icmp eq i32 %16, %5
  br i1 %17, label %18, label %13, !llvm.loop !12

18:                                               ; preds = %13, %7
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %20 = load i32, ptr %19, align 8
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %20)
  %22 = load ptr, ptr %4, align 8
  br label %3

23:                                               ; preds = %3
  ret void
}

; Function Attrs: mustprogress uwtable
define dso_local noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  br label %10

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = icmp slt i32 %1, %8
  br i1 %9, label %12, label %15

10:                                               ; preds = %4, %37, %32, %17, %12
  %11 = phi ptr [ %0, %12 ], [ %0, %17 ], [ %0, %32 ], [ null, %4 ], [ %38, %37 ]
  ret ptr %11

12:                                               ; preds = %6
  %13 = load ptr, ptr %0, align 8
  %14 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %13, i32 noundef %1)
  store ptr %14, ptr %0, align 8
  br label %10

15:                                               ; preds = %6
  %16 = icmp sgt i32 %1, %8
  br i1 %16, label %17, label %21

17:                                               ; preds = %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %19, i32 noundef %1)
  store ptr %20, ptr %18, align 8
  br label %10

21:                                               ; preds = %15
  %22 = load ptr, ptr %0, align 8
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %25 = load ptr, ptr %24, align 8
  br i1 %23, label %37, label %26

26:                                               ; preds = %21
  %27 = icmp eq ptr %25, null
  br i1 %27, label %37, label %28

28:                                               ; preds = %26, %28
  %29 = phi ptr [ %30, %28 ], [ %25, %26 ]
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %28, !llvm.loop !13

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %34 = load i32, ptr %33, align 8
  store i32 %34, ptr %7, align 8
  %35 = load i32, ptr %33, align 8
  %36 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef nonnull %25, i32 noundef %35)
  store ptr %36, ptr %24, align 8
  br label %10

37:                                               ; preds = %21, %26
  %38 = phi ptr [ %22, %26 ], [ %25, %21 ]
  tail call void @free(ptr noundef %0)
  br label %10
}

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #4 {
  br label %3

3:                                                ; preds = %14, %2
  %4 = phi ptr [ %0, %2 ], [ %16, %14 ]
  %5 = icmp eq ptr %4, null
  br i1 %5, label %17, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = icmp slt i32 %1, %8
  br i1 %9, label %14, label %10

10:                                               ; preds = %6
  %11 = icmp sgt i32 %1, %8
  br i1 %11, label %12, label %17

12:                                               ; preds = %10
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 16
  br label %14

14:                                               ; preds = %6, %12
  %15 = phi ptr [ %13, %12 ], [ %4, %6 ]
  %16 = load ptr, ptr %15, align 8
  br label %3

17:                                               ; preds = %10, %3
  %18 = phi ptr [ null, %3 ], [ %4, %10 ]
  ret ptr %18
}

; Function Attrs: mustprogress uwtable
define dso_local void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %11, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %7 = load i32, ptr %6, align 8
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %7)
  %9 = load ptr, ptr %3, align 8
  tail call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %9)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %11 = load ptr, ptr %10, align 8
  br label %2

12:                                               ; preds = %2
  ret void
}

; Function Attrs: mustprogress uwtable
define dso_local void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %11, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = load ptr, ptr %3, align 8
  tail call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %6)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %8)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %11 = load ptr, ptr %10, align 8
  br label %2

12:                                               ; preds = %2
  ret void
}

; Function Attrs: mustprogress uwtable
define dso_local void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %4

3:                                                ; preds = %1, %4
  ret void

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8
  tail call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %5)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load ptr, ptr %6, align 8
  tail call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %7)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %9)
  br label %3
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef range(i32 0, -2147483648) i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #4 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %14, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8
  %5 = tail call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load ptr, ptr %6, align 8
  %8 = tail call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %7)
  %9 = icmp samesign ugt i32 %5, %8
  br i1 %9, label %10, label %12

10:                                               ; preds = %3
  %11 = add nuw nsw i32 %5, 1
  br label %14

12:                                               ; preds = %3
  %13 = add nuw nsw i32 %8, 1
  br label %14

14:                                               ; preds = %1, %12, %10
  %15 = phi i32 [ %11, %10 ], [ %13, %12 ], [ 0, %1 ]
  ret i32 %15
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %6, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %8, label %5

5:                                                ; preds = %2
  %6 = load ptr, ptr %3, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %2

8:                                                ; preds = %5, %2
  %9 = phi ptr [ null, %2 ], [ %3, %5 ]
  ret ptr %9
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #4 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %7, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %2

9:                                                ; preds = %5, %2
  %10 = phi ptr [ null, %2 ], [ %3, %5 ]
  ret ptr %10
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %0) local_unnamed_addr #5 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #10 comdat {
  ret ptr @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #10 comdat {
  ret ptr @"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #11

attributes #0 = { mustprogress norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { inlinehint mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nofree nounwind }
attributes #12 = { nounwind }
attributes #13 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.linker.options = !{!2}
!llvm.module.flags = !{!3, !4, !5, !6, !7}
!llvm.ident = !{!8}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-search-tree-recursive-op.C", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{!"/FAILIFMISMATCH:\22_CRT_STDIO_ISO_WIDE_SPECIFIERS=0\22"}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{!"clang version 21.1.8"}
!9 = distinct !{!9, !10, !11}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = distinct !{!12, !10, !11}
!13 = distinct !{!13, !10, !11}
