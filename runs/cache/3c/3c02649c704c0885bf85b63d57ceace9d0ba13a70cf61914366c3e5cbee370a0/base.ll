; ModuleID = 'benchmarks\stack-using-array.c'
source_filename = "benchmarks\\stack-using-array.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@" = comdat any

$"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@" = comdat any

$"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the element to be pushed : \00", comdat, align 1
@"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"Popped element is : %d\0A\00", comdat, align 1
@"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Element at the top is : %d\0A\00", comdat, align 1
@"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Size of stack = %d\0A\00", comdat, align 1
@top = dso_local local_unnamed_addr global i32 0, align 4
@a = dso_local local_unnamed_addr global [20 x i32] zeroinitializer, align 16
@"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"top=%d\0A\00", comdat, align 1
@"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c" %d\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [31 x i8] c"1.Push an element on the stack\00", align 1
@str.1 = private unnamed_addr constant [32 x i8] c"2.Pop an element from the stack\00", align 1
@str.2 = private unnamed_addr constant [26 x i8] c"3.Display the top element\00", align 1
@str.3 = private unnamed_addr constant [29 x i8] c"4.Display all stack elements\00", align 1
@str.4 = private unnamed_addr constant [28 x i8] c"5.Display size of the stack\00", align 1
@str.5 = private unnamed_addr constant [7 x i8] c"6.Quit\00", align 1
@str.6 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.7 = private unnamed_addr constant [15 x i8] c"Stack Overflow\00", align 1
@str.9 = private unnamed_addr constant [16 x i8] c"Stack Underflow\00", align 1
@str.10 = private unnamed_addr constant [13 x i8] c"Stack is : \0A\00", align 1
@str.11 = private unnamed_addr constant [15 x i8] c"Stack is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #11
  store i32 -1, ptr @top, align 4
  br label %3

3:                                                ; preds = %74, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %12 = load i32, ptr %1, align 4
  switch i32 %12, label %72 [
    i32 6, label %76
    i32 1, label %13
    i32 2, label %25
    i32 3, label %36
    i32 4, label %46
    i32 5, label %68
  ]

13:                                               ; preds = %3
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %16 = load i32, ptr @top, align 4
  %17 = icmp eq i32 %16, 19
  br i1 %17, label %18, label %20

18:                                               ; preds = %13
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %74

20:                                               ; preds = %13
  %21 = load i32, ptr %2, align 4
  %22 = add nsw i32 %16, 1
  store i32 %22, ptr @top, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds [20 x i32], ptr @a, i64 0, i64 %23
  store i32 %21, ptr %24, align 4
  br label %74

25:                                               ; preds = %3
  %26 = load i32, ptr @top, align 4
  %27 = icmp eq i32 %26, -1
  br i1 %27, label %28, label %30

28:                                               ; preds = %25
  %29 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #12
  unreachable

30:                                               ; preds = %25
  %31 = sext i32 %26 to i64
  %32 = getelementptr inbounds [20 x i32], ptr @a, i64 0, i64 %31
  %33 = load i32, ptr %32, align 4
  %34 = add nsw i32 %26, -1
  store i32 %34, ptr @top, align 4
  store i32 %33, ptr %2, align 4
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@", i32 noundef %33)
  br label %74

36:                                               ; preds = %3
  %37 = load i32, ptr @top, align 4
  %38 = icmp eq i32 %37, -1
  br i1 %38, label %39, label %41

39:                                               ; preds = %36
  %40 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #12
  unreachable

41:                                               ; preds = %36
  %42 = sext i32 %37 to i64
  %43 = getelementptr inbounds [20 x i32], ptr @a, i64 0, i64 %42
  %44 = load i32, ptr %43, align 4
  %45 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@", i32 noundef %44)
  br label %74

46:                                               ; preds = %3
  %47 = load i32, ptr @top, align 4
  %48 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@", i32 noundef %47)
  %49 = load i32, ptr @top, align 4
  %50 = icmp eq i32 %49, -1
  br i1 %50, label %51, label %53

51:                                               ; preds = %46
  %52 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %74

53:                                               ; preds = %46
  %54 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %55 = load i32, ptr @top, align 4
  %56 = icmp sgt i32 %55, -1
  br i1 %56, label %57, label %66

57:                                               ; preds = %53
  %58 = zext nneg i32 %55 to i64
  br label %59

59:                                               ; preds = %59, %57
  %60 = phi i64 [ %58, %57 ], [ %64, %59 ]
  %61 = getelementptr inbounds nuw [20 x i32], ptr @a, i64 0, i64 %60
  %62 = load i32, ptr %61, align 4
  %63 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@", i32 noundef %62)
  %64 = add nsw i64 %60, -1
  %65 = icmp sgt i64 %60, 0
  br i1 %65, label %59, label %66, !llvm.loop !8

66:                                               ; preds = %59, %53
  %67 = call i32 @putchar(i32 10)
  br label %74

68:                                               ; preds = %3
  %69 = load i32, ptr @top, align 4
  %70 = add nsw i32 %69, 1
  %71 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@", i32 noundef %70)
  br label %74

72:                                               ; preds = %3
  %73 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %74

74:                                               ; preds = %66, %51, %20, %18, %72, %68, %41, %30
  %75 = call i32 @putchar(i32 10)
  br label %3, !llvm.loop !11

76:                                               ; preds = %3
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
define dso_local void @push(i32 noundef %0) local_unnamed_addr #3 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, 19
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %10

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [20 x i32], ptr @a, i64 0, i64 %8
  store i32 %0, ptr %9, align 4
  br label %10

10:                                               ; preds = %6, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() local_unnamed_addr #4 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @size() local_unnamed_addr #5 {
  %1 = load i32, ptr @top, align 4
  %2 = add nsw i32 %1, 1
  ret i32 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #5 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isFull() local_unnamed_addr #5 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, 19
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @pop() local_unnamed_addr #3 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #12
  unreachable

5:                                                ; preds = %0
  %6 = sext i32 %1 to i64
  %7 = getelementptr inbounds [20 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  %9 = add nsw i32 %1, -1
  store i32 %9, ptr @top, align 4
  ret i32 %8
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @peek() local_unnamed_addr #3 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #12
  unreachable

5:                                                ; preds = %0
  %6 = sext i32 %1 to i64
  %7 = getelementptr inbounds [20 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  ret i32 %8
}

; Function Attrs: nounwind uwtable
define dso_local void @display() local_unnamed_addr #0 {
  %1 = load i32, ptr @top, align 4
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@", i32 noundef %1)
  %3 = load i32, ptr @top, align 4
  %4 = icmp eq i32 %3, -1
  br i1 %4, label %5, label %7

5:                                                ; preds = %0
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %22

7:                                                ; preds = %0
  %8 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %9 = load i32, ptr @top, align 4
  %10 = icmp sgt i32 %9, -1
  br i1 %10, label %11, label %20

11:                                               ; preds = %7
  %12 = zext nneg i32 %9 to i64
  br label %13

13:                                               ; preds = %11, %13
  %14 = phi i64 [ %12, %11 ], [ %18, %13 ]
  %15 = getelementptr inbounds nuw [20 x i32], ptr @a, i64 0, i64 %14
  %16 = load i32, ptr %15, align 4
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@", i32 noundef %16)
  %18 = add nsw i64 %14, -1
  %19 = icmp sgt i64 %14, 0
  br i1 %19, label %13, label %20, !llvm.loop !8

20:                                               ; preds = %13, %7
  %21 = tail call i32 @putchar(i32 10)
  br label %22

22:                                               ; preds = %20, %5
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
!1 = !DIFile(filename: "benchmarks\\stack-using-array.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
