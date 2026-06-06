; ModuleID = 'benchmarks\deque.c'
source_filename = "benchmarks\\deque.c"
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

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #11
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %3

3:                                                ; preds = %30, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@") #12
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1) #12
  %12 = load i32, ptr %1, align 4
  switch i32 %12, label %28 [
    i32 6, label %31
    i32 1, label %13
    i32 2, label %17
    i32 3, label %21
    i32 4, label %24
    i32 5, label %27
  ]

13:                                               ; preds = %3
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #12
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #12
  %16 = load i32, ptr %2, align 4
  call void @insertFront(i32 noundef %16) #12
  br label %30

17:                                               ; preds = %3
  %18 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@") #12
  %19 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #12
  %20 = load i32, ptr %2, align 4
  call void @insertRear(i32 noundef %20) #12
  br label %30

21:                                               ; preds = %3
  %22 = call i32 @deleteFront() #12
  %23 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@", i32 noundef %22) #12
  br label %30

24:                                               ; preds = %3
  %25 = call i32 @deleteRear() #12
  %26 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@", i32 noundef %25) #12
  br label %30

27:                                               ; preds = %3
  call void @display() #12
  br label %30

28:                                               ; preds = %3
  %29 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %30

30:                                               ; preds = %28, %27, %24, %21, %17, %13
  br label %3

31:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #11
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #13
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #13
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %5
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @insertFront(i32 noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 @isFull() #12
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %6, label %4

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %16

6:                                                ; preds = %1
  %7 = load i32, ptr @front, align 4
  switch i32 %7, label %10 [
    i32 -1, label %8
    i32 0, label %9
  ]

8:                                                ; preds = %6
  store i32 0, ptr @front, align 4
  store i32 0, ptr @rear, align 4
  br label %13

9:                                                ; preds = %6
  store i32 9, ptr @front, align 4
  br label %13

10:                                               ; preds = %6
  %11 = add nsw i32 %7, -1
  store i32 %11, ptr @front, align 4
  %12 = sext i32 %11 to i64
  br label %13

13:                                               ; preds = %9, %10, %8
  %14 = phi i64 [ 9, %9 ], [ %12, %10 ], [ 0, %8 ]
  %15 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %14
  store i32 %0, ptr %15, align 4
  br label %16

16:                                               ; preds = %13, %4
  ret void
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @insertRear(i32 noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 @isFull() #12
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %6, label %4

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %17

6:                                                ; preds = %1
  %7 = load i32, ptr @front, align 4
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  store i32 0, ptr @front, align 4
  br label %10

10:                                               ; preds = %9, %6
  %11 = load i32, ptr @rear, align 4
  %12 = icmp eq i32 %11, 9
  %13 = add nsw i32 %11, 1
  %14 = select i1 %12, i32 0, i32 %13
  store i32 %14, ptr @rear, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %15
  store i32 %0, ptr %16, align 4
  br label %17

17:                                               ; preds = %10, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeQueue() local_unnamed_addr #4 {
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  ret void
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local i32 @deleteFront() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  tail call void @exit(i32 noundef 1) #14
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

; Function Attrs: minsize nofree noreturn optsize
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local i32 @deleteRear() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  tail call void @exit(i32 noundef 1) #14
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

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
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

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #6 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @display() local_unnamed_addr #0 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %42

5:                                                ; preds = %0
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  %7 = load i32, ptr @front, align 4
  %8 = load i32, ptr @rear, align 4
  %9 = icmp sgt i32 %7, %8
  %10 = sext i32 %7 to i64
  br i1 %9, label %22, label %11

11:                                               ; preds = %5, %16
  %12 = phi i32 [ %21, %16 ], [ %8, %5 ]
  %13 = phi i64 [ %17, %16 ], [ %10, %5 ]
  %14 = sext i32 %12 to i64
  %15 = icmp sgt i64 %13, %14
  br i1 %15, label %40, label %16

16:                                               ; preds = %11
  %17 = add nsw i64 %13, 1
  %18 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %13
  %19 = load i32, ptr %18, align 4
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %19) #12
  %21 = load i32, ptr @rear, align 4
  br label %11, !llvm.loop !8

22:                                               ; preds = %5, %25
  %23 = phi i64 [ %26, %25 ], [ %10, %5 ]
  %24 = icmp slt i64 %23, 10
  br i1 %24, label %25, label %30

25:                                               ; preds = %22
  %26 = add nsw i64 %23, 1
  %27 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %23
  %28 = load i32, ptr %27, align 4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %28) #12
  br label %22, !llvm.loop !10

30:                                               ; preds = %22, %35
  %31 = phi i64 [ %36, %35 ], [ 0, %22 ]
  %32 = load i32, ptr @rear, align 4
  %33 = sext i32 %32 to i64
  %34 = icmp sgt i64 %31, %33
  br i1 %34, label %40, label %35

35:                                               ; preds = %30
  %36 = add nuw nsw i64 %31, 1
  %37 = getelementptr inbounds nuw [10 x i32], ptr @a, i64 0, i64 %31
  %38 = load i32, ptr %37, align 4
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %38) #12
  br label %30, !llvm.loop !11

40:                                               ; preds = %11, %30
  %41 = tail call i32 @putchar(i32 10)
  br label %42

42:                                               ; preds = %40, %3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #12
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #13
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #12
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #13
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize nofree nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize nofree noreturn optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }
attributes #12 = { minsize optsize }
attributes #13 = { minsize nounwind optsize }
attributes #14 = { cold minsize noreturn nounwind optsize }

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
