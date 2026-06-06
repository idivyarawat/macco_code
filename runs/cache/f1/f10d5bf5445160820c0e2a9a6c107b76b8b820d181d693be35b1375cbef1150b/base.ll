; ModuleID = 'benchmarks\binary-search-tree-recursive-op.C'
source_filename = "benchmarks\\binary-search-tree-recursive-op.C"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$_vfprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfscanf_l = comdat any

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

; Function Attrs: minsize mustprogress norecurse optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #14
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #14
  %3 = tail call noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef 70) #15
  %4 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %3, i32 noundef 80) #15
  %5 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %4, i32 noundef 75) #15
  %6 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %5, i32 noundef 89) #15
  %7 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %6, i32 noundef 82) #15
  %8 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %7, i32 noundef 93) #15
  %9 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %8, i32 noundef 83) #15
  tail call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %9, i32 noundef 0) #15
  %10 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %9, i32 noundef 80) #15
  tail call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %10, i32 noundef 0) #15
  br label %11

11:                                               ; preds = %28, %0
  %12 = phi ptr [ %10, %0 ], [ %29, %28 ]
  %13 = call i32 @putchar(i32 10)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %17 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %18 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %21 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %22 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %23 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %24 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %25 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@") #15
  %26 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1) #15
  %27 = load i32, ptr %1, align 4
  switch i32 %27, label %28 [
    i32 11, label %75
    i32 1, label %30
    i32 2, label %31
    i32 3, label %41
    i32 4, label %46
    i32 5, label %51
    i32 6, label %52
    i32 7, label %53
    i32 8, label %54
    i32 9, label %57
    i32 10, label %66
  ]

28:                                               ; preds = %11, %69, %71, %60, %62, %37, %39, %54, %53, %52, %51, %46, %41, %30
  %29 = phi ptr [ %12, %30 ], [ %12, %37 ], [ %12, %39 ], [ %45, %41 ], [ %50, %46 ], [ %12, %51 ], [ %12, %52 ], [ %12, %53 ], [ %12, %54 ], [ %12, %60 ], [ %12, %62 ], [ %12, %69 ], [ %12, %71 ], [ %12, %11 ]
  br label %11, !llvm.loop !9

30:                                               ; preds = %11
  call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %12, i32 noundef 0) #15
  br label %28

31:                                               ; preds = %11
  %32 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@") #15
  %33 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #15
  %34 = load i32, ptr %2, align 4
  %35 = call noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %12, i32 noundef %34) #15
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %39

37:                                               ; preds = %31
  %38 = call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %28

39:                                               ; preds = %31
  %40 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %28

41:                                               ; preds = %11
  %42 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@") #15
  %43 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #15
  %44 = load i32, ptr %2, align 4
  %45 = call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %12, i32 noundef %44) #15
  br label %28

46:                                               ; preds = %11
  %47 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@") #15
  %48 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #15
  %49 = load i32, ptr %2, align 4
  %50 = call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %12, i32 noundef %49) #15
  br label %28

51:                                               ; preds = %11
  call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %12) #15
  br label %28

52:                                               ; preds = %11
  call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %12) #15
  br label %28

53:                                               ; preds = %11
  call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %12) #15
  br label %28

54:                                               ; preds = %11
  %55 = call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %12) #15
  %56 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %55) #15
  br label %28

57:                                               ; preds = %11
  %58 = call noundef ptr @"?Min@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %12) #15
  %59 = icmp eq ptr %58, null
  br i1 %59, label %60, label %62

60:                                               ; preds = %57
  %61 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %28

62:                                               ; preds = %57
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 8
  %64 = load i32, ptr %63, align 8
  %65 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %64) #15
  br label %28

66:                                               ; preds = %11
  %67 = call noundef ptr @"?Max@@YAPEAUnode@@PEAU1@@Z"(ptr noundef %12) #15
  %68 = icmp eq ptr %67, null
  br i1 %68, label %69, label %71

69:                                               ; preds = %66
  %70 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %28

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw i8, ptr %67, i64 8
  %73 = load i32, ptr %72, align 8
  %74 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %73) #15
  br label %28

75:                                               ; preds = %11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #14
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #14
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress optsize uwtable
define dso_local noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %1) #15
  br label %10

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = icmp slt i32 %1, %8
  br i1 %9, label %12, label %15

10:                                               ; preds = %21, %4, %17, %12
  %11 = phi ptr [ %0, %12 ], [ %0, %17 ], [ %5, %4 ], [ %0, %21 ]
  ret ptr %11

12:                                               ; preds = %6
  %13 = load ptr, ptr %0, align 8
  %14 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %13, i32 noundef %1) #15
  store ptr %14, ptr %0, align 8
  br label %10

15:                                               ; preds = %6
  %16 = icmp sgt i32 %1, %8
  br i1 %16, label %17, label %21

17:                                               ; preds = %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = tail call noundef ptr @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %19, i32 noundef %1) #15
  store ptr %20, ptr %18, align 8
  br label %10

21:                                               ; preds = %15
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@", i32 noundef %1) #15
  br label %10
}

; Function Attrs: minsize mustprogress optsize uwtable
define dso_local void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #2 {
  br label %3

3:                                                ; preds = %19, %2
  %4 = phi ptr [ %0, %2 ], [ %23, %19 ]
  %5 = phi i32 [ %1, %2 ], [ %9, %19 ]
  %6 = tail call i32 @llvm.smax.i32(i32 %5, i32 0)
  %7 = icmp eq ptr %4, null
  br i1 %7, label %24, label %8

8:                                                ; preds = %3
  %9 = add nsw i32 %5, 1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %11 = load ptr, ptr %10, align 8
  tail call void @"?display@@YAXPEAUnode@@H@Z"(ptr noundef %11, i32 noundef %9) #15
  %12 = tail call i32 @putchar(i32 10)
  br label %13

13:                                               ; preds = %16, %8
  %14 = phi i32 [ 0, %8 ], [ %18, %16 ]
  %15 = icmp eq i32 %14, %6
  br i1 %15, label %19, label %16

16:                                               ; preds = %13
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@") #15
  %18 = add nuw i32 %14, 1
  br label %13, !llvm.loop !11

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %21 = load i32, ptr %20, align 8
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %21) #15
  %23 = load ptr, ptr %4, align 8
  br label %3

24:                                               ; preds = %3
  ret void
}

; Function Attrs: minsize mustprogress optsize uwtable
define dso_local noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %1) #15
  br label %10

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = icmp slt i32 %1, %8
  br i1 %9, label %12, label %15

10:                                               ; preds = %36, %4, %32, %17, %12
  %11 = phi ptr [ %0, %12 ], [ %0, %17 ], [ %0, %32 ], [ null, %4 ], [ %37, %36 ]
  ret ptr %11

12:                                               ; preds = %6
  %13 = load ptr, ptr %0, align 8
  %14 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %13, i32 noundef %1) #15
  store ptr %14, ptr %0, align 8
  br label %10

15:                                               ; preds = %6
  %16 = icmp sgt i32 %1, %8
  br i1 %16, label %17, label %21

17:                                               ; preds = %15
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8
  %20 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef %19, i32 noundef %1) #15
  store ptr %20, ptr %18, align 8
  br label %10

21:                                               ; preds = %15
  %22 = load ptr, ptr %0, align 8
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %25 = load ptr, ptr %24, align 8
  br i1 %23, label %36, label %26

26:                                               ; preds = %21
  %27 = icmp eq ptr %25, null
  br i1 %27, label %36, label %28

28:                                               ; preds = %26, %28
  %29 = phi ptr [ %30, %28 ], [ %25, %26 ]
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %28, !llvm.loop !12

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %34 = load i32, ptr %33, align 8
  store i32 %34, ptr %7, align 8
  %35 = tail call noundef ptr @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef nonnull %25, i32 noundef %34) #15
  store ptr %35, ptr %24, align 8
  br label %10

36:                                               ; preds = %21, %26
  %37 = phi ptr [ %22, %26 ], [ %25, %21 ]
  tail call void @free(ptr noundef nonnull %0) #15
  br label %10
}

; Function Attrs: inlinehint minsize mustprogress optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #15
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #15
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %5
}

; Function Attrs: inlinehint minsize mustprogress optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #15
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #15
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %5
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @"?search@@YAPEAUnode@@PEAU1@H@Z"(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #4 {
  br label %3

3:                                                ; preds = %10, %2
  %4 = phi ptr [ %0, %2 ], [ %12, %10 ]
  %5 = icmp eq ptr %4, null
  br i1 %5, label %17, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = icmp slt i32 %1, %8
  br i1 %9, label %10, label %13

10:                                               ; preds = %6, %15
  %11 = phi ptr [ %16, %15 ], [ %4, %6 ]
  %12 = load ptr, ptr %11, align 8
  br label %3

13:                                               ; preds = %6
  %14 = icmp sgt i32 %1, %8
  br i1 %14, label %15, label %17

15:                                               ; preds = %13
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 16
  br label %10

17:                                               ; preds = %13, %3
  ret ptr %4
}

; Function Attrs: minsize mustprogress optsize uwtable
define dso_local void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %11, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %7 = load i32, ptr %6, align 8
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %7) #15
  %9 = load ptr, ptr %3, align 8
  tail call void @"?preorder@@YAXPEAUnode@@@Z"(ptr noundef %9) #15
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %11 = load ptr, ptr %10, align 8
  br label %2

12:                                               ; preds = %2
  ret void
}

; Function Attrs: minsize mustprogress optsize uwtable
define dso_local void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %11, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  %6 = load ptr, ptr %3, align 8
  tail call void @"?inorder@@YAXPEAUnode@@@Z"(ptr noundef %6) #15
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %8 = load i32, ptr %7, align 8
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %8) #15
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %11 = load ptr, ptr %10, align 8
  br label %2

12:                                               ; preds = %2
  ret void
}

; Function Attrs: minsize mustprogress optsize uwtable
define dso_local void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %4

3:                                                ; preds = %1, %4
  ret void

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8
  tail call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %5) #15
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load ptr, ptr %6, align 8
  tail call void @"?postorder@@YAXPEAUnode@@@Z"(ptr noundef %7) #15
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %9) #15
  br label %3
}

; Function Attrs: minsize mustprogress nofree nosync nounwind optsize willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef range(i32 0, -2147483648) i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %14, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8
  %5 = tail call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %4) #15
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load ptr, ptr %6, align 8
  %8 = tail call noundef i32 @"?height@@YAHPEAUnode@@@Z"(ptr noundef %7) #15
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

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, inaccessiblemem: none) uwtable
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
  ret ptr %3
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, inaccessiblemem: none) uwtable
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
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @"?getnode@@YAPEAUnode@@H@Z"(i32 noundef %0) local_unnamed_addr #6 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #16
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: minsize mustprogress nounwind optsize willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #9

; Function Attrs: inlinehint minsize mustprogress optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #3 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #15
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #15
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #9

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: minsize mustprogress noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #11 comdat {
  ret ptr @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
}

; Function Attrs: inlinehint minsize mustprogress optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #3 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #15
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #15
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: minsize mustprogress noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #11 comdat {
  ret ptr @"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #13

attributes #0 = { minsize mustprogress norecurse optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { minsize mustprogress optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { inlinehint minsize mustprogress optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize mustprogress nofree nosync nounwind optsize willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize mustprogress nofree nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { minsize mustprogress nounwind optsize willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #10 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { minsize mustprogress noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { nofree nounwind }
attributes #13 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nounwind }
attributes #15 = { minsize optsize }
attributes #16 = { minsize optsize allocsize(0) }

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
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
