; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco__m3qjg16\input.ll'
source_filename = "benchmarks\\merging-sorted-lists.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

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
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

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
define dso_local ptr @createSortedList(ptr noundef readnone captures(none) %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  br label %6

6:                                                ; preds = %16, %1
  %7 = phi i32 [ 1, %1 ], [ %17, %16 ]
  %8 = phi ptr [ null, %1 ], [ %15, %16 ]
  %9 = load i32, ptr %2, align 4
  %10 = icmp sle i32 %7, %9
  br i1 %10, label %11, label %18, !structurizecfg.uniform !8

11:                                               ; preds = %6
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %14 = load i32, ptr %3, align 4
  %15 = call ptr @insertInOrder(ptr noundef %8, i32 noundef %14)
  br label %16, !structurizecfg.uniform !8

16:                                               ; preds = %11
  %17 = add nsw i32 %7, 1
  br label %6, !llvm.loop !9, !structurizecfg.uniform !8

18:                                               ; preds = %6
  %19 = phi ptr [ %8, %6 ]
  ret ptr %19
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
define dso_local void @displayList(ptr noundef readonly captures(address) %0) #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5, !structurizecfg.uniform !8

3:                                                ; preds = %1
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %16, !structurizecfg.uniform !8

5:                                                ; preds = %1
  br label %6, !structurizecfg.uniform !8

6:                                                ; preds = %9, %5
  %7 = phi ptr [ %0, %5 ], [ %13, %9 ]
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %14, !structurizecfg.uniform !8

9:                                                ; preds = %6
  %10 = load i32, ptr %7, align 8
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  br label %6, !llvm.loop !11, !structurizecfg.uniform !8

14:                                               ; preds = %6
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %16, !structurizecfg.uniform !8

16:                                               ; preds = %14, %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @merge(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %0, ptr %3, i32 0, i32 1
  store ptr null, ptr %4, align 8
  %5 = load i32, ptr %0, align 8
  %6 = load i32, ptr %1, align 8
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %8, label %11, !structurizecfg.uniform !8

8:                                                ; preds = %2
  store i32 %5, ptr %3, align 8
  %9 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  br label %14, !structurizecfg.uniform !8

11:                                               ; preds = %2
  store i32 %6, ptr %3, align 8
  %12 = getelementptr inbounds nuw %0, ptr %1, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  br label %14, !structurizecfg.uniform !8

14:                                               ; preds = %11, %8
  %15 = phi ptr [ %10, %8 ], [ %0, %11 ]
  %16 = phi ptr [ %1, %8 ], [ %13, %11 ]
  br label %17

17:                                               ; preds = %38, %14
  %18 = phi ptr [ %3, %14 ], [ %28, %38 ]
  %19 = phi ptr [ %15, %14 ], [ %39, %38 ]
  %20 = phi ptr [ %16, %14 ], [ %40, %38 ]
  %21 = icmp ne ptr %19, null
  br i1 %21, label %23, label %22, !structurizecfg.uniform !8

22:                                               ; preds = %17
  br label %25, !structurizecfg.uniform !8

23:                                               ; preds = %17
  %24 = icmp ne ptr %20, null
  br label %25, !structurizecfg.uniform !8

25:                                               ; preds = %22, %23
  %26 = phi i1 [ %24, %23 ], [ false, %22 ]
  br i1 %26, label %27, label %43, !structurizecfg.uniform !8

27:                                               ; preds = %25
  %28 = call noalias ptr @malloc(i64 noundef 16) #4
  %29 = load i32, ptr %19, align 8
  %30 = load i32, ptr %20, align 8
  %31 = icmp sle i32 %29, %30
  br i1 %31, label %32, label %35, !structurizecfg.uniform !8

32:                                               ; preds = %27
  store i32 %29, ptr %28, align 8
  %33 = getelementptr inbounds nuw %0, ptr %19, i32 0, i32 1
  %34 = load ptr, ptr %33, align 8
  br label %38, !structurizecfg.uniform !8

35:                                               ; preds = %27
  store i32 %30, ptr %28, align 8
  %36 = getelementptr inbounds nuw %0, ptr %20, i32 0, i32 1
  %37 = load ptr, ptr %36, align 8
  br label %38, !structurizecfg.uniform !8

38:                                               ; preds = %35, %32
  %39 = phi ptr [ %34, %32 ], [ %19, %35 ]
  %40 = phi ptr [ %20, %32 ], [ %37, %35 ]
  %41 = getelementptr inbounds nuw %0, ptr %28, i32 0, i32 1
  store ptr null, ptr %41, align 8
  %42 = getelementptr inbounds nuw %0, ptr %18, i32 0, i32 1
  store ptr %28, ptr %42, align 8
  br label %17, !llvm.loop !12, !structurizecfg.uniform !8

43:                                               ; preds = %25
  %44 = phi ptr [ %18, %25 ]
  %45 = phi ptr [ %19, %25 ]
  %46 = phi ptr [ %20, %25 ]
  br label %47

47:                                               ; preds = %51, %43
  %48 = phi ptr [ %44, %43 ], [ %52, %51 ]
  %49 = phi ptr [ %45, %43 ], [ %57, %51 ]
  %50 = icmp ne ptr %49, null
  br i1 %50, label %51, label %58, !structurizecfg.uniform !8

51:                                               ; preds = %47
  %52 = call noalias ptr @malloc(i64 noundef 16) #4
  %53 = load i32, ptr %49, align 8
  store i32 %53, ptr %52, align 8
  %54 = getelementptr inbounds nuw %0, ptr %52, i32 0, i32 1
  store ptr null, ptr %54, align 8
  %55 = getelementptr inbounds nuw %0, ptr %48, i32 0, i32 1
  store ptr %52, ptr %55, align 8
  %56 = getelementptr inbounds nuw %0, ptr %49, i32 0, i32 1
  %57 = load ptr, ptr %56, align 8
  br label %47, !llvm.loop !13, !structurizecfg.uniform !8

58:                                               ; preds = %47
  %59 = phi ptr [ %48, %47 ]
  br label %60

60:                                               ; preds = %64, %58
  %61 = phi ptr [ %59, %58 ], [ %65, %64 ]
  %62 = phi ptr [ %46, %58 ], [ %70, %64 ]
  %63 = icmp ne ptr %62, null
  br i1 %63, label %64, label %71, !structurizecfg.uniform !8

64:                                               ; preds = %60
  %65 = call noalias ptr @malloc(i64 noundef 16) #4
  %66 = load i32, ptr %62, align 8
  store i32 %66, ptr %65, align 8
  %67 = getelementptr inbounds nuw %0, ptr %65, i32 0, i32 1
  store ptr null, ptr %67, align 8
  %68 = getelementptr inbounds nuw %0, ptr %61, i32 0, i32 1
  store ptr %65, ptr %68, align 8
  %69 = getelementptr inbounds nuw %0, ptr %62, i32 0, i32 1
  %70 = load ptr, ptr %69, align 8
  br label %60, !llvm.loop !14, !structurizecfg.uniform !8

71:                                               ; preds = %60
  ret ptr %3
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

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
define dso_local ptr @insertInOrder(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  store i32 %1, ptr %3, align 8
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %6, !structurizecfg.uniform !8

5:                                                ; preds = %2
  br label %10, !structurizecfg.uniform !8

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8
  %8 = icmp slt i32 %1, %7
  br i1 %8, label %9, label %12, !structurizecfg.uniform !8

9:                                                ; preds = %6
  br label %10, !structurizecfg.uniform !8

10:                                               ; preds = %9, %5
  %11 = getelementptr inbounds nuw %0, ptr %3, i32 0, i32 1
  store ptr %0, ptr %11, align 8
  br label %30, !structurizecfg.uniform !8

12:                                               ; preds = %6
  br label %13, !structurizecfg.uniform !8

13:                                               ; preds = %24, %12
  %14 = phi ptr [ %0, %12 ], [ %16, %24 ]
  %15 = getelementptr inbounds nuw %0, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  %17 = icmp ne ptr %16, null
  br i1 %17, label %19, label %18, !structurizecfg.uniform !8

18:                                               ; preds = %13
  br label %22, !structurizecfg.uniform !8

19:                                               ; preds = %13
  %20 = load i32, ptr %16, align 8
  %21 = icmp slt i32 %20, %1
  br label %22, !structurizecfg.uniform !8

22:                                               ; preds = %18, %19
  %23 = phi i1 [ %21, %19 ], [ false, %18 ]
  br i1 %23, label %24, label %25, !structurizecfg.uniform !8

24:                                               ; preds = %22
  br label %13, !llvm.loop !15, !structurizecfg.uniform !8

25:                                               ; preds = %22
  %26 = phi ptr [ %15, %22 ]
  %27 = phi ptr [ %16, %22 ]
  %28 = getelementptr inbounds nuw %0, ptr %3, i32 0, i32 1
  store ptr %27, ptr %28, align 8
  store ptr %3, ptr %26, align 8
  br label %29, !structurizecfg.uniform !8

29:                                               ; preds = %25
  br label %30, !structurizecfg.uniform !8

30:                                               ; preds = %29, %10
  %31 = phi ptr [ %3, %10 ], [ %0, %29 ]
  ret ptr %31
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @0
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
  ret ptr @1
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
!8 = !{}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
!13 = distinct !{!13, !10}
!14 = distinct !{!14, !10}
!15 = distinct !{!15, !10}
