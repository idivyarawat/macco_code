; ModuleID = 'benchmarks\radix-sort.c'
source_filename = "benchmarks\\radix-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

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

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@") #13
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1) #13
  br label %5

5:                                                ; preds = %19, %0
  %6 = phi i32 [ 0, %0 ], [ %10, %19 ]
  %7 = load i32, ptr %1, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %9, label %27

9:                                                ; preds = %5
  %10 = add nuw nsw i32 %6, 1
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10) #13
  %12 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %13 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #14
  %14 = load i32, ptr %2, align 4
  store i32 %14, ptr %13, align 8
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store ptr null, ptr %15, align 8
  %16 = load ptr, ptr @start, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %20

18:                                               ; preds = %9
  store ptr %13, ptr @start, align 8
  br label %19

19:                                               ; preds = %18, %25
  br label %5, !llvm.loop !8

20:                                               ; preds = %9, %20
  %21 = phi ptr [ %23, %20 ], [ %16, %9 ]
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 8
  %23 = load ptr, ptr %22, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %20, !llvm.loop !10

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store ptr %13, ptr %26, align 8
  br label %19

27:                                               ; preds = %5
  call void @radixSort() #13
  %28 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %29

29:                                               ; preds = %33, %27
  %30 = phi ptr [ @start, %27 ], [ %36, %33 ]
  %31 = load ptr, ptr %30, align 8
  %32 = icmp eq ptr %31, null
  br i1 %32, label %37, label %33

33:                                               ; preds = %29
  %34 = load i32, ptr %31, align 8
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %34) #13
  %36 = getelementptr inbounds nuw i8, ptr %31, i64 8
  br label %29, !llvm.loop !11

37:                                               ; preds = %29
  %38 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #15
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #15
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @radixSort() local_unnamed_addr #4 {
  %1 = alloca [10 x ptr], align 16
  %2 = alloca [10 x ptr], align 16
  call void @llvm.lifetime.start.p0(i64 80, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 80, ptr nonnull %2) #12
  %3 = tail call i32 @digitsInLargest() #13
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %5 = tail call i32 @llvm.smax.i32(i32 %3, i32 0)
  %6 = add nuw i32 %5, 1
  br label %7

7:                                                ; preds = %61, %0
  %8 = phi i32 [ 1, %0 ], [ %64, %61 ]
  %9 = icmp eq i32 %8, %6
  br i1 %9, label %65, label %10

10:                                               ; preds = %7, %13
  %11 = phi i64 [ %16, %13 ], [ 0, %7 ]
  %12 = icmp eq i64 %11, 10
  br i1 %12, label %17, label %13

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %11
  store ptr null, ptr %14, align 8
  %15 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %11
  store ptr null, ptr %15, align 8
  %16 = add nuw nsw i64 %11, 1
  br label %10, !llvm.loop !12

17:                                               ; preds = %10, %33
  %18 = phi ptr [ %35, %33 ], [ @start, %10 ]
  %19 = load ptr, ptr %18, align 8
  %20 = icmp eq ptr %19, null
  br i1 %20, label %36, label %21

21:                                               ; preds = %17
  %22 = load i32, ptr %19, align 8
  %23 = tail call i32 @digit(i32 noundef %22, i32 noundef %8) #13
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %24
  %26 = load ptr, ptr %25, align 8
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %29

28:                                               ; preds = %21
  store ptr %19, ptr %25, align 8
  br label %33

29:                                               ; preds = %21
  %30 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %24
  %31 = load ptr, ptr %30, align 8
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store ptr %19, ptr %32, align 8
  br label %33

33:                                               ; preds = %29, %28
  %34 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %24
  store ptr %19, ptr %34, align 8
  %35 = getelementptr inbounds nuw i8, ptr %19, i64 8
  br label %17, !llvm.loop !13

36:                                               ; preds = %17, %36
  %37 = phi i64 [ %41, %36 ], [ 0, %17 ]
  %38 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %37
  %39 = load ptr, ptr %38, align 8
  %40 = icmp eq ptr %39, null
  %41 = add nuw nsw i64 %37, 1
  br i1 %40, label %36, label %42, !llvm.loop !14

42:                                               ; preds = %36
  store ptr %39, ptr @start, align 8
  br label %43

43:                                               ; preds = %60, %42
  %44 = phi i64 [ %37, %42 ], [ %47, %60 ]
  %45 = icmp samesign ult i64 %44, 9
  br i1 %45, label %46, label %61

46:                                               ; preds = %43
  %47 = add nuw nsw i64 %44, 1
  %48 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %47
  %49 = load ptr, ptr %48, align 8
  %50 = icmp eq ptr %49, null
  br i1 %50, label %57, label %51

51:                                               ; preds = %46
  %52 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %47
  %53 = load ptr, ptr %52, align 8
  %54 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %44
  %55 = load ptr, ptr %54, align 8
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %53, ptr %56, align 8
  br label %60

57:                                               ; preds = %46
  %58 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %44
  %59 = load ptr, ptr %58, align 8
  store ptr %59, ptr %48, align 8
  br label %60

60:                                               ; preds = %57, %51
  br label %43, !llvm.loop !15

61:                                               ; preds = %43
  %62 = load ptr, ptr %4, align 8
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 8
  store ptr null, ptr %63, align 8
  %64 = add nuw i32 %8, 1
  br label %7, !llvm.loop !16

65:                                               ; preds = %7
  call void @llvm.lifetime.end.p0(i64 80, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 80, ptr nonnull %1) #12
  ret void
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(none) uwtable
define dso_local i32 @digit(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 @llvm.smax.i32(i32 %1, i32 0)
  %4 = add nuw i32 %3, 1
  br label %5

5:                                                ; preds = %10, %2
  %6 = phi i32 [ %0, %2 ], [ %12, %10 ]
  %7 = phi i32 [ undef, %2 ], [ %11, %10 ]
  %8 = phi i32 [ 1, %2 ], [ %13, %10 ]
  %9 = icmp eq i32 %8, %4
  br i1 %9, label %14, label %10

10:                                               ; preds = %5
  %11 = srem i32 %6, 10
  %12 = sdiv i32 %6, 10
  %13 = add nuw i32 %8, 1
  br label %5, !llvm.loop !17

14:                                               ; preds = %5
  ret i32 %7
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @digitsInLargest() local_unnamed_addr #6 {
  br label %1

1:                                                ; preds = %6, %0
  %2 = phi ptr [ @start, %0 ], [ %9, %6 ]
  %3 = phi i32 [ 0, %0 ], [ %8, %6 ]
  %4 = load ptr, ptr %2, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %1
  %7 = load i32, ptr %4, align 8
  %8 = tail call i32 @llvm.smax.i32(i32 %7, i32 %3)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %1, !llvm.loop !18

10:                                               ; preds = %1, %14
  %11 = phi i32 [ %16, %14 ], [ %3, %1 ]
  %12 = phi i32 [ %15, %14 ], [ 0, %1 ]
  %13 = icmp eq i32 %11, 0
  br i1 %13, label %17, label %14

14:                                               ; preds = %10
  %15 = add nuw nsw i32 %12, 1
  %16 = udiv i32 %11, 10
  br label %10, !llvm.loop !19

17:                                               ; preds = %10
  ret i32 %12
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #15
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #15
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize nofree norecurse nosync nounwind optsize memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize nofree norecurse nosync nounwind optsize memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize nofree norecurse nosync nounwind optsize memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nounwind }
attributes #13 = { minsize optsize }
attributes #14 = { minsize optsize allocsize(0) }
attributes #15 = { minsize nounwind optsize }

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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
!15 = distinct !{!15, !9}
!16 = distinct !{!16, !9}
!17 = distinct !{!17, !9}
!18 = distinct !{!18, !9}
!19 = distinct !{!19, !9}
