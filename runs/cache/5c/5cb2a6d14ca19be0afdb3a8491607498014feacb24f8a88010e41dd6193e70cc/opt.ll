; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_j00hd_14\input.ll'
source_filename = "benchmarks\\address-calculation-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the number of elements in the list : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Sorted list is :\0A\00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@start = dso_local global [6 x ptr] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  br label %5

5:                                                ; preds = %14, %0
  %.0 = phi i32 [ 0, %0 ], [ %15, %14 ]
  %6 = load i32, ptr %2, align 4
  %7 = icmp slt i32 %.0, %6
  br i1 %7, label %8, label %16

8:                                                ; preds = %5
  %9 = add nsw i32 %.0, 1
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %9)
  %11 = sext i32 %.0 to i64
  %12 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %11
  %13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %12)
  br label %14

14:                                               ; preds = %8
  %15 = add nsw i32 %.0, 1
  br label %5, !llvm.loop !8

16:                                               ; preds = %5
  %17 = load i32, ptr %2, align 4
  %18 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 0
  call void @addrCalSort(ptr noundef %18, i32 noundef %17)
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@")
  br label %20

20:                                               ; preds = %28, %16
  %.1 = phi i32 [ 0, %16 ], [ %29, %28 ]
  %21 = load i32, ptr %2, align 4
  %22 = icmp slt i32 %.1, %21
  br i1 %22, label %23, label %30

23:                                               ; preds = %20
  %24 = sext i32 %.1 to i64
  %25 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %26)
  br label %28

28:                                               ; preds = %23
  %29 = add nsw i32 %.1, 1
  br label %20, !llvm.loop !10

30:                                               ; preds = %20
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @addrCalSort(ptr noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %8, %2
  %.02 = phi i32 [ 0, %2 ], [ %9, %8 ]
  %4 = icmp sle i32 %.02, 5
  br i1 %4, label %5, label %10

5:                                                ; preds = %3
  %6 = sext i32 %.02 to i64
  %7 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %6
  store ptr null, ptr %7, align 8
  br label %8

8:                                                ; preds = %5
  %9 = add nsw i32 %.02, 1
  br label %3, !llvm.loop !11

10:                                               ; preds = %3
  br label %11

11:                                               ; preds = %23, %10
  %.13 = phi i32 [ 0, %10 ], [ %24, %23 ]
  %.01 = phi i32 [ 0, %10 ], [ %.1, %23 ]
  %12 = icmp slt i32 %.13, %1
  br i1 %12, label %13, label %25

13:                                               ; preds = %11
  %14 = sext i32 %.13 to i64
  %15 = getelementptr inbounds i32, ptr %0, i64 %14
  %16 = load i32, ptr %15, align 4
  %17 = icmp sgt i32 %16, %.01
  br i1 %17, label %18, label %22

18:                                               ; preds = %13
  %19 = sext i32 %.13 to i64
  %20 = getelementptr inbounds i32, ptr %0, i64 %19
  %21 = load i32, ptr %20, align 4
  br label %22

22:                                               ; preds = %18, %13
  %.1 = phi i32 [ %21, %18 ], [ %.01, %13 ]
  br label %23

23:                                               ; preds = %22
  %24 = add nsw i32 %.13, 1
  br label %11, !llvm.loop !12

25:                                               ; preds = %11
  br label %26

26:                                               ; preds = %36, %25
  %.2 = phi i32 [ 0, %25 ], [ %37, %36 ]
  %27 = icmp slt i32 %.2, %1
  br i1 %27, label %28, label %38

28:                                               ; preds = %26
  %29 = sext i32 %.2 to i64
  %30 = getelementptr inbounds i32, ptr %0, i64 %29
  %31 = load i32, ptr %30, align 4
  %32 = call i32 @hashFn(i32 noundef %31, i32 noundef %.01)
  %33 = sext i32 %.2 to i64
  %34 = getelementptr inbounds i32, ptr %0, i64 %33
  %35 = load i32, ptr %34, align 4
  call void @insertInList(i32 noundef %35, i32 noundef %32)
  br label %36

36:                                               ; preds = %28
  %37 = add nsw i32 %.2, 1
  br label %26, !llvm.loop !13

38:                                               ; preds = %26
  br label %39

39:                                               ; preds = %56, %38
  %.04 = phi i32 [ 0, %38 ], [ %57, %56 ]
  %.3 = phi i32 [ 0, %38 ], [ %.4, %56 ]
  %40 = icmp sle i32 %.04, 5
  br i1 %40, label %41, label %58

41:                                               ; preds = %39
  %42 = sext i32 %.04 to i64
  %43 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %42
  %44 = load ptr, ptr %43, align 8
  br label %45

45:                                               ; preds = %47, %41
  %.4 = phi i32 [ %.3, %41 ], [ %50, %47 ]
  %.0 = phi ptr [ %44, %41 ], [ %54, %47 ]
  %46 = icmp ne ptr %.0, null
  br i1 %46, label %47, label %55

47:                                               ; preds = %45
  %48 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %49 = load i32, ptr %48, align 8
  %50 = add nsw i32 %.4, 1
  %51 = sext i32 %.4 to i64
  %52 = getelementptr inbounds i32, ptr %0, i64 %51
  store i32 %49, ptr %52, align 4
  %53 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %54 = load ptr, ptr %53, align 8
  br label %45, !llvm.loop !14

55:                                               ; preds = %45
  br label %56

56:                                               ; preds = %55
  %57 = add nsw i32 %.04, 1
  br label %39, !llvm.loop !15

58:                                               ; preds = %39
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hashFn(i32 noundef %0, i32 noundef %1) #0 {
  %3 = sitofp i32 %0 to float
  %4 = sitofp i32 %1 to float
  %5 = fdiv float %3, %4
  %6 = fmul float %5, 5.000000e+00
  %7 = fptosi float %6 to i32
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertInList(i32 noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %0, ptr %4, align 8
  %5 = sext i32 %1 to i64
  %6 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %5
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %16, label %9

9:                                                ; preds = %2
  %10 = sext i32 %1 to i64
  %11 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %10
  %12 = load ptr, ptr %11, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 0
  %14 = load i32, ptr %13, align 8
  %15 = icmp slt i32 %0, %14
  br i1 %15, label %16, label %23

16:                                               ; preds = %9, %2
  %17 = sext i32 %1 to i64
  %18 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %17
  %19 = load ptr, ptr %18, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %19, ptr %20, align 8
  %21 = sext i32 %1 to i64
  %22 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %21
  store ptr %3, ptr %22, align 8
  br label %47

23:                                               ; preds = %9
  %24 = sext i32 %1 to i64
  %25 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %24
  %26 = load ptr, ptr %25, align 8
  br label %27

27:                                               ; preds = %39, %23
  %.0 = phi ptr [ %26, %23 ], [ %41, %39 ]
  %28 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %29 = load ptr, ptr %28, align 8
  %30 = icmp ne ptr %29, null
  br i1 %30, label %31, label %37

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %33 = load ptr, ptr %32, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 0
  %35 = load i32, ptr %34, align 8
  %36 = icmp slt i32 %35, %0
  br label %37

37:                                               ; preds = %31, %27
  %38 = phi i1 [ false, %27 ], [ %36, %31 ]
  br i1 %38, label %39, label %42

39:                                               ; preds = %37
  %40 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %41 = load ptr, ptr %40, align 8
  br label %27, !llvm.loop !16

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %44 = load ptr, ptr %43, align 8
  %45 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %44, ptr %45, align 8
  %46 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  store ptr %3, ptr %46, align 8
  br label %47

47:                                               ; preds = %42, %16
  ret void
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\address-calculation-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
