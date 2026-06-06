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
  br label %11

11:                                               ; preds = %112, %5
  %12 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %13 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %16 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %17 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %18 = load i32, ptr %2, align 4
  switch i32 %18, label %113 [
    i32 4, label %115
    i32 1, label %19
    i32 2, label %49
    i32 3, label %98
  ]

19:                                               ; preds = %11
  %20 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@")
  %21 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %22 = load i32, ptr %3, align 4
  %23 = add nsw i32 %6, 1
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds i32, ptr %1, i64 %24
  store i32 %22, ptr %25, align 4
  %26 = sdiv i32 %23, 2
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds i32, ptr %1, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp slt i32 %29, %22
  br i1 %30, label %31, label %44

31:                                               ; preds = %19, %31
  %32 = phi i32 [ %40, %31 ], [ %29, %19 ]
  %33 = phi i32 [ %37, %31 ], [ %26, %19 ]
  %34 = phi i32 [ %33, %31 ], [ %23, %19 ]
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i32, ptr %1, i64 %35
  store i32 %32, ptr %36, align 4
  %37 = sdiv i32 %33, 2
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds i32, ptr %1, i64 %38
  %40 = load i32, ptr %39, align 4
  %41 = icmp slt i32 %40, %22
  br i1 %41, label %31, label %42, !llvm.loop !8

42:                                               ; preds = %31
  %43 = sext i32 %33 to i64
  br label %44

44:                                               ; preds = %19, %42
  %45 = phi i64 [ %43, %42 ], [ %24, %19 ]
  %46 = getelementptr inbounds i32, ptr %1, i64 %45
  store i32 %22, ptr %46, align 4
  br label %47

47:                                               ; preds = %44, %51, %93, %99
  %48 = phi i32 [ 0, %99 ], [ %58, %93 ], [ 0, %51 ], [ %23, %44 ]
  br label %5

49:                                               ; preds = %11
  %50 = icmp eq i32 %6, 0
  br i1 %50, label %51, label %53

51:                                               ; preds = %49
  %52 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %47

53:                                               ; preds = %49
  %54 = load i32, ptr %4, align 4
  %55 = sext i32 %6 to i64
  %56 = getelementptr inbounds i32, ptr %1, i64 %55
  %57 = load i32, ptr %56, align 4
  store i32 %57, ptr %4, align 4
  %58 = add nsw i32 %6, -1
  %59 = icmp sgt i32 %6, 3
  br i1 %59, label %60, label %81

60:                                               ; preds = %53, %73
  %61 = phi i32 [ %79, %73 ], [ 2, %53 ]
  %62 = phi i32 [ %78, %73 ], [ 1, %53 ]
  %63 = or disjoint i32 %61, 1
  %64 = sext i32 %61 to i64
  %65 = getelementptr inbounds i32, ptr %1, i64 %64
  %66 = load i32, ptr %65, align 8
  %67 = icmp slt i32 %57, %66
  %68 = sext i32 %63 to i64
  %69 = getelementptr inbounds i32, ptr %1, i64 %68
  %70 = load i32, ptr %69, align 4
  %71 = icmp slt i32 %57, %70
  %72 = select i1 %67, i1 true, i1 %71
  br i1 %72, label %73, label %93

73:                                               ; preds = %60
  %74 = icmp sgt i32 %66, %70
  %75 = sext i32 %62 to i64
  %76 = getelementptr inbounds i32, ptr %1, i64 %75
  %77 = call i32 @llvm.smax.i32(i32 %66, i32 %70)
  %78 = select i1 %74, i32 %61, i32 %63
  store i32 %77, ptr %76, align 4
  %79 = shl nsw i32 %78, 1
  %80 = icmp slt i32 %79, %58
  br i1 %80, label %60, label %81, !llvm.loop !10

81:                                               ; preds = %73, %53
  %82 = phi i32 [ 1, %53 ], [ %78, %73 ]
  %83 = phi i32 [ 2, %53 ], [ %79, %73 ]
  %84 = icmp eq i32 %83, %58
  br i1 %84, label %85, label %93

85:                                               ; preds = %81
  %86 = sext i32 %58 to i64
  %87 = getelementptr inbounds i32, ptr %1, i64 %86
  %88 = load i32, ptr %87, align 4
  %89 = icmp slt i32 %57, %88
  br i1 %89, label %90, label %93

90:                                               ; preds = %85
  %91 = sext i32 %82 to i64
  %92 = getelementptr inbounds i32, ptr %1, i64 %91
  store i32 %88, ptr %92, align 4
  br label %93

93:                                               ; preds = %60, %81, %85, %90
  %94 = phi i32 [ %58, %90 ], [ %82, %85 ], [ %82, %81 ], [ %62, %60 ]
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds i32, ptr %1, i64 %95
  store i32 %57, ptr %96, align 4
  store i32 %54, ptr %3, align 4
  %97 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@", i32 noundef %54)
  br label %47

98:                                               ; preds = %11
  br i1 %7, label %99, label %101

99:                                               ; preds = %98
  %100 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %47

101:                                              ; preds = %98
  %102 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %6)
  br i1 %8, label %110, label %103

103:                                              ; preds = %101, %103
  %104 = phi i64 [ %108, %103 ], [ 1, %101 ]
  %105 = getelementptr inbounds nuw i32, ptr %1, i64 %104
  %106 = load i32, ptr %105, align 4
  %107 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %106)
  %108 = add nuw nsw i64 %104, 1
  %109 = icmp eq i64 %108, %10
  br i1 %109, label %110, label %103, !llvm.loop !11

110:                                              ; preds = %103, %101
  %111 = call i32 @putchar(i32 10)
  br label %112

112:                                              ; preds = %110, %113
  br label %11

113:                                              ; preds = %11
  %114 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  br label %112

115:                                              ; preds = %11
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
  br i1 %16, label %17, label %30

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

28:                                               ; preds = %17
  %29 = sext i32 %19 to i64
  br label %30

30:                                               ; preds = %3, %28
  %31 = phi i64 [ %29, %28 ], [ %9, %3 ]
  %32 = getelementptr inbounds i32, ptr %1, i64 %31
  store i32 %11, ptr %32, align 4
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
  br i1 %33, label %13, label %34, !llvm.loop !10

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
  br i1 %18, label %19, label %12, !llvm.loop !11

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
  br i1 %29, label %9, label %30, !llvm.loop !10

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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
