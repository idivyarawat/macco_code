; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_mr7rrnsv\input.ll'
source_filename = "benchmarks\\merging-sorted-lists.c"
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

$"??_C@_08CDMMFPFP@List1?5?3?5?$AA@" = comdat any

$"??_C@_08GEGMCFIP@List2?5?3?5?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_08CDMMFPFP@List1?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"List1 : \00", comdat, align 1
@"??_C@_08GEGMCFIP@List2?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"List2 : \00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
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
  %1 = call ptr @createSortedList(ptr noundef null)
  %2 = call ptr @createSortedList(ptr noundef null)
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08CDMMFPFP@List1?5?3?5?$AA@")
  call void @displayList(ptr noundef %1)
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_08GEGMCFIP@List2?5?3?5?$AA@")
  call void @displayList(ptr noundef %2)
  %5 = call ptr @merge(ptr noundef %1, ptr noundef %2)
  call void @displayList(ptr noundef %5)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createSortedList(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  br label %6

6:                                                ; preds = %14, %1
  %.01 = phi i32 [ 1, %1 ], [ %15, %14 ]
  %.0 = phi ptr [ null, %1 ], [ %13, %14 ]
  %7 = load i32, ptr %2, align 4
  %8 = icmp sle i32 %.01, %7
  br i1 %8, label %9, label %16

9:                                                ; preds = %6
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %12 = load i32, ptr %3, align 4
  %13 = call ptr @insertInOrder(ptr noundef %.0, i32 noundef %12)
  br label %14

14:                                               ; preds = %9
  %15 = add nsw i32 %.01, 1
  br label %6, !llvm.loop !8

16:                                               ; preds = %6
  ret ptr %.0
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
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %16

5:                                                ; preds = %1
  br label %6

6:                                                ; preds = %8, %5
  %.0 = phi ptr [ %0, %5 ], [ %13, %8 ]
  %7 = icmp ne ptr %.0, null
  br i1 %7, label %8, label %14

8:                                                ; preds = %6
  %9 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %10 = load i32, ptr %9, align 8
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  br label %6, !llvm.loop !10

14:                                               ; preds = %6
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %16

16:                                               ; preds = %14, %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @merge(ptr noundef %0, ptr noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr null, ptr %4, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 0
  %6 = load i32, ptr %5, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %1, i32 0, i32 0
  %8 = load i32, ptr %7, align 8
  %9 = icmp sle i32 %6, %8
  br i1 %9, label %10, label %16

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 0
  %12 = load i32, ptr %11, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %12, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  br label %22

16:                                               ; preds = %2
  %17 = getelementptr inbounds nuw %struct.node, ptr %1, i32 0, i32 0
  %18 = load i32, ptr %17, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %18, ptr %19, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %1, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  br label %22

22:                                               ; preds = %16, %10
  %.01 = phi ptr [ %15, %10 ], [ %0, %16 ]
  %.0 = phi ptr [ %1, %10 ], [ %21, %16 ]
  br label %23

23:                                               ; preds = %48, %22
  %.05 = phi ptr [ %3, %22 ], [ %30, %48 ]
  %.12 = phi ptr [ %.01, %22 ], [ %.23, %48 ]
  %.1 = phi ptr [ %.0, %22 ], [ %.2, %48 ]
  %24 = icmp ne ptr %.12, null
  br i1 %24, label %25, label %27

25:                                               ; preds = %23
  %26 = icmp ne ptr %.1, null
  br label %27

27:                                               ; preds = %25, %23
  %28 = phi i1 [ false, %23 ], [ %26, %25 ]
  br i1 %28, label %29, label %51

29:                                               ; preds = %27
  %30 = call noalias ptr @malloc(i64 noundef 16) #4
  %31 = getelementptr inbounds nuw %struct.node, ptr %.12, i32 0, i32 0
  %32 = load i32, ptr %31, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %.1, i32 0, i32 0
  %34 = load i32, ptr %33, align 8
  %35 = icmp sle i32 %32, %34
  br i1 %35, label %36, label %42

36:                                               ; preds = %29
  %37 = getelementptr inbounds nuw %struct.node, ptr %.12, i32 0, i32 0
  %38 = load i32, ptr %37, align 8
  %39 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 0
  store i32 %38, ptr %39, align 8
  %40 = getelementptr inbounds nuw %struct.node, ptr %.12, i32 0, i32 1
  %41 = load ptr, ptr %40, align 8
  br label %48

42:                                               ; preds = %29
  %43 = getelementptr inbounds nuw %struct.node, ptr %.1, i32 0, i32 0
  %44 = load i32, ptr %43, align 8
  %45 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 0
  store i32 %44, ptr %45, align 8
  %46 = getelementptr inbounds nuw %struct.node, ptr %.1, i32 0, i32 1
  %47 = load ptr, ptr %46, align 8
  br label %48

48:                                               ; preds = %42, %36
  %.23 = phi ptr [ %41, %36 ], [ %.12, %42 ]
  %.2 = phi ptr [ %.1, %36 ], [ %47, %42 ]
  %49 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  store ptr null, ptr %49, align 8
  %50 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  store ptr %30, ptr %50, align 8
  br label %23, !llvm.loop !11

51:                                               ; preds = %27
  br label %52

52:                                               ; preds = %54, %51
  %.16 = phi ptr [ %.05, %51 ], [ %55, %54 ]
  %.34 = phi ptr [ %.12, %51 ], [ %62, %54 ]
  %53 = icmp ne ptr %.34, null
  br i1 %53, label %54, label %63

54:                                               ; preds = %52
  %55 = call noalias ptr @malloc(i64 noundef 16) #4
  %56 = getelementptr inbounds nuw %struct.node, ptr %.34, i32 0, i32 0
  %57 = load i32, ptr %56, align 8
  %58 = getelementptr inbounds nuw %struct.node, ptr %55, i32 0, i32 0
  store i32 %57, ptr %58, align 8
  %59 = getelementptr inbounds nuw %struct.node, ptr %55, i32 0, i32 1
  store ptr null, ptr %59, align 8
  %60 = getelementptr inbounds nuw %struct.node, ptr %.16, i32 0, i32 1
  store ptr %55, ptr %60, align 8
  %61 = getelementptr inbounds nuw %struct.node, ptr %.34, i32 0, i32 1
  %62 = load ptr, ptr %61, align 8
  br label %52, !llvm.loop !12

63:                                               ; preds = %52
  br label %64

64:                                               ; preds = %66, %63
  %.27 = phi ptr [ %.16, %63 ], [ %67, %66 ]
  %.3 = phi ptr [ %.1, %63 ], [ %74, %66 ]
  %65 = icmp ne ptr %.3, null
  br i1 %65, label %66, label %75

66:                                               ; preds = %64
  %67 = call noalias ptr @malloc(i64 noundef 16) #4
  %68 = getelementptr inbounds nuw %struct.node, ptr %.3, i32 0, i32 0
  %69 = load i32, ptr %68, align 8
  %70 = getelementptr inbounds nuw %struct.node, ptr %67, i32 0, i32 0
  store i32 %69, ptr %70, align 8
  %71 = getelementptr inbounds nuw %struct.node, ptr %67, i32 0, i32 1
  store ptr null, ptr %71, align 8
  %72 = getelementptr inbounds nuw %struct.node, ptr %.27, i32 0, i32 1
  store ptr %67, ptr %72, align 8
  %73 = getelementptr inbounds nuw %struct.node, ptr %.3, i32 0, i32 1
  %74 = load ptr, ptr %73, align 8
  br label %64, !llvm.loop !13

75:                                               ; preds = %64
  ret ptr %3
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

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

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInOrder(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %1, ptr %4, align 8
  %5 = icmp eq ptr %0, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 0
  %8 = load i32, ptr %7, align 8
  %9 = icmp slt i32 %1, %8
  br i1 %9, label %10, label %12

10:                                               ; preds = %6, %2
  %11 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %0, ptr %11, align 8
  br label %34

12:                                               ; preds = %6
  br label %13

13:                                               ; preds = %25, %12
  %.01 = phi ptr [ %0, %12 ], [ %27, %25 ]
  %14 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %23

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 0
  %21 = load i32, ptr %20, align 8
  %22 = icmp slt i32 %21, %1
  br label %23

23:                                               ; preds = %17, %13
  %24 = phi i1 [ false, %13 ], [ %22, %17 ]
  br i1 %24, label %25, label %28

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  br label %13, !llvm.loop !14

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %30 = load ptr, ptr %29, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %30, ptr %31, align 8
  %32 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  store ptr %3, ptr %32, align 8
  br label %33

33:                                               ; preds = %28
  br label %34

34:                                               ; preds = %33, %10
  %.0 = phi ptr [ %3, %10 ], [ %0, %33 ]
  ret ptr %.0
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

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merging-sorted-lists.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
