; ModuleID = 'benchmarks\factorial-tail-recursive.c'
source_filename = "benchmarks\\factorial-tail-recursive.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@" = comdat any

@"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Enter a number : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"Factorial of %d is %ld\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [33 x i8] c"No factorial for negative number\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #9
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@")
  %3 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %4 = load i32, ptr %1, align 4
  %5 = icmp slt i32 %4, 0
  br i1 %5, label %6, label %9

6:                                                ; preds = %0
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %8 = load i32, ptr %1, align 4
  br label %9

9:                                                ; preds = %6, %0
  %10 = phi i32 [ %8, %6 ], [ %4, %0 ]
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %44, label %12

12:                                               ; preds = %9
  %13 = icmp ult i32 %10, 8
  br i1 %13, label %35, label %14

14:                                               ; preds = %12
  %15 = and i32 %10, -8
  %16 = and i32 %10, 7
  %17 = insertelement <4 x i32> poison, i32 %10, i64 0
  %18 = shufflevector <4 x i32> %17, <4 x i32> poison, <4 x i32> zeroinitializer
  %19 = add <4 x i32> %18, <i32 0, i32 -1, i32 -2, i32 -3>
  br label %20

20:                                               ; preds = %20, %14
  %21 = phi i32 [ 0, %14 ], [ %28, %20 ]
  %22 = phi <4 x i32> [ splat (i32 1), %14 ], [ %26, %20 ]
  %23 = phi <4 x i32> [ splat (i32 1), %14 ], [ %27, %20 ]
  %24 = phi <4 x i32> [ %19, %14 ], [ %29, %20 ]
  %25 = add <4 x i32> %24, splat (i32 -4)
  %26 = mul <4 x i32> %24, %22
  %27 = mul <4 x i32> %25, %23
  %28 = add nuw i32 %21, 8
  %29 = add <4 x i32> %24, splat (i32 -8)
  %30 = icmp eq i32 %28, %15
  br i1 %30, label %31, label %20, !llvm.loop !8

31:                                               ; preds = %20
  %32 = mul <4 x i32> %27, %26
  %33 = call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %32)
  %34 = icmp eq i32 %10, %15
  br i1 %34, label %44, label %35

35:                                               ; preds = %12, %31
  %36 = phi i32 [ 1, %12 ], [ %33, %31 ]
  %37 = phi i32 [ %10, %12 ], [ %16, %31 ]
  br label %38

38:                                               ; preds = %35, %38
  %39 = phi i32 [ %41, %38 ], [ %36, %35 ]
  %40 = phi i32 [ %42, %38 ], [ %37, %35 ]
  %41 = mul nsw i32 %40, %39
  %42 = add nsw i32 %40, -1
  %43 = icmp eq i32 %42, 0
  br i1 %43, label %44, label %38, !llvm.loop !11

44:                                               ; preds = %38, %31, %9
  %45 = phi i32 [ 1, %9 ], [ %33, %31 ], [ %41, %38 ]
  %46 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@", i32 noundef %10, i32 noundef %45)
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
define dso_local i32 @TailRecursiveFact(i32 noundef %0) local_unnamed_addr #3 {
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
  %13 = phi <4 x i32> [ splat (i32 1), %5 ], [ %17, %11 ]
  %14 = phi <4 x i32> [ splat (i32 1), %5 ], [ %18, %11 ]
  %15 = phi <4 x i32> [ %10, %5 ], [ %20, %11 ]
  %16 = add <4 x i32> %15, splat (i32 -4)
  %17 = mul <4 x i32> %15, %13
  %18 = mul <4 x i32> %16, %14
  %19 = add nuw i32 %12, 8
  %20 = add <4 x i32> %15, splat (i32 -8)
  %21 = icmp eq i32 %19, %6
  br i1 %21, label %22, label %11, !llvm.loop !12

22:                                               ; preds = %11
  %23 = mul <4 x i32> %18, %17
  %24 = tail call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %23)
  %25 = icmp eq i32 %0, %6
  br i1 %25, label %35, label %26

26:                                               ; preds = %3, %22
  %27 = phi i32 [ 1, %3 ], [ %24, %22 ]
  %28 = phi i32 [ %0, %3 ], [ %7, %22 ]
  br label %29

29:                                               ; preds = %26, %29
  %30 = phi i32 [ %32, %29 ], [ %27, %26 ]
  %31 = phi i32 [ %33, %29 ], [ %28, %26 ]
  %32 = mul nsw i32 %31, %30
  %33 = add nsw i32 %31, -1
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %35, label %29, !llvm.loop !13

35:                                               ; preds = %29, %22, %1
  %36 = phi i32 [ 1, %1 ], [ %24, %22 ], [ %32, %29 ]
  ret i32 %36
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local i32 @TRfact(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp eq i32 %0, 0
  br i1 %3, label %37, label %4

4:                                                ; preds = %2
  %5 = icmp ult i32 %0, 8
  br i1 %5, label %28, label %6

6:                                                ; preds = %4
  %7 = and i32 %0, -8
  %8 = and i32 %0, 7
  %9 = insertelement <4 x i32> <i32 poison, i32 1, i32 1, i32 1>, i32 %1, i64 0
  %10 = insertelement <4 x i32> poison, i32 %0, i64 0
  %11 = shufflevector <4 x i32> %10, <4 x i32> poison, <4 x i32> zeroinitializer
  %12 = add <4 x i32> %11, <i32 0, i32 -1, i32 -2, i32 -3>
  br label %13

13:                                               ; preds = %13, %6
  %14 = phi i32 [ 0, %6 ], [ %21, %13 ]
  %15 = phi <4 x i32> [ %9, %6 ], [ %19, %13 ]
  %16 = phi <4 x i32> [ splat (i32 1), %6 ], [ %20, %13 ]
  %17 = phi <4 x i32> [ %12, %6 ], [ %22, %13 ]
  %18 = add <4 x i32> %17, splat (i32 -4)
  %19 = mul <4 x i32> %15, %17
  %20 = mul <4 x i32> %16, %18
  %21 = add nuw i32 %14, 8
  %22 = add <4 x i32> %17, splat (i32 -8)
  %23 = icmp eq i32 %21, %7
  br i1 %23, label %24, label %13, !llvm.loop !14

24:                                               ; preds = %13
  %25 = mul <4 x i32> %20, %19
  %26 = tail call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %25)
  %27 = icmp eq i32 %0, %7
  br i1 %27, label %37, label %28

28:                                               ; preds = %4, %24
  %29 = phi i32 [ %1, %4 ], [ %26, %24 ]
  %30 = phi i32 [ %0, %4 ], [ %8, %24 ]
  br label %31

31:                                               ; preds = %28, %31
  %32 = phi i32 [ %34, %31 ], [ %29, %28 ]
  %33 = phi i32 [ %35, %31 ], [ %30, %28 ]
  %34 = mul nsw i32 %32, %33
  %35 = add nsw i32 %33, -1
  %36 = icmp eq i32 %35, 0
  br i1 %36, label %37, label %31, !llvm.loop !15

37:                                               ; preds = %31, %24, %2
  %38 = phi i32 [ %1, %2 ], [ %26, %24 ], [ %34, %31 ]
  ret i32 %38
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
declare i32 @llvm.vector.reduce.mul.v4i32(<4 x i32>) #8

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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
!1 = !DIFile(filename: "benchmarks\\factorial-tail-recursive.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!14 = distinct !{!14, !9, !10}
!15 = distinct !{!15, !10, !9}
