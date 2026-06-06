; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_d1ro1mvn\input.ll'
source_filename = "benchmarks\\binary-tree-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@top = dso_local local_unnamed_addr global i32 0, align 4
@stack = dso_local local_unnamed_addr global [100 x ptr] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"Stack Overflow\00", align 1
@str.1 = private unnamed_addr constant [16 x i8] c"Stack Underflow\00", align 1
@str.2 = private unnamed_addr constant [14 x i8] c"Tree is empty\00", align 1
@str.3 = private unnamed_addr constant [18 x i8] c"\0ASorted list is :\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  br label %4

4:                                                ; preds = %9, %0
  %.sink = phi ptr [ %12, %9 ], [ %2, %0 ]
  %indvars.iv = phi i64 [ %indvars.iv.next, %9 ], [ 0, %0 ]
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %.sink)
  %6 = load i32, ptr %2, align 4
  %7 = sext i32 %6 to i64
  %8 = icmp slt i64 %indvars.iv, %7
  br i1 %8, label %9, label %.preheader

9:                                                ; preds = %4
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %10 = trunc nuw i64 %indvars.iv.next to i32
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv
  br label %4, !llvm.loop !8

.preheader:                                       ; preds = %4, %16
  %13 = phi i32 [ %.pre, %16 ], [ %6, %4 ]
  %indvars.iv6 = phi i64 [ %indvars.iv.next7, %16 ], [ 0, %4 ]
  %.04 = phi ptr [ %19, %16 ], [ null, %4 ]
  %14 = sext i32 %13 to i64
  %15 = icmp slt i64 %indvars.iv6, %14
  br i1 %15, label %16, label %20

16:                                               ; preds = %.preheader
  %17 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv6
  %18 = load i32, ptr %17, align 4
  %19 = call ptr @insertNode(ptr noundef %.04, i32 noundef %18)
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6, 1
  %.pre = load i32, ptr %2, align 4
  br label %.preheader, !llvm.loop !10

20:                                               ; preds = %.preheader
  call void @inorder(ptr noundef %.04, ptr noundef nonnull %1)
  %puts = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  br label %21

21:                                               ; preds = %25, %20
  %indvars.iv9 = phi i64 [ %indvars.iv.next10, %25 ], [ 0, %20 ]
  %22 = load i32, ptr %2, align 4
  %23 = sext i32 %22 to i64
  %24 = icmp slt i64 %indvars.iv9, %23
  br i1 %24, label %25, label %29

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv9
  %27 = load i32, ptr %26, align 4
  %28 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %27)
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9, 1
  br label %21, !llvm.loop !11

29:                                               ; preds = %21
  %putchar = call i32 @putchar(i32 10)
  %30 = call ptr @Destroy(ptr noundef %.04)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #9
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #9
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local noundef ptr @insertNode(ptr noundef captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %4, %2
  %.03 = phi ptr [ null, %2 ], [ %.0, %4 ]
  %.0 = phi ptr [ %0, %2 ], [ %.1, %4 ]
  %.not = icmp eq ptr %.0, null
  br i1 %.not, label %8, label %4

4:                                                ; preds = %3
  %5 = getelementptr inbounds nuw i8, ptr %.0, i64 8
  %6 = load i32, ptr %5, align 8
  %7 = icmp slt i32 %1, %6
  %.1.in.idx = select i1 %7, i64 0, i64 16
  %.1.in = getelementptr inbounds nuw i8, ptr %.0, i64 %.1.in.idx
  %.1 = load ptr, ptr %.1.in, align 8
  br label %3, !llvm.loop !12

8:                                                ; preds = %3
  %9 = tail call ptr @getnode(i32 noundef %1)
  %10 = icmp eq ptr %.03, null
  br i1 %10, label %18, label %11

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %.03, i64 8
  %13 = load i32, ptr %12, align 8
  %14 = icmp slt i32 %1, %13
  br i1 %14, label %15, label %16

15:                                               ; preds = %11
  store ptr %9, ptr %.03, align 8
  br label %18

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr %.03, i64 16
  store ptr %9, ptr %17, align 8
  br label %18

18:                                               ; preds = %15, %16, %8
  %.04 = phi ptr [ %9, %8 ], [ %0, %16 ], [ %0, %15 ]
  ret ptr %.04
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @inorder(ptr noundef %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %2
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %.loopexit

5:                                                ; preds = %2
  tail call void @initializeStack()
  br label %6

6:                                                ; preds = %22, %5
  %.06 = phi ptr [ %0, %5 ], [ %28, %22 ]
  %.0 = phi i64 [ 0, %5 ], [ %25, %22 ]
  br label %7

7:                                                ; preds = %10, %6
  %.17 = phi ptr [ %.06, %6 ], [ %11, %10 ]
  %8 = load ptr, ptr %.17, align 8
  %.not = icmp eq ptr %8, null
  br i1 %.not, label %.preheader.preheader, label %10

.preheader.preheader:                             ; preds = %7
  %sext = shl i64 %.0, 32
  %9 = ashr exact i64 %sext, 32
  br label %.preheader

10:                                               ; preds = %7
  tail call void @push(ptr noundef nonnull %.17)
  %11 = load ptr, ptr %.17, align 8
  br label %7, !llvm.loop !13

.preheader:                                       ; preds = %.preheader.preheader, %20
  %indvars.iv = phi i64 [ %9, %.preheader.preheader ], [ %indvars.iv.next, %20 ]
  %.2 = phi ptr [ %.17, %.preheader.preheader ], [ %21, %20 ]
  %12 = getelementptr inbounds nuw i8, ptr %.2, i64 16
  %13 = load ptr, ptr %12, align 8
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %22

15:                                               ; preds = %.preheader
  %16 = getelementptr inbounds nuw i8, ptr %.2, i64 8
  %17 = load i32, ptr %16, align 8
  %18 = getelementptr inbounds i32, ptr %1, i64 %indvars.iv
  store i32 %17, ptr %18, align 4
  %19 = tail call i32 @empty()
  %.not8 = icmp eq i32 %19, 0
  br i1 %.not8, label %20, label %.loopexit

20:                                               ; preds = %15
  %indvars.iv.next = add nsw i64 %indvars.iv, 1
  %21 = tail call ptr @pop()
  br label %.preheader, !llvm.loop !14

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds nuw i8, ptr %.2, i64 8
  %24 = load i32, ptr %23, align 8
  %25 = add i64 %indvars.iv, 1
  %sext16 = shl i64 %indvars.iv, 32
  %26 = ashr exact i64 %sext16, 30
  %27 = getelementptr inbounds i8, ptr %1, i64 %26
  store i32 %24, ptr %27, align 4
  %28 = load ptr, ptr %12, align 8
  br label %6

.loopexit:                                        ; preds = %15, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local noalias noundef ptr @Destroy(ptr noundef %0) local_unnamed_addr #0 {
  %.not = icmp eq ptr %0, null
  br i1 %.not, label %common.ret, label %2

common.ret:                                       ; preds = %1, %2
  ret ptr null

2:                                                ; preds = %1
  %3 = load ptr, ptr %0, align 8
  %4 = tail call ptr @Destroy(ptr noundef %3)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8
  %7 = tail call ptr @Destroy(ptr noundef %6)
  tail call void @free(ptr noundef nonnull %0) #9
  br label %common.ret
}

; Function Attrs: noinline nounwind uwtable
define dso_local noalias noundef ptr @getnode(i32 noundef %0) local_unnamed_addr #0 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #10
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) local_unnamed_addr #1

; Function Attrs: nofree noinline nounwind uwtable
define dso_local void @push(ptr noundef %0) local_unnamed_addr #2 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, 99
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %9

5:                                                ; preds = %1
  %6 = add nsw i32 %2, 1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %6 to i64
  %8 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %7
  store ptr %0, ptr %8, align 8
  br label %9

9:                                                ; preds = %5, %4
  ret void
}

declare dso_local void @free(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() local_unnamed_addr #4 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @pop() local_unnamed_addr #0 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %4

3:                                                ; preds = %0
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #11
  unreachable

4:                                                ; preds = %0
  %5 = add nsw i32 %1, -1
  store i32 %5, ptr @top, align 4
  %6 = sext i32 %1 to i64
  %7 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %6
  %8 = load ptr, ptr %7, align 8
  ret ptr %8
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @empty() local_unnamed_addr #6 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %spec.select = zext i1 %2 to i32
  ret i32 %spec.select
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 comdat {
  %5 = tail call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #9
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #9
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #8

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nocallback nofree nosync nounwind willreturn }
attributes #8 = { nofree nounwind }
attributes #9 = { nounwind }
attributes #10 = { nounwind allocsize(0) }
attributes #11 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-tree-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!14 = distinct !{!14, !9}
