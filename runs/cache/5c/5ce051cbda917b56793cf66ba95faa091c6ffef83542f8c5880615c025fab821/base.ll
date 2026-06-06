; ModuleID = 'benchmarks\deque.c'
source_filename = "benchmarks\\deque.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@" = comdat any

$"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Element deleted from front end is : %d\0A\00", comdat, align 1
@"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@" = linkonce_odr dso_local unnamed_addr constant [39 x i8] c"Element deleted from rear end is : %d\0A\00", comdat, align 1
@front = dso_local local_unnamed_addr global i32 0, align 4
@rear = dso_local local_unnamed_addr global i32 0, align 4
@a = dso_local local_unnamed_addr global [10 x i32] zeroinitializer, align 16
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [26 x i8] c"1.Insert at the front end\00", align 1
@str.1 = private unnamed_addr constant [25 x i8] c"2.Insert at the rear end\00", align 1
@str.2 = private unnamed_addr constant [24 x i8] c"3.Delete from front end\00", align 1
@str.3 = private unnamed_addr constant [23 x i8] c"4.Delete from rear end\00", align 1
@str.4 = private unnamed_addr constant [32 x i8] c"5.Display all elements of deque\00", align 1
@str.5 = private unnamed_addr constant [7 x i8] c"6.Quit\00", align 1
@str.6 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.8 = private unnamed_addr constant [15 x i8] c"Queue Overflow\00", align 1
@str.10 = private unnamed_addr constant [16 x i8] c"Queue Underflow\00", align 1
@str.11 = private unnamed_addr constant [12 x i8] c"Queue is : \00", align 1
@str.12 = private unnamed_addr constant [15 x i8] c"Queue is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #11
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %3

3:                                                ; preds = %57, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %12 = load i32, ptr %1, align 4
  switch i32 %12, label %97 [
    i32 6, label %99
    i32 1, label %13
    i32 2, label %36
    i32 3, label %58
    i32 4, label %77
    i32 5, label %96
  ]

13:                                               ; preds = %3
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %16 = load i32, ptr %2, align 4
  %17 = load i32, ptr @front, align 4
  %18 = icmp ne i32 %17, 0
  %19 = load i32, ptr @rear, align 4
  %20 = icmp ne i32 %19, 9
  %21 = select i1 %18, i1 true, i1 %20
  %22 = add nsw i32 %19, 1
  %23 = icmp ne i32 %17, %22
  %24 = select i1 %21, i1 %23, i1 false
  br i1 %24, label %27, label %25

25:                                               ; preds = %13
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %57

27:                                               ; preds = %13
  switch i32 %17, label %30 [
    i32 -1, label %28
    i32 0, label %29
  ]

28:                                               ; preds = %27
  store i32 0, ptr @front, align 4
  store i32 0, ptr @rear, align 4
  br label %33

29:                                               ; preds = %27
  store i32 9, ptr @front, align 4
  br label %33

30:                                               ; preds = %27
  %31 = add nsw i32 %17, -1
  store i32 %31, ptr @front, align 4
  %32 = sext i32 %31 to i64
  br label %33

33:                                               ; preds = %30, %29, %28
  %34 = phi i64 [ 9, %29 ], [ %32, %30 ], [ 0, %28 ]
  %35 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %34
  store i32 %16, ptr %35, align 4
  br label %57

36:                                               ; preds = %3
  %37 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %38 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %39 = load i32, ptr %2, align 4
  %40 = load i32, ptr @front, align 4
  %41 = icmp ne i32 %40, 0
  %42 = load i32, ptr @rear, align 4
  %43 = icmp ne i32 %42, 9
  %44 = select i1 %41, i1 true, i1 %43
  %45 = add nsw i32 %42, 1
  %46 = icmp ne i32 %40, %45
  %47 = select i1 %44, i1 %46, i1 false
  br i1 %47, label %50, label %48

48:                                               ; preds = %36
  %49 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %57

50:                                               ; preds = %36
  %51 = icmp eq i32 %40, -1
  br i1 %51, label %52, label %53

52:                                               ; preds = %50
  store i32 0, ptr @front, align 4
  br label %53

53:                                               ; preds = %52, %50
  %54 = select i1 %43, i32 %45, i32 0
  store i32 %54, ptr @rear, align 4
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %55
  store i32 %39, ptr %56, align 4
  br label %57

57:                                               ; preds = %53, %48, %33, %25, %97, %96, %93, %75
  br label %3

58:                                               ; preds = %3
  %59 = load i32, ptr @front, align 4
  %60 = icmp eq i32 %59, -1
  br i1 %60, label %61, label %63

61:                                               ; preds = %58
  %62 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  call void @exit(i32 noundef 1) #12
  unreachable

63:                                               ; preds = %58
  %64 = sext i32 %59 to i64
  %65 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %64
  %66 = load i32, ptr %65, align 4
  %67 = load i32, ptr @rear, align 4
  %68 = icmp eq i32 %59, %67
  br i1 %68, label %69, label %70

69:                                               ; preds = %63
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %75

70:                                               ; preds = %63
  %71 = icmp eq i32 %59, 9
  br i1 %71, label %72, label %73

72:                                               ; preds = %70
  store i32 0, ptr @front, align 4
  br label %75

73:                                               ; preds = %70
  %74 = add nuw nsw i32 %59, 1
  store i32 %74, ptr @front, align 4
  br label %75

75:                                               ; preds = %69, %72, %73
  %76 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@", i32 noundef %66)
  br label %57

77:                                               ; preds = %3
  %78 = load i32, ptr @front, align 4
  %79 = icmp eq i32 %78, -1
  br i1 %79, label %80, label %82

80:                                               ; preds = %77
  %81 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  call void @exit(i32 noundef 1) #12
  unreachable

82:                                               ; preds = %77
  %83 = load i32, ptr @rear, align 4
  %84 = sext i32 %83 to i64
  %85 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %84
  %86 = load i32, ptr %85, align 4
  %87 = icmp eq i32 %78, %83
  br i1 %87, label %88, label %89

88:                                               ; preds = %82
  store i32 -1, ptr @front, align 4
  br label %93

89:                                               ; preds = %82
  %90 = icmp eq i32 %83, 0
  %91 = add nsw i32 %83, -1
  %92 = select i1 %90, i32 9, i32 %91
  br label %93

93:                                               ; preds = %88, %89
  %94 = phi i32 [ -1, %88 ], [ %92, %89 ]
  store i32 %94, ptr @rear, align 4
  %95 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@", i32 noundef %86)
  br label %57

96:                                               ; preds = %3
  call void @display()
  br label %57

97:                                               ; preds = %3
  %98 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %57

99:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #11
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #11
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #11
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertFront(i32 noundef %0) local_unnamed_addr #3 {
  %2 = load i32, ptr @front, align 4
  %3 = icmp ne i32 %2, 0
  %4 = load i32, ptr @rear, align 4
  %5 = icmp ne i32 %4, 9
  %6 = select i1 %3, i1 true, i1 %5
  %7 = add nsw i32 %4, 1
  %8 = icmp ne i32 %2, %7
  %9 = select i1 %6, i1 %8, i1 false
  br i1 %9, label %12, label %10

10:                                               ; preds = %1
  %11 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %21

12:                                               ; preds = %1
  switch i32 %2, label %15 [
    i32 -1, label %13
    i32 0, label %14
  ]

13:                                               ; preds = %12
  store i32 0, ptr @front, align 4
  store i32 0, ptr @rear, align 4
  br label %18

14:                                               ; preds = %12
  store i32 9, ptr @front, align 4
  br label %18

15:                                               ; preds = %12
  %16 = add nsw i32 %2, -1
  store i32 %16, ptr @front, align 4
  %17 = sext i32 %16 to i64
  br label %18

18:                                               ; preds = %14, %15, %13
  %19 = phi i64 [ 9, %14 ], [ %17, %15 ], [ 0, %13 ]
  %20 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %19
  store i32 %0, ptr %20, align 4
  br label %21

21:                                               ; preds = %18, %10
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertRear(i32 noundef %0) local_unnamed_addr #3 {
  %2 = load i32, ptr @front, align 4
  %3 = icmp ne i32 %2, 0
  %4 = load i32, ptr @rear, align 4
  %5 = icmp ne i32 %4, 9
  %6 = select i1 %3, i1 true, i1 %5
  %7 = add nsw i32 %4, 1
  %8 = icmp ne i32 %2, %7
  %9 = select i1 %6, i1 %8, i1 false
  br i1 %9, label %12, label %10

10:                                               ; preds = %1
  %11 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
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
  %18 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %17
  store i32 %0, ptr %18, align 4
  br label %19

19:                                               ; preds = %15, %10
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeQueue() local_unnamed_addr #4 {
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @deleteFront() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  tail call void @exit(i32 noundef 1) #12
  unreachable

5:                                                ; preds = %0
  %6 = sext i32 %1 to i64
  %7 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  %9 = load i32, ptr @rear, align 4
  %10 = icmp eq i32 %1, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %17

12:                                               ; preds = %5
  %13 = icmp eq i32 %1, 9
  br i1 %13, label %14, label %15

14:                                               ; preds = %12
  store i32 0, ptr @front, align 4
  br label %17

15:                                               ; preds = %12
  %16 = add nuw nsw i32 %1, 1
  store i32 %16, ptr @front, align 4
  br label %17

17:                                               ; preds = %14, %15, %11
  ret i32 %8
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @deleteRear() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  tail call void @exit(i32 noundef 1) #12
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr @rear, align 4
  %7 = sext i32 %6 to i64
  %8 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = icmp eq i32 %1, %6
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  store i32 -1, ptr @front, align 4
  br label %16

12:                                               ; preds = %5
  %13 = icmp eq i32 %6, 0
  %14 = add nsw i32 %6, -1
  %15 = select i1 %13, i32 9, i32 %14
  br label %16

16:                                               ; preds = %12, %11
  %17 = phi i32 [ -1, %11 ], [ %15, %12 ]
  store i32 %17, ptr @rear, align 4
  ret i32 %9
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isFull() local_unnamed_addr #6 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, 0
  %3 = load i32, ptr @rear, align 4
  %4 = icmp eq i32 %3, 9
  %5 = select i1 %2, i1 %4, i1 false
  %6 = add nsw i32 %3, 1
  %7 = icmp eq i32 %1, %6
  %8 = select i1 %5, i1 true, i1 %7
  %9 = zext i1 %8 to i32
  ret i32 %9
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #6 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @display() local_unnamed_addr #0 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %49

5:                                                ; preds = %0
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  %7 = load i32, ptr @front, align 4
  %8 = load i32, ptr @rear, align 4
  %9 = icmp sgt i32 %7, %8
  br i1 %9, label %12, label %10

10:                                               ; preds = %5
  %11 = sext i32 %7 to i64
  br label %16

12:                                               ; preds = %5
  %13 = icmp slt i32 %7, 10
  br i1 %13, label %14, label %27

14:                                               ; preds = %12
  %15 = sext i32 %7 to i64
  br label %30

16:                                               ; preds = %10, %16
  %17 = phi i64 [ %11, %10 ], [ %18, %16 ]
  %18 = add nsw i64 %17, 1
  %19 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %17
  %20 = load i32, ptr %19, align 4
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %20)
  %22 = load i32, ptr @rear, align 4
  %23 = sext i32 %22 to i64
  %24 = icmp slt i64 %17, %23
  br i1 %24, label %16, label %47, !llvm.loop !8

25:                                               ; preds = %30
  %26 = load i32, ptr @rear, align 4
  br label %27

27:                                               ; preds = %25, %12
  %28 = phi i32 [ %26, %25 ], [ %8, %12 ]
  %29 = icmp slt i32 %28, 0
  br i1 %29, label %47, label %38

30:                                               ; preds = %14, %30
  %31 = phi i64 [ %15, %14 ], [ %32, %30 ]
  %32 = add nsw i64 %31, 1
  %33 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %31
  %34 = load i32, ptr %33, align 4
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %34)
  %36 = and i64 %32, 4294967295
  %37 = icmp eq i64 %36, 10
  br i1 %37, label %25, label %30, !llvm.loop !10

38:                                               ; preds = %27, %38
  %39 = phi i64 [ %40, %38 ], [ 0, %27 ]
  %40 = add nuw nsw i64 %39, 1
  %41 = getelementptr inbounds nuw [10 x i32], ptr @a, i64 0, i64 %39
  %42 = load i32, ptr %41, align 4
  %43 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %42)
  %44 = load i32, ptr @rear, align 4
  %45 = sext i32 %44 to i64
  %46 = icmp slt i64 %39, %45
  br i1 %46, label %38, label %47, !llvm.loop !11

47:                                               ; preds = %16, %38, %27
  %48 = tail call i32 @putchar(i32 10)
  br label %49

49:                                               ; preds = %47, %3
  ret void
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

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }
attributes #12 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\deque.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
