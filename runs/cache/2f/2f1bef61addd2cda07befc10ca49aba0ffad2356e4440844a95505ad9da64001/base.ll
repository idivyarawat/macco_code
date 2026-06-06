; ModuleID = 'benchmarks\merge-sort-recursive.c'
source_filename = "benchmarks\\merge-sort-recursive.c"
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
  %1 = alloca i32, align 4
  %2 = alloca [100 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %2) #11
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %5 = load i32, ptr %1, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %17

7:                                                ; preds = %0, %7
  %8 = phi i64 [ %9, %7 ], [ 0, %0 ]
  %9 = add nuw nsw i64 %8, 1
  %10 = trunc nuw nsw i64 %9 to i32
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %8
  %13 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %12)
  %14 = load i32, ptr %1, align 4
  %15 = sext i32 %14 to i64
  %16 = icmp slt i64 %9, %15
  br i1 %16, label %7, label %17, !llvm.loop !8

17:                                               ; preds = %7, %0
  %18 = phi i32 [ %5, %0 ], [ %14, %7 ]
  %19 = add nsw i32 %18, -1
  call void @mergeSort(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %19)
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %21 = load i32, ptr %1, align 4
  %22 = icmp sgt i32 %21, 0
  br i1 %22, label %23, label %32

23:                                               ; preds = %17, %23
  %24 = phi i64 [ %28, %23 ], [ 0, %17 ]
  %25 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %26)
  %28 = add nuw nsw i64 %24, 1
  %29 = load i32, ptr %1, align 4
  %30 = sext i32 %29 to i64
  %31 = icmp slt i64 %28, %30
  br i1 %31, label %23, label %32, !llvm.loop !11

32:                                               ; preds = %23, %17
  %33 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #11
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #11
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #11
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: nofree nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @mergeSort(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = alloca [100 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %4) #11
  %5 = icmp eq i32 %1, %2
  br i1 %5, label %82, label %6

6:                                                ; preds = %3
  %7 = add nsw i32 %2, %1
  %8 = sdiv i32 %7, 2
  tail call void @mergeSort(ptr noundef %0, i32 noundef %1, i32 noundef %8)
  %9 = add nsw i32 %8, 1
  tail call void @mergeSort(ptr noundef %0, i32 noundef %9, i32 noundef %2)
  %10 = icmp sle i32 %1, %8
  %11 = icmp slt i32 %8, %2
  %12 = and i1 %10, %11
  br i1 %12, label %13, label %17

13:                                               ; preds = %6
  %14 = sext i32 %1 to i64
  br label %35

15:                                               ; preds = %35
  %16 = trunc nsw i64 %53 to i32
  br label %17

17:                                               ; preds = %15, %6
  %18 = phi i32 [ %1, %6 ], [ %49, %15 ]
  %19 = phi i32 [ %9, %6 ], [ %52, %15 ]
  %20 = phi i32 [ %1, %6 ], [ %16, %15 ]
  %21 = icmp sgt i32 %18, %8
  br i1 %21, label %57, label %22

22:                                               ; preds = %17
  %23 = sext i32 %20 to i64
  %24 = sext i32 %18 to i64
  %25 = shl nsw i64 %23, 2
  %26 = getelementptr i8, ptr %4, i64 %25
  %27 = shl nsw i64 %24, 2
  %28 = getelementptr i8, ptr %0, i64 %27
  %29 = sub i32 %8, %18
  %30 = zext i32 %29 to i64
  %31 = shl nuw nsw i64 %30, 2
  %32 = add nuw nsw i64 %31, 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %26, ptr noundef nonnull align 4 dereferenceable(1) %28, i64 %32, i1 false)
  %33 = add i32 %20, %29
  %34 = add i32 %33, 1
  br label %57

35:                                               ; preds = %35, %13
  %36 = phi i64 [ %14, %13 ], [ %53, %35 ]
  %37 = phi i32 [ %9, %13 ], [ %52, %35 ]
  %38 = phi i32 [ %1, %13 ], [ %49, %35 ]
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i32, ptr %0, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = sext i32 %37 to i64
  %43 = getelementptr inbounds i32, ptr %0, i64 %42
  %44 = load i32, ptr %43, align 4
  %45 = icmp sle i32 %41, %44
  %46 = getelementptr inbounds i32, ptr %4, i64 %36
  %47 = tail call i32 @llvm.smin.i32(i32 %41, i32 %44)
  %48 = zext i1 %45 to i32
  %49 = add nsw i32 %38, %48
  %50 = xor i1 %45, true
  %51 = zext i1 %50 to i32
  %52 = add nsw i32 %37, %51
  store i32 %47, ptr %46, align 4
  %53 = add nsw i64 %36, 1
  %54 = icmp sle i32 %49, %8
  %55 = icmp sle i32 %52, %2
  %56 = select i1 %54, i1 %55, i1 false
  br i1 %56, label %35, label %15, !llvm.loop !12

57:                                               ; preds = %22, %17
  %58 = phi i32 [ %20, %17 ], [ %34, %22 ]
  %59 = icmp sgt i32 %19, %2
  br i1 %59, label %71, label %60

60:                                               ; preds = %57
  %61 = sext i32 %58 to i64
  %62 = sext i32 %19 to i64
  %63 = shl nsw i64 %61, 2
  %64 = getelementptr i8, ptr %4, i64 %63
  %65 = shl nsw i64 %62, 2
  %66 = getelementptr i8, ptr %0, i64 %65
  %67 = sub i32 %2, %19
  %68 = zext i32 %67 to i64
  %69 = shl nuw nsw i64 %68, 2
  %70 = add nuw nsw i64 %69, 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %64, ptr noundef nonnull align 4 dereferenceable(1) %66, i64 %70, i1 false)
  br label %71

71:                                               ; preds = %60, %57
  %72 = icmp sgt i32 %1, %2
  br i1 %72, label %82, label %73

73:                                               ; preds = %71
  %74 = sext i32 %1 to i64
  %75 = shl nsw i64 %74, 2
  %76 = getelementptr i8, ptr %0, i64 %75
  %77 = getelementptr i8, ptr %4, i64 %75
  %78 = sub i32 %2, %1
  %79 = zext i32 %78 to i64
  %80 = shl nuw nsw i64 %79, 2
  %81 = add nuw nsw i64 %80, 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %76, ptr noundef nonnull align 4 dereferenceable(1) %77, i64 %81, i1 false)
  br label %82

82:                                               ; preds = %73, %71, %3
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %4) #11
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @merge(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #4 {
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
  br i1 %44, label %23, label %12, !llvm.loop !12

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
  br i1 %63, label %45, label %54, !llvm.loop !13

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
  br i1 %73, label %74, label %64, !llvm.loop !14

74:                                               ; preds = %64, %47
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @copy(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 {
  %5 = icmp sgt i32 %2, %3
  br i1 %5, label %17, label %6

6:                                                ; preds = %4
  %7 = sext i32 %2 to i64
  %8 = add i32 %3, 1
  br label %9

9:                                                ; preds = %6, %9
  %10 = phi i64 [ %7, %6 ], [ %14, %9 ]
  %11 = getelementptr inbounds i32, ptr %1, i64 %10
  %12 = load i32, ptr %11, align 4
  %13 = getelementptr inbounds i32, ptr %0, i64 %10
  store i32 %12, ptr %13, align 4
  %14 = add nsw i64 %10, 1
  %15 = trunc i64 %14 to i32
  %16 = icmp eq i32 %8, %15
  br i1 %16, label %17, label %9, !llvm.loop !15

17:                                               ; preds = %9, %4
  ret void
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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #6 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #8

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #10

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree nounwind }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merge-sort-recursive.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
