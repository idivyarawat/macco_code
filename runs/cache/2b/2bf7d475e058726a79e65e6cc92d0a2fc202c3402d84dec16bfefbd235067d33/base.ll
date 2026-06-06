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

3:                                                ; preds = %26, %0
  %4 = phi i64 [ 2, %0 ], [ %29, %26 ]
  %5 = getelementptr inbounds nuw i32, ptr %1, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = trunc nuw nsw i64 %4 to i32
  %8 = lshr i32 %7, 1
  %9 = zext nneg i32 %8 to i64
  %10 = getelementptr inbounds nuw i32, ptr %1, i64 %9
  %11 = load i32, ptr %10, align 4
  %12 = icmp slt i32 %11, %6
  br i1 %12, label %13, label %26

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

24:                                               ; preds = %13
  %25 = zext nneg i32 %15 to i64
  br label %26

26:                                               ; preds = %24, %3
  %27 = phi i64 [ %25, %24 ], [ %4, %3 ]
  %28 = getelementptr inbounds nuw i32, ptr %1, i64 %27
  store i32 %6, ptr %28, align 4
  %29 = add nuw nsw i64 %4, 1
  %30 = icmp eq i64 %29, 13
  br i1 %30, label %31, label %3, !llvm.loop !10

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 48
  br label %33

33:                                               ; preds = %71, %31
  %34 = phi i64 [ 6, %31 ], [ %75, %71 ]
  %35 = getelementptr inbounds nuw i32, ptr %2, i64 %34
  %36 = load i32, ptr %35, align 4
  %37 = trunc i64 %34 to i32
  %38 = shl i32 %37, 1
  %39 = icmp slt i32 %38, 12
  br i1 %39, label %40, label %61

40:                                               ; preds = %33, %53
  %41 = phi i32 [ %59, %53 ], [ %38, %33 ]
  %42 = phi i32 [ %58, %53 ], [ %37, %33 ]
  %43 = or disjoint i32 %41, 1
  %44 = sext i32 %41 to i64
  %45 = getelementptr inbounds i32, ptr %2, i64 %44
  %46 = load i32, ptr %45, align 8
  %47 = icmp slt i32 %36, %46
  %48 = sext i32 %43 to i64
  %49 = getelementptr inbounds i32, ptr %2, i64 %48
  %50 = load i32, ptr %49, align 4
  %51 = icmp slt i32 %36, %50
  %52 = select i1 %47, i1 true, i1 %51
  br i1 %52, label %53, label %71

53:                                               ; preds = %40
  %54 = icmp sgt i32 %46, %50
  %55 = sext i32 %42 to i64
  %56 = getelementptr inbounds i32, ptr %2, i64 %55
  %57 = tail call i32 @llvm.smax.i32(i32 %46, i32 %50)
  %58 = select i1 %54, i32 %41, i32 %43
  store i32 %57, ptr %56, align 4
  %59 = shl nsw i32 %58, 1
  %60 = icmp slt i32 %58, 6
  br i1 %60, label %40, label %61, !llvm.loop !11

61:                                               ; preds = %53, %33
  %62 = phi i32 [ %37, %33 ], [ %58, %53 ]
  %63 = phi i32 [ %38, %33 ], [ %59, %53 ]
  %64 = icmp eq i32 %63, 12
  br i1 %64, label %65, label %71

65:                                               ; preds = %61
  %66 = load i32, ptr %32, align 16
  %67 = icmp slt i32 %36, %66
  br i1 %67, label %68, label %71

68:                                               ; preds = %65
  %69 = sext i32 %62 to i64
  %70 = getelementptr inbounds i32, ptr %2, i64 %69
  store i32 %66, ptr %70, align 4
  br label %71

71:                                               ; preds = %40, %68, %65, %61
  %72 = phi i32 [ 12, %68 ], [ %62, %65 ], [ %62, %61 ], [ %42, %40 ]
  %73 = sext i32 %72 to i64
  %74 = getelementptr inbounds i32, ptr %2, i64 %73
  store i32 %36, ptr %74, align 4
  %75 = add nsw i64 %34, -1
  %76 = icmp samesign ugt i64 %34, 1
  br i1 %76, label %33, label %77, !llvm.loop !12

77:                                               ; preds = %71
  %78 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef 12)
  %79 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %80 = load i32, ptr %79, align 4
  %81 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %80)
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %83 = load i32, ptr %82, align 8
  %84 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %83)
  %85 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %86 = load i32, ptr %85, align 4
  %87 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %86)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %89 = load i32, ptr %88, align 16
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %89)
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %92 = load i32, ptr %91, align 4
  %93 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %92)
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %95 = load i32, ptr %94, align 8
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %95)
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %98 = load i32, ptr %97, align 4
  %99 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %98)
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %101 = load i32, ptr %100, align 16
  %102 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %101)
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %104 = load i32, ptr %103, align 4
  %105 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %104)
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %107 = load i32, ptr %106, align 8
  %108 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %107)
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %110 = load i32, ptr %109, align 4
  %111 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %110)
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %113 = load i32, ptr %112, align 16
  %114 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %113)
  %115 = tail call i32 @putchar(i32 10)
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef 12)
  %117 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %118 = load i32, ptr %117, align 4
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %118)
  %120 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %121 = load i32, ptr %120, align 8
  %122 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %121)
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %124 = load i32, ptr %123, align 4
  %125 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %124)
  %126 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %127 = load i32, ptr %126, align 16
  %128 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %127)
  %129 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %130 = load i32, ptr %129, align 4
  %131 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %130)
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %133 = load i32, ptr %132, align 8
  %134 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %133)
  %135 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %136 = load i32, ptr %135, align 4
  %137 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %136)
  %138 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %139 = load i32, ptr %138, align 16
  %140 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %139)
  %141 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %142 = load i32, ptr %141, align 4
  %143 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %142)
  %144 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %145 = load i32, ptr %144, align 8
  %146 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %145)
  %147 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %148 = load i32, ptr %147, align 4
  %149 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %148)
  %150 = load i32, ptr %32, align 16
  %151 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %150)
  %152 = tail call i32 @putchar(i32 10)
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
  br i1 %3, label %35, label %4

4:                                                ; preds = %2
  %5 = add nuw i32 %1, 1
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %4, %30
  %8 = phi i64 [ 2, %4 ], [ %33, %30 ]
  %9 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = trunc nuw nsw i64 %8 to i32
  %12 = lshr i32 %11, 1
  %13 = zext nneg i32 %12 to i64
  %14 = getelementptr inbounds nuw i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %15, %10
  br i1 %16, label %17, label %30

17:                                               ; preds = %7, %17
  %18 = phi i32 [ %26, %17 ], [ %15, %7 ]
  %19 = phi i32 [ %23, %17 ], [ %12, %7 ]
  %20 = phi i32 [ %19, %17 ], [ %11, %7 ]
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds i32, ptr %0, i64 %21
  store i32 %18, ptr %22, align 4
  %23 = lshr i32 %19, 1
  %24 = zext nneg i32 %23 to i64
  %25 = getelementptr inbounds nuw i32, ptr %0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = icmp slt i32 %26, %10
  br i1 %27, label %17, label %28, !llvm.loop !8

28:                                               ; preds = %17
  %29 = zext nneg i32 %19 to i64
  br label %30

30:                                               ; preds = %7, %28
  %31 = phi i64 [ %29, %28 ], [ %8, %7 ]
  %32 = getelementptr inbounds nuw i32, ptr %0, i64 %31
  store i32 %10, ptr %32, align 4
  %33 = add nuw nsw i64 %8, 1
  %34 = icmp eq i64 %33, %6
  br i1 %34, label %35, label %7, !llvm.loop !10

35:                                               ; preds = %30, %2
  ret void
}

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
  br i1 %18, label %19, label %12, !llvm.loop !13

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
  br i1 %10, label %11, label %24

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

22:                                               ; preds = %11
  %23 = sext i32 %13 to i64
  br label %24

24:                                               ; preds = %22, %2
  %25 = phi i64 [ %23, %22 ], [ %3, %2 ]
  %26 = getelementptr inbounds i32, ptr %0, i64 %25
  store i32 %5, ptr %26, align 4
  ret void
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
  call void @llvm.va_end.p0(ptr nonnull %2)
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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
