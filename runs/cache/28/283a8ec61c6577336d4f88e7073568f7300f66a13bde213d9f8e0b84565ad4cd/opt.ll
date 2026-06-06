; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_r57giak4\input.ll'
source_filename = "benchmarks\\merge-sort-linked-list.c"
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

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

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
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %3)
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %4)
  call void @llvm.va_end.p0(ptr %3)
  call void @llvm.pseudoprobe(i64 -2178657047614540164, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
  ret i32 %4
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %5)
  call void @llvm.va_end.p0(ptr %4)
  call void @llvm.pseudoprobe(i64 1240600777177905098, i64 1, i32 0, i64 -1)
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = call ptr @createList(ptr noundef null)
  %2 = call ptr @mergeSort(ptr noundef %1)
  call void @displayList(ptr noundef %2)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp sle i32 %6, 0
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 1, i32 0, i64 -1)
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 4, i32 0, i64 -1)
  br label %24

9:                                                ; preds = %1
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %12 = load i32, ptr %3, align 4
  %13 = call ptr @insertInBeginning(ptr noundef %0, i32 noundef %12)
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 5, i32 0, i64 -1)
  br label %14

14:                                               ; preds = %21, %9
  %.01 = phi i32 [ 2, %9 ], [ %22, %21 ]
  %15 = load i32, ptr %2, align 4
  %16 = icmp sle i32 %.01, %15
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 9, i32 0, i64 -1)
  br i1 %16, label %17, label %23

17:                                               ; preds = %14
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %20 = load i32, ptr %3, align 4
  call void @insertAtEnd(ptr noundef %13, i32 noundef %20)
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 10, i32 0, i64 -1)
  br label %21

21:                                               ; preds = %17
  %22 = add nsw i32 %.01, 1
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 14, i32 0, i64 -1)
  br label %14, !llvm.loop !30

23:                                               ; preds = %14
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 15, i32 0, i64 -1)
  br label %24

24:                                               ; preds = %23, %8
  %.0 = phi ptr [ %0, %8 ], [ %13, %23 ]
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 16, i32 0, i64 -1)
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @mergeSort(ptr noundef %0) #0 {
  %2 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 1, i32 0, i64 -1)
  br i1 %2, label %._crit_edge, label %3

._crit_edge:                                      ; preds = %1
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 2, i32 0, i64 -1)
  br label %7

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %5 = load ptr, ptr %4, align 8
  %6 = icmp eq ptr %5, null
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 3, i32 0, i64 -1)
  br i1 %6, label %._crit_edge1, label %8

._crit_edge1:                                     ; preds = %3
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 4, i32 0, i64 -1)
  br label %7

7:                                                ; preds = %._crit_edge1, %._crit_edge
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 5, i32 0, i64 -1)
  br label %13

8:                                                ; preds = %3
  %9 = call ptr @divideList(ptr noundef %0)
  %10 = call ptr @mergeSort(ptr noundef %0)
  %11 = call ptr @mergeSort(ptr noundef %9)
  %12 = call ptr @merge(ptr noundef %10, ptr noundef %11)
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 6, i32 0, i64 -1)
  br label %13

13:                                               ; preds = %8, %7
  %.0 = phi ptr [ %0, %7 ], [ %12, %8 ]
  call void @llvm.pseudoprobe(i64 2840871055082304814, i64 11, i32 0, i64 -1)
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 1, i32 0, i64 -1)
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 2, i32 0, i64 -1)
  br label %16

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 4, i32 0, i64 -1)
  br label %7

7:                                                ; preds = %9, %5
  %.0 = phi ptr [ %0, %5 ], [ %13, %9 ]
  %8 = icmp ne ptr %.0, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 6, i32 0, i64 -1)
  br i1 %8, label %9, label %14

9:                                                ; preds = %7
  %10 = load i32, ptr %.0, align 8
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 7, i32 0, i64 -1)
  br label %7, !llvm.loop !32

14:                                               ; preds = %7
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 9, i32 0, i64 -1)
  br label %16

16:                                               ; preds = %14, %3
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 11, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @divideList(ptr noundef %0) #0 {
  %2 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  %5 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 1, i32 0, i64 -1)
  br label %6

6:                                                ; preds = %16, %1
  %.01 = phi ptr [ %5, %1 ], [ %20, %16 ]
  %.0 = phi ptr [ %0, %1 ], [ %15, %16 ]
  %7 = icmp ne ptr %.01, null
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 2, i32 0, i64 -1)
  br i1 %7, label %8, label %._crit_edge

._crit_edge:                                      ; preds = %6
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 3, i32 0, i64 -1)
  br label %12

8:                                                ; preds = %6
  %9 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = icmp ne ptr %10, null
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 4, i32 0, i64 -1)
  br label %12

12:                                               ; preds = %._crit_edge, %8
  %13 = phi i1 [ false, %._crit_edge ], [ %11, %8 ]
  %14 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 5, i32 0, i64 -1)
  br i1 %13, label %16, label %21

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %18 = load ptr, ptr %17, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 6, i32 0, i64 -1)
  br label %6, !llvm.loop !33

21:                                               ; preds = %12
  %22 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  store ptr null, ptr %22, align 8
  call void @llvm.pseudoprobe(i64 -569783496771509590, i64 7, i32 0, i64 -1)
  ret ptr %15
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @merge(ptr noundef %0, ptr noundef %1) #0 {
  %3 = load i32, ptr %0, align 8
  %4 = load i32, ptr %1, align 8
  %5 = icmp sle i32 %3, %4
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 1, i32 0, i64 -1)
  br i1 %5, label %6, label %9

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 2, i32 0, i64 -1)
  br label %12

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw %struct.node, ptr %1, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 3, i32 0, i64 -1)
  br label %12

12:                                               ; preds = %9, %6
  %.04 = phi ptr [ %0, %6 ], [ %1, %9 ]
  %.01 = phi ptr [ %8, %6 ], [ %0, %9 ]
  %.0 = phi ptr [ %1, %6 ], [ %11, %9 ]
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 4, i32 0, i64 -1)
  br label %13

13:                                               ; preds = %35, %12
  %.05 = phi ptr [ %.04, %12 ], [ %.16, %35 ]
  %.12 = phi ptr [ %.01, %12 ], [ %.23, %35 ]
  %.1 = phi ptr [ %.0, %12 ], [ %.2, %35 ]
  %14 = icmp ne ptr %.12, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 5, i32 0, i64 -1)
  br i1 %14, label %15, label %._crit_edge

._crit_edge:                                      ; preds = %13
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 6, i32 0, i64 -1)
  br label %17

15:                                               ; preds = %13
  %16 = icmp ne ptr %.1, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 7, i32 0, i64 -1)
  br label %17

17:                                               ; preds = %._crit_edge, %15
  %18 = phi i1 [ false, %._crit_edge ], [ %16, %15 ]
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 8, i32 0, i64 -1)
  br i1 %18, label %19, label %36

19:                                               ; preds = %17
  %20 = load i32, ptr %.12, align 8
  %21 = load i32, ptr %.1, align 8
  %22 = icmp sle i32 %20, %21
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 9, i32 0, i64 -1)
  br i1 %22, label %23, label %29

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  store ptr %.12, ptr %24, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  %26 = load ptr, ptr %25, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %.12, i32 0, i32 1
  %28 = load ptr, ptr %27, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 10, i32 0, i64 -1)
  br label %35

29:                                               ; preds = %19
  %30 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  store ptr %.1, ptr %30, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %.1, i32 0, i32 1
  %34 = load ptr, ptr %33, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 11, i32 0, i64 -1)
  br label %35

35:                                               ; preds = %29, %23
  %.16 = phi ptr [ %26, %23 ], [ %32, %29 ]
  %.23 = phi ptr [ %28, %23 ], [ %.12, %29 ]
  %.2 = phi ptr [ %.1, %23 ], [ %34, %29 ]
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 12, i32 0, i64 -1)
  br label %13, !llvm.loop !34

36:                                               ; preds = %17
  %37 = icmp eq ptr %.12, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 13, i32 0, i64 -1)
  br i1 %37, label %38, label %40

38:                                               ; preds = %36
  %39 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  store ptr %.1, ptr %39, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 14, i32 0, i64 -1)
  br label %42

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw %struct.node, ptr %.05, i32 0, i32 1
  store ptr %.12, ptr %41, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 15, i32 0, i64 -1)
  br label %42

42:                                               ; preds = %40, %38
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 16, i32 0, i64 -1)
  ret ptr %.04
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #5
  store i32 %1, ptr %3, align 8
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %0, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8832586404703937423, i64 1, i32 0, i64 -1)
  ret ptr %3
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #5
  store i32 %1, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 1, i32 0, i64 -1)
  br label %4

4:                                                ; preds = %8, %2
  %.0 = phi ptr [ %0, %2 ], [ %10, %8 ]
  %5 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %6 = load ptr, ptr %5, align 8
  %7 = icmp ne ptr %6, null
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 3, i32 0, i64 -1)
  br i1 %7, label %8, label %11

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 4, i32 0, i64 -1)
  br label %4, !llvm.loop !35

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  store ptr %3, ptr %12, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr null, ptr %13, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 5, i32 0, i64 -1)
  ret void
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 4, i32 0, i64 -1)
  br label %13

12:                                               ; preds = %5
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 5, i32 0, i64 -1)
  br label %13

13:                                               ; preds = %12, %11
  %14 = phi i32 [ -1, %11 ], [ %9, %12 ]
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @_vfprintf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr %4, ptr %5) #0 {
  %7 = call ptr %4()
  %8 = load i64, ptr %7, align 8
  %9 = call i32 %5(i64 noundef %8, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 -2332742532509946955, i64 1, i32 0, i64 -1)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call i32 @_vfprintf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr @__local_stdio_printf_options, ptr @__stdio_common_vfprintf) #0
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
  ret i32 %5
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define internal i32 @_vfscanf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr %4, ptr %5) #0 {
  %7 = call ptr %4()
  %8 = load i64, ptr %7, align 8
  %9 = call i32 %5(i64 noundef %8, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 5611828260161732823, i64 1, i32 0, i64 -1)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call i32 @_vfscanf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr @__local_stdio_scanf_options, ptr @__stdio_common_vfscanf) #0
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %5
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #5 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merge-sort-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2178657047614540164, i64 281479271677951, !"sprintf"}
!9 = !{i64 -6033521565664902890, i64 281479271677951, !"vsprintf"}
!10 = !{i64 1240600777177905098, i64 281479271677951, !"_snprintf"}
!11 = !{i64 5230459023540845933, i64 281479271677951, !"_vsnprintf"}
!12 = !{i64 -2624081020897602054, i64 844429225099263, !"main"}
!13 = !{i64 -579796838798805386, i64 2251954879650522, !"createList"}
!14 = !{i64 2840871055082304814, i64 1126038343595490, !"mergeSort"}
!15 = !{i64 3153621217108028480, i64 1126040162866962, !"displayList"}
!16 = !{i64 -569783496771509590, i64 140104143712, !"divideList"}
!17 = !{i64 336897725151594085, i64 344488286281, !"merge"}
!18 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!19 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!20 = !{i64 -8832586404703937423, i64 281479271677951, !"insertInBeginning"}
!21 = !{i64 2513028884163909665, i64 281545371785901, !"insertAtEnd"}
!22 = !{i64 4600520502581911801, i64 281479271677951, !"_vsprintf_l"}
!23 = !{i64 1897431810639763529, i64 563021840832870, !"_vsnprintf_l"}
!24 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!25 = !{i64 -2332742532509946955, i64 562954248388607, !"_vfprintf_l.Tgm"}
!26 = !{i64 3267398248104778570, i64 281479271677951, !"_vfprintf_l"}
!27 = !{i64 5611828260161732823, i64 562954248388607, !"_vfscanf_l.Tgm"}
!28 = !{i64 4531308752831133499, i64 281479271677951, !"_vfscanf_l"}
!29 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!30 = distinct !{!30, !31}
!31 = !{!"llvm.loop.mustprogress"}
!32 = distinct !{!32, !31}
!33 = distinct !{!33, !31}
!34 = distinct !{!34, !31}
!35 = distinct !{!35, !31}
