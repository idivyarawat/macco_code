; ModuleID = 'benchmarks\factorial.c'
source_filename = "benchmarks\\factorial.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@" = comdat any

$"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@" = comdat any

@"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@" = linkonce_odr dso_local unnamed_addr constant [48 x i8] c"Enter a number greater than or equal to zero : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"Factorial of %d is %ld\0A\00", comdat, align 1
@"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Sum of numbers from 1 to %d is %ld\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #9
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@")
  %3 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %4 = load i32, ptr %1, align 4
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %38, label %6

6:                                                ; preds = %0
  %7 = icmp ult i32 %4, 8
  br i1 %7, label %29, label %8

8:                                                ; preds = %6
  %9 = and i32 %4, -8
  %10 = and i32 %4, 7
  %11 = insertelement <4 x i32> poison, i32 %4, i64 0
  %12 = shufflevector <4 x i32> %11, <4 x i32> poison, <4 x i32> zeroinitializer
  %13 = add <4 x i32> %12, <i32 0, i32 -1, i32 -2, i32 -3>
  br label %14

14:                                               ; preds = %14, %8
  %15 = phi i32 [ 0, %8 ], [ %22, %14 ]
  %16 = phi <4 x i32> [ %13, %8 ], [ %23, %14 ]
  %17 = phi <4 x i32> [ splat (i32 1), %8 ], [ %20, %14 ]
  %18 = phi <4 x i32> [ splat (i32 1), %8 ], [ %21, %14 ]
  %19 = add <4 x i32> %16, splat (i32 -4)
  %20 = mul <4 x i32> %17, %16
  %21 = mul <4 x i32> %18, %19
  %22 = add nuw i32 %15, 8
  %23 = add <4 x i32> %16, splat (i32 -8)
  %24 = icmp eq i32 %22, %9
  br i1 %24, label %25, label %14, !llvm.loop !8

25:                                               ; preds = %14
  %26 = mul <4 x i32> %21, %20
  %27 = call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %26)
  %28 = icmp eq i32 %4, %9
  br i1 %28, label %38, label %29

29:                                               ; preds = %6, %25
  %30 = phi i32 [ %4, %6 ], [ %10, %25 ]
  %31 = phi i32 [ 1, %6 ], [ %27, %25 ]
  br label %32

32:                                               ; preds = %29, %32
  %33 = phi i32 [ %35, %32 ], [ %30, %29 ]
  %34 = phi i32 [ %36, %32 ], [ %31, %29 ]
  %35 = add nsw i32 %33, -1
  %36 = mul nsw i32 %34, %33
  %37 = icmp eq i32 %35, 0
  br i1 %37, label %38, label %32, !llvm.loop !11

38:                                               ; preds = %32, %25, %0
  %39 = phi i32 [ 1, %0 ], [ %27, %25 ], [ %36, %32 ]
  %40 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@", i32 noundef %4, i32 noundef %39)
  %41 = load i32, ptr %1, align 4
  %42 = icmp eq i32 %41, 1
  br i1 %42, label %56, label %43

43:                                               ; preds = %38
  %44 = add i32 %41, -1
  %45 = add i32 %41, -2
  %46 = mul i32 %44, %45
  %47 = zext i32 %45 to i33
  %48 = add i32 %41, -3
  %49 = zext i32 %48 to i33
  %50 = mul i33 %47, %49
  %51 = lshr i33 %50, 1
  %52 = trunc nuw i33 %51 to i32
  %53 = add i32 %41, 1
  %54 = add i32 %53, %46
  %55 = sub i32 %54, %52
  br label %56

56:                                               ; preds = %38, %43
  %57 = phi i32 [ 1, %38 ], [ %55, %43 ]
  %58 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@", i32 noundef %41, i32 noundef %57)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #9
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

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local i32 @factorial(i32 noundef %0) local_unnamed_addr #3 {
  %2 = icmp eq i32 %0, 0
  br i1 %2, label %35, label %3

3:                                                ; preds = %1
  %4 = icmp ult i32 %0, 8
  br i1 %4, label %26, label %5

5:                                                ; preds = %3
  %6 = and i32 %0, -8
  %7 = and i32 %0, 7
  %8 = insertelement <4 x i32> poison, i32 %0, i64 0
  %9 = shufflevector <4 x i32> %8, <4 x i32> poison, <4 x i32> zeroinitializer
  %10 = add <4 x i32> %9, <i32 0, i32 -1, i32 -2, i32 -3>
  br label %11

11:                                               ; preds = %11, %5
  %12 = phi i32 [ 0, %5 ], [ %19, %11 ]
  %13 = phi <4 x i32> [ %10, %5 ], [ %20, %11 ]
  %14 = phi <4 x i32> [ splat (i32 1), %5 ], [ %17, %11 ]
  %15 = phi <4 x i32> [ splat (i32 1), %5 ], [ %18, %11 ]
  %16 = add <4 x i32> %13, splat (i32 -4)
  %17 = mul <4 x i32> %13, %14
  %18 = mul <4 x i32> %16, %15
  %19 = add nuw i32 %12, 8
  %20 = add <4 x i32> %13, splat (i32 -8)
  %21 = icmp eq i32 %19, %6
  br i1 %21, label %22, label %11, !llvm.loop !12

22:                                               ; preds = %11
  %23 = mul <4 x i32> %18, %17
  %24 = tail call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %23)
  %25 = icmp eq i32 %0, %6
  br i1 %25, label %35, label %26

26:                                               ; preds = %3, %22
  %27 = phi i32 [ %0, %3 ], [ %7, %22 ]
  %28 = phi i32 [ 1, %3 ], [ %24, %22 ]
  br label %29

29:                                               ; preds = %26, %29
  %30 = phi i32 [ %32, %29 ], [ %27, %26 ]
  %31 = phi i32 [ %33, %29 ], [ %28, %26 ]
  %32 = add nsw i32 %30, -1
  %33 = mul nsw i32 %30, %31
  %34 = icmp eq i32 %32, 0
  br i1 %34, label %35, label %29, !llvm.loop !13

35:                                               ; preds = %29, %22, %1
  %36 = phi i32 [ 1, %1 ], [ %24, %22 ], [ %33, %29 ]
  ret i32 %36
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @sum(i32 noundef %0) local_unnamed_addr #4 {
  %2 = icmp eq i32 %0, 1
  br i1 %2, label %16, label %3

3:                                                ; preds = %1
  %4 = add i32 %0, -1
  %5 = add i32 %0, -2
  %6 = mul i32 %4, %5
  %7 = add i32 %0, %6
  %8 = zext i32 %5 to i33
  %9 = add i32 %0, -3
  %10 = zext i32 %9 to i33
  %11 = mul i33 %8, %10
  %12 = lshr i33 %11, 1
  %13 = trunc nuw i33 %12 to i32
  %14 = sub i32 %7, %13
  %15 = add nsw i32 %14, 1
  br label %16

16:                                               ; preds = %3, %1
  %17 = phi i32 [ 1, %1 ], [ %15, %3 ]
  ret i32 %17
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #6 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.mul.v4i32(<4 x i32>) #8

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\factorial.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.isvectorized", i32 1}
!10 = !{!"llvm.loop.unroll.runtime.disable"}
!11 = distinct !{!11, !10, !9}
!12 = distinct !{!12, !9, !10}
!13 = distinct !{!13, !10, !9}
