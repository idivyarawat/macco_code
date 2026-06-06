; ModuleID = 'benchmarks\build-heap.c'
source_filename = "benchmarks\\build-heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

$"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@__const.main.a2 = private unnamed_addr constant [13 x i32] [i32 99999, i32 20, i32 33, i32 15, i32 6, i32 40, i32 60, i32 45, i32 16, i32 75, i32 10, i32 80, i32 12], align 16
@"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap size = %d\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [14 x i8] c"Heap is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [13 x i32], align 16
  %2 = alloca [13 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 52, ptr nonnull %1) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(52) %1, ptr noundef nonnull align 16 dereferenceable(52) @__const.main.a2, i64 52, i1 false)
  call void @llvm.lifetime.start.p0(i64 52, ptr nonnull %2) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(52) %2, ptr noundef nonnull align 16 dereferenceable(52) @__const.main.a2, i64 52, i1 false)
  br label %3

3:                                                ; preds = %24, %0
  %4 = phi i64 [ 2, %0 ], [ %28, %24 ]
  %5 = getelementptr inbounds nuw i32, ptr %1, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = trunc nuw nsw i64 %4 to i32
  %8 = lshr i32 %7, 1
  %9 = zext nneg i32 %8 to i64
  %10 = getelementptr inbounds nuw i32, ptr %1, i64 %9
  %11 = load i32, ptr %10, align 4
  %12 = icmp slt i32 %11, %6
  br i1 %12, label %13, label %24

13:                                               ; preds = %3, %13
  %14 = phi i32 [ %22, %13 ], [ %11, %3 ]
  %15 = phi i32 [ %19, %13 ], [ %8, %3 ]
  %16 = phi i32 [ %15, %13 ], [ %7, %3 ]
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i32, ptr %1, i64 %17
  store i32 %14, ptr %18, align 4
  %19 = lshr i32 %15, 1
  %20 = zext nneg i32 %19 to i64
  %21 = getelementptr inbounds nuw i32, ptr %1, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = icmp slt i32 %22, %6
  br i1 %23, label %13, label %24, !llvm.loop !8

24:                                               ; preds = %13, %3
  %25 = phi i32 [ %7, %3 ], [ %15, %13 ]
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds i32, ptr %1, i64 %26
  store i32 %6, ptr %27, align 4
  %28 = add nuw nsw i64 %4, 1
  %29 = icmp eq i64 %28, 13
  br i1 %29, label %30, label %3, !llvm.loop !11

30:                                               ; preds = %24, %74
  %31 = phi i64 [ %78, %74 ], [ 6, %24 ]
  %32 = getelementptr inbounds nuw i32, ptr %2, i64 %31
  %33 = load i32, ptr %32, align 4
  %34 = trunc i64 %31 to i32
  %35 = shl i32 %34, 1
  %36 = icmp slt i32 %35, 12
  %37 = trunc nuw nsw i64 %31 to i32
  br i1 %36, label %38, label %62

38:                                               ; preds = %30, %51
  %39 = phi i32 [ %60, %51 ], [ %35, %30 ]
  %40 = phi i32 [ %59, %51 ], [ %37, %30 ]
  %41 = or disjoint i32 %39, 1
  %42 = sext i32 %39 to i64
  %43 = getelementptr inbounds i32, ptr %2, i64 %42
  %44 = load i32, ptr %43, align 8
  %45 = icmp slt i32 %33, %44
  br i1 %45, label %51, label %46

46:                                               ; preds = %38
  %47 = sext i32 %41 to i64
  %48 = getelementptr inbounds i32, ptr %2, i64 %47
  %49 = load i32, ptr %48, align 4
  %50 = icmp slt i32 %33, %49
  br i1 %50, label %51, label %74

51:                                               ; preds = %46, %38
  %52 = sext i32 %41 to i64
  %53 = getelementptr inbounds i32, ptr %2, i64 %52
  %54 = load i32, ptr %53, align 4
  %55 = icmp sgt i32 %44, %54
  %56 = sext i32 %40 to i64
  %57 = getelementptr inbounds i32, ptr %2, i64 %56
  %58 = tail call i32 @llvm.smax.i32(i32 %44, i32 %54)
  %59 = select i1 %55, i32 %39, i32 %41
  store i32 %58, ptr %57, align 4
  %60 = shl nsw i32 %59, 1
  %61 = icmp slt i32 %59, 6
  br i1 %61, label %38, label %62, !llvm.loop !12

62:                                               ; preds = %51, %30
  %63 = phi i32 [ %37, %30 ], [ %59, %51 ]
  %64 = phi i32 [ %35, %30 ], [ %60, %51 ]
  %65 = icmp eq i32 %64, 12
  br i1 %65, label %66, label %74

66:                                               ; preds = %62
  %67 = zext nneg i32 %64 to i64
  %68 = getelementptr inbounds nuw i32, ptr %2, i64 %67
  %69 = load i32, ptr %68, align 4
  %70 = icmp slt i32 %33, %69
  br i1 %70, label %71, label %74

71:                                               ; preds = %66
  %72 = sext i32 %63 to i64
  %73 = getelementptr inbounds i32, ptr %2, i64 %72
  store i32 %69, ptr %73, align 4
  br label %74

74:                                               ; preds = %46, %62, %66, %71
  %75 = phi i32 [ %64, %71 ], [ %63, %66 ], [ %63, %62 ], [ %40, %46 ]
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i32, ptr %2, i64 %76
  store i32 %33, ptr %77, align 4
  %78 = add nsw i64 %31, -1
  %79 = icmp samesign ugt i64 %31, 1
  br i1 %79, label %30, label %80, !llvm.loop !13

80:                                               ; preds = %74
  %81 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef 12)
  br label %82

82:                                               ; preds = %82, %80
  %83 = phi i64 [ 1, %80 ], [ %87, %82 ]
  %84 = getelementptr inbounds nuw i32, ptr %1, i64 %83
  %85 = load i32, ptr %84, align 4
  %86 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %85)
  %87 = add nuw nsw i64 %83, 1
  %88 = icmp eq i64 %87, 13
  br i1 %88, label %89, label %82, !llvm.loop !14

89:                                               ; preds = %82
  %90 = tail call i32 @putchar(i32 10)
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef 12)
  br label %92

92:                                               ; preds = %92, %89
  %93 = phi i64 [ 1, %89 ], [ %97, %92 ]
  %94 = getelementptr inbounds nuw i32, ptr %2, i64 %93
  %95 = load i32, ptr %94, align 4
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %95)
  %97 = add nuw nsw i64 %93, 1
  %98 = icmp eq i64 %97, 13
  br i1 %98, label %99, label %92, !llvm.loop !14

99:                                               ; preds = %92
  %100 = tail call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 52, ptr nonnull %2) #10
  call void @llvm.lifetime.end.p0(i64 52, ptr nonnull %1) #10
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buildHeap_TopDown(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp slt i32 %1, 2
  br i1 %3, label %37, label %4

4:                                                ; preds = %2
  %5 = add nuw i32 %1, 1
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %4, %31
  %8 = phi i64 [ 2, %4 ], [ %35, %31 ]
  %9 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = trunc nuw nsw i64 %8 to i32
  %12 = lshr i32 %11, 1
  %13 = zext nneg i32 %12 to i64
  %14 = getelementptr inbounds nuw i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %15, %10
  %17 = trunc nuw nsw i64 %8 to i32
  br i1 %16, label %18, label %31

18:                                               ; preds = %7
  %19 = trunc nuw nsw i64 %8 to i32
  br label %20

20:                                               ; preds = %18, %20
  %21 = phi i32 [ %29, %20 ], [ %15, %18 ]
  %22 = phi i32 [ %26, %20 ], [ %12, %18 ]
  %23 = phi i32 [ %22, %20 ], [ %19, %18 ]
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  store i32 %21, ptr %25, align 4
  %26 = lshr i32 %22, 1
  %27 = zext nneg i32 %26 to i64
  %28 = getelementptr inbounds nuw i32, ptr %0, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp slt i32 %29, %10
  br i1 %30, label %20, label %31, !llvm.loop !8

31:                                               ; preds = %20, %7
  %32 = phi i32 [ %17, %7 ], [ %22, %20 ]
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds i32, ptr %0, i64 %33
  store i32 %10, ptr %34, align 4
  %35 = add nuw nsw i64 %8, 1
  %36 = icmp eq i64 %35, %6
  br i1 %36, label %37, label %7, !llvm.loop !11

37:                                               ; preds = %31, %2
  ret void
}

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

; Function Attrs: nounwind uwtable
define dso_local void @display(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i32 %1, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %21

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %1)
  %8 = icmp slt i32 %1, 1
  br i1 %8, label %19, label %9

9:                                                ; preds = %6
  %10 = add nuw i32 %1, 1
  %11 = zext i32 %10 to i64
  br label %12

12:                                               ; preds = %9, %12
  %13 = phi i64 [ 1, %9 ], [ %17, %12 ]
  %14 = getelementptr inbounds nuw i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %15)
  %17 = add nuw nsw i64 %13, 1
  %18 = icmp eq i64 %17, %11
  br i1 %18, label %19, label %12, !llvm.loop !14

19:                                               ; preds = %12, %6
  %20 = tail call i32 @putchar(i32 10)
  br label %21

21:                                               ; preds = %19, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @restoreUp(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = sext i32 %1 to i64
  %4 = getelementptr inbounds i32, ptr %0, i64 %3
  %5 = load i32, ptr %4, align 4
  %6 = sdiv i32 %1, 2
  %7 = sext i32 %6 to i64
  %8 = getelementptr inbounds i32, ptr %0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = icmp slt i32 %9, %5
  br i1 %10, label %11, label %22

11:                                               ; preds = %2, %11
  %12 = phi i32 [ %20, %11 ], [ %9, %2 ]
  %13 = phi i32 [ %17, %11 ], [ %6, %2 ]
  %14 = phi i32 [ %13, %11 ], [ %1, %2 ]
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds i32, ptr %0, i64 %15
  store i32 %12, ptr %16, align 4
  %17 = sdiv i32 %13, 2
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds i32, ptr %0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = icmp slt i32 %20, %5
  br i1 %21, label %11, label %22, !llvm.loop !8

22:                                               ; preds = %11, %2
  %23 = phi i32 [ %1, %2 ], [ %13, %11 ]
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  store i32 %5, ptr %25, align 4
  ret void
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

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #4 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #10
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #10
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #6 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #7

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree nounwind }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\build-heap.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
