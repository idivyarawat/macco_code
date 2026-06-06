; ModuleID = 'benchmarks\merging.c'
source_filename = "benchmarks\\merging.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@" = comdat any

$"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@" = linkonce_odr dso_local unnamed_addr constant [47 x i8] c"Enter the number of elements in first array : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@" = linkonce_odr dso_local unnamed_addr constant [48 x i8] c"Enter the number of elements in second array : \00", comdat, align 1
@"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Merged Array is : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str.1 = private unnamed_addr constant [33 x i8] c"Enter elements in sorted order :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca [100 x i32], align 16
  %3 = alloca [200 x i32], align 16
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #10
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %2) #10
  call void @llvm.lifetime.start.p0(i64 800, ptr nonnull %3) #10
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #10
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #10
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@")
  %7 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %9 = load i32, ptr %4, align 4
  %10 = icmp sgt i32 %9, 0
  br i1 %10, label %11, label %21

11:                                               ; preds = %0, %11
  %12 = phi i64 [ %13, %11 ], [ 0, %0 ]
  %13 = add nuw nsw i64 %12, 1
  %14 = trunc nuw nsw i64 %13 to i32
  %15 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %14)
  %16 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %12
  %17 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %16)
  %18 = load i32, ptr %4, align 4
  %19 = sext i32 %18 to i64
  %20 = icmp slt i64 %13, %19
  br i1 %20, label %11, label %21, !llvm.loop !8

21:                                               ; preds = %11, %0
  %22 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@")
  %23 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %5)
  %24 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %25 = load i32, ptr %5, align 4
  %26 = icmp sgt i32 %25, 0
  br i1 %26, label %27, label %37

27:                                               ; preds = %21, %27
  %28 = phi i64 [ %29, %27 ], [ 0, %21 ]
  %29 = add nuw nsw i64 %28, 1
  %30 = trunc nuw nsw i64 %29 to i32
  %31 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %30)
  %32 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %28
  %33 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %32)
  %34 = load i32, ptr %5, align 4
  %35 = sext i32 %34 to i64
  %36 = icmp slt i64 %29, %35
  br i1 %36, label %27, label %37, !llvm.loop !11

37:                                               ; preds = %27, %21
  %38 = phi i32 [ %25, %21 ], [ %34, %27 ]
  %39 = load i32, ptr %4, align 4
  %40 = icmp sgt i32 %39, 0
  %41 = icmp sgt i32 %38, 0
  %42 = and i1 %41, %40
  br i1 %42, label %62, label %45

43:                                               ; preds = %62
  %44 = trunc nuw i64 %80 to i32
  br label %45

45:                                               ; preds = %43, %37
  %46 = phi i32 [ 0, %37 ], [ %76, %43 ]
  %47 = phi i32 [ 0, %37 ], [ %79, %43 ]
  %48 = phi i32 [ 0, %37 ], [ %44, %43 ]
  %49 = icmp slt i32 %46, %39
  br i1 %49, label %50, label %84

50:                                               ; preds = %45
  %51 = zext i32 %48 to i64
  %52 = sext i32 %46 to i64
  %53 = sext i32 %39 to i64
  %54 = shl nuw nsw i64 %51, 2
  %55 = getelementptr i8, ptr %3, i64 %54
  %56 = shl nsw i64 %52, 2
  %57 = getelementptr i8, ptr %1, i64 %56
  %58 = sub nsw i64 %53, %52
  %59 = shl nsw i64 %58, 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %55, ptr align 4 %57, i64 %59, i1 false)
  %60 = add i32 %39, %48
  %61 = sub i32 %60, %46
  br label %84

62:                                               ; preds = %37, %62
  %63 = phi i64 [ %80, %62 ], [ 0, %37 ]
  %64 = phi i32 [ %79, %62 ], [ 0, %37 ]
  %65 = phi i32 [ %76, %62 ], [ 0, %37 ]
  %66 = zext nneg i32 %65 to i64
  %67 = getelementptr inbounds nuw i32, ptr %1, i64 %66
  %68 = load i32, ptr %67, align 4
  %69 = zext nneg i32 %64 to i64
  %70 = getelementptr inbounds nuw i32, ptr %2, i64 %69
  %71 = load i32, ptr %70, align 4
  %72 = icmp slt i32 %68, %71
  %73 = getelementptr inbounds nuw i32, ptr %3, i64 %63
  %74 = call i32 @llvm.smin.i32(i32 %68, i32 %71)
  %75 = zext i1 %72 to i32
  %76 = add nuw nsw i32 %65, %75
  %77 = xor i1 %72, true
  %78 = zext i1 %77 to i32
  %79 = add nuw nsw i32 %64, %78
  store i32 %74, ptr %73, align 4
  %80 = add nuw nsw i64 %63, 1
  %81 = icmp slt i32 %76, %39
  %82 = icmp slt i32 %79, %38
  %83 = select i1 %81, i1 %82, i1 false
  br i1 %83, label %62, label %43, !llvm.loop !12

84:                                               ; preds = %50, %45
  %85 = phi i32 [ %48, %45 ], [ %61, %50 ]
  %86 = icmp slt i32 %47, %38
  br i1 %86, label %87, label %97

87:                                               ; preds = %84
  %88 = zext i32 %85 to i64
  %89 = sext i32 %47 to i64
  %90 = sext i32 %38 to i64
  %91 = shl nuw nsw i64 %88, 2
  %92 = getelementptr i8, ptr %3, i64 %91
  %93 = shl nsw i64 %89, 2
  %94 = getelementptr i8, ptr %2, i64 %93
  %95 = sub nsw i64 %90, %89
  %96 = shl nsw i64 %95, 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %92, ptr align 4 %94, i64 %96, i1 false)
  br label %97

97:                                               ; preds = %87, %84
  %98 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@")
  %99 = load i32, ptr %4, align 4
  %100 = load i32, ptr %5, align 4
  %101 = add nsw i32 %100, %99
  %102 = icmp sgt i32 %101, 0
  br i1 %102, label %103, label %114

103:                                              ; preds = %97, %103
  %104 = phi i64 [ %108, %103 ], [ 0, %97 ]
  %105 = getelementptr inbounds nuw [200 x i32], ptr %3, i64 0, i64 %104
  %106 = load i32, ptr %105, align 4
  %107 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %106)
  %108 = add nuw nsw i64 %104, 1
  %109 = load i32, ptr %4, align 4
  %110 = load i32, ptr %5, align 4
  %111 = add nsw i32 %110, %109
  %112 = sext i32 %111 to i64
  %113 = icmp slt i64 %108, %112
  br i1 %113, label %103, label %114, !llvm.loop !13

114:                                              ; preds = %103, %97
  %115 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #10
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #10
  call void @llvm.lifetime.end.p0(i64 800, ptr nonnull %3) #10
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %2) #10
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #10
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #10
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #10
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #10
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #10
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10
  ret i32 %7
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @merge(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 {
  %6 = icmp sgt i32 %3, 0
  %7 = icmp sgt i32 %4, 0
  %8 = and i1 %6, %7
  br i1 %8, label %20, label %11

9:                                                ; preds = %20
  %10 = trunc nuw i64 %38 to i32
  br label %11

11:                                               ; preds = %9, %5
  %12 = phi i32 [ 0, %5 ], [ %34, %9 ]
  %13 = phi i32 [ 0, %5 ], [ %37, %9 ]
  %14 = phi i32 [ 0, %5 ], [ %10, %9 ]
  %15 = icmp slt i32 %12, %3
  br i1 %15, label %16, label %44

16:                                               ; preds = %11
  %17 = zext i32 %14 to i64
  %18 = sext i32 %12 to i64
  %19 = sext i32 %3 to i64
  br label %51

20:                                               ; preds = %5, %20
  %21 = phi i64 [ %38, %20 ], [ 0, %5 ]
  %22 = phi i32 [ %37, %20 ], [ 0, %5 ]
  %23 = phi i32 [ %34, %20 ], [ 0, %5 ]
  %24 = zext nneg i32 %23 to i64
  %25 = getelementptr inbounds nuw i32, ptr %0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = zext nneg i32 %22 to i64
  %28 = getelementptr inbounds nuw i32, ptr %1, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp slt i32 %26, %29
  %31 = getelementptr inbounds nuw i32, ptr %2, i64 %21
  %32 = tail call i32 @llvm.smin.i32(i32 %26, i32 %29)
  %33 = zext i1 %30 to i32
  %34 = add nuw nsw i32 %23, %33
  %35 = xor i1 %30, true
  %36 = zext i1 %35 to i32
  %37 = add nuw nsw i32 %22, %36
  store i32 %32, ptr %31, align 4
  %38 = add nuw nsw i64 %21, 1
  %39 = icmp slt i32 %34, %3
  %40 = icmp slt i32 %37, %4
  %41 = select i1 %39, i1 %40, i1 false
  br i1 %41, label %20, label %9, !llvm.loop !12

42:                                               ; preds = %51
  %43 = trunc nuw i64 %57 to i32
  br label %44

44:                                               ; preds = %42, %11
  %45 = phi i32 [ %14, %11 ], [ %43, %42 ]
  %46 = icmp slt i32 %13, %4
  br i1 %46, label %47, label %69

47:                                               ; preds = %44
  %48 = zext i32 %45 to i64
  %49 = sext i32 %13 to i64
  %50 = sext i32 %4 to i64
  br label %60

51:                                               ; preds = %16, %51
  %52 = phi i64 [ %18, %16 ], [ %54, %51 ]
  %53 = phi i64 [ %17, %16 ], [ %57, %51 ]
  %54 = add nsw i64 %52, 1
  %55 = getelementptr inbounds i32, ptr %0, i64 %52
  %56 = load i32, ptr %55, align 4
  %57 = add nuw nsw i64 %53, 1
  %58 = getelementptr inbounds nuw i32, ptr %2, i64 %53
  store i32 %56, ptr %58, align 4
  %59 = icmp eq i64 %54, %19
  br i1 %59, label %42, label %51, !llvm.loop !14

60:                                               ; preds = %47, %60
  %61 = phi i64 [ %49, %47 ], [ %63, %60 ]
  %62 = phi i64 [ %48, %47 ], [ %66, %60 ]
  %63 = add nsw i64 %61, 1
  %64 = getelementptr inbounds i32, ptr %1, i64 %61
  %65 = load i32, ptr %64, align 4
  %66 = add nuw nsw i64 %62, 1
  %67 = getelementptr inbounds nuw i32, ptr %2, i64 %62
  store i32 %65, ptr %67, align 4
  %68 = icmp eq i64 %63, %50
  br i1 %68, label %69, label %60, !llvm.loop !15

69:                                               ; preds = %60, %44
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merging.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
