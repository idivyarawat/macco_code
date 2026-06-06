; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_md0labk2\input.ll'
source_filename = "benchmarks\\merging-sorted-lists.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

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
@str = private unnamed_addr constant [14 x i8] c"List is empty\00", align 1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat !guid !25 {
  %3 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %3)
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %4)
  call void @llvm.va_end.p0(ptr nonnull %3)
  call void @llvm.pseudoprobe(i64 -2178657047614540164, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat !guid !26 {
  %4 = tail call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
  ret i32 %4
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat !guid !27 {
  %4 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %5)
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.pseudoprobe(i64 1240600777177905098, i64 1, i32 0, i64 -1)
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !28 {
  %5 = tail call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local noundef i32 @main() #0 !guid !29 {
  %1 = tail call ptr @createSortedList(ptr noundef null)
  %2 = tail call ptr @createSortedList(ptr noundef null)
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08CDMMFPFP@List1?5?3?5?$AA@")
  tail call void @displayList(ptr noundef %1)
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08GEGMCFIP@List2?5?3?5?$AA@")
  tail call void @displayList(ptr noundef %2)
  %5 = tail call ptr @merge(ptr noundef %1, ptr noundef %2)
  tail call void @displayList(ptr noundef %5)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local noundef ptr @createSortedList(ptr noundef readnone captures(none) %0) #0 !guid !30 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  call void @llvm.pseudoprobe(i64 -1858359942282060295, i64 1, i32 0, i64 -1)
  br label %6

6:                                                ; preds = %8, %1
  %.03 = phi ptr [ null, %1 ], [ %12, %8 ]
  %.0 = phi i32 [ 1, %1 ], [ %13, %8 ]
  %7 = load i32, ptr %2, align 4
  %.not = icmp sgt i32 %.0, %7
  call void @llvm.pseudoprobe(i64 -1858359942282060295, i64 4, i32 0, i64 -1)
  br i1 %.not, label %14, label %8

8:                                                ; preds = %6
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %11 = load i32, ptr %3, align 4
  %12 = call ptr @insertInOrder(ptr noundef %.03, i32 noundef %11)
  call void @llvm.pseudoprobe(i64 -1858359942282060295, i64 5, i32 0, i64 -1)
  %13 = add nuw nsw i32 %.0, 1
  call void @llvm.pseudoprobe(i64 -1858359942282060295, i64 9, i32 0, i64 -1)
  br label %6, !llvm.loop !31

14:                                               ; preds = %6
  %.03.lcssa = phi ptr [ %.03, %6 ]
  call void @llvm.pseudoprobe(i64 -1858359942282060295, i64 10, i32 0, i64 -1)
  ret ptr %.03.lcssa
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat !guid !33 {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #6
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef readonly captures(address) %0) #0 !guid !34 {
  %2 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 1, i32 0, i64 -1)
  br i1 %2, label %3, label %.preheader.preheader

.preheader.preheader:                             ; preds = %1
  br label %.preheader

3:                                                ; preds = %1
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 2, i32 0, i64 -1)
  br label %10

.preheader:                                       ; preds = %.preheader.preheader, %4
  %.0 = phi ptr [ %8, %4 ], [ %0, %.preheader.preheader ]
  %.not = icmp eq ptr %.0, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 5, i32 0, i64 -1)
  br i1 %.not, label %9, label %4

4:                                                ; preds = %.preheader
  %5 = load i32, ptr %.0, align 8
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %5)
  %7 = getelementptr inbounds nuw i8, ptr %.0, i64 8
  %8 = load ptr, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 6, i32 0, i64 -1)
  br label %.preheader, !llvm.loop !35

9:                                                ; preds = %.preheader
  %putchar = tail call i32 @putchar(i32 10)
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 8, i32 0, i64 -1)
  br label %10

10:                                               ; preds = %9, %3
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 10, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local noalias noundef ptr @merge(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1) #0 !guid !36 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr null, ptr %4, align 8
  %5 = load i32, ptr %0, align 8
  %6 = load i32, ptr %1, align 8
  %.not = icmp sgt i32 %5, %6
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 1, i32 0, i64 -1)
  br i1 %.not, label %10, label %7

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load ptr, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 3, i32 0, i64 -1)
  br label %13

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load ptr, ptr %11, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 4, i32 0, i64 -1)
  br label %13

13:                                               ; preds = %10, %7
  %.sink = phi i32 [ %6, %10 ], [ %5, %7 ]
  %.045 = phi ptr [ %0, %10 ], [ %9, %7 ]
  %.042 = phi ptr [ %12, %10 ], [ %1, %7 ]
  store i32 %.sink, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 5, i32 0, i64 -1)
  br label %14

14:                                               ; preds = %26, %13
  %.146 = phi ptr [ %.045, %13 ], [ %.247, %26 ]
  %.143 = phi ptr [ %.042, %13 ], [ %.244, %26 ]
  %.0 = phi ptr [ %3, %13 ], [ %17, %26 ]
  %.not49 = icmp eq ptr %.146, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 6, i32 0, i64 -1)
  br i1 %.not49, label %.thread, label %15

15:                                               ; preds = %14
  %.not50 = icmp eq ptr %.143, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 7, i32 0, i64 -1)
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 8, i32 0, i64 -1)
  br i1 %.not50, label %.thread, label %16

16:                                               ; preds = %15
  %17 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  %18 = load i32, ptr %.146, align 8
  %19 = load i32, ptr %.143, align 8
  %.not53 = icmp sgt i32 %18, %19
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 9, i32 0, i64 -1)
  br i1 %.not53, label %23, label %20

20:                                               ; preds = %16
  store i32 %18, ptr %17, align 8
  %21 = getelementptr inbounds nuw i8, ptr %.146, i64 8
  %22 = load ptr, ptr %21, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 11, i32 0, i64 -1)
  br label %26

23:                                               ; preds = %16
  store i32 %19, ptr %17, align 8
  %24 = getelementptr inbounds nuw i8, ptr %.143, i64 8
  %25 = load ptr, ptr %24, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 12, i32 0, i64 -1)
  br label %26

26:                                               ; preds = %23, %20
  %.247 = phi ptr [ %22, %20 ], [ %.146, %23 ]
  %.244 = phi ptr [ %.143, %20 ], [ %25, %23 ]
  %27 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store ptr null, ptr %27, align 8
  %28 = getelementptr inbounds nuw i8, ptr %.0, i64 8
  store ptr %17, ptr %28, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 13, i32 0, i64 -1)
  br label %14, !llvm.loop !37

.thread:                                          ; preds = %14, %15
  %.146.lcssa = phi ptr [ %.146, %14 ], [ %.146, %15 ]
  %.0.lcssa = phi ptr [ %.0, %14 ], [ %.0, %15 ]
  %.143.lcssa = phi ptr [ %.143, %14 ], [ null, %15 ]
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 14, i32 0, i64 -1)
  br label %29

29:                                               ; preds = %30, %.thread
  %.348 = phi ptr [ %.146.lcssa, %.thread ], [ %36, %30 ]
  %.1 = phi ptr [ %.0.lcssa, %.thread ], [ %31, %30 ]
  %.not51 = icmp eq ptr %.348, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 15, i32 0, i64 -1)
  br i1 %.not51, label %.preheader.preheader, label %30

.preheader.preheader:                             ; preds = %29
  %.1.lcssa = phi ptr [ %.1, %29 ]
  br label %.preheader

30:                                               ; preds = %29
  %31 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  %32 = load i32, ptr %.348, align 8
  store i32 %32, ptr %31, align 8
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store ptr null, ptr %33, align 8
  %34 = getelementptr inbounds nuw i8, ptr %.1, i64 8
  store ptr %31, ptr %34, align 8
  %35 = getelementptr inbounds nuw i8, ptr %.348, i64 8
  %36 = load ptr, ptr %35, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 16, i32 0, i64 -1)
  br label %29, !llvm.loop !38

.preheader:                                       ; preds = %.preheader.preheader, %37
  %.3 = phi ptr [ %43, %37 ], [ %.143.lcssa, %.preheader.preheader ]
  %.2 = phi ptr [ %38, %37 ], [ %.1.lcssa, %.preheader.preheader ]
  %.not52 = icmp eq ptr %.3, null
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 19, i32 0, i64 -1)
  br i1 %.not52, label %44, label %37

37:                                               ; preds = %.preheader
  %38 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  %39 = load i32, ptr %.3, align 8
  store i32 %39, ptr %38, align 8
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 8
  store ptr null, ptr %40, align 8
  %41 = getelementptr inbounds nuw i8, ptr %.2, i64 8
  store ptr %38, ptr %41, align 8
  %42 = getelementptr inbounds nuw i8, ptr %.3, i64 8
  %43 = load ptr, ptr %42, align 8
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 20, i32 0, i64 -1)
  br label %.preheader, !llvm.loop !39

44:                                               ; preds = %.preheader
  call void @llvm.pseudoprobe(i64 336897725151594085, i64 22, i32 0, i64 -1)
  ret ptr %3
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat !guid !40 {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #6
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local noundef ptr @insertInOrder(ptr noundef %0, i32 noundef %1) #0 !guid !41 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #10
  store i32 %1, ptr %3, align 8
  %4 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 1, i32 0, i64 -1)
  br i1 %4, label %8, label %5

5:                                                ; preds = %2
  %6 = load i32, ptr %0, align 8
  %7 = icmp slt i32 %1, %6
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 3, i32 0, i64 -1)
  br i1 %7, label %8, label %.preheader.preheader

.preheader.preheader:                             ; preds = %5
  br label %.preheader

8:                                                ; preds = %5, %2
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %0, ptr %9, align 8
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 4, i32 0, i64 -1)
  br label %17

.preheader:                                       ; preds = %.preheader.preheader, %12
  %.019 = phi ptr [ %11, %12 ], [ %0, %.preheader.preheader ]
  %10 = getelementptr inbounds nuw i8, ptr %.019, i64 8
  %11 = load ptr, ptr %10, align 8
  %.not = icmp eq ptr %11, null
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 6, i32 0, i64 -1)
  br i1 %.not, label %.thread, label %12

12:                                               ; preds = %.preheader
  %13 = load i32, ptr %11, align 8
  %14 = icmp slt i32 %13, %1
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 7, i32 0, i64 -1)
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 8, i32 0, i64 -1)
  br i1 %14, label %.preheader, label %.thread, !llvm.loop !42

.thread:                                          ; preds = %.preheader, %12
  %.019.lcssa = phi ptr [ %.019, %.preheader ], [ %.019, %12 ]
  %.lcssa = phi ptr [ %11, %.preheader ], [ %11, %12 ]
  %15 = getelementptr inbounds nuw i8, ptr %.019.lcssa, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %.lcssa, ptr %16, align 8
  store ptr %3, ptr %15, align 8
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 10, i32 0, i64 -1)
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 11, i32 0, i64 -1)
  br label %17

17:                                               ; preds = %.thread, %8
  %.0 = phi ptr [ %3, %8 ], [ %0, %.thread ]
  call void @llvm.pseudoprobe(i64 -2704039653716533267, i64 12, i32 0, i64 -1)
  ret ptr %.0
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !43 {
  %5 = tail call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
  ret i32 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat !guid !44 {
  %6 = tail call ptr @__local_stdio_printf_options()
  %7 = load i64, ptr %6, align 8
  %8 = or i64 %7, 1
  %9 = tail call i32 @__stdio_common_vsprintf(i64 noundef %8, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #6
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  %spec.select = tail call i32 @llvm.smax.i32(i32 %9, i32 -1)
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %spec.select
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat !guid !45 {
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !46 {
  %5 = tail call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #6
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat !guid !47 {
  %5 = tail call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #6
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat !guid !48 {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

declare void @_Unwind_SjLj_Register(ptr)

declare void @_Unwind_SjLj_Unregister(ptr)

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #5

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare ptr @llvm.stacksave.p0() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.stackrestore.p0(ptr) #2

; Function Attrs: nounwind
declare void @llvm.eh.sjlj.setup.dispatch() #6

; Function Attrs: nounwind memory(none)
declare ptr @llvm.eh.sjlj.lsda() #7

; Function Attrs: nounwind memory(none)
declare void @llvm.eh.sjlj.callsite(i32 immarg) #7

; Function Attrs: nounwind
declare void @llvm.eh.sjlj.functioncontext(ptr) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) #9

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) #9

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #6 = { nounwind }
attributes #7 = { nounwind memory(none) }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree nounwind }
attributes #10 = { nounwind allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merging-sorted-lists.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!12 = !{i64 -2624081020897602054, i64 2251804108652543, !"main"}
!13 = !{i64 -1858359942282060295, i64 1407463979234848, !"createSortedList"}
!14 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!15 = !{i64 3153621217108028480, i64 844564694532743, !"displayList"}
!16 = !{i64 336897725151594085, i64 1126295872787597, !"merge"}
!17 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!18 = !{i64 -2704039653716533267, i64 281717188516270, !"insertInOrder"}
!19 = !{i64 4600520502581911801, i64 281479271677951, !"_vsprintf_l"}
!20 = !{i64 1897431810639763529, i64 563021840832870, !"_vsnprintf_l"}
!21 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!22 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!23 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!24 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!25 = !{i64 -2178657047614540164}
!26 = !{i64 -6033521565664902890}
!27 = !{i64 1240600777177905098}
!28 = !{i64 5230459023540845933}
!29 = !{i64 -2624081020897602054}
!30 = !{i64 -1858359942282060295}
!31 = distinct !{!31, !32}
!32 = !{!"llvm.loop.mustprogress"}
!33 = !{i64 7383291119112528047}
!34 = !{i64 3153621217108028480}
!35 = distinct !{!35, !32}
!36 = !{i64 336897725151594085}
!37 = distinct !{!37, !32}
!38 = distinct !{!38, !32}
!39 = distinct !{!39, !32}
!40 = !{i64 4001416940554001468}
!41 = !{i64 -2704039653716533267}
!42 = distinct !{!42, !32}
!43 = !{i64 4600520502581911801}
!44 = !{i64 1897431810639763529}
!45 = !{i64 -2737992687029287256}
!46 = !{i64 3267398248104778570}
!47 = !{i64 4531308752831133499}
!48 = !{i64 -2414486288874940241}
