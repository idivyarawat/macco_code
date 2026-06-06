; ModuleID = 'benchmarks\bubble-sort-linked-list.c'
source_filename = "benchmarks\\bubble-sort-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [19 x i8] c"Create first list \00", align 1
@str.1 = private unnamed_addr constant [20 x i8] c"Create second list \00", align 1
@str.2 = private unnamed_addr constant [14 x i8] c"List is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %2 = tail call ptr @createList(ptr noundef null)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %34, label %12

6:                                                ; preds = %25
  %7 = load ptr, ptr %3, align 8
  br label %8

8:                                                ; preds = %12, %6
  %9 = phi ptr [ %13, %12 ], [ %7, %6 ]
  %10 = phi ptr [ %2, %12 ], [ %26, %6 ]
  %11 = icmp eq ptr %10, %9
  br i1 %11, label %30, label %12, !llvm.loop !8

12:                                               ; preds = %0, %8
  %13 = phi ptr [ %9, %8 ], [ %4, %0 ]
  %14 = phi ptr [ %10, %8 ], [ null, %0 ]
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %8, label %16

16:                                               ; preds = %12, %25
  %17 = phi ptr [ %28, %25 ], [ %13, %12 ]
  %18 = phi ptr [ %27, %25 ], [ %3, %12 ]
  %19 = phi ptr [ %26, %25 ], [ %2, %12 ]
  %20 = load i32, ptr %19, align 8
  %21 = load i32, ptr %17, align 8
  %22 = icmp sgt i32 %20, %21
  br i1 %22, label %23, label %25

23:                                               ; preds = %16
  store i32 %21, ptr %19, align 8
  store i32 %20, ptr %17, align 8
  %24 = load ptr, ptr %18, align 8
  br label %25

25:                                               ; preds = %23, %16
  %26 = phi ptr [ %17, %16 ], [ %24, %23 ]
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %28 = load ptr, ptr %27, align 8
  %29 = icmp eq ptr %28, %14
  br i1 %29, label %6, label %16, !llvm.loop !10

30:                                               ; preds = %8
  %31 = icmp eq ptr %2, null
  br i1 %31, label %32, label %34

32:                                               ; preds = %30
  %33 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %45

34:                                               ; preds = %0, %30
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %36

36:                                               ; preds = %36, %34
  %37 = phi ptr [ %2, %34 ], [ %41, %36 ]
  %38 = load i32, ptr %37, align 8
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %38)
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %41 = load ptr, ptr %40, align 8
  %42 = icmp eq ptr %41, null
  br i1 %42, label %43, label %36, !llvm.loop !11

43:                                               ; preds = %36
  %44 = tail call i32 @putchar(i32 10)
  br label %45

45:                                               ; preds = %32, %43
  %46 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %47 = tail call ptr @createList(ptr noundef null)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %49 = load ptr, ptr %48, align 8
  %50 = icmp eq ptr %49, null
  br i1 %50, label %93, label %59

51:                                               ; preds = %81
  %52 = getelementptr inbounds nuw i8, ptr %83, i64 8
  %53 = load ptr, ptr %52, align 8
  br label %54

54:                                               ; preds = %59, %51
  %55 = phi ptr [ %60, %59 ], [ %53, %51 ]
  %56 = phi ptr [ %61, %59 ], [ %85, %51 ]
  %57 = phi ptr [ %61, %59 ], [ %83, %51 ]
  %58 = icmp eq ptr %56, %55
  br i1 %58, label %89, label %59, !llvm.loop !12

59:                                               ; preds = %45, %54
  %60 = phi ptr [ %55, %54 ], [ %49, %45 ]
  %61 = phi ptr [ %57, %54 ], [ %47, %45 ]
  %62 = phi ptr [ %56, %54 ], [ null, %45 ]
  %63 = icmp eq ptr %60, %62
  br i1 %63, label %54, label %64

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr %61, i64 8
  br label %66

66:                                               ; preds = %81, %64
  %67 = phi ptr [ %87, %81 ], [ %60, %64 ]
  %68 = phi ptr [ %86, %81 ], [ %65, %64 ]
  %69 = phi ptr [ %83, %81 ], [ %61, %64 ]
  %70 = phi ptr [ %85, %81 ], [ %61, %64 ]
  %71 = phi ptr [ %82, %81 ], [ %61, %64 ]
  %72 = load i32, ptr %70, align 8
  %73 = load i32, ptr %67, align 8
  %74 = icmp sgt i32 %72, %73
  br i1 %74, label %75, label %81

75:                                               ; preds = %66
  %76 = getelementptr inbounds nuw i8, ptr %67, i64 8
  %77 = load ptr, ptr %76, align 8
  store ptr %77, ptr %68, align 8
  store ptr %70, ptr %76, align 8
  %78 = icmp eq ptr %70, %69
  br i1 %78, label %81, label %79

79:                                               ; preds = %75
  %80 = getelementptr inbounds nuw i8, ptr %71, i64 8
  store ptr %67, ptr %80, align 8
  br label %81

81:                                               ; preds = %79, %75, %66
  %82 = phi ptr [ %70, %66 ], [ %67, %75 ], [ %67, %79 ]
  %83 = phi ptr [ %69, %66 ], [ %67, %75 ], [ %69, %79 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 8
  %85 = load ptr, ptr %84, align 8
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 8
  %87 = load ptr, ptr %86, align 8
  %88 = icmp eq ptr %87, %62
  br i1 %88, label %51, label %66, !llvm.loop !13

89:                                               ; preds = %54
  %90 = icmp eq ptr %57, null
  br i1 %90, label %91, label %93

91:                                               ; preds = %89
  %92 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %105

93:                                               ; preds = %45, %89
  %94 = phi ptr [ %57, %89 ], [ %47, %45 ]
  %95 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %96

96:                                               ; preds = %96, %93
  %97 = phi ptr [ %94, %93 ], [ %101, %96 ]
  %98 = load i32, ptr %97, align 8
  %99 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %98)
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 8
  %101 = load ptr, ptr %100, align 8
  %102 = icmp eq ptr %101, null
  br i1 %102, label %103, label %96, !llvm.loop !11

103:                                              ; preds = %96
  %104 = tail call i32 @putchar(i32 10)
  br label %105

105:                                              ; preds = %91, %103
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #11
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @createList(ptr noundef %0) local_unnamed_addr #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #11
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp slt i32 %6, 1
  br i1 %7, label %33, label %8

8:                                                ; preds = %1
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %11 = load i32, ptr %3, align 4
  %12 = call noalias noundef dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #12
  store i32 %11, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %0, ptr %13, align 8
  %14 = load i32, ptr %2, align 4
  %15 = icmp slt i32 %14, 2
  br i1 %15, label %33, label %16

16:                                               ; preds = %8, %27
  %17 = phi i32 [ %30, %27 ], [ 2, %8 ]
  %18 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %20 = load i32, ptr %3, align 4
  %21 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #12
  store i32 %20, ptr %21, align 8
  br label %22

22:                                               ; preds = %22, %16
  %23 = phi ptr [ %12, %16 ], [ %25, %22 ]
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %22, !llvm.loop !14

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr %23, i64 8
  store ptr %21, ptr %28, align 8
  %29 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store ptr null, ptr %29, align 8
  %30 = add nuw nsw i32 %17, 1
  %31 = load i32, ptr %2, align 4
  %32 = icmp slt i32 %17, %31
  br i1 %32, label %16, label %33, !llvm.loop !15

33:                                               ; preds = %27, %8, %1
  %34 = phi ptr [ %0, %1 ], [ %12, %8 ], [ %12, %27 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #11
  ret ptr %34
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @SortByExchangingData(ptr noundef captures(address) %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %29, label %11

5:                                                ; preds = %24
  %6 = load ptr, ptr %2, align 8
  br label %7

7:                                                ; preds = %5, %11
  %8 = phi ptr [ %12, %11 ], [ %6, %5 ]
  %9 = phi ptr [ %0, %11 ], [ %25, %5 ]
  %10 = icmp eq ptr %9, %8
  br i1 %10, label %29, label %11, !llvm.loop !8

11:                                               ; preds = %1, %7
  %12 = phi ptr [ %8, %7 ], [ %3, %1 ]
  %13 = phi ptr [ %9, %7 ], [ null, %1 ]
  %14 = icmp eq ptr %12, %13
  br i1 %14, label %7, label %15

15:                                               ; preds = %11, %24
  %16 = phi ptr [ %27, %24 ], [ %12, %11 ]
  %17 = phi ptr [ %26, %24 ], [ %2, %11 ]
  %18 = phi ptr [ %25, %24 ], [ %0, %11 ]
  %19 = load i32, ptr %18, align 8
  %20 = load i32, ptr %16, align 8
  %21 = icmp sgt i32 %19, %20
  br i1 %21, label %22, label %24

22:                                               ; preds = %15
  store i32 %20, ptr %18, align 8
  store i32 %19, ptr %16, align 8
  %23 = load ptr, ptr %17, align 8
  br label %24

24:                                               ; preds = %15, %22
  %25 = phi ptr [ %16, %15 ], [ %23, %22 ]
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 8
  %27 = load ptr, ptr %26, align 8
  %28 = icmp eq ptr %27, %13
  br i1 %28, label %5, label %15, !llvm.loop !10

29:                                               ; preds = %7, %1
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @displayList(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %16

5:                                                ; preds = %1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %7

7:                                                ; preds = %5, %7
  %8 = phi ptr [ %0, %5 ], [ %12, %7 ]
  %9 = load i32, ptr %8, align 8
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %7, !llvm.loop !11

14:                                               ; preds = %7
  %15 = tail call i32 @putchar(i32 10)
  br label %16

16:                                               ; preds = %14, %3
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local ptr @SortByExchangingLinks(ptr noundef %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %43, label %13

5:                                                ; preds = %35
  %6 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %7 = load ptr, ptr %6, align 8
  br label %8

8:                                                ; preds = %5, %13
  %9 = phi ptr [ %14, %13 ], [ %7, %5 ]
  %10 = phi ptr [ %15, %13 ], [ %39, %5 ]
  %11 = phi ptr [ %15, %13 ], [ %37, %5 ]
  %12 = icmp eq ptr %10, %9
  br i1 %12, label %43, label %13, !llvm.loop !12

13:                                               ; preds = %1, %8
  %14 = phi ptr [ %9, %8 ], [ %3, %1 ]
  %15 = phi ptr [ %11, %8 ], [ %0, %1 ]
  %16 = phi ptr [ %10, %8 ], [ null, %1 ]
  %17 = icmp eq ptr %14, %16
  br i1 %17, label %8, label %18

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 8
  br label %20

20:                                               ; preds = %18, %35
  %21 = phi ptr [ %41, %35 ], [ %14, %18 ]
  %22 = phi ptr [ %40, %35 ], [ %19, %18 ]
  %23 = phi ptr [ %37, %35 ], [ %15, %18 ]
  %24 = phi ptr [ %39, %35 ], [ %15, %18 ]
  %25 = phi ptr [ %36, %35 ], [ %15, %18 ]
  %26 = load i32, ptr %24, align 8
  %27 = load i32, ptr %21, align 8
  %28 = icmp sgt i32 %26, %27
  br i1 %28, label %29, label %35

29:                                               ; preds = %20
  %30 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %31 = load ptr, ptr %30, align 8
  store ptr %31, ptr %22, align 8
  store ptr %24, ptr %30, align 8
  %32 = icmp eq ptr %24, %23
  br i1 %32, label %35, label %33

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store ptr %21, ptr %34, align 8
  br label %35

35:                                               ; preds = %33, %29, %20
  %36 = phi ptr [ %24, %20 ], [ %21, %29 ], [ %21, %33 ]
  %37 = phi ptr [ %23, %20 ], [ %21, %29 ], [ %23, %33 ]
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %39 = load ptr, ptr %38, align 8
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load ptr, ptr %40, align 8
  %42 = icmp eq ptr %41, %16
  br i1 %42, label %5, label %20, !llvm.loop !13

43:                                               ; preds = %8, %1
  %44 = phi ptr [ %0, %1 ], [ %11, %8 ]
  ret ptr %44
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #12
  store i32 %1, ptr %3, align 8
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %0, ptr %4, align 8
  ret ptr %3
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #6 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #12
  store i32 %1, ptr %3, align 8
  br label %4

4:                                                ; preds = %4, %2
  %5 = phi ptr [ %0, %2 ], [ %7, %4 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %4, !llvm.loop !14

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %3, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr null, ptr %11, align 8
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #11
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }
attributes #12 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\bubble-sort-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
