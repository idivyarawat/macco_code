; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_35qtapbd\input.ll'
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

6:                                                ; preds = %34, %0
  %.0 = phi i32 [ 0, %0 ], [ %35, %34 ]
  %7 = load i32, ptr %2, align 4
  %8 = icmp slt i32 %.0, %7
  br i1 %8, label %9, label %36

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
  br label %33

19:                                               ; preds = %9
  %20 = load ptr, ptr @start, align 8
  store ptr %20, ptr %1, align 8
  br label %21

21:                                               ; preds = %26, %19
  %22 = load ptr, ptr %1, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  %24 = load ptr, ptr %23, align 8
  %25 = icmp ne ptr %24, null
  br i1 %25, label %26, label %30

26:                                               ; preds = %21
  %27 = load ptr, ptr %1, align 8
  %28 = getelementptr inbounds nuw %struct.node, ptr %27, i32 0, i32 1
  %29 = load ptr, ptr %28, align 8
  store ptr %29, ptr %1, align 8
  br label %21, !llvm.loop !8

30:                                               ; preds = %21
  %31 = load ptr, ptr %1, align 8
  %32 = getelementptr inbounds nuw %struct.node, ptr %31, i32 0, i32 1
  store ptr %13, ptr %32, align 8
  br label %33

33:                                               ; preds = %30, %18
  br label %34

34:                                               ; preds = %33
  %35 = add nsw i32 %.0, 1
  br label %6, !llvm.loop !10

36:                                               ; preds = %6
  call void @radixSort()
  %37 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@")
  %38 = load ptr, ptr @start, align 8
  store ptr %38, ptr %1, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %36
  call void @main.extracted(ptr nonnull %1)
  br label %39

39:                                               ; preds = %codeRepl
  %40 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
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

4:                                                ; preds = %83, %0
  %.01 = phi i32 [ 1, %0 ], [ %84, %83 ]
  %5 = icmp sle i32 %.01, %3
  br i1 %5, label %6, label %85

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

18:                                               ; preds = %38, %16
  %.02 = phi ptr [ %17, %16 ], [ %40, %38 ]
  %19 = icmp ne ptr %.02, null
  br i1 %19, label %20, label %41

20:                                               ; preds = %18
  %21 = load i32, ptr %.02, align 8
  %22 = call i32 @digit(i32 noundef %21, i32 noundef %.01)
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %23
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %30

27:                                               ; preds = %20
  %28 = sext i32 %22 to i64
  %29 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %28
  store ptr %.02, ptr %29, align 8
  br label %35

30:                                               ; preds = %20
  %31 = sext i32 %22 to i64
  %32 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %31
  %33 = load ptr, ptr %32, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 1
  store ptr %.02, ptr %34, align 8
  br label %35

35:                                               ; preds = %30, %27
  %36 = sext i32 %22 to i64
  %37 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %36
  store ptr %.02, ptr %37, align 8
  br label %38

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 1
  %40 = load ptr, ptr %39, align 8
  br label %18, !llvm.loop !12

41:                                               ; preds = %18
  br label %42

42:                                               ; preds = %47, %41
  %.1 = phi i32 [ 0, %41 ], [ %48, %47 ]
  %43 = sext i32 %.1 to i64
  %44 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %43
  %45 = load ptr, ptr %44, align 8
  %46 = icmp eq ptr %45, null
  br i1 %46, label %47, label %49

47:                                               ; preds = %42
  %48 = add nsw i32 %.1, 1
  br label %42, !llvm.loop !13

49:                                               ; preds = %42
  %50 = sext i32 %.1 to i64
  %51 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %50
  %52 = load ptr, ptr %51, align 8
  store ptr %52, ptr @start, align 8
  br label %53

53:                                               ; preds = %77, %49
  %.2 = phi i32 [ %.1, %49 ], [ %78, %77 ]
  %54 = icmp sle i32 %.2, 8
  br i1 %54, label %55, label %79

55:                                               ; preds = %53
  %56 = add nsw i32 %.2, 1
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %57
  %59 = load ptr, ptr %58, align 8
  %60 = icmp ne ptr %59, null
  br i1 %60, label %61, label %70

61:                                               ; preds = %55
  %62 = add nsw i32 %.2, 1
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %63
  %65 = load ptr, ptr %64, align 8
  %66 = sext i32 %.2 to i64
  %67 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %66
  %68 = load ptr, ptr %67, align 8
  %69 = getelementptr inbounds nuw %struct.node, ptr %68, i32 0, i32 1
  store ptr %65, ptr %69, align 8
  br label %77

70:                                               ; preds = %55
  %71 = sext i32 %.2 to i64
  %72 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %71
  %73 = load ptr, ptr %72, align 8
  %74 = add nsw i32 %.2, 1
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %75
  store ptr %73, ptr %76, align 8
  br label %77

77:                                               ; preds = %70, %61
  %78 = add nsw i32 %.2, 1
  br label %53, !llvm.loop !14

79:                                               ; preds = %53
  %80 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 9
  %81 = load ptr, ptr %80, align 8
  %82 = getelementptr inbounds nuw %struct.node, ptr %81, i32 0, i32 1
  store ptr null, ptr %82, align 8
  br label %83

83:                                               ; preds = %79
  %84 = add nsw i32 %.01, 1
  br label %4, !llvm.loop !15

85:                                               ; preds = %4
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

2:                                                ; preds = %9, %0
  %.01 = phi i32 [ 0, %0 ], [ %.1, %9 ]
  %.0 = phi ptr [ %1, %0 ], [ %11, %9 ]
  %3 = icmp ne ptr %.0, null
  br i1 %3, label %4, label %12

4:                                                ; preds = %2
  %5 = load i32, ptr %.0, align 8
  %6 = icmp sgt i32 %5, %.01
  br i1 %6, label %7, label %9

7:                                                ; preds = %4
  %8 = load i32, ptr %.0, align 8
  br label %9

9:                                                ; preds = %7, %4
  %.1 = phi i32 [ %8, %7 ], [ %.01, %4 ]
  %10 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  br label %2, !llvm.loop !17

12:                                               ; preds = %2
  br label %13

13:                                               ; preds = %15, %12
  %.02 = phi i32 [ 0, %12 ], [ %16, %15 ]
  %.2 = phi i32 [ %.01, %12 ], [ %17, %15 ]
  %14 = icmp ne i32 %.2, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %13
  %16 = add nsw i32 %.02, 1
  %17 = sdiv i32 %.2, 10
  br label %13, !llvm.loop !18

18:                                               ; preds = %13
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
  %5 = load ptr, ptr %0, align 8
  %6 = load i32, ptr %5, align 8
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %6)
  %8 = load ptr, ptr %0, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %0, align 8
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
