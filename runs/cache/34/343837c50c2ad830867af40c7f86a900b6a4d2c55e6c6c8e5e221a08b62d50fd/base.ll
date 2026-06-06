; ModuleID = 'benchmarks\binary-search-tree-non-recursive-op.c'
source_filename = "benchmarks\\binary-search-tree-non-recursive-op.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = comdat any

$"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = comdat any

$"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = comdat any

$"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be searched : \00", comdat, align 1
@"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be inserted : \00", comdat, align 1
@"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Enter the key to be deleted : \00", comdat, align 1
@"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Minimum key is %d\0A\00", comdat, align 1
@"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Maximum key is %d\0A\00", comdat, align 1
@"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"%d already present in the tree\0A\00", comdat, align 1
@"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"%d not found\0A\00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display Tree\00", align 1
@str.1 = private unnamed_addr constant [9 x i8] c"2.Search\00", align 1
@str.2 = private unnamed_addr constant [20 x i8] c"3.Insert a new node\00", align 1
@str.3 = private unnamed_addr constant [16 x i8] c"4.Delete a node\00", align 1
@str.4 = private unnamed_addr constant [15 x i8] c"5.Find minimum\00", align 1
@str.5 = private unnamed_addr constant [15 x i8] c"6.Find maximum\00", align 1
@str.6 = private unnamed_addr constant [7 x i8] c"7.Quit\00", align 1
@str.8 = private unnamed_addr constant [14 x i8] c"Tree is empty\00", align 1
@str.9 = private unnamed_addr constant [10 x i8] c"Key found\00", align 1
@str.10 = private unnamed_addr constant [14 x i8] c"Key not found\00", align 1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  br label %3

3:                                                ; preds = %16, %0
  %4 = phi ptr [ null, %0 ], [ %17, %16 ]
  %5 = call i32 @putchar(i32 10)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %11 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %12 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %13 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@") #13
  %14 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1) #13
  %15 = load i32, ptr %1, align 4
  switch i32 %15, label %16 [
    i32 7, label %57
    i32 1, label %18
    i32 2, label %19
    i32 3, label %29
    i32 4, label %34
    i32 5, label %39
    i32 6, label %48
  ]

16:                                               ; preds = %3, %51, %53, %42, %44, %25, %27, %34, %29, %18
  %17 = phi ptr [ %4, %18 ], [ %4, %25 ], [ %4, %27 ], [ %33, %29 ], [ %38, %34 ], [ %4, %42 ], [ %4, %44 ], [ %4, %51 ], [ %4, %53 ], [ %4, %3 ]
  br label %3

18:                                               ; preds = %3
  call void @display(ptr noundef %4, i32 noundef 0) #13
  br label %16

19:                                               ; preds = %3
  %20 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@") #13
  %21 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %22 = load i32, ptr %2, align 4
  %23 = call ptr @search(ptr noundef %4, i32 noundef %22) #13
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %27

25:                                               ; preds = %19
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %16

27:                                               ; preds = %19
  %28 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  br label %16

29:                                               ; preds = %3
  %30 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@") #13
  %31 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %32 = load i32, ptr %2, align 4
  %33 = call ptr @insertNode(ptr noundef %4, i32 noundef %32) #13
  br label %16

34:                                               ; preds = %3
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@") #13
  %36 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %37 = load i32, ptr %2, align 4
  %38 = call ptr @deleteNode(ptr noundef %4, i32 noundef %37) #13
  br label %16

39:                                               ; preds = %3
  %40 = call ptr @Min(ptr noundef %4) #13
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %44

42:                                               ; preds = %39
  %43 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %16

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %46 = load i32, ptr %45, align 8
  %47 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %46) #13
  br label %16

48:                                               ; preds = %3
  %49 = call ptr @Max(ptr noundef %4) #13
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %53

51:                                               ; preds = %48
  %52 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %16

53:                                               ; preds = %48
  %54 = getelementptr inbounds nuw i8, ptr %49, i64 8
  %55 = load i32, ptr %54, align 8
  %56 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %55) #13
  br label %16

57:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @display(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #0 {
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
  tail call void @display(ptr noundef %11, i32 noundef %9) #13
  %12 = tail call i32 @putchar(i32 10)
  br label %13

13:                                               ; preds = %16, %8
  %14 = phi i32 [ 0, %8 ], [ %18, %16 ]
  %15 = icmp eq i32 %14, %6
  br i1 %15, label %19, label %16

16:                                               ; preds = %13
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@") #13
  %18 = add nuw i32 %14, 1
  br label %13, !llvm.loop !8

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %21 = load i32, ptr %20, align 8
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %21) #13
  %23 = load ptr, ptr %4, align 8
  br label %3

24:                                               ; preds = %3
  ret void
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @search(ptr noundef readonly captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 {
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
  br label %3, !llvm.loop !10

17:                                               ; preds = %3, %10
  ret ptr %4
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef ptr @insertNode(ptr noundef captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %17, %2
  %4 = phi ptr [ null, %2 ], [ %5, %17 ]
  %5 = phi ptr [ %0, %2 ], [ %19, %17 ]
  %6 = icmp eq ptr %5, null
  br i1 %6, label %20, label %7

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = icmp slt i32 %1, %9
  br i1 %10, label %17, label %11

11:                                               ; preds = %7
  %12 = icmp sgt i32 %1, %9
  br i1 %12, label %13, label %15

13:                                               ; preds = %11
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %17

15:                                               ; preds = %11
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@", i32 noundef %1) #13
  br label %30

17:                                               ; preds = %7, %13
  %18 = phi ptr [ %14, %13 ], [ %5, %7 ]
  %19 = load ptr, ptr %18, align 8
  br label %3, !llvm.loop !11

20:                                               ; preds = %3
  %21 = tail call ptr @getnode(i32 noundef %1) #13
  %22 = icmp eq ptr %4, null
  br i1 %22, label %30, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %25 = load i32, ptr %24, align 8
  %26 = icmp slt i32 %1, %25
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  store ptr %21, ptr %4, align 8
  br label %30

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %21, ptr %29, align 8
  br label %30

30:                                               ; preds = %28, %27, %20, %15
  %31 = phi ptr [ %0, %15 ], [ %0, %27 ], [ %0, %28 ], [ %21, %20 ]
  ret ptr %31
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local ptr @deleteNode(ptr noundef captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %11, %2
  %4 = phi ptr [ null, %2 ], [ %5, %11 ]
  %5 = phi ptr [ %0, %2 ], [ %15, %11 ]
  %6 = icmp eq ptr %5, null
  br i1 %6, label %16, label %7

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = icmp eq i32 %1, %9
  br i1 %10, label %18, label %11

11:                                               ; preds = %7
  %12 = icmp slt i32 %1, %9
  %13 = select i1 %12, i64 0, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 %13
  %15 = load ptr, ptr %14, align 8
  br label %3, !llvm.loop !12

16:                                               ; preds = %3
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %1) #13
  br label %58

18:                                               ; preds = %7
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %20 = load ptr, ptr %5, align 8
  %21 = icmp eq ptr %20, null
  br i1 %21, label %36, label %22

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %24 = load ptr, ptr %23, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %41, label %26

26:                                               ; preds = %22, %26
  %27 = phi ptr [ %29, %26 ], [ %24, %22 ]
  %28 = phi ptr [ %27, %26 ], [ %5, %22 ]
  %29 = load ptr, ptr %27, align 8
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %26, !llvm.loop !13

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %33 = load i32, ptr %32, align 8
  store i32 %33, ptr %19, align 8
  %34 = load ptr, ptr %27, align 8
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %46

36:                                               ; preds = %18, %31
  %37 = phi ptr [ %27, %31 ], [ %5, %18 ]
  %38 = phi ptr [ %28, %31 ], [ %4, %18 ]
  %39 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %40 = load ptr, ptr %39, align 8
  br label %41

41:                                               ; preds = %22, %36
  %42 = phi ptr [ %37, %36 ], [ %5, %22 ]
  %43 = phi ptr [ %38, %36 ], [ %4, %22 ]
  %44 = phi ptr [ %40, %36 ], [ %20, %22 ]
  %45 = icmp eq ptr %43, null
  br i1 %45, label %55, label %46

46:                                               ; preds = %31, %41
  %47 = phi ptr [ %44, %41 ], [ %34, %31 ]
  %48 = phi ptr [ %43, %41 ], [ %28, %31 ]
  %49 = phi ptr [ %42, %41 ], [ %27, %31 ]
  %50 = load ptr, ptr %48, align 8
  %51 = icmp eq ptr %49, %50
  br i1 %51, label %52, label %53

52:                                               ; preds = %46
  store ptr %47, ptr %48, align 8
  br label %55

53:                                               ; preds = %46
  %54 = getelementptr inbounds nuw i8, ptr %48, i64 16
  store ptr %47, ptr %54, align 8
  br label %55

55:                                               ; preds = %41, %52, %53
  %56 = phi ptr [ %49, %52 ], [ %49, %53 ], [ %42, %41 ]
  %57 = phi ptr [ %0, %52 ], [ %0, %53 ], [ %44, %41 ]
  tail call void @free(ptr noundef nonnull %56) #13
  br label %58

58:                                               ; preds = %55, %16
  %59 = phi ptr [ %0, %16 ], [ %57, %55 ]
  ret ptr %59
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @Min(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %7, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %5, %3 ], [ %0, %1 ]
  %5 = load ptr, ptr %4, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %3, !llvm.loop !14

7:                                                ; preds = %3, %1
  %8 = phi ptr [ null, %1 ], [ %4, %3 ]
  ret ptr %8
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @Max(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %8, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %6, %3 ], [ %0, %1 ]
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %3, !llvm.loop !15

8:                                                ; preds = %3, %1
  %9 = phi ptr [ null, %1 ], [ %4, %3 ]
  ret ptr %9
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @getnode(i32 noundef %0) local_unnamed_addr #4 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #15
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: minsize mustprogress nounwind optsize willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize nofree norecurse nosync nounwind optsize memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize mustprogress nofree nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize mustprogress nounwind optsize willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nounwind }
attributes #13 = { minsize optsize }
attributes #14 = { minsize nounwind optsize }
attributes #15 = { minsize optsize allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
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
