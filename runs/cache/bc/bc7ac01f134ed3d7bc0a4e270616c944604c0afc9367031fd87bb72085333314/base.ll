; ModuleID = 'benchmarks\merge-sort-iterative.c'
source_filename = "benchmarks\\merge-sort-iterative.c"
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
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca [100 x i32], align 16
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %2) #9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #9
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %6 = load i32, ptr %3, align 4
  %7 = icmp sgt i32 %6, 0
  br i1 %7, label %8, label %18

8:                                                ; preds = %0, %8
  %9 = phi i64 [ %10, %8 ], [ 0, %0 ]
  %10 = add nuw nsw i64 %9, 1
  %11 = trunc nuw nsw i64 %10 to i32
  %12 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %11)
  %13 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %9
  %14 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %13)
  %15 = load i32, ptr %3, align 4
  %16 = sext i32 %15 to i64
  %17 = icmp slt i64 %10, %16
  br i1 %17, label %8, label %18, !llvm.loop !8

18:                                               ; preds = %8, %0
  %19 = phi i32 [ %6, %0 ], [ %15, %8 ]
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #9
  %20 = icmp sgt i32 %19, 1
  br i1 %20, label %21, label %25

21:                                               ; preds = %18, %21
  %22 = phi i32 [ %23, %21 ], [ 1, %18 ]
  call void @sortPass(ptr noundef nonnull %2, ptr noundef nonnull %1, i32 noundef %22, i32 noundef %19)
  %23 = shl nsw i32 %22, 1
  %24 = icmp slt i32 %23, %19
  br i1 %24, label %21, label %25, !llvm.loop !11

25:                                               ; preds = %21, %18
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #9
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %27 = load i32, ptr %3, align 4
  %28 = icmp sgt i32 %27, 0
  br i1 %28, label %29, label %38

29:                                               ; preds = %25, %29
  %30 = phi i64 [ %34, %29 ], [ 0, %25 ]
  %31 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %30
  %32 = load i32, ptr %31, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %32)
  %34 = add nuw nsw i64 %30, 1
  %35 = load i32, ptr %3, align 4
  %36 = sext i32 %35 to i64
  %37 = icmp slt i64 %34, %36
  br i1 %37, label %29, label %38, !llvm.loop !12

38:                                               ; preds = %29, %25
  %39 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #9
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %2) #9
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
define dso_local void @mergeSort(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = alloca [100 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %3) #9
  %4 = icmp sgt i32 %1, 1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2, %5
  %6 = phi i32 [ %7, %5 ], [ 1, %2 ]
  call void @sortPass(ptr noundef %0, ptr noundef nonnull %3, i32 noundef %6, i32 noundef %1)
  %7 = shl nsw i32 %6, 1
  %8 = icmp slt i32 %7, %1
  br i1 %8, label %5, label %9, !llvm.loop !11

9:                                                ; preds = %5, %2
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %3) #9
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @sortPass(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = icmp slt i32 %2, %3
  br i1 %5, label %6, label %8

6:                                                ; preds = %4
  %7 = icmp sgt i32 %2, 0
  br label %14

8:                                                ; preds = %81, %4
  %9 = phi i32 [ 0, %4 ], [ %18, %81 ]
  %10 = icmp slt i32 %9, %3
  br i1 %10, label %11, label %91

11:                                               ; preds = %8
  %12 = sext i32 %9 to i64
  %13 = sext i32 %3 to i64
  br label %84

14:                                               ; preds = %6, %81
  %15 = phi i32 [ %2, %6 ], [ %82, %81 ]
  %16 = phi i32 [ 0, %6 ], [ %18, %81 ]
  %17 = add nsw i32 %15, %2
  %18 = tail call i32 @llvm.smin.i32(i32 %17, i32 %3)
  br i1 %7, label %19, label %23

19:                                               ; preds = %14
  %20 = sext i32 %16 to i64
  br label %31

21:                                               ; preds = %31
  %22 = trunc nsw i64 %49 to i32
  br label %23

23:                                               ; preds = %21, %14
  %24 = phi i32 [ %16, %14 ], [ %45, %21 ]
  %25 = phi i32 [ %15, %14 ], [ %48, %21 ]
  %26 = phi i32 [ %16, %14 ], [ %22, %21 ]
  %27 = icmp slt i32 %24, %15
  br i1 %27, label %28, label %55

28:                                               ; preds = %23
  %29 = sext i32 %26 to i64
  %30 = sext i32 %24 to i64
  br label %61

31:                                               ; preds = %31, %19
  %32 = phi i64 [ %20, %19 ], [ %49, %31 ]
  %33 = phi i32 [ %15, %19 ], [ %48, %31 ]
  %34 = phi i32 [ %16, %19 ], [ %45, %31 ]
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i32, ptr %0, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = sext i32 %33 to i64
  %39 = getelementptr inbounds i32, ptr %0, i64 %38
  %40 = load i32, ptr %39, align 4
  %41 = icmp sle i32 %37, %40
  %42 = getelementptr inbounds i32, ptr %1, i64 %32
  %43 = tail call i32 @llvm.smin.i32(i32 %37, i32 %40)
  %44 = zext i1 %41 to i32
  %45 = add nsw i32 %34, %44
  %46 = xor i1 %41, true
  %47 = zext i1 %46 to i32
  %48 = add nsw i32 %33, %47
  store i32 %43, ptr %42, align 4
  %49 = add nsw i64 %32, 1
  %50 = icmp slt i32 %45, %15
  %51 = icmp slt i32 %48, %18
  %52 = select i1 %50, i1 %51, i1 false
  br i1 %52, label %31, label %21, !llvm.loop !13

53:                                               ; preds = %61
  %54 = trunc nsw i64 %67 to i32
  br label %55

55:                                               ; preds = %53, %23
  %56 = phi i32 [ %26, %23 ], [ %54, %53 ]
  %57 = icmp slt i32 %25, %18
  br i1 %57, label %58, label %81

58:                                               ; preds = %55
  %59 = sext i32 %56 to i64
  %60 = sext i32 %25 to i64
  br label %71

61:                                               ; preds = %61, %28
  %62 = phi i64 [ %30, %28 ], [ %64, %61 ]
  %63 = phi i64 [ %29, %28 ], [ %67, %61 ]
  %64 = add nsw i64 %62, 1
  %65 = getelementptr inbounds i32, ptr %0, i64 %62
  %66 = load i32, ptr %65, align 4
  %67 = add nsw i64 %63, 1
  %68 = getelementptr inbounds i32, ptr %1, i64 %63
  store i32 %66, ptr %68, align 4
  %69 = trunc i64 %64 to i32
  %70 = icmp eq i32 %15, %69
  br i1 %70, label %53, label %61, !llvm.loop !14

71:                                               ; preds = %71, %58
  %72 = phi i64 [ %60, %58 ], [ %74, %71 ]
  %73 = phi i64 [ %59, %58 ], [ %77, %71 ]
  %74 = add nsw i64 %72, 1
  %75 = getelementptr inbounds i32, ptr %0, i64 %72
  %76 = load i32, ptr %75, align 4
  %77 = add nsw i64 %73, 1
  %78 = getelementptr inbounds i32, ptr %1, i64 %73
  store i32 %76, ptr %78, align 4
  %79 = trunc i64 %74 to i32
  %80 = icmp eq i32 %18, %79
  br i1 %80, label %81, label %71, !llvm.loop !15

81:                                               ; preds = %71, %55
  %82 = add nsw i32 %18, %2
  %83 = icmp slt i32 %82, %3
  br i1 %83, label %14, label %8, !llvm.loop !16

84:                                               ; preds = %11, %84
  %85 = phi i64 [ %12, %11 ], [ %89, %84 ]
  %86 = getelementptr inbounds i32, ptr %0, i64 %85
  %87 = load i32, ptr %86, align 4
  %88 = getelementptr inbounds i32, ptr %1, i64 %85
  store i32 %87, ptr %88, align 4
  %89 = add nsw i64 %85, 1
  %90 = icmp eq i64 %89, %13
  br i1 %90, label %91, label %84, !llvm.loop !17

91:                                               ; preds = %84, %8
  %92 = icmp sgt i32 %3, 0
  br i1 %92, label %93, label %102

93:                                               ; preds = %91
  %94 = zext nneg i32 %3 to i64
  br label %95

95:                                               ; preds = %95, %93
  %96 = phi i64 [ 0, %93 ], [ %100, %95 ]
  %97 = getelementptr inbounds nuw i32, ptr %1, i64 %96
  %98 = load i32, ptr %97, align 4
  %99 = getelementptr inbounds nuw i32, ptr %0, i64 %96
  store i32 %98, ptr %99, align 4
  %100 = add nuw nsw i64 %96, 1
  %101 = icmp eq i64 %100, %94
  br i1 %101, label %102, label %95, !llvm.loop !18

102:                                              ; preds = %95, %91
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @merge(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #3 {
  %7 = icmp sle i32 %2, %3
  %8 = icmp sle i32 %4, %5
  %9 = and i1 %7, %8
  br i1 %9, label %10, label %14

10:                                               ; preds = %6
  %11 = sext i32 %2 to i64
  br label %23

12:                                               ; preds = %23
  %13 = trunc nsw i64 %41 to i32
  br label %14

14:                                               ; preds = %12, %6
  %15 = phi i32 [ %2, %6 ], [ %37, %12 ]
  %16 = phi i32 [ %4, %6 ], [ %40, %12 ]
  %17 = phi i32 [ %2, %6 ], [ %13, %12 ]
  %18 = icmp sgt i32 %15, %3
  br i1 %18, label %47, label %19

19:                                               ; preds = %14
  %20 = sext i32 %17 to i64
  %21 = sext i32 %15 to i64
  %22 = add i32 %3, 1
  br label %54

23:                                               ; preds = %10, %23
  %24 = phi i64 [ %11, %10 ], [ %41, %23 ]
  %25 = phi i32 [ %4, %10 ], [ %40, %23 ]
  %26 = phi i32 [ %2, %10 ], [ %37, %23 ]
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds i32, ptr %0, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = sext i32 %25 to i64
  %31 = getelementptr inbounds i32, ptr %0, i64 %30
  %32 = load i32, ptr %31, align 4
  %33 = icmp sle i32 %29, %32
  %34 = getelementptr inbounds i32, ptr %1, i64 %24
  %35 = tail call i32 @llvm.smin.i32(i32 %29, i32 %32)
  %36 = zext i1 %33 to i32
  %37 = add nsw i32 %26, %36
  %38 = xor i1 %33, true
  %39 = zext i1 %38 to i32
  %40 = add nsw i32 %25, %39
  store i32 %35, ptr %34, align 4
  %41 = add nsw i64 %24, 1
  %42 = icmp sle i32 %37, %3
  %43 = icmp sle i32 %40, %5
  %44 = select i1 %42, i1 %43, i1 false
  br i1 %44, label %23, label %12, !llvm.loop !13

45:                                               ; preds = %54
  %46 = trunc nsw i64 %60 to i32
  br label %47

47:                                               ; preds = %45, %14
  %48 = phi i32 [ %17, %14 ], [ %46, %45 ]
  %49 = icmp sgt i32 %16, %5
  br i1 %49, label %74, label %50

50:                                               ; preds = %47
  %51 = sext i32 %48 to i64
  %52 = sext i32 %16 to i64
  %53 = add i32 %5, 1
  br label %64

54:                                               ; preds = %19, %54
  %55 = phi i64 [ %21, %19 ], [ %57, %54 ]
  %56 = phi i64 [ %20, %19 ], [ %60, %54 ]
  %57 = add nsw i64 %55, 1
  %58 = getelementptr inbounds i32, ptr %0, i64 %55
  %59 = load i32, ptr %58, align 4
  %60 = add nsw i64 %56, 1
  %61 = getelementptr inbounds i32, ptr %1, i64 %56
  store i32 %59, ptr %61, align 4
  %62 = trunc i64 %57 to i32
  %63 = icmp eq i32 %22, %62
  br i1 %63, label %45, label %54, !llvm.loop !14

64:                                               ; preds = %50, %64
  %65 = phi i64 [ %52, %50 ], [ %67, %64 ]
  %66 = phi i64 [ %51, %50 ], [ %70, %64 ]
  %67 = add nsw i64 %65, 1
  %68 = getelementptr inbounds i32, ptr %0, i64 %65
  %69 = load i32, ptr %68, align 4
  %70 = add nsw i64 %66, 1
  %71 = getelementptr inbounds i32, ptr %1, i64 %66
  store i32 %69, ptr %71, align 4
  %72 = trunc i64 %67 to i32
  %73 = icmp eq i32 %53, %72
  br i1 %73, label %74, label %64, !llvm.loop !15

74:                                               ; preds = %64, %47
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @copy(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = icmp sgt i32 %2, 0
  br i1 %4, label %5, label %14

5:                                                ; preds = %3
  %6 = zext nneg i32 %2 to i64
  br label %7

7:                                                ; preds = %5, %7
  %8 = phi i64 [ 0, %5 ], [ %12, %7 ]
  %9 = getelementptr inbounds nuw i32, ptr %1, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  store i32 %10, ptr %11, align 4
  %12 = add nuw nsw i64 %8, 1
  %13 = icmp eq i64 %12, %6
  br i1 %13, label %14, label %7, !llvm.loop !18

14:                                               ; preds = %7, %3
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
declare i32 @llvm.smin.i32(i32, i32) #8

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
!1 = !DIFile(filename: "benchmarks\\merge-sort-iterative.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!15 = distinct !{!15, !9, !10}
!16 = distinct !{!16, !9, !10}
!17 = distinct !{!17, !9, !10}
!18 = distinct !{!18, !9, !10}
