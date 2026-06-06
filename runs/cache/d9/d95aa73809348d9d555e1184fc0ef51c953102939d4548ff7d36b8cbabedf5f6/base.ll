; ModuleID = 'benchmarks\single-linked-list.c'
source_filename = "benchmarks\\single-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = comdat any

$"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be searched : \00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the position at which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"You can insert only upto %dth position\0A\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Number of nodes in list = %d\0A\00", comdat, align 1
@"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d not found in list\0A\00", comdat, align 1
@"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d is at position %d\0A\00", comdat, align 1
@"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element %d not in list\0A\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display list\00", align 1
@str.1 = private unnamed_addr constant [28 x i8] c"2.Count the number of nodes\00", align 1
@str.2 = private unnamed_addr constant [24 x i8] c"3.Search for an element\00", align 1
@str.3 = private unnamed_addr constant [57 x i8] c"4.Insert in empty list / Insert in beginning of the list\00", align 1
@str.4 = private unnamed_addr constant [39 x i8] c"5.Insert a node at the end of the list\00", align 1
@str.5 = private unnamed_addr constant [39 x i8] c"6.Insert a node after a specified node\00", align 1
@str.6 = private unnamed_addr constant [40 x i8] c"7.Insert a node before a specified node\00", align 1
@str.7 = private unnamed_addr constant [36 x i8] c"8.Insert a node at a given position\00", align 1
@str.8 = private unnamed_addr constant [16 x i8] c"9.Delete a node\00", align 1
@str.9 = private unnamed_addr constant [20 x i8] c"10.Reverse the list\00", align 1
@str.10 = private unnamed_addr constant [9 x i8] c"11.Quit\0A\00", align 1
@str.11 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.14 = private unnamed_addr constant [14 x i8] c"List is empty\00", align 1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #12
  %5 = tail call ptr @createList(ptr noundef null) #13
  br label %6

6:                                                ; preds = %70, %0
  %7 = phi ptr [ %5, %0 ], [ %71, %70 ]
  %8 = call i32 @putchar(i32 10)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %11 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %12 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %13 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %17 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %18 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %20 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@") #13
  %21 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1) #13
  %22 = load i32, ptr %1, align 4
  switch i32 %22, label %68 [
    i32 11, label %72
    i32 1, label %23
    i32 2, label %24
    i32 3, label %25
    i32 4, label %29
    i32 5, label %34
    i32 6, label %38
    i32 7, label %45
    i32 8, label %53
    i32 9, label %61
    i32 10, label %66
  ]

23:                                               ; preds = %6
  call void @displayList(ptr noundef %7) #13
  br label %70

24:                                               ; preds = %6
  call void @countNodes(ptr noundef %7) #13
  br label %70

25:                                               ; preds = %6
  %26 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@") #13
  %27 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %28 = load i32, ptr %2, align 4
  call void @search(ptr noundef %7, i32 noundef %28) #13
  br label %70

29:                                               ; preds = %6
  %30 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #13
  %31 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %32 = load i32, ptr %2, align 4
  %33 = call ptr @insertInBeginning(ptr noundef %7, i32 noundef %32) #13
  br label %70

34:                                               ; preds = %6
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #13
  %36 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %37 = load i32, ptr %2, align 4
  call void @insertAtEnd(ptr noundef %7, i32 noundef %37) #13
  br label %70

38:                                               ; preds = %6
  %39 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #13
  %40 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %41 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@") #13
  %42 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3) #13
  %43 = load i32, ptr %3, align 4
  %44 = load i32, ptr %2, align 4
  call void @insertAfter(ptr noundef %7, i32 noundef %44, i32 noundef %43) #13
  br label %70

45:                                               ; preds = %6
  %46 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #13
  %47 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %48 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@") #13
  %49 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3) #13
  %50 = load i32, ptr %3, align 4
  %51 = load i32, ptr %2, align 4
  %52 = call ptr @insertBefore(ptr noundef %7, i32 noundef %51, i32 noundef %50) #13
  br label %70

53:                                               ; preds = %6
  %54 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #13
  %55 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %56 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@") #13
  %57 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4) #13
  %58 = load i32, ptr %4, align 4
  %59 = load i32, ptr %2, align 4
  %60 = call ptr @insertAtPosition(ptr noundef %7, i32 noundef %59, i32 noundef %58) #13
  br label %70

61:                                               ; preds = %6
  %62 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@") #13
  %63 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %64 = load i32, ptr %2, align 4
  %65 = call ptr @deleteNode(ptr noundef %7, i32 noundef %64) #13
  br label %70

66:                                               ; preds = %6
  %67 = call ptr @reverseList(ptr noundef %7) #13
  br label %70

68:                                               ; preds = %6
  %69 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %70

70:                                               ; preds = %68, %66, %61, %53, %45, %38, %34, %29, %25, %24, %23
  %71 = phi ptr [ %7, %68 ], [ %7, %23 ], [ %7, %24 ], [ %7, %25 ], [ %33, %29 ], [ %7, %34 ], [ %7, %38 ], [ %52, %45 ], [ %60, %53 ], [ %65, %61 ], [ %67, %66 ]
  br label %6

72:                                               ; preds = %6
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef ptr @createList(ptr noundef %0) local_unnamed_addr #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #12
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@") #13
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %22, label %8

8:                                                ; preds = %1
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@") #13
  %10 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3) #13
  %11 = load i32, ptr %3, align 4
  %12 = call ptr @insertInBeginning(ptr noundef %0, i32 noundef %11) #13
  br label %13

13:                                               ; preds = %17, %8
  %14 = phi i32 [ 2, %8 ], [ %21, %17 ]
  %15 = load i32, ptr %2, align 4
  %16 = icmp sgt i32 %14, %15
  br i1 %16, label %22, label %17

17:                                               ; preds = %13
  %18 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@") #13
  %19 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3) #13
  %20 = load i32, ptr %3, align 4
  call void @insertAtEnd(ptr noundef %12, i32 noundef %20) #13
  %21 = add nuw nsw i32 %14, 1
  br label %13, !llvm.loop !8

22:                                               ; preds = %13, %1
  %23 = phi ptr [ %0, %1 ], [ %12, %13 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  ret ptr %23
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @displayList(ptr noundef readonly captures(address) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %17

5:                                                ; preds = %1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@") #13
  br label %7

7:                                                ; preds = %10, %5
  %8 = phi ptr [ %0, %5 ], [ %14, %10 ]
  %9 = icmp eq ptr %8, null
  br i1 %9, label %15, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %8, align 8
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %11) #13
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %14 = load ptr, ptr %13, align 8
  br label %7, !llvm.loop !10

15:                                               ; preds = %7
  %16 = tail call i32 @putchar(i32 10)
  br label %17

17:                                               ; preds = %15, %3
  ret void
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @countNodes(ptr noundef readonly captures(address) %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %6, %1
  %3 = phi i32 [ 0, %1 ], [ %7, %6 ]
  %4 = phi ptr [ %0, %1 ], [ %9, %6 ]
  %5 = icmp eq ptr %4, null
  br i1 %5, label %10, label %6

6:                                                ; preds = %2
  %7 = add nuw nsw i32 %3, 1
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %9 = load ptr, ptr %8, align 8
  br label %2, !llvm.loop !11

10:                                               ; preds = %2
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@", i32 noundef %3) #13
  ret void
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @search(ptr noundef readonly captures(address) %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %10, %2
  %4 = phi ptr [ %0, %2 ], [ %13, %10 ]
  %5 = phi i32 [ 1, %2 ], [ %11, %10 ]
  %6 = icmp eq ptr %4, null
  br i1 %6, label %14, label %7

7:                                                ; preds = %3
  %8 = load i32, ptr %4, align 8
  %9 = icmp eq i32 %8, %1
  br i1 %9, label %16, label %10

10:                                               ; preds = %7
  %11 = add nuw nsw i32 %5, 1
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %13 = load ptr, ptr %12, align 8
  br label %3, !llvm.loop !12

14:                                               ; preds = %3
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %1) #13
  br label %18

16:                                               ; preds = %7
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %1, i32 noundef %5) #13
  br label %18

18:                                               ; preds = %16, %14
  ret void
}

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %3, align 8
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %0, ptr %4, align 8
  ret ptr %3
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @insertAtEnd(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %3, align 8
  br label %4

4:                                                ; preds = %4, %2
  %5 = phi ptr [ %0, %2 ], [ %7, %4 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %4, !llvm.loop !13

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %3, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr null, ptr %11, align 8
  ret void
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @insertAfter(ptr noundef captures(address) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  br label %4

4:                                                ; preds = %10, %3
  %5 = phi ptr [ %0, %3 ], [ %12, %10 ]
  %6 = icmp eq ptr %5, null
  br i1 %6, label %13, label %7

7:                                                ; preds = %4
  %8 = load i32, ptr %5, align 8
  %9 = icmp eq i32 %8, %2
  br i1 %9, label %15, label %10

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %12 = load ptr, ptr %11, align 8
  br label %4, !llvm.loop !14

13:                                               ; preds = %4
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2) #13
  br label %20

15:                                               ; preds = %7
  %16 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %16, align 8
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %18 = load ptr, ptr %17, align 8
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %18, ptr %19, align 8
  store ptr %16, ptr %17, align 8
  br label %20

20:                                               ; preds = %15, %13
  ret void
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef ptr @insertBefore(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %3
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %27

7:                                                ; preds = %3
  %8 = load i32, ptr %0, align 8
  %9 = icmp eq i32 %2, %8
  br i1 %9, label %10, label %13

10:                                               ; preds = %7
  %11 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store ptr %0, ptr %12, align 8
  br label %27

13:                                               ; preds = %7, %18
  %14 = phi ptr [ %16, %18 ], [ %0, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %16 = load ptr, ptr %15, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %21, label %18

18:                                               ; preds = %13
  %19 = load i32, ptr %16, align 8
  %20 = icmp eq i32 %19, %2
  br i1 %20, label %23, label %13, !llvm.loop !15

21:                                               ; preds = %13
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2) #13
  br label %27

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %25 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %25, align 8
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store ptr %16, ptr %26, align 8
  store ptr %25, ptr %24, align 8
  br label %27

27:                                               ; preds = %21, %23, %10, %5
  %28 = phi ptr [ null, %5 ], [ %11, %10 ], [ %0, %23 ], [ %0, %21 ]
  ret ptr %28
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef ptr @insertAtPosition(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq i32 %2, 1
  br i1 %4, label %7, label %5

5:                                                ; preds = %3
  %6 = add nsw i32 %2, -1
  br label %10

7:                                                ; preds = %3
  %8 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %0, ptr %9, align 8
  br label %29

10:                                               ; preds = %5, %16
  %11 = phi ptr [ %18, %16 ], [ %0, %5 ]
  %12 = phi i32 [ %19, %16 ], [ 1, %5 ]
  %13 = icmp slt i32 %12, %6
  %14 = icmp ne ptr %11, null
  %15 = select i1 %13, i1 %14, i1 false
  br i1 %15, label %16, label %20

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %18 = load ptr, ptr %17, align 8
  %19 = add nuw nsw i32 %12, 1
  br label %10, !llvm.loop !16

20:                                               ; preds = %10
  %21 = icmp eq ptr %11, null
  br i1 %21, label %22, label %24

22:                                               ; preds = %20
  %23 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@", i32 noundef %12) #13
  br label %29

24:                                               ; preds = %20
  %25 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  store i32 %1, ptr %25, align 8
  %26 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %27 = load ptr, ptr %26, align 8
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store ptr %27, ptr %28, align 8
  store ptr %25, ptr %26, align 8
  br label %29

29:                                               ; preds = %22, %24, %7
  %30 = phi ptr [ %8, %7 ], [ %0, %24 ], [ %0, %22 ]
  ret ptr %30
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local ptr @deleteNode(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %26

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8
  %8 = icmp eq i32 %7, %1
  br i1 %8, label %9, label %12

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load ptr, ptr %10, align 8
  tail call void @free(ptr noundef nonnull %0) #13
  br label %26

12:                                               ; preds = %6, %17
  %13 = phi ptr [ %15, %17 ], [ %0, %6 ]
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %20, label %17

17:                                               ; preds = %12
  %18 = load i32, ptr %15, align 8
  %19 = icmp eq i32 %18, %1
  br i1 %19, label %22, label %12, !llvm.loop !17

20:                                               ; preds = %12
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@", i32 noundef %1) #13
  br label %26

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %25 = load ptr, ptr %24, align 8
  store ptr %25, ptr %23, align 8
  tail call void @free(ptr noundef nonnull %15) #13
  br label %26

26:                                               ; preds = %20, %22, %9, %4
  %27 = phi ptr [ null, %4 ], [ %11, %9 ], [ %0, %22 ], [ %0, %20 ]
  ret ptr %27
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(readwrite, inaccessiblemem: none) uwtable
define dso_local ptr @reverseList(ptr noundef %0) local_unnamed_addr #5 {
  br label %2

2:                                                ; preds = %6, %1
  %3 = phi ptr [ null, %1 ], [ %4, %6 ]
  %4 = phi ptr [ %0, %1 ], [ %8, %6 ]
  %5 = icmp eq ptr %4, null
  br i1 %5, label %9, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = load ptr, ptr %7, align 8
  store ptr %3, ptr %7, align 8
  br label %2, !llvm.loop !18

9:                                                ; preds = %2
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: minsize mustprogress nounwind optsize willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #10

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #11

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize mustprogress nofree nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize nofree nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize nofree norecurse nosync nounwind optsize memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize mustprogress nofree nounwind optsize willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { minsize mustprogress nounwind optsize willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nofree nounwind }
attributes #12 = { nounwind }
attributes #13 = { minsize optsize }
attributes #14 = { minsize nounwind optsize }
attributes #15 = { minsize optsize allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\single-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
