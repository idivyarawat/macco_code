; ModuleID = 'benchmarks\stack-using-linked-list.c'
source_filename = "benchmarks\\stack-using-linked-list.c"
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

$"??_C@_0BK@BAGFDOKF@Element?5at?5the?5top?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the element to be pushed : \00", comdat, align 1
@"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"Popped element is : %d\0A\00", comdat, align 1
@"??_C@_0BK@BAGFDOKF@Element?5at?5the?5top?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [26 x i8] c"Element at the top is %d\0A\00", comdat, align 1
@"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Size of stack = %d\0A\00", comdat, align 1
@top = dso_local local_unnamed_addr global ptr null, align 8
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
@str.7 = private unnamed_addr constant [26 x i8] c"No memory: Stack Overflow\00", align 1
@str.9 = private unnamed_addr constant [16 x i8] c"Stack Underflow\00", align 1
@str.10 = private unnamed_addr constant [13 x i8] c"Stack is : \0A\00", align 1
@str.11 = private unnamed_addr constant [15 x i8] c"Stack is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #14
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #14
  store ptr null, ptr @top, align 8
  br label %3

3:                                                ; preds = %73, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %12 = load i32, ptr %1, align 4
  switch i32 %12, label %71 [
    i32 6, label %75
    i32 1, label %13
    i32 2, label %24
    i32 3, label %34
    i32 4, label %42
    i32 5, label %58
  ]

13:                                               ; preds = %3
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %16 = load i32, ptr %2, align 4
  %17 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %21

19:                                               ; preds = %13
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %73

21:                                               ; preds = %13
  store i32 %16, ptr %17, align 8
  %22 = load ptr, ptr @top, align 8
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store ptr %22, ptr %23, align 8
  store ptr %17, ptr @top, align 8
  br label %73

24:                                               ; preds = %3
  %25 = load ptr, ptr @top, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %29

27:                                               ; preds = %24
  %28 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #16
  unreachable

29:                                               ; preds = %24
  %30 = load i32, ptr %25, align 8
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 8
  %32 = load ptr, ptr %31, align 8
  store ptr %32, ptr @top, align 8
  call void @free(ptr noundef %25)
  store i32 %30, ptr %2, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@", i32 noundef %30)
  br label %73

34:                                               ; preds = %3
  %35 = load ptr, ptr @top, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %39

37:                                               ; preds = %34
  %38 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  call void @exit(i32 noundef 1) #16
  unreachable

39:                                               ; preds = %34
  %40 = load i32, ptr %35, align 8
  %41 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BK@BAGFDOKF@Element?5at?5the?5top?5is?5?$CFd?6?$AA@", i32 noundef %40)
  br label %73

42:                                               ; preds = %3
  %43 = load ptr, ptr @top, align 8
  %44 = icmp eq ptr %43, null
  br i1 %44, label %45, label %47

45:                                               ; preds = %42
  %46 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %73

47:                                               ; preds = %42
  %48 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %49

49:                                               ; preds = %49, %47
  %50 = phi ptr [ %43, %47 ], [ %54, %49 ]
  %51 = load i32, ptr %50, align 8
  %52 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@", i32 noundef %51)
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 8
  %54 = load ptr, ptr %53, align 8
  %55 = icmp eq ptr %54, null
  br i1 %55, label %56, label %49, !llvm.loop !8

56:                                               ; preds = %49
  %57 = call i32 @putchar(i32 10)
  br label %73

58:                                               ; preds = %3
  %59 = load ptr, ptr @top, align 8
  %60 = icmp eq ptr %59, null
  br i1 %60, label %68, label %61

61:                                               ; preds = %58, %61
  %62 = phi ptr [ %66, %61 ], [ %59, %58 ]
  %63 = phi i32 [ %65, %61 ], [ 0, %58 ]
  %64 = getelementptr inbounds nuw i8, ptr %62, i64 8
  %65 = add nuw nsw i32 %63, 1
  %66 = load ptr, ptr %64, align 8
  %67 = icmp eq ptr %66, null
  br i1 %67, label %68, label %61, !llvm.loop !11

68:                                               ; preds = %61, %58
  %69 = phi i32 [ 0, %58 ], [ %65, %61 ]
  %70 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@", i32 noundef %69)
  br label %73

71:                                               ; preds = %3
  %72 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %73

73:                                               ; preds = %56, %45, %21, %19, %71, %68, %39, %29
  %74 = call i32 @putchar(i32 10)
  br label %3, !llvm.loop !12

75:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #14
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #14
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @push(i32 noundef %0) local_unnamed_addr #3 {
  %2 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %9

6:                                                ; preds = %1
  store i32 %0, ptr %2, align 8
  %7 = load ptr, ptr @top, align 8
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store ptr %7, ptr %8, align 8
  store ptr %2, ptr @top, align 8
  br label %9

9:                                                ; preds = %6, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() local_unnamed_addr #4 {
  store ptr null, ptr @top, align 8
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @size() local_unnamed_addr #5 {
  %1 = load ptr, ptr @top, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %10, label %3

3:                                                ; preds = %0, %3
  %4 = phi ptr [ %8, %3 ], [ %1, %0 ]
  %5 = phi i32 [ %7, %3 ], [ 0, %0 ]
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %7 = add nuw nsw i32 %5, 1
  %8 = load ptr, ptr %6, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %3, !llvm.loop !11

10:                                               ; preds = %3, %0
  %11 = phi i32 [ 0, %0 ], [ %7, %3 ]
  ret i32 %11
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define dso_local i32 @pop() local_unnamed_addr #0 {
  %1 = load ptr, ptr @top, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #16
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr %1, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load ptr, ptr %7, align 8
  store ptr %8, ptr @top, align 8
  tail call void @free(ptr noundef %1)
  ret i32 %6
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @peek() local_unnamed_addr #3 {
  %1 = load ptr, ptr @top, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  tail call void @exit(i32 noundef 1) #16
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr %1, align 8
  ret i32 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #9 {
  %1 = load ptr, ptr @top, align 8
  %2 = icmp eq ptr %1, null
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @display() local_unnamed_addr #0 {
  %1 = load ptr, ptr @top, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %16

5:                                                ; preds = %0
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %7

7:                                                ; preds = %5, %7
  %8 = phi ptr [ %1, %5 ], [ %12, %7 ]
  %9 = load i32, ptr %8, align 8
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %7, !llvm.loop !8

14:                                               ; preds = %7
  %15 = tail call i32 @putchar(i32 10)
  br label %16

16:                                               ; preds = %14, %3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #10

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #11 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #12

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #12

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #12

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #11 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #13

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #11 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind }
attributes #14 = { nounwind }
attributes #15 = { allocsize(0) }
attributes #16 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\stack-using-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !9, !10}
!12 = distinct !{!12, !10}
