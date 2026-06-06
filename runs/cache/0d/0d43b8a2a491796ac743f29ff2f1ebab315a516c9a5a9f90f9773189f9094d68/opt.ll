; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ny8a9r85\input.ll'
source_filename = "benchmarks\\heap-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Enter number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [18 x i8] c"Sorted array is :\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local noundef i32 @main() #0 {
  %1 = alloca [50 x i32], align 16
  %2 = alloca i32, align 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  br label %5

5:                                                ; preds = %8, %0
  %indvars.iv = phi i64 [ %indvars.iv.next, %8 ], [ 1, %0 ]
  %6 = load i32, ptr %2, align 4
  %7 = sext i32 %6 to i64
  %.not = icmp sgt i64 %indvars.iv, %7
  br i1 %.not, label %13, label %8

8:                                                ; preds = %5
  %9 = trunc nuw nsw i64 %indvars.iv to i32
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw [50 x i32], ptr %1, i64 0, i64 %indvars.iv
  %12 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %11)
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  br label %5, !llvm.loop !8

13:                                               ; preds = %5
  %.lcssa = phi i32 [ %6, %5 ]
  call void @heapSort(ptr noundef nonnull %1, i32 noundef %.lcssa)
  %puts = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %14

14:                                               ; preds = %17, %13
  %indvars.iv10 = phi i64 [ %indvars.iv.next11, %17 ], [ 1, %13 ]
  %15 = load i32, ptr %2, align 4
  %16 = sext i32 %15 to i64
  %.not8 = icmp sgt i64 %indvars.iv10, %16
  br i1 %.not8, label %21, label %17

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw [50 x i32], ptr %1, i64 0, i64 %indvars.iv10
  %19 = load i32, ptr %18, align 4
  %20 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %19)
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10, 1
  br label %14, !llvm.loop !10

21:                                               ; preds = %14
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #6
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #6
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @heapSort(ptr noundef captures(none) %0, i32 noundef %1) #1 {
  %3 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  tail call void @buildHeap_BottomUp(ptr noundef %0, i32 noundef %1)
  %invariant.gep = getelementptr i8, ptr %0, i64 4
  br label %4

4:                                                ; preds = %7, %2
  %5 = phi i32 [ %9, %7 ], [ %1, %2 ]
  %6 = icmp sgt i32 %5, 1
  br i1 %6, label %7, label %11

7:                                                ; preds = %4
  %8 = call i32 @deleteRoot(ptr noundef %0, ptr noundef nonnull %3)
  %9 = load i32, ptr %3, align 4
  %10 = sext i32 %9 to i64
  %gep = getelementptr i32, ptr %invariant.gep, i64 %10
  store i32 %8, ptr %gep, align 4
  br label %4, !llvm.loop !11

11:                                               ; preds = %4
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buildHeap_BottomUp(ptr noundef captures(none) %0, i32 noundef %1) #1 {
  %3 = sdiv i32 %1, 2
  br label %4

4:                                                ; preds = %6, %2
  %.0 = phi i32 [ %3, %2 ], [ %7, %6 ]
  %5 = icmp sgt i32 %.0, 0
  br i1 %5, label %6, label %8

6:                                                ; preds = %4
  tail call void @restoreDown(ptr noundef %0, i32 noundef %.0, i32 noundef %1)
  %7 = add nsw i32 %.0, -1
  br label %4, !llvm.loop !12

8:                                                ; preds = %4
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local i32 @deleteRoot(ptr noundef captures(none) %0, ptr noundef captures(none) %1) #1 {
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
  tail call void @restoreDown(ptr noundef %0, i32 noundef 1, i32 noundef %10)
  ret i32 %4
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @restoreDown(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) #1 {
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds i32, ptr %0, i64 %4
  %6 = load i32, ptr %5, align 4
  br label %7

7:                                                ; preds = %._crit_edge, %3
  %.047 = phi i32 [ %1, %3 ], [ %.046..0, %._crit_edge ]
  %.046 = shl nsw i32 %.047, 1
  %.0 = or disjoint i32 %.046, 1
  %.not.not = icmp slt i32 %.046, %2
  br i1 %.not.not, label %8, label %15

8:                                                ; preds = %7
  %9 = sext i32 %.046 to i64
  %10 = getelementptr inbounds i32, ptr %0, i64 %9
  %11 = load i32, ptr %10, align 4
  %.not48 = icmp slt i32 %6, %11
  %.phi.trans.insert = sext i32 %.0 to i64
  %.phi.trans.insert54 = getelementptr inbounds i32, ptr %0, i64 %.phi.trans.insert
  %.pre = load i32, ptr %.phi.trans.insert54, align 4
  %.not49 = icmp slt i32 %6, %.pre
  %or.cond = select i1 %.not48, i1 true, i1 %.not49
  br i1 %or.cond, label %._crit_edge, label %._crit_edge2.loopexit

._crit_edge:                                      ; preds = %8
  %12 = icmp sgt i32 %11, %.pre
  %13 = sext i32 %.047 to i64
  %14 = getelementptr inbounds i32, ptr %0, i64 %13
  %..pre = call i32 @llvm.smax.i32(i32 %11, i32 %.pre)
  %.046..0 = select i1 %12, i32 %.046, i32 %.0
  store i32 %..pre, ptr %14, align 4
  br label %7, !llvm.loop !13

15:                                               ; preds = %7
  %.047.lcssa = phi i32 [ %.047, %7 ]
  %.046.lcssa = phi i32 [ %.046, %7 ]
  %16 = icmp eq i32 %.046.lcssa, %2
  br i1 %16, label %17, label %._crit_edge2

17:                                               ; preds = %15
  %18 = sext i32 %2 to i64
  %19 = getelementptr inbounds i32, ptr %0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = icmp slt i32 %6, %20
  br i1 %21, label %22, label %._crit_edge2

22:                                               ; preds = %17
  %23 = sext i32 %.047.lcssa to i64
  %24 = getelementptr inbounds i32, ptr %0, i64 %23
  store i32 %20, ptr %24, align 4
  br label %._crit_edge2

._crit_edge2.loopexit:                            ; preds = %8
  %.047.lcssa60 = phi i32 [ %.047, %8 ]
  br label %._crit_edge2

._crit_edge2:                                     ; preds = %._crit_edge2.loopexit, %22, %15, %17
  %.2.sink = phi i32 [ %2, %22 ], [ %.047.lcssa, %15 ], [ %.047.lcssa, %17 ], [ %.047.lcssa60, %._crit_edge2.loopexit ]
  %25 = sext i32 %.2.sink to i64
  %26 = getelementptr inbounds i32, ptr %0, i64 %25
  store i32 %6, ptr %26, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #6
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #6
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) #5

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\heap-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
