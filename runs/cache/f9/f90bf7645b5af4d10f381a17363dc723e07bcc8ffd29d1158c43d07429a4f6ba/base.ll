; ModuleID = 'benchmarks\queue-using-array.c'
source_filename = "benchmarks\\queue-using-array.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element Deleted is : %d\0A\00", comdat, align 1
@"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Element at the front is : %d\0A\00", comdat, align 1
@"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Size of queue is %d\0A\00", comdat, align 1
@rear = dso_local local_unnamed_addr global i32 0, align 4
@front = dso_local local_unnamed_addr global i32 0, align 4
@a = dso_local local_unnamed_addr global [10 x i32] zeroinitializer, align 16
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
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
@str.10 = private unnamed_addr constant [12 x i8] c"Queue is :\0A\00", align 1
@str.11 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@str.12 = private unnamed_addr constant [15 x i8] c"Queue is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #11
  store i32 -1, ptr @rear, align 4
  store i32 -1, ptr @front, align 4
  br label %3

3:                                                ; preds = %98, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %12 = load i32, ptr %1, align 4
  switch i32 %12, label %96 [
    i32 6, label %100
    i32 1, label %13
    i32 2, label %29
    i32 3, label %44
    i32 4, label %58
    i32 5, label %85
  ]

13:                                               ; preds = %3
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %16 = load i32, ptr %2, align 4
  %17 = load i32, ptr @rear, align 4
  %18 = icmp eq i32 %17, 9
  br i1 %18, label %19, label %21

19:                                               ; preds = %13
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %98

21:                                               ; preds = %13
  %22 = load i32, ptr @front, align 4
  %23 = icmp eq i32 %22, -1
  br i1 %23, label %24, label %25

24:                                               ; preds = %21
  store i32 0, ptr @front, align 4
  br label %25

25:                                               ; preds = %24, %21
  %26 = add nsw i32 %17, 1
  store i32 %26, ptr @rear, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %27
  store i32 %16, ptr %28, align 4
  br label %98

29:                                               ; preds = %3
  %30 = load i32, ptr @front, align 4
  %31 = icmp ne i32 %30, -1
  %32 = load i32, ptr @rear, align 4
  %33 = add nsw i32 %32, 1
  %34 = icmp ne i32 %30, %33
  %35 = select i1 %31, i1 %34, i1 false
  br i1 %35, label %38, label %36

36:                                               ; preds = %29
  %37 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #12
  unreachable

38:                                               ; preds = %29
  %39 = sext i32 %30 to i64
  %40 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = add nsw i32 %30, 1
  store i32 %42, ptr @front, align 4
  store i32 %41, ptr %2, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %41)
  br label %98

44:                                               ; preds = %3
  %45 = load i32, ptr @front, align 4
  %46 = icmp ne i32 %45, -1
  %47 = load i32, ptr @rear, align 4
  %48 = add nsw i32 %47, 1
  %49 = icmp ne i32 %45, %48
  %50 = select i1 %46, i1 %49, i1 false
  br i1 %50, label %53, label %51

51:                                               ; preds = %44
  %52 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #12
  unreachable

53:                                               ; preds = %44
  %54 = sext i32 %45 to i64
  %55 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %54
  %56 = load i32, ptr %55, align 4
  %57 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@", i32 noundef %56)
  br label %98

58:                                               ; preds = %3
  %59 = load i32, ptr @front, align 4
  %60 = icmp ne i32 %59, -1
  %61 = load i32, ptr @rear, align 4
  %62 = add nsw i32 %61, 1
  %63 = icmp ne i32 %59, %62
  %64 = select i1 %60, i1 %63, i1 false
  br i1 %64, label %67, label %65

65:                                               ; preds = %58
  %66 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %98

67:                                               ; preds = %58
  %68 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %69 = load i32, ptr @front, align 4
  %70 = load i32, ptr @rear, align 4
  %71 = icmp sgt i32 %69, %70
  br i1 %71, label %83, label %72

72:                                               ; preds = %67
  %73 = sext i32 %69 to i64
  br label %74

74:                                               ; preds = %74, %72
  %75 = phi i64 [ %73, %72 ], [ %79, %74 ]
  %76 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %75
  %77 = load i32, ptr %76, align 4
  %78 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %77)
  %79 = add nsw i64 %75, 1
  %80 = load i32, ptr @rear, align 4
  %81 = sext i32 %80 to i64
  %82 = icmp slt i64 %75, %81
  br i1 %82, label %74, label %83, !llvm.loop !8

83:                                               ; preds = %74, %67
  %84 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %98

85:                                               ; preds = %3
  %86 = load i32, ptr @front, align 4
  %87 = icmp ne i32 %86, -1
  %88 = load i32, ptr @rear, align 4
  %89 = add nsw i32 %88, 1
  %90 = icmp ne i32 %86, %89
  %91 = select i1 %87, i1 %90, i1 false
  %92 = sub i32 %88, %86
  %93 = add i32 %92, 1
  %94 = select i1 %91, i32 %93, i32 0
  %95 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@", i32 noundef %94)
  br label %98

96:                                               ; preds = %3
  %97 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %98

98:                                               ; preds = %83, %65, %25, %19, %96, %85, %53, %38
  %99 = call i32 @putchar(i32 10)
  br label %3, !llvm.loop !11

100:                                              ; preds = %3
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
  call void @llvm.va_end.p0(ptr %2)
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
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insert(i32 noundef %0) local_unnamed_addr #3 {
  %2 = load i32, ptr @rear, align 4
  %3 = icmp eq i32 %2, 9
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %14

6:                                                ; preds = %1
  %7 = load i32, ptr @front, align 4
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  store i32 0, ptr @front, align 4
  br label %10

10:                                               ; preds = %9, %6
  %11 = add nsw i32 %2, 1
  store i32 %11, ptr @rear, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %12
  store i32 %0, ptr %13, align 4
  br label %14

14:                                               ; preds = %10, %4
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
  %3 = load i32, ptr @rear, align 4
  %4 = add nsw i32 %3, 1
  %5 = icmp eq i32 %1, %4
  %6 = select i1 %2, i1 true, i1 %5
  %7 = zext i1 %6 to i32
  ret i32 %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isFull() local_unnamed_addr #5 {
  %1 = load i32, ptr @rear, align 4
  %2 = icmp eq i32 %1, 9
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @size() local_unnamed_addr #5 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp ne i32 %1, -1
  %3 = load i32, ptr @rear, align 4
  %4 = add nsw i32 %3, 1
  %5 = icmp ne i32 %1, %4
  %6 = select i1 %2, i1 %5, i1 false
  %7 = sub i32 %3, %1
  %8 = add i32 %7, 1
  %9 = select i1 %6, i32 %8, i32 0
  ret i32 %9
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @Delete() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp ne i32 %1, -1
  %3 = load i32, ptr @rear, align 4
  %4 = add nsw i32 %3, 1
  %5 = icmp ne i32 %1, %4
  %6 = select i1 %2, i1 %5, i1 false
  br i1 %6, label %9, label %7

7:                                                ; preds = %0
  %8 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #12
  unreachable

9:                                                ; preds = %0
  %10 = sext i32 %1 to i64
  %11 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %10
  %12 = load i32, ptr %11, align 4
  %13 = add nsw i32 %1, 1
  store i32 %13, ptr @front, align 4
  ret i32 %12
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @peek() local_unnamed_addr #3 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp ne i32 %1, -1
  %3 = load i32, ptr @rear, align 4
  %4 = add nsw i32 %3, 1
  %5 = icmp ne i32 %1, %4
  %6 = select i1 %2, i1 %5, i1 false
  br i1 %6, label %9, label %7

7:                                                ; preds = %0
  %8 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #12
  unreachable

9:                                                ; preds = %0
  %10 = sext i32 %1 to i64
  %11 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %10
  %12 = load i32, ptr %11, align 4
  ret i32 %12
}

; Function Attrs: nounwind uwtable
define dso_local void @display() local_unnamed_addr #0 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp ne i32 %1, -1
  %3 = load i32, ptr @rear, align 4
  %4 = add nsw i32 %3, 1
  %5 = icmp ne i32 %1, %4
  %6 = select i1 %2, i1 %5, i1 false
  br i1 %6, label %7, label %23

7:                                                ; preds = %0
  %8 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %9 = load i32, ptr @front, align 4
  %10 = load i32, ptr @rear, align 4
  %11 = icmp sgt i32 %9, %10
  br i1 %11, label %23, label %12

12:                                               ; preds = %7
  %13 = sext i32 %9 to i64
  br label %14

14:                                               ; preds = %12, %14
  %15 = phi i64 [ %13, %12 ], [ %19, %14 ]
  %16 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %15
  %17 = load i32, ptr %16, align 4
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %17)
  %19 = add nsw i64 %15, 1
  %20 = load i32, ptr @rear, align 4
  %21 = sext i32 %20 to i64
  %22 = icmp slt i64 %15, %21
  br i1 %22, label %14, label %23, !llvm.loop !8

23:                                               ; preds = %14, %7, %0
  %24 = phi ptr [ @str.12, %0 ], [ @str.11, %7 ], [ @str.11, %14 ]
  %25 = tail call i32 @puts(ptr nonnull dereferenceable(1) %24)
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
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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
!1 = !DIFile(filename: "benchmarks\\queue-using-array.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !10}
