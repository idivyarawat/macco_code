; ModuleID = 'benchmarks\bubble-sort.c'
source_filename = "benchmarks\\bubble-sort.c"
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
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #7
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@") #8
  br label %4

4:                                                ; preds = %11, %0
  %5 = phi ptr [ %15, %11 ], [ %2, %0 ]
  %6 = phi i64 [ %12, %11 ], [ 0, %0 ]
  %7 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %5) #8
  %8 = load i32, ptr %2, align 4
  %9 = sext i32 %8 to i64
  %10 = icmp slt i64 %6, %9
  br i1 %10, label %11, label %16

11:                                               ; preds = %4
  %12 = add nuw nsw i64 %6, 1
  %13 = trunc nuw i64 %12 to i32
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %13) #8
  %15 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %6
  br label %4, !llvm.loop !8

16:                                               ; preds = %4
  %17 = add nsw i32 %8, -2
  %18 = add i32 %8, -1
  %19 = zext i32 %18 to i64
  br label %20

20:                                               ; preds = %41, %16
  %21 = phi i64 [ %44, %41 ], [ %19, %16 ]
  %22 = phi i32 [ %43, %41 ], [ %17, %16 ]
  %23 = icmp sgt i32 %22, -1
  br i1 %23, label %24, label %45

24:                                               ; preds = %20, %37
  %25 = phi i64 [ %33, %37 ], [ 0, %20 ]
  %26 = phi i32 [ %40, %37 ], [ 0, %20 ]
  br label %27

27:                                               ; preds = %24, %30
  %28 = phi i64 [ %33, %30 ], [ %25, %24 ]
  %29 = icmp eq i64 %28, %21
  br i1 %29, label %41, label %30

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %28
  %32 = load i32, ptr %31, align 4
  %33 = add nuw nsw i64 %28, 1
  %34 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %33
  %35 = load i32, ptr %34, align 4
  %36 = icmp sgt i32 %32, %35
  br i1 %36, label %37, label %27, !llvm.loop !10

37:                                               ; preds = %30
  %38 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %28
  %39 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %33
  store i32 %35, ptr %38, align 4
  store i32 %32, ptr %39, align 4
  %40 = add nuw nsw i32 %26, 1
  br label %24, !llvm.loop !10

41:                                               ; preds = %27
  %42 = icmp eq i32 %26, 0
  %43 = add nsw i32 %22, -1
  %44 = add nsw i64 %21, -1
  br i1 %42, label %45, label %20, !llvm.loop !11

45:                                               ; preds = %41, %20
  %46 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %47

47:                                               ; preds = %52, %45
  %48 = phi i64 [ %56, %52 ], [ 0, %45 ]
  %49 = load i32, ptr %2, align 4
  %50 = sext i32 %49 to i64
  %51 = icmp slt i64 %48, %50
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %48
  %54 = load i32, ptr %53, align 4
  %55 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %54) #8
  %56 = add nuw nsw i64 %48, 1
  br label %47, !llvm.loop !12

57:                                               ; preds = %47
  %58 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #7
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #7
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #7
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #9
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #8
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #7
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #7
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #9
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #8
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #7
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #4 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #8
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #9
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #5

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #8
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #9
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #4 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #6

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #4 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind }
attributes #7 = { nounwind }
attributes #8 = { minsize optsize }
attributes #9 = { minsize nounwind optsize }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\bubble-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
