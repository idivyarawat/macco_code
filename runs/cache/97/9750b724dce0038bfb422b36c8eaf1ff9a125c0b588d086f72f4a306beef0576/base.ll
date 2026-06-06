; ModuleID = 'benchmarks\selection-sort.c'
source_filename = "benchmarks\\selection-sort.c"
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
@str = private unnamed_addr constant [19 x i8] c"Sorted array is : \00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #7
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %5 = load i32, ptr %2, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %14, label %107

7:                                                ; preds = %14
  %8 = icmp sgt i32 %21, 1
  br i1 %8, label %9, label %107

9:                                                ; preds = %7
  %10 = add nsw i32 %21, -1
  %11 = zext nneg i32 %10 to i64
  %12 = zext nneg i32 %21 to i64
  %13 = add nsw i64 %12, -2
  br label %24

14:                                               ; preds = %0, %14
  %15 = phi i64 [ %16, %14 ], [ 0, %0 ]
  %16 = add nuw nsw i64 %15, 1
  %17 = trunc nuw nsw i64 %16 to i32
  %18 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %17)
  %19 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %15
  %20 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %19)
  %21 = load i32, ptr %2, align 4
  %22 = sext i32 %21 to i64
  %23 = icmp slt i64 %16, %22
  br i1 %23, label %14, label %7, !llvm.loop !8

24:                                               ; preds = %104, %9
  %25 = phi i64 [ 0, %9 ], [ %30, %104 ]
  %26 = phi i64 [ 1, %9 ], [ %105, %104 ]
  %27 = xor i64 %25, -1
  %28 = add nsw i64 %27, %12
  %29 = sub i64 %13, %25
  %30 = add nuw nsw i64 %25, 1
  %31 = trunc nuw nsw i64 %25 to i32
  %32 = and i64 %28, 3
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %49, label %34

34:                                               ; preds = %24, %34
  %35 = phi i64 [ %46, %34 ], [ %26, %24 ]
  %36 = phi i32 [ %45, %34 ], [ %31, %24 ]
  %37 = phi i64 [ %47, %34 ], [ 0, %24 ]
  %38 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %35
  %39 = load i32, ptr %38, align 4
  %40 = sext i32 %36 to i64
  %41 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %40
  %42 = load i32, ptr %41, align 4
  %43 = icmp slt i32 %39, %42
  %44 = trunc nuw nsw i64 %35 to i32
  %45 = select i1 %43, i32 %44, i32 %36
  %46 = add nuw nsw i64 %35, 1
  %47 = add i64 %37, 1
  %48 = icmp eq i64 %47, %32
  br i1 %48, label %49, label %34, !llvm.loop !10

49:                                               ; preds = %34, %24
  %50 = phi i32 [ poison, %24 ], [ %45, %34 ]
  %51 = phi i64 [ %26, %24 ], [ %46, %34 ]
  %52 = phi i32 [ %31, %24 ], [ %45, %34 ]
  %53 = icmp ult i64 %29, 3
  br i1 %53, label %94, label %54

54:                                               ; preds = %49, %54
  %55 = phi i64 [ %92, %54 ], [ %51, %49 ]
  %56 = phi i32 [ %91, %54 ], [ %52, %49 ]
  %57 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %55
  %58 = load i32, ptr %57, align 4
  %59 = sext i32 %56 to i64
  %60 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %59
  %61 = load i32, ptr %60, align 4
  %62 = icmp slt i32 %58, %61
  %63 = trunc nuw nsw i64 %55 to i32
  %64 = select i1 %62, i32 %63, i32 %56
  %65 = add nuw nsw i64 %55, 1
  %66 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %65
  %67 = load i32, ptr %66, align 4
  %68 = sext i32 %64 to i64
  %69 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %68
  %70 = load i32, ptr %69, align 4
  %71 = icmp slt i32 %67, %70
  %72 = trunc nuw nsw i64 %65 to i32
  %73 = select i1 %71, i32 %72, i32 %64
  %74 = add nuw nsw i64 %55, 2
  %75 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %74
  %76 = load i32, ptr %75, align 4
  %77 = sext i32 %73 to i64
  %78 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %77
  %79 = load i32, ptr %78, align 4
  %80 = icmp slt i32 %76, %79
  %81 = trunc nuw nsw i64 %74 to i32
  %82 = select i1 %80, i32 %81, i32 %73
  %83 = add nuw nsw i64 %55, 3
  %84 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %83
  %85 = load i32, ptr %84, align 4
  %86 = sext i32 %82 to i64
  %87 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %86
  %88 = load i32, ptr %87, align 4
  %89 = icmp slt i32 %85, %88
  %90 = trunc nuw nsw i64 %83 to i32
  %91 = select i1 %89, i32 %90, i32 %82
  %92 = add nuw nsw i64 %55, 4
  %93 = icmp eq i64 %92, %12
  br i1 %93, label %94, label %54, !llvm.loop !12

94:                                               ; preds = %54, %49
  %95 = phi i32 [ %50, %49 ], [ %91, %54 ]
  %96 = zext i32 %95 to i64
  %97 = icmp eq i64 %25, %96
  br i1 %97, label %104, label %98

98:                                               ; preds = %94
  %99 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %25
  %100 = load i32, ptr %99, align 4
  %101 = sext i32 %95 to i64
  %102 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %101
  %103 = load i32, ptr %102, align 4
  store i32 %103, ptr %99, align 4
  store i32 %100, ptr %102, align 4
  br label %104

104:                                              ; preds = %94, %98
  %105 = add nuw nsw i64 %26, 1
  %106 = icmp eq i64 %30, %11
  br i1 %106, label %107, label %24, !llvm.loop !13

107:                                              ; preds = %104, %0, %7
  %108 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %109 = load i32, ptr %2, align 4
  %110 = icmp sgt i32 %109, 0
  br i1 %110, label %111, label %120

111:                                              ; preds = %107, %111
  %112 = phi i64 [ %116, %111 ], [ 0, %107 ]
  %113 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %112
  %114 = load i32, ptr %113, align 4
  %115 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %114)
  %116 = add nuw nsw i64 %112, 1
  %117 = load i32, ptr %2, align 4
  %118 = sext i32 %117 to i64
  %119 = icmp slt i64 %116, %118
  br i1 %119, label %111, label %120, !llvm.loop !14

120:                                              ; preds = %111, %107
  %121 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #7
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #7
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #7
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #7
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #7
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #7
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #7
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #7
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #7
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #7
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #4 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #5

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #4 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #6

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #4 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\selection-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
