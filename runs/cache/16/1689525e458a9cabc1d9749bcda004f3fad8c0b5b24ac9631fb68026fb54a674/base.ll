; ModuleID = 'benchmarks\sorted-linked-list.c'
source_filename = "benchmarks\\sorted-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = comdat any

$"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = comdat any

$"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be searched : \00", comdat, align 1
@"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d not found in list\0A\00", comdat, align 1
@"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d is at position %d\0A\00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display List\00", align 1
@str.1 = private unnamed_addr constant [20 x i8] c"2.Insert a new node\00", align 1
@str.2 = private unnamed_addr constant [9 x i8] c"3.Search\00", align 1
@str.3 = private unnamed_addr constant [7 x i8] c"4.Exit\00", align 1
@str.4 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.5 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@str.7 = private unnamed_addr constant [14 x i8] c"List is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #9
  br label %3

3:                                                ; preds = %72, %0
  %4 = phi ptr [ null, %0 ], [ %73, %72 ]
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %11 = load i32, ptr %1, align 4
  switch i32 %11, label %74 [
    i32 4, label %76
    i32 1, label %12
    i32 2, label %27
    i32 3, label %49
  ]

12:                                               ; preds = %3
  %13 = icmp eq ptr %4, null
  br i1 %13, label %14, label %16

14:                                               ; preds = %12
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %72

16:                                               ; preds = %12
  %17 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %18

18:                                               ; preds = %18, %16
  %19 = phi ptr [ %4, %16 ], [ %23, %18 ]
  %20 = load i32, ptr %19, align 8
  %21 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %20)
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %23 = load ptr, ptr %22, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %18, !llvm.loop !8

25:                                               ; preds = %18
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  br label %72

27:                                               ; preds = %3
  %28 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %29 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %30 = load i32, ptr %2, align 4
  %31 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  store i32 %30, ptr %31, align 8
  %32 = icmp eq ptr %4, null
  br i1 %32, label %36, label %33

33:                                               ; preds = %27
  %34 = load i32, ptr %4, align 8
  %35 = icmp slt i32 %30, %34
  br i1 %35, label %36, label %38

36:                                               ; preds = %33, %27
  %37 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store ptr %4, ptr %37, align 8
  br label %72

38:                                               ; preds = %33, %43
  %39 = phi ptr [ %41, %43 ], [ %4, %33 ]
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load ptr, ptr %40, align 8
  %42 = icmp eq ptr %41, null
  br i1 %42, label %46, label %43

43:                                               ; preds = %38
  %44 = load i32, ptr %41, align 8
  %45 = icmp sgt i32 %44, %30
  br i1 %45, label %46, label %38, !llvm.loop !11

46:                                               ; preds = %43, %38
  %47 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %48 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store ptr %41, ptr %48, align 8
  store ptr %31, ptr %47, align 8
  br label %72

49:                                               ; preds = %3
  %50 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@")
  %51 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %52 = load i32, ptr %2, align 4
  %53 = icmp eq ptr %4, null
  br i1 %53, label %54, label %56

54:                                               ; preds = %49
  %55 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %72

56:                                               ; preds = %49, %61
  %57 = phi i32 [ %62, %61 ], [ 1, %49 ]
  %58 = phi ptr [ %64, %61 ], [ %4, %49 ]
  %59 = load i32, ptr %58, align 8
  %60 = icmp slt i32 %59, %52
  br i1 %60, label %61, label %66

61:                                               ; preds = %56
  %62 = add nuw nsw i32 %57, 1
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 8
  %64 = load ptr, ptr %63, align 8
  %65 = icmp eq ptr %64, null
  br i1 %65, label %68, label %56, !llvm.loop !12

66:                                               ; preds = %56
  %67 = icmp eq i32 %59, %52
  br i1 %67, label %70, label %68

68:                                               ; preds = %61, %66
  %69 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %52)
  br label %72

70:                                               ; preds = %66
  %71 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %52, i32 noundef %57)
  br label %72

72:                                               ; preds = %70, %68, %54, %46, %36, %25, %14, %74
  %73 = phi ptr [ %4, %74 ], [ %4, %14 ], [ %4, %25 ], [ %31, %36 ], [ %4, %46 ], [ %4, %54 ], [ %4, %68 ], [ %4, %70 ]
  br label %3, !llvm.loop !13

74:                                               ; preds = %3
  %75 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %72

76:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #9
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

; Function Attrs: nounwind uwtable
define dso_local void @displayList(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %12, label %3

3:                                                ; preds = %1
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %5

5:                                                ; preds = %3, %5
  %6 = phi ptr [ %0, %3 ], [ %10, %5 ]
  %7 = load i32, ptr %6, align 8
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %5, !llvm.loop !8

12:                                               ; preds = %5, %1
  %13 = phi ptr [ @str.7, %1 ], [ @str.5, %5 ]
  %14 = tail call i32 @puts(ptr nonnull dereferenceable(1) %13)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef ptr @insertInOrder(ptr noundef %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  store i32 %1, ptr %3, align 8
  %4 = icmp eq ptr %0, null
  br i1 %4, label %8, label %5

5:                                                ; preds = %2
  %6 = load i32, ptr %0, align 8
  %7 = icmp slt i32 %1, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %5, %2
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %0, ptr %9, align 8
  br label %21

10:                                               ; preds = %5, %15
  %11 = phi ptr [ %13, %15 ], [ %0, %5 ]
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %13 = load ptr, ptr %12, align 8
  %14 = icmp eq ptr %13, null
  br i1 %14, label %18, label %15

15:                                               ; preds = %10
  %16 = load i32, ptr %13, align 8
  %17 = icmp sgt i32 %16, %1
  br i1 %17, label %18, label %10, !llvm.loop !11

18:                                               ; preds = %10, %15
  %19 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %13, ptr %20, align 8
  store ptr %3, ptr %19, align 8
  br label %21

21:                                               ; preds = %18, %8
  %22 = phi ptr [ %3, %8 ], [ %0, %18 ]
  ret ptr %22
}

; Function Attrs: nounwind uwtable
define dso_local void @search(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %22

6:                                                ; preds = %2, %11
  %7 = phi i32 [ %12, %11 ], [ 1, %2 ]
  %8 = phi ptr [ %14, %11 ], [ %0, %2 ]
  %9 = load i32, ptr %8, align 8
  %10 = icmp slt i32 %9, %1
  br i1 %10, label %11, label %16

11:                                               ; preds = %6
  %12 = add nuw nsw i32 %7, 1
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %14 = load ptr, ptr %13, align 8
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %6, !llvm.loop !12

16:                                               ; preds = %6
  %17 = icmp eq i32 %9, %1
  br i1 %17, label %20, label %18

18:                                               ; preds = %11, %16
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %1)
  br label %22

20:                                               ; preds = %16
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %1, i32 noundef %7)
  br label %22

22:                                               ; preds = %18, %20, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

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

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree nounwind }
attributes #9 = { nounwind }
attributes #10 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\sorted-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!13 = distinct !{!13, !10}
