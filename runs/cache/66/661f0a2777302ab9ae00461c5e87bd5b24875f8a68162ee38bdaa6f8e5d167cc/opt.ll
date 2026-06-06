; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_egm29jui\input.ll'
source_filename = "benchmarks\\bubble-sort-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@" = comdat any

$"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Create first list \0A\00", comdat, align 1
@"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Create second list \0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %1 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@")
  %2 = call ptr @createList(ptr noundef null)
  call void @SortByExchangingData(ptr noundef %2)
  call void @displayList(ptr noundef %2)
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@")
  %4 = call ptr @createList(ptr noundef null)
  %5 = call ptr @SortByExchangingLinks(ptr noundef %4)
  call void @displayList(ptr noundef %5)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp sle i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  br label %24

9:                                                ; preds = %1
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %12 = load i32, ptr %3, align 4
  %13 = call ptr @insertInBeginning(ptr noundef %0, i32 noundef %12)
  br label %14

14:                                               ; preds = %21, %9
  %.01 = phi i32 [ 2, %9 ], [ %22, %21 ]
  %15 = load i32, ptr %2, align 4
  %16 = icmp sle i32 %.01, %15
  br i1 %16, label %17, label %23

17:                                               ; preds = %14
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %20 = load i32, ptr %3, align 4
  call void @insertAtEnd(ptr noundef %13, i32 noundef %20)
  br label %21

21:                                               ; preds = %17
  %22 = add nsw i32 %.01, 1
  br label %14, !llvm.loop !8

23:                                               ; preds = %14
  br label %24

24:                                               ; preds = %23, %8
  %.0 = phi ptr [ %0, %8 ], [ %13, %23 ]
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @SortByExchangingData(ptr noundef %0) #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  br label %2

2:                                                ; preds = %31, %1
  %.01 = phi ptr [ null, %1 ], [ %.0, %31 ]
  %3 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %4 = load ptr, ptr %3, align 8
  %5 = icmp ne ptr %.01, %4
  br i1 %5, label %6, label %32

6:                                                ; preds = %2
  br label %7

7:                                                ; preds = %27, %6
  %.0 = phi ptr [ %0, %6 ], [ %29, %27 ]
  %8 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = icmp ne ptr %9, %.01
  br i1 %10, label %11, label %30

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %15 = load i32, ptr %14, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  %17 = load i32, ptr %16, align 8
  %18 = icmp sgt i32 %15, %17
  br i1 %18, label %19, label %._crit_edge

._crit_edge:                                      ; preds = %11
  br label %26

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %21 = load i32, ptr %20, align 8
  %22 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  %23 = load i32, ptr %22, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  store i32 %23, ptr %24, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  store i32 %21, ptr %25, align 8
  br label %26

26:                                               ; preds = %._crit_edge, %19
  br label %27

27:                                               ; preds = %26
  %28 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %29 = load ptr, ptr %28, align 8
  br label %7, !llvm.loop !10

30:                                               ; preds = %7
  br label %31

31:                                               ; preds = %30
  br label %2, !llvm.loop !11

32:                                               ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %0) #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %17

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %7

7:                                                ; preds = %9, %5
  %.0 = phi ptr [ %0, %5 ], [ %14, %9 ]
  %8 = icmp ne ptr %.0, null
  br i1 %8, label %9, label %15

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 0
  %11 = load i32, ptr %10, align 8
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %11)
  %13 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  br label %7, !llvm.loop !12

15:                                               ; preds = %7
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %17

17:                                               ; preds = %15, %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @SortByExchangingLinks(ptr noundef %0) #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  br label %2

2:                                                ; preds = %34, %1
  %.01 = phi ptr [ null, %1 ], [ %.03, %34 ]
  %.0 = phi ptr [ %0, %1 ], [ %.1, %34 ]
  %3 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %4 = load ptr, ptr %3, align 8
  %5 = icmp ne ptr %.01, %4
  br i1 %5, label %6, label %35

6:                                                ; preds = %2
  br label %7

7:                                                ; preds = %30, %6
  %.03 = phi ptr [ %.0, %6 ], [ %32, %30 ]
  %.02 = phi ptr [ %.0, %6 ], [ %.14, %30 ]
  %.1 = phi ptr [ %.0, %6 ], [ %.2, %30 ]
  %8 = getelementptr inbounds nuw %struct.node, ptr %.03, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = icmp ne ptr %9, %.01
  br i1 %10, label %11, label %33

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw %struct.node, ptr %.03, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %.03, i32 0, i32 0
  %15 = load i32, ptr %14, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 0
  %17 = load i32, ptr %16, align 8
  %18 = icmp sgt i32 %15, %17
  br i1 %18, label %19, label %._crit_edge

._crit_edge:                                      ; preds = %11
  br label %29

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  %22 = getelementptr inbounds nuw %struct.node, ptr %.03, i32 0, i32 1
  store ptr %21, ptr %22, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  store ptr %.03, ptr %23, align 8
  %24 = icmp ne ptr %.03, %.1
  br i1 %24, label %25, label %27

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 1
  store ptr %13, ptr %26, align 8
  br label %28

27:                                               ; preds = %19
  br label %28

28:                                               ; preds = %27, %25
  %.3 = phi ptr [ %.1, %25 ], [ %13, %27 ]
  br label %29

29:                                               ; preds = %._crit_edge, %28
  %.14 = phi ptr [ %13, %28 ], [ %.03, %._crit_edge ]
  %.2 = phi ptr [ %.3, %28 ], [ %.1, %._crit_edge ]
  br label %30

30:                                               ; preds = %29
  %31 = getelementptr inbounds nuw %struct.node, ptr %.14, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  br label %7, !llvm.loop !13

33:                                               ; preds = %7
  br label %34

34:                                               ; preds = %33
  br label %2, !llvm.loop !14

35:                                               ; preds = %2
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %1, ptr %4, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %0, ptr %5, align 8
  ret ptr %3
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %9, %2
  %.0 = phi ptr [ %0, %2 ], [ %11, %9 ]
  %6 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %12

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  br label %5, !llvm.loop !15

12:                                               ; preds = %5
  %13 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  store ptr %3, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr null, ptr %14, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  ret i32 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
!1 = !DIFile(filename: "benchmarks\\bubble-sort-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
