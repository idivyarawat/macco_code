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
  br i1 %30, label %22, label %31, !llvm.loop !11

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
  call void @llvm.va_end.p0(ptr %2)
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
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #9
  ret i32 %7
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @heapSort(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp sgt i32 %1, 1
  br i1 %3, label %4, label %57

4:                                                ; preds = %2
  %5 = lshr i32 %1, 1
  %6 = zext nneg i32 %5 to i64
  br label %7

7:                                                ; preds = %51, %4
  %8 = phi i64 [ %6, %4 ], [ %55, %51 ]
  %9 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = trunc i64 %8 to i32
  %12 = shl i32 %11, 1
  %13 = icmp sgt i32 %1, %12
  %14 = trunc nuw nsw i64 %8 to i32
  br i1 %13, label %15, label %39

15:                                               ; preds = %7, %28
  %16 = phi i32 [ %37, %28 ], [ %12, %7 ]
  %17 = phi i32 [ %36, %28 ], [ %14, %7 ]
  %18 = or disjoint i32 %16, 1
  %19 = sext i32 %16 to i64
  %20 = getelementptr inbounds i32, ptr %0, i64 %19
  %21 = load i32, ptr %20, align 4
  %22 = icmp slt i32 %10, %21
  br i1 %22, label %28, label %23

23:                                               ; preds = %15
  %24 = sext i32 %18 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = icmp slt i32 %10, %26
  br i1 %27, label %28, label %51

28:                                               ; preds = %23, %15
  %29 = sext i32 %18 to i64
  %30 = getelementptr inbounds i32, ptr %0, i64 %29
  %31 = load i32, ptr %30, align 4
  %32 = icmp sgt i32 %21, %31
  %33 = sext i32 %17 to i64
  %34 = getelementptr inbounds i32, ptr %0, i64 %33
  %35 = tail call i32 @llvm.smax.i32(i32 %21, i32 %31)
  %36 = select i1 %32, i32 %16, i32 %18
  store i32 %35, ptr %34, align 4
  %37 = shl nsw i32 %36, 1
  %38 = icmp slt i32 %37, %1
  br i1 %38, label %15, label %39, !llvm.loop !12

39:                                               ; preds = %28, %7
  %40 = phi i32 [ %14, %7 ], [ %36, %28 ]
  %41 = phi i32 [ %12, %7 ], [ %37, %28 ]
  %42 = icmp eq i32 %41, %1
  br i1 %42, label %43, label %51

43:                                               ; preds = %39
  %44 = sext i32 %41 to i64
  %45 = getelementptr inbounds i32, ptr %0, i64 %44
  %46 = load i32, ptr %45, align 4
  %47 = icmp slt i32 %10, %46
  br i1 %47, label %48, label %51

48:                                               ; preds = %43
  %49 = sext i32 %40 to i64
  %50 = getelementptr inbounds i32, ptr %0, i64 %49
  store i32 %46, ptr %50, align 4
  br label %51

51:                                               ; preds = %23, %39, %43, %48
  %52 = phi i32 [ %41, %48 ], [ %40, %43 ], [ %40, %39 ], [ %17, %23 ]
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i32, ptr %0, i64 %53
  store i32 %10, ptr %54, align 4
  %55 = add nsw i64 %8, -1
  %56 = icmp sgt i64 %8, 1
  br i1 %56, label %7, label %57, !llvm.loop !13

57:                                               ; preds = %51, %2
  %58 = icmp sgt i32 %1, 1
  br i1 %58, label %59, label %113

59:                                               ; preds = %57
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %61 = zext nneg i32 %1 to i64
  br label %62

62:                                               ; preds = %59, %107
  %63 = phi i64 [ %61, %59 ], [ %67, %107 ]
  %64 = load i32, ptr %60, align 4
  %65 = getelementptr inbounds nuw i32, ptr %0, i64 %63
  %66 = load i32, ptr %65, align 4
  store i32 %66, ptr %60, align 4
  %67 = add nsw i64 %63, -1
  %68 = icmp sgt i64 %63, 3
  br i1 %68, label %69, label %94

69:                                               ; preds = %62, %82
  %70 = phi i32 [ %91, %82 ], [ 2, %62 ]
  %71 = phi i32 [ %90, %82 ], [ 1, %62 ]
  %72 = or disjoint i32 %70, 1
  %73 = sext i32 %70 to i64
  %74 = getelementptr inbounds i32, ptr %0, i64 %73
  %75 = load i32, ptr %74, align 4
  %76 = icmp slt i32 %66, %75
  br i1 %76, label %82, label %77

77:                                               ; preds = %69
  %78 = sext i32 %72 to i64
  %79 = getelementptr inbounds i32, ptr %0, i64 %78
  %80 = load i32, ptr %79, align 4
  %81 = icmp slt i32 %66, %80
  br i1 %81, label %82, label %107

82:                                               ; preds = %77, %69
  %83 = sext i32 %72 to i64
  %84 = getelementptr inbounds i32, ptr %0, i64 %83
  %85 = load i32, ptr %84, align 4
  %86 = icmp sgt i32 %75, %85
  %87 = sext i32 %71 to i64
  %88 = getelementptr inbounds i32, ptr %0, i64 %87
  %89 = tail call i32 @llvm.smax.i32(i32 %75, i32 %85)
  %90 = select i1 %86, i32 %70, i32 %72
  store i32 %89, ptr %88, align 4
  %91 = shl nsw i32 %90, 1
  %92 = sext i32 %91 to i64
  %93 = icmp sgt i64 %67, %92
  br i1 %93, label %69, label %94, !llvm.loop !12

94:                                               ; preds = %82, %62
  %95 = phi i32 [ 1, %62 ], [ %90, %82 ]
  %96 = phi i32 [ 2, %62 ], [ %91, %82 ]
  %97 = zext i32 %96 to i64
  %98 = icmp eq i64 %67, %97
  br i1 %98, label %99, label %107

99:                                               ; preds = %94
  %100 = sext i32 %96 to i64
  %101 = getelementptr inbounds i32, ptr %0, i64 %100
  %102 = load i32, ptr %101, align 4
  %103 = icmp slt i32 %66, %102
  br i1 %103, label %104, label %107

104:                                              ; preds = %99
  %105 = sext i32 %95 to i64
  %106 = getelementptr inbounds i32, ptr %0, i64 %105
  store i32 %102, ptr %106, align 4
  br label %107

107:                                              ; preds = %77, %94, %99, %104
  %108 = phi i32 [ %96, %104 ], [ %95, %99 ], [ %95, %94 ], [ %71, %77 ]
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds i32, ptr %0, i64 %109
  store i32 %66, ptr %110, align 4
  %111 = getelementptr i32, ptr %0, i64 %63
  store i32 %64, ptr %111, align 4
  %112 = icmp sgt i64 %63, 2
  br i1 %112, label %62, label %113, !llvm.loop !14

113:                                              ; preds = %107, %57
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buildHeap_BottomUp(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp sgt i32 %1, 1
  br i1 %3, label %4, label %61

4:                                                ; preds = %2
  %5 = lshr i32 %1, 1
  %6 = zext nneg i32 %5 to i64
  br label %7

7:                                                ; preds = %4, %55
  %8 = phi i64 [ %6, %4 ], [ %59, %55 ]
  %9 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = shl nuw nsw i64 %8, 1
  %12 = trunc nuw i64 %11 to i32
  %13 = icmp sgt i32 %1, %12
  %14 = trunc nuw nsw i64 %8 to i32
  %15 = trunc nuw i64 %11 to i32
  br i1 %13, label %16, label %43

16:                                               ; preds = %7
  %17 = trunc nuw i64 %11 to i32
  %18 = trunc nuw nsw i64 %8 to i32
  br label %19

19:                                               ; preds = %16, %32
  %20 = phi i32 [ %41, %32 ], [ %17, %16 ]
  %21 = phi i32 [ %40, %32 ], [ %18, %16 ]
  %22 = or disjoint i32 %20, 1
  %23 = sext i32 %20 to i64
  %24 = getelementptr inbounds i32, ptr %0, i64 %23
  %25 = load i32, ptr %24, align 4
  %26 = icmp slt i32 %10, %25
  br i1 %26, label %32, label %27

27:                                               ; preds = %19
  %28 = sext i32 %22 to i64
  %29 = getelementptr inbounds i32, ptr %0, i64 %28
  %30 = load i32, ptr %29, align 4
  %31 = icmp slt i32 %10, %30
  br i1 %31, label %32, label %55

32:                                               ; preds = %27, %19
  %33 = sext i32 %22 to i64
  %34 = getelementptr inbounds i32, ptr %0, i64 %33
  %35 = load i32, ptr %34, align 4
  %36 = icmp sgt i32 %25, %35
  %37 = sext i32 %21 to i64
  %38 = getelementptr inbounds i32, ptr %0, i64 %37
  %39 = tail call i32 @llvm.smax.i32(i32 %25, i32 %35)
  %40 = select i1 %36, i32 %20, i32 %22
  store i32 %39, ptr %38, align 4
  %41 = shl nsw i32 %40, 1
  %42 = icmp slt i32 %41, %1
  br i1 %42, label %19, label %43, !llvm.loop !12

43:                                               ; preds = %32, %7
  %44 = phi i32 [ %14, %7 ], [ %40, %32 ]
  %45 = phi i32 [ %15, %7 ], [ %41, %32 ]
  %46 = icmp eq i32 %45, %1
  br i1 %46, label %47, label %55

47:                                               ; preds = %43
  %48 = sext i32 %45 to i64
  %49 = getelementptr inbounds i32, ptr %0, i64 %48
  %50 = load i32, ptr %49, align 4
  %51 = icmp slt i32 %10, %50
  br i1 %51, label %52, label %55

52:                                               ; preds = %47
  %53 = sext i32 %44 to i64
  %54 = getelementptr inbounds i32, ptr %0, i64 %53
  store i32 %50, ptr %54, align 4
  br label %55

55:                                               ; preds = %27, %43, %47, %52
  %56 = phi i32 [ %45, %52 ], [ %44, %47 ], [ %44, %43 ], [ %21, %27 ]
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds i32, ptr %0, i64 %57
  store i32 %10, ptr %58, align 4
  %59 = add nsw i64 %8, -1
  %60 = icmp sgt i64 %8, 1
  br i1 %60, label %7, label %61, !llvm.loop !13

61:                                               ; preds = %55, %2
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
  br i1 %12, label %13, label %37

13:                                               ; preds = %2, %26
  %14 = phi i32 [ %35, %26 ], [ 2, %2 ]
  %15 = phi i32 [ %34, %26 ], [ 1, %2 ]
  %16 = or disjoint i32 %14, 1
  %17 = sext i32 %14 to i64
  %18 = getelementptr inbounds i32, ptr %0, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = icmp slt i32 %11, %19
  br i1 %20, label %26, label %21

21:                                               ; preds = %13
  %22 = sext i32 %16 to i64
  %23 = getelementptr inbounds i32, ptr %0, i64 %22
  %24 = load i32, ptr %23, align 4
  %25 = icmp slt i32 %11, %24
  br i1 %25, label %26, label %49

26:                                               ; preds = %21, %13
  %27 = sext i32 %16 to i64
  %28 = getelementptr inbounds i32, ptr %0, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp sgt i32 %19, %29
  %31 = sext i32 %15 to i64
  %32 = getelementptr inbounds i32, ptr %0, i64 %31
  %33 = tail call i32 @llvm.smax.i32(i32 %19, i32 %29)
  %34 = select i1 %30, i32 %14, i32 %16
  store i32 %33, ptr %32, align 4
  %35 = shl nsw i32 %34, 1
  %36 = icmp slt i32 %35, %10
  br i1 %36, label %13, label %37, !llvm.loop !12

37:                                               ; preds = %26, %2
  %38 = phi i32 [ 1, %2 ], [ %34, %26 ]
  %39 = phi i32 [ 2, %2 ], [ %35, %26 ]
  %40 = icmp eq i32 %39, %10
  br i1 %40, label %41, label %49

41:                                               ; preds = %37
  %42 = sext i32 %39 to i64
  %43 = getelementptr inbounds i32, ptr %0, i64 %42
  %44 = load i32, ptr %43, align 4
  %45 = icmp slt i32 %11, %44
  br i1 %45, label %46, label %49

46:                                               ; preds = %41
  %47 = sext i32 %38 to i64
  %48 = getelementptr inbounds i32, ptr %0, i64 %47
  store i32 %44, ptr %48, align 4
  br label %49

49:                                               ; preds = %21, %37, %41, %46
  %50 = phi i32 [ %39, %46 ], [ %38, %41 ], [ %38, %37 ], [ %15, %21 ]
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i32, ptr %0, i64 %51
  store i32 %11, ptr %52, align 4
  ret i32 %4
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @restoreDown(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds i32, ptr %0, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = shl nsw i32 %1, 1
  %8 = icmp slt i32 %7, %2
  br i1 %8, label %9, label %33

9:                                                ; preds = %3, %22
  %10 = phi i32 [ %31, %22 ], [ %7, %3 ]
  %11 = phi i32 [ %30, %22 ], [ %1, %3 ]
  %12 = or disjoint i32 %10, 1
  %13 = sext i32 %10 to i64
  %14 = getelementptr inbounds i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %6, %15
  br i1 %16, label %22, label %17

17:                                               ; preds = %9
  %18 = sext i32 %12 to i64
  %19 = getelementptr inbounds i32, ptr %0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = icmp slt i32 %6, %20
  br i1 %21, label %22, label %45

22:                                               ; preds = %17, %9
  %23 = sext i32 %12 to i64
  %24 = getelementptr inbounds i32, ptr %0, i64 %23
  %25 = load i32, ptr %24, align 4
  %26 = icmp sgt i32 %15, %25
  %27 = sext i32 %11 to i64
  %28 = getelementptr inbounds i32, ptr %0, i64 %27
  %29 = tail call i32 @llvm.smax.i32(i32 %15, i32 %25)
  %30 = select i1 %26, i32 %10, i32 %12
  store i32 %29, ptr %28, align 4
  %31 = shl nsw i32 %30, 1
  %32 = icmp slt i32 %31, %2
  br i1 %32, label %9, label %33, !llvm.loop !12

33:                                               ; preds = %22, %3
  %34 = phi i32 [ %1, %3 ], [ %30, %22 ]
  %35 = phi i32 [ %7, %3 ], [ %31, %22 ]
  %36 = icmp eq i32 %35, %2
  br i1 %36, label %37, label %45

37:                                               ; preds = %33
  %38 = sext i32 %35 to i64
  %39 = getelementptr inbounds i32, ptr %0, i64 %38
  %40 = load i32, ptr %39, align 4
  %41 = icmp slt i32 %6, %40
  br i1 %41, label %42, label %45

42:                                               ; preds = %37
  %43 = sext i32 %34 to i64
  %44 = getelementptr inbounds i32, ptr %0, i64 %43
  store i32 %40, ptr %44, align 4
  br label %45

45:                                               ; preds = %17, %33, %37, %42
  %46 = phi i32 [ %35, %42 ], [ %34, %37 ], [ %34, %33 ], [ %11, %17 ]
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds i32, ptr %0, i64 %47
  store i32 %6, ptr %48, align 4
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
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !9, !10}
!12 = distinct !{!12, !9, !10}
!13 = distinct !{!13, !9, !10}
!14 = distinct !{!14, !9, !10}
