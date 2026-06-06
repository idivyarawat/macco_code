; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_0o8c8bky\input.ll'
source_filename = "benchmarks\\radix-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$scanf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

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
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %3)
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %4)
  call void @llvm.va_end.p0(ptr nonnull %3)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  ret i32 %4
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %5)
  call void @llvm.va_end.p0(ptr nonnull %4)
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  br label %6

6:                                                ; preds = %28, %0
  %.0 = phi i32 [ 0, %0 ], [ %29, %28 ]
  %7 = load i32, ptr %2, align 4
  %8 = icmp slt i32 %.0, %7
  br i1 %8, label %9, label %30

9:                                                ; preds = %6
  %10 = add nsw i32 %.0, 1
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10)
  %12 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %13 = call noalias ptr @malloc(i64 noundef 16) #5
  %14 = load i32, ptr %3, align 4
  store i32 %14, ptr %13, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  store ptr null, ptr %15, align 8
  %16 = load ptr, ptr @start, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %19

18:                                               ; preds = %9
  store ptr %13, ptr @start, align 8
  br label %27

19:                                               ; preds = %9
  store ptr %16, ptr %1, align 8
  br label %20

20:                                               ; preds = %25, %19
  %21 = load ptr, ptr %1, align 8
  %22 = getelementptr inbounds nuw %struct.node, ptr %21, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  %24 = icmp ne ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %20
  store ptr %23, ptr %1, align 8
  br label %20, !llvm.loop !8

26:                                               ; preds = %20
  %.lcssa = phi ptr [ %22, %20 ]
  store ptr %13, ptr %.lcssa, align 8
  br label %27

27:                                               ; preds = %26, %18
  br label %28

28:                                               ; preds = %27
  %29 = add nsw i32 %.0, 1
  br label %6, !llvm.loop !10

30:                                               ; preds = %6
  call void @radixSort()
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@")
  %32 = load ptr, ptr @start, align 8
  store ptr %32, ptr %1, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %30
  call void @main.extracted(ptr nonnull %1)
  br label %33

33:                                               ; preds = %codeRepl
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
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

4:                                                ; preds = %72, %0
  %.01 = phi i32 [ 1, %0 ], [ %73, %72 ]
  %5 = icmp sle i32 %.01, %3
  br i1 %5, label %6, label %74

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
  br label %7, !llvm.loop !11

16:                                               ; preds = %7
  %17 = load ptr, ptr @start, align 8
  br label %18

18:                                               ; preds = %35, %16
  %.02 = phi ptr [ %17, %16 ], [ %37, %35 ]
  %19 = icmp ne ptr %.02, null
  br i1 %19, label %20, label %38

20:                                               ; preds = %18
  %21 = load i32, ptr %.02, align 8
  %22 = call i32 @digit(i32 noundef %21, i32 noundef %.01)
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %23
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %20
  store ptr %.02, ptr %24, align 8
  br label %32

28:                                               ; preds = %20
  %29 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %23
  %30 = load ptr, ptr %29, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  store ptr %.02, ptr %31, align 8
  br label %32

32:                                               ; preds = %28, %27
  %33 = sext i32 %22 to i64
  %34 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %33
  store ptr %.02, ptr %34, align 8
  br label %35

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 1
  %37 = load ptr, ptr %36, align 8
  br label %18, !llvm.loop !12

38:                                               ; preds = %18
  br label %39

39:                                               ; preds = %44, %38
  %.1 = phi i32 [ 0, %38 ], [ %45, %44 ]
  %40 = sext i32 %.1 to i64
  %41 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %40
  %42 = load ptr, ptr %41, align 8
  %43 = icmp eq ptr %42, null
  br i1 %43, label %44, label %46

44:                                               ; preds = %39
  %45 = add nsw i32 %.1, 1
  br label %39, !llvm.loop !13

46:                                               ; preds = %39
  %.lcssa = phi ptr [ %42, %39 ]
  store ptr %.lcssa, ptr @start, align 8
  br label %47

47:                                               ; preds = %66, %46
  %.2 = phi i32 [ %.1, %46 ], [ %67, %66 ]
  %48 = icmp sle i32 %.2, 8
  br i1 %48, label %49, label %68

49:                                               ; preds = %47
  %50 = add nsw i32 %.2, 1
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %51
  %53 = load ptr, ptr %52, align 8
  %54 = icmp ne ptr %53, null
  br i1 %54, label %55, label %62

55:                                               ; preds = %49
  %56 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %51
  %57 = load ptr, ptr %56, align 8
  %58 = sext i32 %.2 to i64
  %59 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %58
  %60 = load ptr, ptr %59, align 8
  %61 = getelementptr inbounds nuw %struct.node, ptr %60, i32 0, i32 1
  store ptr %57, ptr %61, align 8
  br label %66

62:                                               ; preds = %49
  %63 = sext i32 %.2 to i64
  %64 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %63
  %65 = load ptr, ptr %64, align 8
  store ptr %65, ptr %52, align 8
  br label %66

66:                                               ; preds = %62, %55
  %67 = add nsw i32 %.2, 1
  br label %47, !llvm.loop !14

68:                                               ; preds = %47
  %69 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 9
  %70 = load ptr, ptr %69, align 8
  %71 = getelementptr inbounds nuw %struct.node, ptr %70, i32 0, i32 1
  store ptr null, ptr %71, align 8
  br label %72

72:                                               ; preds = %68
  %73 = add nsw i32 %.01, 1
  br label %4, !llvm.loop !15

74:                                               ; preds = %4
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
  br label %3, !llvm.loop !16

10:                                               ; preds = %3
  ret i32 %.02
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digitsInLargest() #0 {
  %1 = load ptr, ptr @start, align 8
  br label %2

2:                                                ; preds = %8, %0
  %.01 = phi i32 [ 0, %0 ], [ %.1, %8 ]
  %.0 = phi ptr [ %1, %0 ], [ %10, %8 ]
  %3 = icmp ne ptr %.0, null
  br i1 %3, label %4, label %11

4:                                                ; preds = %2
  %5 = load i32, ptr %.0, align 8
  %6 = icmp sgt i32 %5, %.01
  br i1 %6, label %7, label %8

7:                                                ; preds = %4
  br label %8

8:                                                ; preds = %7, %4
  %.1 = phi i32 [ %5, %7 ], [ %.01, %4 ]
  %9 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  br label %2, !llvm.loop !17

11:                                               ; preds = %2
  br label %12

12:                                               ; preds = %14, %11
  %.02 = phi i32 [ 0, %11 ], [ %15, %14 ]
  %.2 = phi i32 [ %.01, %11 ], [ %16, %14 ]
  %13 = icmp ne i32 %.2, 0
  br i1 %13, label %14, label %17

14:                                               ; preds = %12
  %15 = add nsw i32 %.02, 1
  %16 = sdiv i32 %.2, 10
  br label %12, !llvm.loop !18

17:                                               ; preds = %12
  ret i32 %.02
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = call ptr @__local_stdio_printf_options()
  %7 = load i64, ptr %6, align 8
  %8 = or i64 %7, 1
  %9 = call i32 @__stdio_common_vsprintf(i64 noundef %8, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  br label %13

12:                                               ; preds = %5
  br label %13

13:                                               ; preds = %12, %11
  %14 = phi i32 [ -1, %11 ], [ %9, %12 ]
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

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

; Function Attrs: noreturn
declare void @llvm.wasm.throw(i32 immarg, ptr) #4

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %4
  %2 = load ptr, ptr %0, align 8
  %3 = icmp ne ptr %2, null
  br i1 %3, label %4, label %.exitStub

4:                                                ; preds = %1
  %5 = load i32, ptr %2, align 8
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %5)
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %0, align 8
  br label %1, !llvm.loop !19

.exitStub:                                        ; preds = %1
  ret void
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn }
attributes #5 = { allocsize(0) }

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
