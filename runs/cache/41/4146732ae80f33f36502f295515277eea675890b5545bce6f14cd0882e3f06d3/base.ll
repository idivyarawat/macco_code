; ModuleID = 'benchmarks\heap-sort.c'
source_filename = "benchmarks\\heap-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Enter number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [18 x i8] c"Sorted array is :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [50 x i32], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 200, ptr nonnull %1) #9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #9
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %5 = load i32, ptr %2, align 4
  %6 = icmp slt i32 %5, 1
  br i1 %6, label %17, label %7

7:                                                ; preds = %0, %7
  %8 = phi i64 [ %13, %7 ], [ 1, %0 ]
  %9 = trunc nuw nsw i64 %8 to i32
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw [50 x i32], ptr %1, i64 0, i64 %8
  %12 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %11)
  %13 = add nuw nsw i64 %8, 1
  %14 = load i32, ptr %2, align 4
  %15 = sext i32 %14 to i64
  %16 = icmp slt i64 %8, %15
  br i1 %16, label %7, label %17, !llvm.loop !8

17:                                               ; preds = %7, %0
  %18 = phi i32 [ %5, %0 ], [ %14, %7 ]
  call void @heapSort(ptr noundef nonnull %1, i32 noundef %18)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %20 = load i32, ptr %2, align 4
  %21 = icmp slt i32 %20, 1
  br i1 %21, label %31, label %22

22:                                               ; preds = %17, %22
  %23 = phi i64 [ %27, %22 ], [ 1, %17 ]
  %24 = getelementptr inbounds nuw [50 x i32], ptr %1, i64 0, i64 %23
  %25 = load i32, ptr %24, align 4
  %26 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %25)
  %27 = add nuw nsw i64 %23, 1
  %28 = load i32, ptr %2, align 4
  %29 = sext i32 %28 to i64
  %30 = icmp slt i64 %23, %29
  br i1 %30, label %22, label %31, !llvm.loop !10

31:                                               ; preds = %22, %17
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #9
  call void @llvm.lifetime.end.p0(i64 200, ptr nonnull %1) #9
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #9
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #9
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #9
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #9
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #9
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #9
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #9
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #9
  ret i32 %7
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @heapSort(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp sgt i32 %1, 1
  br i1 %3, label %4, label %105

4:                                                ; preds = %2
  %5 = lshr i32 %1, 1
  %6 = zext nneg i32 %1 to i64
  %7 = getelementptr inbounds nuw i32, ptr %0, i64 %6
  %8 = zext nneg i32 %5 to i64
  br label %9

9:                                                ; preds = %47, %4
  %10 = phi i64 [ %8, %4 ], [ %51, %47 ]
  %11 = getelementptr inbounds nuw i32, ptr %0, i64 %10
  %12 = load i32, ptr %11, align 4
  %13 = trunc i64 %10 to i32
  %14 = shl i32 %13, 1
  %15 = icmp slt i32 %14, %1
  br i1 %15, label %16, label %37

16:                                               ; preds = %9, %29
  %17 = phi i32 [ %35, %29 ], [ %14, %9 ]
  %18 = phi i32 [ %34, %29 ], [ %13, %9 ]
  %19 = or disjoint i32 %17, 1
  %20 = sext i32 %17 to i64
  %21 = getelementptr inbounds i32, ptr %0, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = icmp slt i32 %12, %22
  %24 = sext i32 %19 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = icmp slt i32 %12, %26
  %28 = select i1 %23, i1 true, i1 %27
  br i1 %28, label %29, label %47

29:                                               ; preds = %16
  %30 = icmp sgt i32 %22, %26
  %31 = sext i32 %18 to i64
  %32 = getelementptr inbounds i32, ptr %0, i64 %31
  %33 = tail call i32 @llvm.smax.i32(i32 %22, i32 %26)
  %34 = select i1 %30, i32 %17, i32 %19
  store i32 %33, ptr %32, align 4
  %35 = shl nsw i32 %34, 1
  %36 = icmp slt i32 %35, %1
  br i1 %36, label %16, label %37, !llvm.loop !11

37:                                               ; preds = %29, %9
  %38 = phi i32 [ %13, %9 ], [ %34, %29 ]
  %39 = phi i32 [ %14, %9 ], [ %35, %29 ]
  %40 = icmp eq i32 %39, %1
  br i1 %40, label %41, label %47

41:                                               ; preds = %37
  %42 = load i32, ptr %7, align 4
  %43 = icmp slt i32 %12, %42
  br i1 %43, label %44, label %47

44:                                               ; preds = %41
  %45 = sext i32 %38 to i64
  %46 = getelementptr inbounds i32, ptr %0, i64 %45
  store i32 %42, ptr %46, align 4
  br label %47

47:                                               ; preds = %16, %44, %41, %37
  %48 = phi i32 [ %1, %44 ], [ %38, %41 ], [ %38, %37 ], [ %18, %16 ]
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds i32, ptr %0, i64 %49
  store i32 %12, ptr %50, align 4
  %51 = add nsw i64 %10, -1
  %52 = icmp sgt i64 %10, 1
  br i1 %52, label %9, label %53, !llvm.loop !12

53:                                               ; preds = %47
  %54 = getelementptr i8, ptr %0, i64 4
  %55 = zext nneg i32 %1 to i64
  br label %56

56:                                               ; preds = %53, %99
  %57 = phi i64 [ %55, %53 ], [ %61, %99 ]
  %58 = load i32, ptr %54, align 4
  %59 = getelementptr inbounds nuw i32, ptr %0, i64 %57
  %60 = load i32, ptr %59, align 4
  store i32 %60, ptr %54, align 4
  %61 = add nsw i64 %57, -1
  %62 = icmp samesign ugt i64 %57, 3
  br i1 %62, label %63, label %87

63:                                               ; preds = %56, %76
  %64 = phi i32 [ %82, %76 ], [ 2, %56 ]
  %65 = phi i32 [ %81, %76 ], [ 1, %56 ]
  %66 = or disjoint i32 %64, 1
  %67 = sext i32 %64 to i64
  %68 = getelementptr inbounds i32, ptr %0, i64 %67
  %69 = load i32, ptr %68, align 4
  %70 = icmp slt i32 %60, %69
  %71 = sext i32 %66 to i64
  %72 = getelementptr inbounds i32, ptr %0, i64 %71
  %73 = load i32, ptr %72, align 4
  %74 = icmp slt i32 %60, %73
  %75 = select i1 %70, i1 true, i1 %74
  br i1 %75, label %76, label %99

76:                                               ; preds = %63
  %77 = icmp sgt i32 %69, %73
  %78 = sext i32 %65 to i64
  %79 = getelementptr inbounds i32, ptr %0, i64 %78
  %80 = tail call i32 @llvm.smax.i32(i32 %69, i32 %73)
  %81 = select i1 %77, i32 %64, i32 %66
  store i32 %80, ptr %79, align 4
  %82 = shl nsw i32 %81, 1
  %83 = sext i32 %82 to i64
  %84 = icmp sgt i64 %61, %83
  br i1 %84, label %63, label %85, !llvm.loop !11

85:                                               ; preds = %76
  %86 = zext i32 %82 to i64
  br label %87

87:                                               ; preds = %85, %56
  %88 = phi i32 [ 1, %56 ], [ %81, %85 ]
  %89 = phi i64 [ 2, %56 ], [ %86, %85 ]
  %90 = icmp eq i64 %89, %61
  br i1 %90, label %91, label %99

91:                                               ; preds = %87
  %92 = getelementptr inbounds i32, ptr %0, i64 %61
  %93 = load i32, ptr %92, align 4
  %94 = icmp slt i32 %60, %93
  br i1 %94, label %95, label %99

95:                                               ; preds = %91
  %96 = sext i32 %88 to i64
  %97 = getelementptr inbounds i32, ptr %0, i64 %96
  store i32 %93, ptr %97, align 4
  %98 = trunc nuw nsw i64 %61 to i32
  br label %99

99:                                               ; preds = %63, %87, %91, %95
  %100 = phi i32 [ %98, %95 ], [ %88, %91 ], [ %88, %87 ], [ %65, %63 ]
  %101 = sext i32 %100 to i64
  %102 = getelementptr inbounds i32, ptr %0, i64 %101
  store i32 %60, ptr %102, align 4
  %103 = getelementptr i32, ptr %0, i64 %57
  store i32 %58, ptr %103, align 4
  %104 = icmp sgt i64 %57, 2
  br i1 %104, label %56, label %105, !llvm.loop !13

105:                                              ; preds = %99, %2
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buildHeap_BottomUp(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp sgt i32 %1, 1
  br i1 %3, label %4, label %54

4:                                                ; preds = %2
  %5 = lshr i32 %1, 1
  %6 = zext nneg i32 %1 to i64
  %7 = getelementptr inbounds nuw i32, ptr %0, i64 %6
  %8 = zext nneg i32 %5 to i64
  br label %9

9:                                                ; preds = %4, %48
  %10 = phi i64 [ %8, %4 ], [ %52, %48 ]
  %11 = getelementptr inbounds nuw i32, ptr %0, i64 %10
  %12 = load i32, ptr %11, align 4
  %13 = trunc i64 %10 to i32
  %14 = shl i32 %13, 1
  %15 = icmp slt i32 %14, %1
  %16 = trunc nuw nsw i64 %10 to i32
  br i1 %15, label %17, label %38

17:                                               ; preds = %9, %30
  %18 = phi i32 [ %36, %30 ], [ %14, %9 ]
  %19 = phi i32 [ %35, %30 ], [ %16, %9 ]
  %20 = or disjoint i32 %18, 1
  %21 = sext i32 %18 to i64
  %22 = getelementptr inbounds i32, ptr %0, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = icmp slt i32 %12, %23
  %25 = sext i32 %20 to i64
  %26 = getelementptr inbounds i32, ptr %0, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = icmp slt i32 %12, %27
  %29 = select i1 %24, i1 true, i1 %28
  br i1 %29, label %30, label %48

30:                                               ; preds = %17
  %31 = icmp sgt i32 %23, %27
  %32 = sext i32 %19 to i64
  %33 = getelementptr inbounds i32, ptr %0, i64 %32
  %34 = tail call i32 @llvm.smax.i32(i32 %23, i32 %27)
  %35 = select i1 %31, i32 %18, i32 %20
  store i32 %34, ptr %33, align 4
  %36 = shl nsw i32 %35, 1
  %37 = icmp slt i32 %36, %1
  br i1 %37, label %17, label %38, !llvm.loop !11

38:                                               ; preds = %30, %9
  %39 = phi i32 [ %16, %9 ], [ %35, %30 ]
  %40 = phi i32 [ %14, %9 ], [ %36, %30 ]
  %41 = icmp eq i32 %40, %1
  br i1 %41, label %42, label %48

42:                                               ; preds = %38
  %43 = load i32, ptr %7, align 4
  %44 = icmp slt i32 %12, %43
  br i1 %44, label %45, label %48

45:                                               ; preds = %42
  %46 = sext i32 %39 to i64
  %47 = getelementptr inbounds i32, ptr %0, i64 %46
  store i32 %43, ptr %47, align 4
  br label %48

48:                                               ; preds = %17, %38, %42, %45
  %49 = phi i32 [ %1, %45 ], [ %39, %42 ], [ %39, %38 ], [ %19, %17 ]
  %50 = sext i32 %49 to i64
  %51 = getelementptr inbounds i32, ptr %0, i64 %50
  store i32 %12, ptr %51, align 4
  %52 = add nsw i64 %10, -1
  %53 = icmp sgt i64 %10, 1
  br i1 %53, label %9, label %54, !llvm.loop !12

54:                                               ; preds = %48, %2
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local i32 @deleteRoot(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  %5 = load i32, ptr %1, align 4
  %6 = sext i32 %5 to i64
  %7 = getelementptr inbounds i32, ptr %0, i64 %6
  %8 = load i32, ptr %7, align 4
  store i32 %8, ptr %3, align 4
  %9 = load i32, ptr %1, align 4
  %10 = add nsw i32 %9, -1
  store i32 %10, ptr %1, align 4
  %11 = load i32, ptr %3, align 4
  %12 = icmp sgt i32 %9, 3
  br i1 %12, label %13, label %34

13:                                               ; preds = %2, %26
  %14 = phi i32 [ %32, %26 ], [ 2, %2 ]
  %15 = phi i32 [ %31, %26 ], [ 1, %2 ]
  %16 = or disjoint i32 %14, 1
  %17 = sext i32 %14 to i64
  %18 = getelementptr inbounds i32, ptr %0, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = icmp slt i32 %11, %19
  %21 = sext i32 %16 to i64
  %22 = getelementptr inbounds i32, ptr %0, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = icmp slt i32 %11, %23
  %25 = select i1 %20, i1 true, i1 %24
  br i1 %25, label %26, label %46

26:                                               ; preds = %13
  %27 = icmp sgt i32 %19, %23
  %28 = sext i32 %15 to i64
  %29 = getelementptr inbounds i32, ptr %0, i64 %28
  %30 = tail call i32 @llvm.smax.i32(i32 %19, i32 %23)
  %31 = select i1 %27, i32 %14, i32 %16
  store i32 %30, ptr %29, align 4
  %32 = shl nsw i32 %31, 1
  %33 = icmp slt i32 %32, %10
  br i1 %33, label %13, label %34, !llvm.loop !11

34:                                               ; preds = %26, %2
  %35 = phi i32 [ 1, %2 ], [ %31, %26 ]
  %36 = phi i32 [ 2, %2 ], [ %32, %26 ]
  %37 = icmp eq i32 %36, %10
  br i1 %37, label %38, label %46

38:                                               ; preds = %34
  %39 = sext i32 %10 to i64
  %40 = getelementptr inbounds i32, ptr %0, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = icmp slt i32 %11, %41
  br i1 %42, label %43, label %46

43:                                               ; preds = %38
  %44 = sext i32 %35 to i64
  %45 = getelementptr inbounds i32, ptr %0, i64 %44
  store i32 %41, ptr %45, align 4
  br label %46

46:                                               ; preds = %13, %34, %38, %43
  %47 = phi i32 [ %10, %43 ], [ %35, %38 ], [ %35, %34 ], [ %15, %13 ]
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds i32, ptr %0, i64 %48
  store i32 %11, ptr %49, align 4
  ret i32 %4
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @restoreDown(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds i32, ptr %0, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = shl nsw i32 %1, 1
  %8 = icmp slt i32 %7, %2
  br i1 %8, label %9, label %30

9:                                                ; preds = %3, %22
  %10 = phi i32 [ %28, %22 ], [ %7, %3 ]
  %11 = phi i32 [ %27, %22 ], [ %1, %3 ]
  %12 = or disjoint i32 %10, 1
  %13 = sext i32 %10 to i64
  %14 = getelementptr inbounds i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %6, %15
  %17 = sext i32 %12 to i64
  %18 = getelementptr inbounds i32, ptr %0, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = icmp slt i32 %6, %19
  %21 = select i1 %16, i1 true, i1 %20
  br i1 %21, label %22, label %42

22:                                               ; preds = %9
  %23 = icmp sgt i32 %15, %19
  %24 = sext i32 %11 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  %26 = tail call i32 @llvm.smax.i32(i32 %15, i32 %19)
  %27 = select i1 %23, i32 %10, i32 %12
  store i32 %26, ptr %25, align 4
  %28 = shl nsw i32 %27, 1
  %29 = icmp slt i32 %28, %2
  br i1 %29, label %9, label %30, !llvm.loop !11

30:                                               ; preds = %22, %3
  %31 = phi i32 [ %1, %3 ], [ %27, %22 ]
  %32 = phi i32 [ %7, %3 ], [ %28, %22 ]
  %33 = icmp eq i32 %32, %2
  br i1 %33, label %34, label %42

34:                                               ; preds = %30
  %35 = sext i32 %2 to i64
  %36 = getelementptr inbounds i32, ptr %0, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = icmp slt i32 %6, %37
  br i1 %38, label %39, label %42

39:                                               ; preds = %34
  %40 = sext i32 %31 to i64
  %41 = getelementptr inbounds i32, ptr %0, i64 %40
  store i32 %37, ptr %41, align 4
  br label %42

42:                                               ; preds = %9, %30, %34, %39
  %43 = phi i32 [ %2, %39 ], [ %31, %34 ], [ %31, %30 ], [ %11, %9 ]
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds i32, ptr %0, i64 %44
  store i32 %6, ptr %45, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #5 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #6

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #5 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\heap-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
