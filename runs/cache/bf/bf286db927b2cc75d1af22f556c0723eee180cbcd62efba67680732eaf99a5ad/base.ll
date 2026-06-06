; ModuleID = 'benchmarks\heap.c'
source_filename = "benchmarks\\heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" = comdat any

$"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the value to be inserted : \00", comdat, align 1
@"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Maximum value is %d\0A\00", comdat, align 1
@"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap size = %d\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [9 x i8] c"1.Insert\00", align 1
@str.1 = private unnamed_addr constant [14 x i8] c"2.Delete root\00", align 1
@str.2 = private unnamed_addr constant [10 x i8] c"3.Display\00", align 1
@str.3 = private unnamed_addr constant [7 x i8] c"4.Exit\00", align 1
@str.4 = private unnamed_addr constant [15 x i8] c"Heap is empty \00", align 1
@str.5 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.6 = private unnamed_addr constant [14 x i8] c"Heap is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [50 x i32], align 16
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 200, ptr nonnull %1) #9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #9
  store i32 99999, ptr %1, align 16
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4
  br label %5

5:                                                ; preds = %47, %0
  %6 = phi i32 [ 0, %0 ], [ %48, %47 ]
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %6, 1
  %9 = add nuw i32 %6, 1
  %10 = zext i32 %9 to i64
  %11 = icmp eq i32 %6, 0
  br label %12

12:                                               ; preds = %114, %5
  %13 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %17 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %18 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %19 = load i32, ptr %2, align 4
  switch i32 %19, label %115 [
    i32 4, label %117
    i32 1, label %20
    i32 2, label %49
    i32 3, label %100
  ]

20:                                               ; preds = %12
  %21 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@")
  %22 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %23 = load i32, ptr %3, align 4
  %24 = add nsw i32 %6, 1
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds i32, ptr %1, i64 %25
  store i32 %23, ptr %26, align 4
  %27 = sdiv i32 %24, 2
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds i32, ptr %1, i64 %28
  %30 = load i32, ptr %29, align 4
  %31 = icmp slt i32 %30, %23
  br i1 %31, label %32, label %43

32:                                               ; preds = %20, %32
  %33 = phi i32 [ %41, %32 ], [ %30, %20 ]
  %34 = phi i32 [ %38, %32 ], [ %27, %20 ]
  %35 = phi i32 [ %34, %32 ], [ %24, %20 ]
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds i32, ptr %1, i64 %36
  store i32 %33, ptr %37, align 4
  %38 = sdiv i32 %34, 2
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i32, ptr %1, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = icmp slt i32 %41, %23
  br i1 %42, label %32, label %43, !llvm.loop !8

43:                                               ; preds = %32, %20
  %44 = phi i32 [ %24, %20 ], [ %34, %32 ]
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds i32, ptr %1, i64 %45
  store i32 %23, ptr %46, align 4
  br label %47

47:                                               ; preds = %43, %95
  %48 = phi i32 [ %57, %95 ], [ %24, %43 ]
  br label %5, !llvm.loop !11

49:                                               ; preds = %12
  br i1 %11, label %50, label %52

50:                                               ; preds = %49
  %51 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %114

52:                                               ; preds = %49
  %53 = load i32, ptr %4, align 4
  %54 = sext i32 %6 to i64
  %55 = getelementptr inbounds i32, ptr %1, i64 %54
  %56 = load i32, ptr %55, align 4
  store i32 %56, ptr %4, align 4
  %57 = add nsw i32 %6, -1
  %58 = icmp sgt i32 %6, 3
  br i1 %58, label %59, label %83

59:                                               ; preds = %52, %72
  %60 = phi i32 [ %81, %72 ], [ 2, %52 ]
  %61 = phi i32 [ %80, %72 ], [ 1, %52 ]
  %62 = or disjoint i32 %60, 1
  %63 = sext i32 %60 to i64
  %64 = getelementptr inbounds i32, ptr %1, i64 %63
  %65 = load i32, ptr %64, align 8
  %66 = icmp slt i32 %56, %65
  br i1 %66, label %72, label %67

67:                                               ; preds = %59
  %68 = sext i32 %62 to i64
  %69 = getelementptr inbounds i32, ptr %1, i64 %68
  %70 = load i32, ptr %69, align 4
  %71 = icmp slt i32 %56, %70
  br i1 %71, label %72, label %95

72:                                               ; preds = %67, %59
  %73 = sext i32 %62 to i64
  %74 = getelementptr inbounds i32, ptr %1, i64 %73
  %75 = load i32, ptr %74, align 4
  %76 = icmp sgt i32 %65, %75
  %77 = sext i32 %61 to i64
  %78 = getelementptr inbounds i32, ptr %1, i64 %77
  %79 = call i32 @llvm.smax.i32(i32 %65, i32 %75)
  %80 = select i1 %76, i32 %60, i32 %62
  store i32 %79, ptr %78, align 4
  %81 = shl nsw i32 %80, 1
  %82 = icmp slt i32 %81, %57
  br i1 %82, label %59, label %83, !llvm.loop !12

83:                                               ; preds = %72, %52
  %84 = phi i32 [ 1, %52 ], [ %80, %72 ]
  %85 = phi i32 [ 2, %52 ], [ %81, %72 ]
  %86 = icmp eq i32 %85, %57
  br i1 %86, label %87, label %95

87:                                               ; preds = %83
  %88 = sext i32 %85 to i64
  %89 = getelementptr inbounds i32, ptr %1, i64 %88
  %90 = load i32, ptr %89, align 4
  %91 = icmp slt i32 %56, %90
  br i1 %91, label %92, label %95

92:                                               ; preds = %87
  %93 = sext i32 %84 to i64
  %94 = getelementptr inbounds i32, ptr %1, i64 %93
  store i32 %90, ptr %94, align 4
  br label %95

95:                                               ; preds = %67, %83, %87, %92
  %96 = phi i32 [ %85, %92 ], [ %84, %87 ], [ %84, %83 ], [ %61, %67 ]
  %97 = sext i32 %96 to i64
  %98 = getelementptr inbounds i32, ptr %1, i64 %97
  store i32 %56, ptr %98, align 4
  store i32 %53, ptr %3, align 4
  %99 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@", i32 noundef %53)
  br label %47

100:                                              ; preds = %12
  br i1 %7, label %101, label %103

101:                                              ; preds = %100
  %102 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %114

103:                                              ; preds = %100
  %104 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %6)
  br i1 %8, label %112, label %105

105:                                              ; preds = %103, %105
  %106 = phi i64 [ %110, %105 ], [ 1, %103 ]
  %107 = getelementptr inbounds nuw i32, ptr %1, i64 %106
  %108 = load i32, ptr %107, align 4
  %109 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %108)
  %110 = add nuw nsw i64 %106, 1
  %111 = icmp eq i64 %110, %10
  br i1 %111, label %112, label %105, !llvm.loop !13

112:                                              ; preds = %105, %103
  %113 = call i32 @putchar(i32 10)
  br label %114

114:                                              ; preds = %112, %101, %50, %115
  br label %12, !llvm.loop !11

115:                                              ; preds = %12
  %116 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  br label %114

117:                                              ; preds = %12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #9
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
define dso_local void @insert(i32 noundef %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2) local_unnamed_addr #3 {
  %4 = load i32, ptr %2, align 4
  %5 = add nsw i32 %4, 1
  store i32 %5, ptr %2, align 4
  %6 = sext i32 %5 to i64
  %7 = getelementptr inbounds i32, ptr %1, i64 %6
  store i32 %0, ptr %7, align 4
  %8 = load i32, ptr %2, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds i32, ptr %1, i64 %9
  %11 = load i32, ptr %10, align 4
  %12 = sdiv i32 %8, 2
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds i32, ptr %1, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %15, %11
  br i1 %16, label %17, label %28

17:                                               ; preds = %3, %17
  %18 = phi i32 [ %26, %17 ], [ %15, %3 ]
  %19 = phi i32 [ %23, %17 ], [ %12, %3 ]
  %20 = phi i32 [ %19, %17 ], [ %8, %3 ]
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds i32, ptr %1, i64 %21
  store i32 %18, ptr %22, align 4
  %23 = sdiv i32 %19, 2
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds i32, ptr %1, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = icmp slt i32 %26, %11
  br i1 %27, label %17, label %28, !llvm.loop !8

28:                                               ; preds = %17, %3
  %29 = phi i32 [ %8, %3 ], [ %19, %17 ]
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds i32, ptr %1, i64 %30
  store i32 %11, ptr %31, align 4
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

; Function Attrs: nounwind uwtable
define dso_local void @display(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i32 %1, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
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

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #7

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
!1 = !DIFile(filename: "benchmarks\\heap.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !9, !10}
!13 = distinct !{!13, !9, !10}
