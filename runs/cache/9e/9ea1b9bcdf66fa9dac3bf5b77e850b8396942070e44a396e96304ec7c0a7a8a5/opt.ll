; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_8m6jrmdq\input.ll'
source_filename = "benchmarks\\radix-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@start = dso_local global ptr null, align 8
@"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Enter number of elements in the list : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Sorted list is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  br label %5

5:                                                ; preds = %31, %0
  %.0 = phi i32 [ 0, %0 ], [ %32, %31 ]
  %6 = load i32, ptr %1, align 4
  %7 = icmp slt i32 %.0, %6
  br i1 %7, label %8, label %33

8:                                                ; preds = %5
  %9 = add nsw i32 %.0, 1
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %9)
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %12 = call noalias ptr @malloc(i64 noundef 16) #4
  %13 = load i32, ptr %2, align 4
  %14 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 0
  store i32 %13, ptr %14, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  store ptr null, ptr %15, align 8
  %16 = load ptr, ptr @start, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %19

18:                                               ; preds = %8
  store ptr %12, ptr @start, align 8
  br label %30

19:                                               ; preds = %8
  %20 = load ptr, ptr @start, align 8
  br label %21

21:                                               ; preds = %25, %19
  %.01 = phi ptr [ %20, %19 ], [ %27, %25 ]
  %22 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  %24 = icmp ne ptr %23, null
  br i1 %24, label %25, label %28

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  br label %21, !llvm.loop !8

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  store ptr %12, ptr %29, align 8
  br label %30

30:                                               ; preds = %28, %18
  br label %31

31:                                               ; preds = %30
  %32 = add nsw i32 %.0, 1
  br label %5, !llvm.loop !10

33:                                               ; preds = %5
  call void @radixSort()
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@")
  %35 = load ptr, ptr @start, align 8
  br label %36

36:                                               ; preds = %38, %33
  %.1 = phi ptr [ %35, %33 ], [ %43, %38 ]
  %37 = icmp ne ptr %.1, null
  br i1 %37, label %38, label %44

38:                                               ; preds = %36
  %39 = getelementptr inbounds nuw %struct.node, ptr %.1, i32 0, i32 0
  %40 = load i32, ptr %39, align 8
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %40)
  %42 = getelementptr inbounds nuw %struct.node, ptr %.1, i32 0, i32 1
  %43 = load ptr, ptr %42, align 8
  br label %36, !llvm.loop !11

44:                                               ; preds = %36
  %45 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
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

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @radixSort() #0 {
  %1 = alloca [10 x ptr], align 16
  %2 = alloca [10 x ptr], align 16
  %3 = call i32 @digitsInLargest()
  br label %4

4:                                                ; preds = %84, %0
  %.01 = phi i32 [ 1, %0 ], [ %85, %84 ]
  %5 = icmp sle i32 %.01, %3
  br i1 %5, label %6, label %86

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %14, %6
  %.0 = phi i32 [ 0, %6 ], [ %15, %14 ]
  %8 = icmp sle i32 %.0, 9
  br i1 %8, label %9, label %16

9:                                                ; preds = %7
  %10 = sext i32 %.0 to i64
  %11 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %10
  store ptr null, ptr %11, align 8
  %12 = sext i32 %.0 to i64
  %13 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %12
  store ptr null, ptr %13, align 8
  br label %14

14:                                               ; preds = %9
  %15 = add nsw i32 %.0, 1
  br label %7, !llvm.loop !12

16:                                               ; preds = %7
  %17 = load ptr, ptr @start, align 8
  br label %18

18:                                               ; preds = %39, %16
  %.02 = phi ptr [ %17, %16 ], [ %41, %39 ]
  %19 = icmp ne ptr %.02, null
  br i1 %19, label %20, label %42

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 0
  %22 = load i32, ptr %21, align 8
  %23 = call i32 @digit(i32 noundef %22, i32 noundef %.01)
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %24
  %26 = load ptr, ptr %25, align 8
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %31

28:                                               ; preds = %20
  %29 = sext i32 %23 to i64
  %30 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %29
  store ptr %.02, ptr %30, align 8
  br label %36

31:                                               ; preds = %20
  %32 = sext i32 %23 to i64
  %33 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %32
  %34 = load ptr, ptr %33, align 8
  %35 = getelementptr inbounds nuw %struct.node, ptr %34, i32 0, i32 1
  store ptr %.02, ptr %35, align 8
  br label %36

36:                                               ; preds = %31, %28
  %37 = sext i32 %23 to i64
  %38 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %37
  store ptr %.02, ptr %38, align 8
  br label %39

39:                                               ; preds = %36
  %40 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 1
  %41 = load ptr, ptr %40, align 8
  br label %18, !llvm.loop !13

42:                                               ; preds = %18
  br label %43

43:                                               ; preds = %48, %42
  %.1 = phi i32 [ 0, %42 ], [ %49, %48 ]
  %44 = sext i32 %.1 to i64
  %45 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %44
  %46 = load ptr, ptr %45, align 8
  %47 = icmp eq ptr %46, null
  br i1 %47, label %48, label %50

48:                                               ; preds = %43
  %49 = add nsw i32 %.1, 1
  br label %43, !llvm.loop !14

50:                                               ; preds = %43
  %51 = sext i32 %.1 to i64
  %52 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %51
  %53 = load ptr, ptr %52, align 8
  store ptr %53, ptr @start, align 8
  br label %54

54:                                               ; preds = %78, %50
  %.2 = phi i32 [ %.1, %50 ], [ %79, %78 ]
  %55 = icmp sle i32 %.2, 8
  br i1 %55, label %56, label %80

56:                                               ; preds = %54
  %57 = add nsw i32 %.2, 1
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %58
  %60 = load ptr, ptr %59, align 8
  %61 = icmp ne ptr %60, null
  br i1 %61, label %62, label %71

62:                                               ; preds = %56
  %63 = add nsw i32 %.2, 1
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %64
  %66 = load ptr, ptr %65, align 8
  %67 = sext i32 %.2 to i64
  %68 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %67
  %69 = load ptr, ptr %68, align 8
  %70 = getelementptr inbounds nuw %struct.node, ptr %69, i32 0, i32 1
  store ptr %66, ptr %70, align 8
  br label %78

71:                                               ; preds = %56
  %72 = sext i32 %.2 to i64
  %73 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %72
  %74 = load ptr, ptr %73, align 8
  %75 = add nsw i32 %.2, 1
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %76
  store ptr %74, ptr %77, align 8
  br label %78

78:                                               ; preds = %71, %62
  %79 = add nsw i32 %.2, 1
  br label %54, !llvm.loop !15

80:                                               ; preds = %54
  %81 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 9
  %82 = load ptr, ptr %81, align 8
  %83 = getelementptr inbounds nuw %struct.node, ptr %82, i32 0, i32 1
  store ptr null, ptr %83, align 8
  br label %84

84:                                               ; preds = %80
  %85 = add nsw i32 %.01, 1
  br label %4, !llvm.loop !16

86:                                               ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit(i32 noundef %0, i32 noundef %1) #0 {
  br label %3

3:                                                ; preds = %8, %2
  %.02 = phi i32 [ undef, %2 ], [ %6, %8 ]
  %.01 = phi i32 [ %0, %2 ], [ %7, %8 ]
  %.0 = phi i32 [ 1, %2 ], [ %9, %8 ]
  %4 = icmp sle i32 %.0, %1
  br i1 %4, label %5, label %10

5:                                                ; preds = %3
  %6 = srem i32 %.01, 10
  %7 = sdiv i32 %.01, 10
  br label %8

8:                                                ; preds = %5
  %9 = add nsw i32 %.0, 1
  br label %3, !llvm.loop !17

10:                                               ; preds = %3
  ret i32 %.02
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digitsInLargest() #0 {
  %1 = load ptr, ptr @start, align 8
  br label %2

2:                                                ; preds = %11, %0
  %.01 = phi i32 [ 0, %0 ], [ %.1, %11 ]
  %.0 = phi ptr [ %1, %0 ], [ %13, %11 ]
  %3 = icmp ne ptr %.0, null
  br i1 %3, label %4, label %14

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %6 = load i32, ptr %5, align 8
  %7 = icmp sgt i32 %6, %.01
  br i1 %7, label %8, label %11

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %10 = load i32, ptr %9, align 8
  br label %11

11:                                               ; preds = %8, %4
  %.1 = phi i32 [ %10, %8 ], [ %.01, %4 ]
  %12 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  br label %2, !llvm.loop !18

14:                                               ; preds = %2
  br label %15

15:                                               ; preds = %17, %14
  %.02 = phi i32 [ 0, %14 ], [ %18, %17 ]
  %.2 = phi i32 [ %.01, %14 ], [ %19, %17 ]
  %16 = icmp ne i32 %.2, 0
  br i1 %16, label %17, label %20

17:                                               ; preds = %15
  %18 = add nsw i32 %.02, 1
  %19 = sdiv i32 %.2, 10
  br label %15, !llvm.loop !19

20:                                               ; preds = %15
  ret i32 %.02
}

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
