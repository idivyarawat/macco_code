; ModuleID = 'benchmarks\radix-sort.c'
source_filename = "benchmarks\\radix-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@start = dso_local local_unnamed_addr global ptr null, align 8
@"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Enter number of elements in the list : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #13
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #13
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %5 = load i32, ptr %1, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %28

7:                                                ; preds = %0, %25
  %8 = phi i32 [ %9, %25 ], [ 0, %0 ]
  %9 = add nuw nsw i32 %8, 1
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %9)
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %12 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #14
  %13 = load i32, ptr %2, align 4
  store i32 %13, ptr %12, align 8
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr null, ptr %14, align 8
  %15 = load ptr, ptr @start, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %18

17:                                               ; preds = %7
  store ptr %12, ptr @start, align 8
  br label %25

18:                                               ; preds = %7, %18
  %19 = phi ptr [ %21, %18 ], [ %15, %7 ]
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load ptr, ptr %20, align 8
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %18, !llvm.loop !8

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store ptr %12, ptr %24, align 8
  br label %25

25:                                               ; preds = %17, %23
  %26 = load i32, ptr %1, align 4
  %27 = icmp slt i32 %9, %26
  br i1 %27, label %7, label %28, !llvm.loop !11

28:                                               ; preds = %25, %0
  call void @radixSort()
  %29 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %30 = load ptr, ptr @start, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %39, label %32

32:                                               ; preds = %28, %32
  %33 = phi ptr [ %37, %32 ], [ %30, %28 ]
  %34 = load i32, ptr %33, align 8
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %34)
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %37 = load ptr, ptr %36, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %32, !llvm.loop !12

39:                                               ; preds = %32, %28
  %40 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #13
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #13
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #13
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #13
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #13
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #13
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #13
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #13
  ret i32 %7
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @radixSort() local_unnamed_addr #4 {
  %1 = alloca [10 x ptr], align 16
  %2 = alloca [10 x ptr], align 16
  call void @llvm.lifetime.start.p0(i64 80, ptr nonnull %1) #13
  call void @llvm.lifetime.start.p0(i64 80, ptr nonnull %2) #13
  %3 = load ptr, ptr @start, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %8

5:                                                ; preds = %8, %0
  %6 = phi i32 [ 0, %0 ], [ %12, %8 ]
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %22, label %16

8:                                                ; preds = %0, %8
  %9 = phi ptr [ %14, %8 ], [ %3, %0 ]
  %10 = phi i32 [ %12, %8 ], [ 0, %0 ]
  %11 = load i32, ptr %9, align 8
  %12 = tail call i32 @llvm.smax.i32(i32 %11, i32 %10)
  %13 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %14 = load ptr, ptr %13, align 8
  %15 = icmp eq ptr %14, null
  br i1 %15, label %5, label %8, !llvm.loop !13

16:                                               ; preds = %5, %16
  %17 = phi i32 [ %19, %16 ], [ 0, %5 ]
  %18 = phi i32 [ %20, %16 ], [ %6, %5 ]
  %19 = add nuw nsw i32 %17, 1
  %20 = udiv i32 %18, 10
  %21 = icmp ult i32 %18, 10
  br i1 %21, label %22, label %16, !llvm.loop !14

22:                                               ; preds = %16, %5
  %23 = phi i32 [ 0, %5 ], [ %19, %16 ]
  %24 = icmp slt i32 %23, 1
  br i1 %24, label %88, label %25

25:                                               ; preds = %22
  %26 = load ptr, ptr @start, align 8
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 72
  br label %28

28:                                               ; preds = %25, %83
  %29 = phi i32 [ 1, %25 ], [ %86, %83 ]
  %30 = phi ptr [ %26, %25 ], [ %61, %83 ]
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %1, i8 0, i64 80, i1 false)
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %2, i8 0, i64 80, i1 false)
  %31 = icmp eq ptr %30, null
  br i1 %31, label %57, label %32

32:                                               ; preds = %28, %52
  %33 = phi ptr [ %55, %52 ], [ %30, %28 ]
  %34 = load i32, ptr %33, align 8
  br label %35

35:                                               ; preds = %32, %35
  %36 = phi i32 [ %40, %35 ], [ 1, %32 ]
  %37 = phi i32 [ %38, %35 ], [ %34, %32 ]
  %38 = sdiv i32 %37, 10
  %39 = srem i32 %37, 10
  %40 = add nuw i32 %36, 1
  %41 = icmp eq i32 %36, %29
  br i1 %41, label %42, label %35, !llvm.loop !15

42:                                               ; preds = %35
  %43 = sext i32 %39 to i64
  %44 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %43
  %45 = load ptr, ptr %44, align 8
  %46 = icmp eq ptr %45, null
  br i1 %46, label %47, label %48

47:                                               ; preds = %42
  store ptr %33, ptr %44, align 8
  br label %52

48:                                               ; preds = %42
  %49 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %43
  %50 = load ptr, ptr %49, align 8
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 8
  store ptr %33, ptr %51, align 8
  br label %52

52:                                               ; preds = %48, %47
  %53 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %43
  store ptr %33, ptr %53, align 8
  %54 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %55 = load ptr, ptr %54, align 8
  %56 = icmp eq ptr %55, null
  br i1 %56, label %57, label %32, !llvm.loop !16

57:                                               ; preds = %52, %28
  br label %58

58:                                               ; preds = %57, %58
  %59 = phi i64 [ %63, %58 ], [ 0, %57 ]
  %60 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %59
  %61 = load ptr, ptr %60, align 8
  %62 = icmp eq ptr %61, null
  %63 = add nuw nsw i64 %59, 1
  br i1 %62, label %58, label %64, !llvm.loop !17

64:                                               ; preds = %58
  store ptr %61, ptr @start, align 8
  %65 = icmp samesign ult i64 %59, 9
  br i1 %65, label %66, label %83

66:                                               ; preds = %64, %81
  %67 = phi i64 [ %68, %81 ], [ %59, %64 ]
  %68 = add nuw nsw i64 %67, 1
  %69 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %68
  %70 = load ptr, ptr %69, align 8
  %71 = icmp eq ptr %70, null
  br i1 %71, label %78, label %72

72:                                               ; preds = %66
  %73 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %68
  %74 = load ptr, ptr %73, align 8
  %75 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %67
  %76 = load ptr, ptr %75, align 8
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 8
  store ptr %74, ptr %77, align 8
  br label %81

78:                                               ; preds = %66
  %79 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %67
  %80 = load ptr, ptr %79, align 8
  store ptr %80, ptr %69, align 8
  br label %81

81:                                               ; preds = %78, %72
  %82 = icmp eq i64 %68, 9
  br i1 %82, label %83, label %66, !llvm.loop !18

83:                                               ; preds = %81, %64
  %84 = load ptr, ptr %27, align 8
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 8
  store ptr null, ptr %85, align 8
  %86 = add nuw i32 %29, 1
  %87 = icmp eq i32 %29, %23
  br i1 %87, label %88, label %28, !llvm.loop !19

88:                                               ; preds = %83, %22
  call void @llvm.lifetime.end.p0(i64 80, ptr nonnull %2) #13
  call void @llvm.lifetime.end.p0(i64 80, ptr nonnull %1) #13
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local i32 @digit(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = icmp slt i32 %1, 1
  br i1 %3, label %11, label %4

4:                                                ; preds = %2, %4
  %5 = phi i32 [ %9, %4 ], [ 1, %2 ]
  %6 = phi i32 [ %7, %4 ], [ %0, %2 ]
  %7 = sdiv i32 %6, 10
  %8 = srem i32 %6, 10
  %9 = add nuw i32 %5, 1
  %10 = icmp eq i32 %5, %1
  br i1 %10, label %11, label %4, !llvm.loop !15

11:                                               ; preds = %4, %2
  %12 = phi i32 [ undef, %2 ], [ %8, %4 ]
  ret i32 %12
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @digitsInLargest() local_unnamed_addr #6 {
  %1 = load ptr, ptr @start, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %3, label %6

3:                                                ; preds = %6, %0
  %4 = phi i32 [ 0, %0 ], [ %10, %6 ]
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %20, label %14

6:                                                ; preds = %0, %6
  %7 = phi ptr [ %12, %6 ], [ %1, %0 ]
  %8 = phi i32 [ %10, %6 ], [ 0, %0 ]
  %9 = load i32, ptr %7, align 8
  %10 = tail call i32 @llvm.smax.i32(i32 %9, i32 %8)
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %3, label %6, !llvm.loop !13

14:                                               ; preds = %3, %14
  %15 = phi i32 [ %17, %14 ], [ 0, %3 ]
  %16 = phi i32 [ %18, %14 ], [ %4, %3 ]
  %17 = add nuw nsw i32 %15, 1
  %18 = udiv i32 %16, 10
  %19 = icmp ult i32 %16, 10
  br i1 %19, label %20, label %14, !llvm.loop !14

20:                                               ; preds = %14, %3
  %21 = phi i32 [ 0, %3 ], [ %17, %14 ]
  ret i32 %21
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #12

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #13 = { nounwind }
attributes #14 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\radix-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!19 = distinct !{!19, !9, !10}
