; ModuleID = 'benchmarks\infix-to-postfix.c'
source_filename = "benchmarks\\infix-to-postfix.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" = comdat any

$"??_C@_02PCIJFNDE@?$AN?6?$AA@" = comdat any

$"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" = comdat any

$"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" = comdat any

@top = dso_local local_unnamed_addr global i32 -1, align 4
@"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Enter infix expression: \00", comdat, align 1
@"??_C@_02PCIJFNDE@?$AN?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0D\0A\00", comdat, align 1
@"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Postfix expression is : %s\0A\00", comdat, align 1
@"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"Value of expression : %ld\0A\00", comdat, align 1
@stack = dso_local local_unnamed_addr global [100 x i32] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"Stack overflow\00", align 1
@str.1 = private unnamed_addr constant [16 x i8] c"Stack underflow\00", align 1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i8], align 16
  %2 = alloca [100 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 100, ptr nonnull %1) #15
  call void @llvm.lifetime.start.p0(i64 100, ptr nonnull %2) #15
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@") #16
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 0) #17
  %5 = call ptr @fgets(ptr noundef nonnull %1, i32 noundef 100, ptr noundef %4) #16
  %6 = icmp eq ptr %5, null
  br i1 %6, label %13, label %7

7:                                                ; preds = %0
  %8 = call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @"??_C@_02PCIJFNDE@?$AN?6?$AA@") #16
  %9 = getelementptr inbounds nuw [100 x i8], ptr %1, i64 0, i64 %8
  store i8 0, ptr %9, align 1
  call void @infixToPostfix(ptr noundef nonnull %1, ptr noundef nonnull %2) #16
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@", ptr noundef nonnull %2) #16
  %11 = call i32 @evaluatePostfix(ptr noundef nonnull %2) #16
  %12 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@", i32 noundef %11) #16
  br label %13

13:                                               ; preds = %0, %7
  call void @llvm.lifetime.end.p0(i64 100, ptr nonnull %2) #15
  call void @llvm.lifetime.end.p0(i64 100, ptr nonnull %1) #15
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #15
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #17
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #16
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #15
  ret i32 %5
}

; Function Attrs: minsize nofree nounwind optsize
declare dso_local noundef ptr @fgets(ptr noundef writeonly, i32 noundef, ptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #4

; Function Attrs: minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read)
declare dso_local i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @infixToPostfix(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #6 {
  br label %3

3:                                                ; preds = %56, %2
  %4 = phi i32 [ 0, %2 ], [ %57, %56 ]
  %5 = phi i32 [ 0, %2 ], [ %58, %56 ]
  %6 = zext i32 %5 to i64
  %7 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #17
  %8 = icmp ugt i64 %7, %6
  br i1 %8, label %9, label %59

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %11 = load i8, ptr %10, align 1
  %12 = sext i8 %11 to i32
  switch i8 %11, label %52 [
    i8 32, label %56
    i8 9, label %56
    i8 40, label %14
    i8 41, label %15
    i8 43, label %13
    i8 45, label %13
    i8 42, label %13
    i8 47, label %13
    i8 37, label %13
    i8 94, label %13
  ]

13:                                               ; preds = %9, %9, %9, %9, %9, %9
  br label %25

14:                                               ; preds = %9
  tail call void @push(i32 noundef %12) #16
  br label %56

15:                                               ; preds = %9, %20
  %16 = phi i32 [ %22, %20 ], [ %4, %9 ]
  %17 = tail call i32 @pop() #16
  %18 = and i32 %17, 255
  %19 = icmp eq i32 %18, 40
  br i1 %19, label %56, label %20

20:                                               ; preds = %15
  %21 = trunc i32 %17 to i8
  %22 = add i32 %16, 1
  %23 = zext i32 %16 to i64
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 %23
  store i8 %21, ptr %24, align 1
  br label %15, !llvm.loop !8

25:                                               ; preds = %13, %45
  %26 = phi i32 [ %48, %45 ], [ %4, %13 ]
  %27 = load i32, ptr @top, align 4
  %28 = icmp eq i32 %27, -1
  br i1 %28, label %51, label %29

29:                                               ; preds = %25
  %30 = sext i32 %27 to i64
  %31 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %30
  %32 = load i32, ptr %31, align 4
  %33 = trunc i32 %32 to i8
  switch i8 %33, label %36 [
    i8 94, label %35
    i8 43, label %37
    i8 45, label %37
    i8 42, label %34
    i8 47, label %34
    i8 37, label %34
  ]

34:                                               ; preds = %29, %29, %29
  br label %37

35:                                               ; preds = %29
  br label %37

36:                                               ; preds = %29
  br label %37

37:                                               ; preds = %29, %29, %34, %35, %36
  %38 = phi i32 [ 0, %36 ], [ 2, %34 ], [ 3, %35 ], [ 1, %29 ], [ 1, %29 ]
  switch i8 %11, label %41 [
    i8 94, label %40
    i8 43, label %42
    i8 45, label %42
    i8 42, label %39
    i8 47, label %39
    i8 37, label %39
  ]

39:                                               ; preds = %37, %37, %37
  br label %42

40:                                               ; preds = %37
  br label %42

41:                                               ; preds = %37
  br label %42

42:                                               ; preds = %37, %37, %39, %40, %41
  %43 = phi i32 [ 0, %41 ], [ 2, %39 ], [ 3, %40 ], [ 1, %37 ], [ 1, %37 ]
  %44 = icmp samesign ult i32 %38, %43
  br i1 %44, label %51, label %45

45:                                               ; preds = %42
  %46 = tail call i32 @pop() #16
  %47 = trunc i32 %46 to i8
  %48 = add i32 %26, 1
  %49 = zext i32 %26 to i64
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 %49
  store i8 %47, ptr %50, align 1
  br label %25, !llvm.loop !10

51:                                               ; preds = %25, %42
  tail call void @push(i32 noundef %12) #16
  br label %56

52:                                               ; preds = %9
  %53 = add i32 %4, 1
  %54 = zext i32 %4 to i64
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 %54
  store i8 %11, ptr %55, align 1
  br label %56

56:                                               ; preds = %15, %9, %9, %14, %51, %52
  %57 = phi i32 [ %4, %9 ], [ %53, %52 ], [ %4, %14 ], [ %26, %51 ], [ %4, %9 ], [ %16, %15 ]
  %58 = add i32 %5, 1
  br label %3, !llvm.loop !11

59:                                               ; preds = %3, %63
  %60 = phi i32 [ %66, %63 ], [ %4, %3 ]
  %61 = load i32, ptr @top, align 4
  %62 = icmp eq i32 %61, -1
  br i1 %62, label %69, label %63

63:                                               ; preds = %59
  %64 = tail call i32 @pop() #16
  %65 = trunc i32 %64 to i8
  %66 = add i32 %60, 1
  %67 = zext i32 %60 to i64
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 %67
  store i8 %65, ptr %68, align 1
  br label %59, !llvm.loop !12

69:                                               ; preds = %59
  %70 = zext i32 %60 to i64
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 %70
  store i8 0, ptr %71, align 1
  ret void
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local i32 @evaluatePostfix(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  br label %2

2:                                                ; preds = %32, %1
  %3 = phi i32 [ 0, %1 ], [ %33, %32 ]
  %4 = zext i32 %3 to i64
  %5 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #17
  %6 = icmp ugt i64 %5, %4
  br i1 %6, label %7, label %34

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 %4
  %9 = load i8, ptr %8, align 1
  %10 = add i8 %9, -48
  %11 = icmp ult i8 %10, 10
  br i1 %11, label %12, label %14

12:                                               ; preds = %7
  %13 = zext nneg i8 %10 to i32
  br label %30

14:                                               ; preds = %7
  %15 = tail call i32 @pop() #16
  %16 = tail call i32 @pop() #16
  %17 = load i8, ptr %8, align 1
  switch i8 %17, label %32 [
    i8 43, label %18
    i8 45, label %20
    i8 42, label %22
    i8 47, label %24
    i8 37, label %26
    i8 94, label %28
  ]

18:                                               ; preds = %14
  %19 = add nsw i32 %16, %15
  br label %30

20:                                               ; preds = %14
  %21 = sub nsw i32 %16, %15
  br label %30

22:                                               ; preds = %14
  %23 = mul nsw i32 %16, %15
  br label %30

24:                                               ; preds = %14
  %25 = sdiv i32 %16, %15
  br label %30

26:                                               ; preds = %14
  %27 = srem i32 %16, %15
  br label %30

28:                                               ; preds = %14
  %29 = tail call i32 @power(i32 noundef %16, i32 noundef %15) #16
  br label %30

30:                                               ; preds = %18, %20, %22, %24, %26, %28, %12
  %31 = phi i32 [ %13, %12 ], [ %29, %28 ], [ %27, %26 ], [ %25, %24 ], [ %23, %22 ], [ %21, %20 ], [ %19, %18 ]
  tail call void @push(i32 noundef %31) #16
  br label %32

32:                                               ; preds = %30, %14
  %33 = add i32 %3, 1
  br label %2, !llvm.loop !13

34:                                               ; preds = %2
  %35 = tail call i32 @pop() #16
  ret i32 %35
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @push(i32 noundef %0) local_unnamed_addr #6 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp sgt i32 %2, 100
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #18
  unreachable

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %8
  store i32 %0, ptr %9, align 4
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(none) uwtable
define dso_local range(i32 0, 4) i32 @precedence(i8 noundef %0) local_unnamed_addr #7 {
  switch i8 %0, label %4 [
    i8 94, label %3
    i8 43, label %5
    i8 45, label %5
    i8 42, label %2
    i8 47, label %2
    i8 37, label %2
  ]

2:                                                ; preds = %1, %1, %1
  br label %5

3:                                                ; preds = %1
  br label %5

4:                                                ; preds = %1
  br label %5

5:                                                ; preds = %1, %1, %4, %3, %2
  %6 = phi i32 [ 0, %4 ], [ 2, %2 ], [ 3, %3 ], [ 1, %1 ], [ 1, %1 ]
  ret i32 %6
}

; Function Attrs: minsize nofree noreturn optsize
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local i32 @pop() local_unnamed_addr #6 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #18
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #9 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(none) uwtable
define dso_local i32 @power(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 {
  %3 = tail call i32 @llvm.smax.i32(i32 %1, i32 0)
  %4 = add nuw i32 %3, 1
  br label %5

5:                                                ; preds = %9, %2
  %6 = phi i32 [ 1, %2 ], [ %11, %9 ]
  %7 = phi i32 [ 1, %2 ], [ %10, %9 ]
  %8 = icmp eq i32 %6, %4
  br i1 %8, label %12, label %9

9:                                                ; preds = %5
  %10 = mul nsw i32 %7, %0
  %11 = add nuw i32 %6, 1
  br label %5, !llvm.loop !14

12:                                               ; preds = %5
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #12 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #16
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #17
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #14

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize nofree nounwind optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize nofree nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { minsize nofree noreturn optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { minsize nofree norecurse nosync nounwind optsize memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nounwind }
attributes #16 = { minsize optsize }
attributes #17 = { minsize nounwind optsize }
attributes #18 = { cold minsize noreturn nounwind optsize }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\infix-to-postfix.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
