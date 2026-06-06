; ModuleID = 'benchmarks\circular-queue.c'
source_filename = "benchmarks\\circular-queue.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0BJ@NKNEOJDN@Element?5deleted?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BP@JCKAFBAA@Element?5at?5the?5front?5is?5?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BH@PEPBONJB@front?5?$DN?5?$CFd?0?5rear?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0BJ@NKNEOJDN@Element?5deleted?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element deleted is : %d\0A\00", comdat, align 1
@"??_C@_0BP@JCKAFBAA@Element?5at?5the?5front?5is?5?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Element at the front is  : %d\0A\00", comdat, align 1
@"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Size of queue is %d\0A\00", comdat, align 1
@rear = dso_local local_unnamed_addr global i32 0, align 4
@front = dso_local local_unnamed_addr global i32 0, align 4
@a = dso_local local_unnamed_addr global [5 x i32] zeroinitializer, align 16
@"??_C@_0BH@PEPBONJB@front?5?$DN?5?$CFd?0?5rear?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"front = %d, rear = %d\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [33 x i8] c"1.Insert an element in the queue\00", align 1
@str.1 = private unnamed_addr constant [35 x i8] c"2.Delete an element from the queue\00", align 1
@str.2 = private unnamed_addr constant [31 x i8] c"3.Display element at the front\00", align 1
@str.3 = private unnamed_addr constant [36 x i8] c"4.Display all elements of the queue\00", align 1
@str.4 = private unnamed_addr constant [28 x i8] c"5.Display size of the queue\00", align 1
@str.5 = private unnamed_addr constant [7 x i8] c"6.Quit\00", align 1
@str.6 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.7 = private unnamed_addr constant [15 x i8] c"Queue Overflow\00", align 1
@str.9 = private unnamed_addr constant [16 x i8] c"Queue Underflow\00", align 1
@str.10 = private unnamed_addr constant [11 x i8] c"Queue is :\00", align 1
@str.11 = private unnamed_addr constant [15 x i8] c"Queue is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  store i32 -1, ptr @rear, align 4
  store i32 -1, ptr @front, align 4
  br label %3

3:                                                ; preds = %94, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %12 = load i32, ptr %1, align 4
  switch i32 %12, label %92 [
    i32 6, label %96
    i32 1, label %13
    i32 2, label %34
    i32 3, label %53
    i32 4, label %63
    i32 5, label %64
  ]

13:                                               ; preds = %3
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %16 = load i32, ptr %2, align 4
  %17 = load i32, ptr @front, align 4
  %18 = icmp ne i32 %17, 0
  %19 = load i32, ptr @rear, align 4
  %20 = icmp ne i32 %19, 4
  %21 = select i1 %18, i1 true, i1 %20
  %22 = add nsw i32 %19, 1
  %23 = icmp ne i32 %17, %22
  %24 = select i1 %21, i1 %23, i1 false
  br i1 %24, label %27, label %25

25:                                               ; preds = %13
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %94

27:                                               ; preds = %13
  %28 = icmp eq i32 %17, -1
  br i1 %28, label %29, label %30

29:                                               ; preds = %27
  store i32 0, ptr @front, align 4
  br label %30

30:                                               ; preds = %29, %27
  %31 = select i1 %20, i32 %22, i32 0
  store i32 %31, ptr @rear, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %32
  store i32 %16, ptr %33, align 4
  br label %94

34:                                               ; preds = %3
  %35 = load i32, ptr @front, align 4
  %36 = icmp eq i32 %35, -1
  br i1 %36, label %37, label %39

37:                                               ; preds = %34
  %38 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #13
  unreachable

39:                                               ; preds = %34
  %40 = sext i32 %35 to i64
  %41 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %40
  %42 = load i32, ptr %41, align 4
  %43 = load i32, ptr @rear, align 4
  %44 = icmp eq i32 %35, %43
  br i1 %44, label %45, label %46

45:                                               ; preds = %39
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %51

46:                                               ; preds = %39
  %47 = icmp eq i32 %35, 4
  br i1 %47, label %48, label %49

48:                                               ; preds = %46
  store i32 0, ptr @front, align 4
  br label %51

49:                                               ; preds = %46
  %50 = add nsw i32 %35, 1
  store i32 %50, ptr @front, align 4
  br label %51

51:                                               ; preds = %45, %48, %49
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@NKNEOJDN@Element?5deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %42)
  br label %94

53:                                               ; preds = %3
  %54 = load i32, ptr @front, align 4
  %55 = icmp eq i32 %54, -1
  br i1 %55, label %56, label %58

56:                                               ; preds = %53
  %57 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #13
  unreachable

58:                                               ; preds = %53
  %59 = sext i32 %54 to i64
  %60 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %59
  %61 = load i32, ptr %60, align 4
  %62 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BP@JCKAFBAA@Element?5at?5the?5front?5is?5?5?3?5?$CFd?6?$AA@", i32 noundef %61)
  br label %94

63:                                               ; preds = %3
  call void @display()
  br label %94

64:                                               ; preds = %3
  %65 = load i32, ptr @front, align 4
  %66 = icmp eq i32 %65, -1
  br i1 %66, label %89, label %67

67:                                               ; preds = %64
  %68 = icmp ne i32 %65, 0
  %69 = load i32, ptr @rear, align 4
  %70 = icmp ne i32 %69, 4
  %71 = select i1 %68, i1 true, i1 %70
  %72 = add i32 %69, 1
  %73 = icmp ne i32 %65, %72
  %74 = select i1 %71, i1 %73, i1 false
  br i1 %74, label %75, label %89

75:                                               ; preds = %67
  %76 = icmp sgt i32 %65, %69
  br i1 %76, label %77, label %87

77:                                               ; preds = %75
  %78 = icmp slt i32 %65, 5
  %79 = sub i32 5, %65
  %80 = select i1 %78, i32 %79, i32 0
  %81 = icmp slt i32 %69, 0
  br i1 %81, label %89, label %82

82:                                               ; preds = %77
  %83 = call i32 @llvm.smax.i32(i32 %65, i32 5)
  %84 = sub i32 %83, %65
  %85 = add i32 %84, 1
  %86 = add i32 %85, %69
  br label %89

87:                                               ; preds = %75
  %88 = sub i32 %72, %65
  br label %89

89:                                               ; preds = %64, %67, %77, %82, %87
  %90 = phi i32 [ 0, %64 ], [ 5, %67 ], [ %80, %77 ], [ %86, %82 ], [ %88, %87 ]
  %91 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@", i32 noundef %90)
  br label %94

92:                                               ; preds = %3
  %93 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %94

94:                                               ; preds = %30, %25, %92, %89, %63, %58, %51
  %95 = call i32 @putchar(i32 10)
  br label %3, !llvm.loop !8

96:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #12
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #12
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insert(i32 noundef %0) local_unnamed_addr #3 {
  %2 = load i32, ptr @front, align 4
  %3 = icmp ne i32 %2, 0
  %4 = load i32, ptr @rear, align 4
  %5 = icmp ne i32 %4, 4
  %6 = select i1 %3, i1 true, i1 %5
  %7 = add nsw i32 %4, 1
  %8 = icmp ne i32 %2, %7
  %9 = select i1 %6, i1 %8, i1 false
  br i1 %9, label %12, label %10

10:                                               ; preds = %1
  %11 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %19

12:                                               ; preds = %1
  %13 = icmp eq i32 %2, -1
  br i1 %13, label %14, label %15

14:                                               ; preds = %12
  store i32 0, ptr @front, align 4
  br label %15

15:                                               ; preds = %14, %12
  %16 = select i1 %5, i32 %7, i32 0
  store i32 %16, ptr @rear, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %17
  store i32 %0, ptr %18, align 4
  br label %19

19:                                               ; preds = %15, %10
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeQueue() local_unnamed_addr #4 {
  store i32 -1, ptr @rear, align 4
  store i32 -1, ptr @front, align 4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #5 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isFull() local_unnamed_addr #5 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, 0
  %3 = load i32, ptr @rear, align 4
  %4 = icmp eq i32 %3, 4
  %5 = select i1 %2, i1 %4, i1 false
  %6 = add nsw i32 %3, 1
  %7 = icmp eq i32 %1, %6
  %8 = select i1 %5, i1 true, i1 %7
  %9 = zext i1 %8 to i32
  ret i32 %9
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @Delete() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #13
  unreachable

5:                                                ; preds = %0
  %6 = sext i32 %1 to i64
  %7 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  %9 = load i32, ptr @rear, align 4
  %10 = icmp eq i32 %1, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %17

12:                                               ; preds = %5
  %13 = icmp eq i32 %1, 4
  br i1 %13, label %14, label %15

14:                                               ; preds = %12
  store i32 0, ptr @front, align 4
  br label %17

15:                                               ; preds = %12
  %16 = add nsw i32 %1, 1
  store i32 %16, ptr @front, align 4
  br label %17

17:                                               ; preds = %14, %15, %11
  ret i32 %8
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @peek() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #13
  unreachable

5:                                                ; preds = %0
  %6 = sext i32 %1 to i64
  %7 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  ret i32 %8
}

; Function Attrs: nounwind uwtable
define dso_local void @display() local_unnamed_addr #0 {
  %1 = load i32, ptr @rear, align 4
  %2 = load i32, ptr @front, align 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BH@PEPBONJB@front?5?$DN?5?$CFd?0?5rear?5?$DN?5?$CFd?6?$AA@", i32 noundef %2, i32 noundef %1)
  %4 = load i32, ptr @front, align 4
  %5 = icmp eq i32 %4, -1
  br i1 %5, label %6, label %8

6:                                                ; preds = %0
  %7 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %53

8:                                                ; preds = %0
  %9 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %10 = load i32, ptr @front, align 4
  %11 = load i32, ptr @rear, align 4
  %12 = icmp sgt i32 %10, %11
  br i1 %12, label %18, label %13

13:                                               ; preds = %8
  %14 = load i32, ptr @rear, align 4
  %15 = icmp sgt i32 %10, %14
  br i1 %15, label %51, label %16

16:                                               ; preds = %13
  %17 = sext i32 %10 to i64
  br label %22

18:                                               ; preds = %8
  %19 = icmp slt i32 %10, 5
  br i1 %19, label %20, label %31

20:                                               ; preds = %18
  %21 = sext i32 %10 to i64
  br label %34

22:                                               ; preds = %16, %22
  %23 = phi i64 [ %17, %16 ], [ %24, %22 ]
  %24 = add nsw i64 %23, 1
  %25 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %23
  %26 = load i32, ptr %25, align 4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %26)
  %28 = load i32, ptr @rear, align 4
  %29 = sext i32 %28 to i64
  %30 = icmp slt i64 %23, %29
  br i1 %30, label %22, label %51, !llvm.loop !10

31:                                               ; preds = %34, %18
  %32 = load i32, ptr @rear, align 4
  %33 = icmp slt i32 %32, 0
  br i1 %33, label %51, label %42

34:                                               ; preds = %20, %34
  %35 = phi i64 [ %21, %20 ], [ %36, %34 ]
  %36 = add nsw i64 %35, 1
  %37 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %35
  %38 = load i32, ptr %37, align 4
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %38)
  %40 = and i64 %36, 4294967295
  %41 = icmp eq i64 %40, 5
  br i1 %41, label %31, label %34, !llvm.loop !12

42:                                               ; preds = %31, %42
  %43 = phi i64 [ %44, %42 ], [ 0, %31 ]
  %44 = add nuw nsw i64 %43, 1
  %45 = getelementptr inbounds nuw [5 x i32], ptr @a, i64 0, i64 %43
  %46 = load i32, ptr %45, align 4
  %47 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %46)
  %48 = load i32, ptr @rear, align 4
  %49 = sext i32 %48 to i64
  %50 = icmp slt i64 %43, %49
  br i1 %50, label %42, label %51, !llvm.loop !13

51:                                               ; preds = %22, %42, %13, %31
  %52 = tail call i32 @putchar(i32 10)
  br label %53

53:                                               ; preds = %51, %6
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local i32 @size() local_unnamed_addr #5 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %26, label %3

3:                                                ; preds = %0
  %4 = icmp ne i32 %1, 0
  %5 = load i32, ptr @rear, align 4
  %6 = icmp ne i32 %5, 4
  %7 = select i1 %4, i1 true, i1 %6
  %8 = add nsw i32 %5, 1
  %9 = icmp ne i32 %1, %8
  %10 = select i1 %7, i1 %9, i1 false
  br i1 %10, label %11, label %26

11:                                               ; preds = %3
  %12 = icmp sgt i32 %1, %5
  br i1 %12, label %13, label %23

13:                                               ; preds = %11
  %14 = icmp slt i32 %1, 5
  %15 = sub i32 5, %1
  %16 = select i1 %14, i32 %15, i32 0
  %17 = icmp slt i32 %5, 0
  br i1 %17, label %26, label %18

18:                                               ; preds = %13
  %19 = tail call i32 @llvm.smax.i32(i32 %1, i32 5)
  %20 = add nuw i32 %5, %19
  %21 = add i32 %20, 1
  %22 = sub i32 %21, %1
  br label %26

23:                                               ; preds = %11
  %24 = add i32 %5, 1
  %25 = sub i32 %24, %1
  br label %26

26:                                               ; preds = %23, %18, %13, %3, %0
  %27 = phi i32 [ 0, %0 ], [ 5, %3 ], [ %16, %13 ], [ %22, %18 ], [ %25, %23 ]
  ret i32 %27
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nounwind }
attributes #13 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\circular-queue.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = distinct !{!10, !11, !9}
!11 = !{!"llvm.loop.mustprogress"}
!12 = distinct !{!12, !11, !9}
!13 = distinct !{!13, !11, !9}
