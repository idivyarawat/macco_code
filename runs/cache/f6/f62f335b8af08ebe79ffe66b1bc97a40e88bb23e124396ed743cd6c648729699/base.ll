; ModuleID = 'benchmarks\binary-tree-sort.c'
source_filename = "benchmarks\\binary-tree-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@top = dso_local local_unnamed_addr global i32 0, align 4
@stack = dso_local local_unnamed_addr global [100 x ptr] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [18 x i8] c"\0ASorted list is :\00", align 1
@str.1 = private unnamed_addr constant [14 x i8] c"Tree is empty\00", align 1
@str.2 = private unnamed_addr constant [15 x i8] c"Stack Overflow\00", align 1
@str.3 = private unnamed_addr constant [16 x i8] c"Stack Underflow\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #14
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #14
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %5 = load i32, ptr %2, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %11, label %55

7:                                                ; preds = %11
  %8 = icmp sgt i32 %18, 0
  br i1 %8, label %9, label %55

9:                                                ; preds = %7
  %10 = zext nneg i32 %18 to i64
  br label %21

11:                                               ; preds = %0, %11
  %12 = phi i64 [ %13, %11 ], [ 0, %0 ]
  %13 = add nuw nsw i64 %12, 1
  %14 = trunc nuw nsw i64 %13 to i32
  %15 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %14)
  %16 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %12
  %17 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %16)
  %18 = load i32, ptr %2, align 4
  %19 = sext i32 %18 to i64
  %20 = icmp slt i64 %13, %19
  br i1 %20, label %11, label %7, !llvm.loop !8

21:                                               ; preds = %9, %49
  %22 = phi i64 [ 0, %9 ], [ %51, %49 ]
  %23 = phi ptr [ null, %9 ], [ %50, %49 ]
  %24 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %22
  %25 = load i32, ptr %24, align 4
  %26 = icmp eq ptr %23, null
  br i1 %26, label %36, label %27

27:                                               ; preds = %21, %27
  %28 = phi ptr [ %34, %27 ], [ %23, %21 ]
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8
  %30 = load i32, ptr %29, align 8
  %31 = icmp slt i32 %25, %30
  %32 = select i1 %31, i64 0, i64 16
  %33 = getelementptr inbounds nuw i8, ptr %28, i64 %32
  %34 = load ptr, ptr %33, align 8
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %27, !llvm.loop !10

36:                                               ; preds = %27, %21
  %37 = phi ptr [ null, %21 ], [ %28, %27 ]
  %38 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #15
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 8
  store i32 %25, ptr %39, align 8
  store ptr null, ptr %38, align 8
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 16
  store ptr null, ptr %40, align 8
  %41 = icmp eq ptr %37, null
  br i1 %41, label %49, label %42

42:                                               ; preds = %36
  %43 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %44 = load i32, ptr %43, align 8
  %45 = icmp slt i32 %25, %44
  br i1 %45, label %46, label %47

46:                                               ; preds = %42
  store ptr %38, ptr %37, align 8
  br label %49

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr %37, i64 16
  store ptr %38, ptr %48, align 8
  br label %49

49:                                               ; preds = %36, %46, %47
  %50 = phi ptr [ %23, %46 ], [ %23, %47 ], [ %38, %36 ]
  %51 = add nuw nsw i64 %22, 1
  %52 = icmp eq i64 %51, %10
  br i1 %52, label %53, label %21, !llvm.loop !11

53:                                               ; preds = %49
  %54 = icmp eq ptr %50, null
  br i1 %54, label %55, label %57

55:                                               ; preds = %0, %7, %53
  %56 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  br label %119

57:                                               ; preds = %53
  store i32 -1, ptr @top, align 4
  br label %58

58:                                               ; preds = %108, %57
  %59 = phi i32 [ -1, %57 ], [ %109, %108 ]
  %60 = phi ptr [ %50, %57 ], [ %118, %108 ]
  %61 = phi i32 [ 0, %57 ], [ %115, %108 ]
  %62 = load ptr, ptr %60, align 8
  %63 = icmp eq ptr %62, null
  br i1 %63, label %64, label %73

64:                                               ; preds = %84, %58
  %65 = phi i32 [ %59, %58 ], [ %85, %84 ]
  %66 = phi ptr [ %60, %58 ], [ %86, %84 ]
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 16
  %68 = load ptr, ptr %67, align 8
  %69 = icmp eq ptr %68, null
  br i1 %69, label %70, label %108

70:                                               ; preds = %64
  %71 = sext i32 %61 to i64
  %72 = sext i32 %65 to i64
  br label %89

73:                                               ; preds = %58, %84
  %74 = phi i32 [ %85, %84 ], [ %59, %58 ]
  %75 = phi ptr [ %86, %84 ], [ %60, %58 ]
  %76 = icmp eq i32 %74, 99
  br i1 %76, label %77, label %80

77:                                               ; preds = %73
  %78 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %79 = load i32, ptr @top, align 4
  br label %84

80:                                               ; preds = %73
  %81 = add nsw i32 %74, 1
  store i32 %81, ptr @top, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %82
  store ptr %75, ptr %83, align 8
  br label %84

84:                                               ; preds = %80, %77
  %85 = phi i32 [ %79, %77 ], [ %81, %80 ]
  %86 = load ptr, ptr %75, align 8
  %87 = load ptr, ptr %86, align 8
  %88 = icmp eq ptr %87, null
  br i1 %88, label %64, label %73, !llvm.loop !12

89:                                               ; preds = %97, %70
  %90 = phi i64 [ %99, %97 ], [ %72, %70 ]
  %91 = phi i64 [ %98, %97 ], [ %71, %70 ]
  %92 = phi ptr [ %102, %97 ], [ %66, %70 ]
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 8
  %94 = load i32, ptr %93, align 8
  %95 = getelementptr inbounds i32, ptr %1, i64 %91
  store i32 %94, ptr %95, align 4
  %96 = icmp eq i64 %90, -1
  br i1 %96, label %119, label %97

97:                                               ; preds = %89
  %98 = add nsw i64 %91, 1
  %99 = add nsw i64 %90, -1
  %100 = trunc nsw i64 %99 to i32
  store i32 %100, ptr @top, align 4
  %101 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %90
  %102 = load ptr, ptr %101, align 8
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 16
  %104 = load ptr, ptr %103, align 8
  %105 = icmp eq ptr %104, null
  br i1 %105, label %89, label %106, !llvm.loop !13

106:                                              ; preds = %97
  %107 = trunc nsw i64 %98 to i32
  br label %108

108:                                              ; preds = %106, %64
  %109 = phi i32 [ %65, %64 ], [ %100, %106 ]
  %110 = phi ptr [ %66, %64 ], [ %102, %106 ]
  %111 = phi i32 [ %61, %64 ], [ %107, %106 ]
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %113 = getelementptr inbounds nuw i8, ptr %110, i64 8
  %114 = load i32, ptr %113, align 8
  %115 = add nsw i32 %111, 1
  %116 = sext i32 %111 to i64
  %117 = getelementptr inbounds i32, ptr %1, i64 %116
  store i32 %114, ptr %117, align 4
  %118 = load ptr, ptr %112, align 8
  br label %58

119:                                              ; preds = %89, %55
  %120 = phi ptr [ null, %55 ], [ %50, %89 ]
  %121 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %122 = load i32, ptr %2, align 4
  %123 = icmp sgt i32 %122, 0
  br i1 %123, label %124, label %133

124:                                              ; preds = %119, %124
  %125 = phi i64 [ %129, %124 ], [ 0, %119 ]
  %126 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %125
  %127 = load i32, ptr %126, align 4
  %128 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %127)
  %129 = add nuw nsw i64 %125, 1
  %130 = load i32, ptr %2, align 4
  %131 = sext i32 %130 to i64
  %132 = icmp slt i64 %129, %131
  br i1 %132, label %124, label %133, !llvm.loop !14

133:                                              ; preds = %124, %119
  %134 = call i32 @putchar(i32 10)
  %135 = call ptr @Destroy(ptr noundef %120)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #14
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #14
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef ptr @insertNode(ptr noundef captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %13, label %4

4:                                                ; preds = %2, %4
  %5 = phi ptr [ %11, %4 ], [ %0, %2 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i32, ptr %6, align 8
  %8 = icmp slt i32 %1, %7
  %9 = select i1 %8, i64 0, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 %9
  %11 = load ptr, ptr %10, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %4, !llvm.loop !10

13:                                               ; preds = %4, %2
  %14 = phi ptr [ null, %2 ], [ %5, %4 ]
  %15 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #15
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i32 %1, ptr %16, align 8
  store ptr null, ptr %15, align 8
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 16
  store ptr null, ptr %17, align 8
  %18 = icmp eq ptr %14, null
  br i1 %18, label %26, label %19

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %21 = load i32, ptr %20, align 8
  %22 = icmp slt i32 %1, %21
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  store ptr %15, ptr %14, align 8
  br label %26

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %15, ptr %25, align 8
  br label %26

26:                                               ; preds = %13, %23, %24
  %27 = phi ptr [ %0, %23 ], [ %0, %24 ], [ %15, %13 ]
  ret ptr %27
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @inorder(ptr noundef %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #3 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  br label %66

6:                                                ; preds = %2
  store i32 -1, ptr @top, align 4
  br label %7

7:                                                ; preds = %56, %6
  %8 = phi ptr [ %0, %6 ], [ %65, %56 ]
  %9 = phi i32 [ 0, %6 ], [ %62, %56 ]
  %10 = load ptr, ptr %8, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %14, label %12

12:                                               ; preds = %7
  %13 = load i32, ptr @top, align 4
  br label %21

14:                                               ; preds = %32, %7
  %15 = phi ptr [ %8, %7 ], [ %34, %32 ]
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %17 = load ptr, ptr %16, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %56

19:                                               ; preds = %14
  %20 = sext i32 %9 to i64
  br label %37

21:                                               ; preds = %12, %32
  %22 = phi i32 [ %33, %32 ], [ %13, %12 ]
  %23 = phi ptr [ %34, %32 ], [ %8, %12 ]
  %24 = icmp eq i32 %22, 99
  br i1 %24, label %25, label %28

25:                                               ; preds = %21
  %26 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %27 = load i32, ptr @top, align 4
  br label %32

28:                                               ; preds = %21
  %29 = add nsw i32 %22, 1
  store i32 %29, ptr @top, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %30
  store ptr %23, ptr %31, align 8
  br label %32

32:                                               ; preds = %25, %28
  %33 = phi i32 [ %27, %25 ], [ %29, %28 ]
  %34 = load ptr, ptr %23, align 8
  %35 = load ptr, ptr %34, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %14, label %21, !llvm.loop !12

37:                                               ; preds = %19, %45
  %38 = phi i64 [ %20, %19 ], [ %46, %45 ]
  %39 = phi ptr [ %15, %19 ], [ %50, %45 ]
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i32, ptr %40, align 8
  %42 = getelementptr inbounds i32, ptr %1, i64 %38
  store i32 %41, ptr %42, align 4
  %43 = load i32, ptr @top, align 4
  %44 = icmp eq i32 %43, -1
  br i1 %44, label %66, label %45

45:                                               ; preds = %37
  %46 = add nsw i64 %38, 1
  %47 = add nsw i32 %43, -1
  store i32 %47, ptr @top, align 4
  %48 = sext i32 %43 to i64
  %49 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %48
  %50 = load ptr, ptr %49, align 8
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %37, label %54, !llvm.loop !13

54:                                               ; preds = %45
  %55 = trunc nsw i64 %46 to i32
  br label %56

56:                                               ; preds = %54, %14
  %57 = phi ptr [ %15, %14 ], [ %50, %54 ]
  %58 = phi i32 [ %9, %14 ], [ %55, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %57, i64 16
  %60 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %61 = load i32, ptr %60, align 8
  %62 = add nsw i32 %58, 1
  %63 = sext i32 %58 to i64
  %64 = getelementptr inbounds i32, ptr %1, i64 %63
  store i32 %61, ptr %64, align 4
  %65 = load ptr, ptr %59, align 8
  br label %7

66:                                               ; preds = %37, %4
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noalias noundef ptr @Destroy(ptr noundef captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %4

3:                                                ; preds = %1, %4
  ret ptr null

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8
  %6 = tail call ptr @Destroy(ptr noundef %5)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8
  %9 = tail call ptr @Destroy(ptr noundef %8)
  tail call void @free(ptr noundef nonnull %0)
  br label %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @getnode(i32 noundef %0) local_unnamed_addr #4 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #15
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @push(ptr noundef %0) local_unnamed_addr #3 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, 99
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %10

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %8
  store ptr %0, ptr %9, align 8
  br label %10

10:                                               ; preds = %6, %4
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() local_unnamed_addr #7 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @pop() local_unnamed_addr #3 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  tail call void @exit(i32 noundef 1) #16
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %7
  %9 = load ptr, ptr %8, align 8
  ret ptr %9
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @empty() local_unnamed_addr #9 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #10

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #11 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #12

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #12

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #12

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #11 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #13

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #11 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind }
attributes #14 = { nounwind }
attributes #15 = { allocsize(0) }
attributes #16 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-tree-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
