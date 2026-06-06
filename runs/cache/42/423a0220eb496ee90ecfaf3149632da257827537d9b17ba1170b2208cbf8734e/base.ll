; ModuleID = 'benchmarks\infix-to-postfix.c'
source_filename = "benchmarks\\infix-to-postfix.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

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

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i8], align 16
  %2 = alloca [100 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 100, ptr nonnull %1) #15
  call void @llvm.lifetime.start.p0(i64 100, ptr nonnull %2) #15
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@")
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 0) #15
  %5 = call ptr @fgets(ptr noundef nonnull %1, i32 noundef 100, ptr noundef %4)
  %6 = icmp eq ptr %5, null
  br i1 %6, label %13, label %7

7:                                                ; preds = %0
  %8 = call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %9 = getelementptr inbounds nuw [100 x i8], ptr %1, i64 0, i64 %8
  store i8 0, ptr %9, align 1
  call void @infixToPostfix(ptr noundef nonnull %1, ptr noundef nonnull %2)
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@", ptr noundef nonnull %2)
  %11 = call i32 @evaluatePostfix(ptr noundef nonnull %2)
  %12 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@", i32 noundef %11)
  br label %13

13:                                               ; preds = %0, %7
  call void @llvm.lifetime.end.p0(i64 100, ptr nonnull %2) #15
  call void @llvm.lifetime.end.p0(i64 100, ptr nonnull %1) #15
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #15
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #15
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #15
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #15
  ret i32 %7
}

; Function Attrs: nofree nounwind
declare dso_local noundef ptr @fgets(ptr noundef writeonly, i32 noundef, ptr noundef captures(none)) local_unnamed_addr #3

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @infixToPostfix(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #6 {
  %3 = load i8, ptr %0, align 1
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %88, %2
  %6 = phi i32 [ 0, %2 ], [ %89, %88 ]
  %7 = load i32, ptr @top, align 4
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %107, label %94

9:                                                ; preds = %2, %88
  %10 = phi i64 [ %91, %88 ], [ 0, %2 ]
  %11 = phi i32 [ %90, %88 ], [ 0, %2 ]
  %12 = phi i32 [ %89, %88 ], [ 0, %2 ]
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %10
  %14 = load i8, ptr %13, align 1
  %15 = sext i8 %14 to i32
  switch i8 %14, label %84 [
    i8 32, label %88
    i8 9, label %88
    i8 40, label %19
    i8 41, label %16
    i8 43, label %46
    i8 45, label %46
    i8 42, label %46
    i8 47, label %46
    i8 37, label %46
    i8 94, label %46
  ]

16:                                               ; preds = %9
  %17 = load i32, ptr @top, align 4
  %18 = icmp eq i32 %17, -1
  br i1 %18, label %28, label %30

19:                                               ; preds = %9
  %20 = load i32, ptr @top, align 4
  %21 = icmp sgt i32 %20, 100
  br i1 %21, label %22, label %24

22:                                               ; preds = %19
  %23 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

24:                                               ; preds = %19
  %25 = add nsw i32 %20, 1
  store i32 %25, ptr @top, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %26
  store i32 %15, ptr %27, align 4
  br label %88

28:                                               ; preds = %16, %39
  %29 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #16
  unreachable

30:                                               ; preds = %16, %39
  %31 = phi i32 [ %44, %39 ], [ %17, %16 ]
  %32 = phi i32 [ %41, %39 ], [ %12, %16 ]
  %33 = add nsw i32 %31, -1
  store i32 %33, ptr @top, align 4
  %34 = sext i32 %31 to i64
  %35 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %34
  %36 = load i32, ptr %35, align 4
  %37 = and i32 %36, 255
  %38 = icmp eq i32 %37, 40
  br i1 %38, label %88, label %39

39:                                               ; preds = %30
  %40 = trunc i32 %36 to i8
  %41 = add i32 %32, 1
  %42 = zext i32 %32 to i64
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 %42
  store i8 %40, ptr %43, align 1
  %44 = load i32, ptr @top, align 4
  %45 = icmp eq i32 %44, -1
  br i1 %45, label %28, label %30, !llvm.loop !8

46:                                               ; preds = %9, %9, %9, %9, %9, %9
  %47 = load i32, ptr @top, align 4
  %48 = icmp eq i32 %47, -1
  br i1 %48, label %78, label %49

49:                                               ; preds = %46, %67
  %50 = phi i32 [ %72, %67 ], [ %47, %46 ]
  %51 = phi i32 [ %69, %67 ], [ %12, %46 ]
  %52 = sext i32 %50 to i64
  %53 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %52
  %54 = load i32, ptr %53, align 4
  %55 = trunc i32 %54 to i8
  switch i8 %55, label %58 [
    i8 94, label %57
    i8 43, label %59
    i8 45, label %59
    i8 42, label %56
    i8 47, label %56
    i8 37, label %56
  ]

56:                                               ; preds = %49, %49, %49
  br label %59

57:                                               ; preds = %49
  br label %59

58:                                               ; preds = %49
  br label %59

59:                                               ; preds = %49, %49, %56, %57, %58
  %60 = phi i32 [ 0, %58 ], [ 2, %56 ], [ 3, %57 ], [ 1, %49 ], [ 1, %49 ]
  switch i8 %14, label %63 [
    i8 94, label %62
    i8 43, label %64
    i8 45, label %64
    i8 42, label %61
    i8 47, label %61
    i8 37, label %61
  ]

61:                                               ; preds = %59, %59, %59
  br label %64

62:                                               ; preds = %59
  br label %64

63:                                               ; preds = %59
  br label %64

64:                                               ; preds = %59, %59, %61, %62, %63
  %65 = phi i32 [ 0, %63 ], [ 2, %61 ], [ 3, %62 ], [ 1, %59 ], [ 1, %59 ]
  %66 = icmp samesign ult i32 %60, %65
  br i1 %66, label %74, label %67

67:                                               ; preds = %64
  %68 = add nsw i32 %50, -1
  store i32 %68, ptr @top, align 4
  %69 = add i32 %51, 1
  %70 = zext i32 %51 to i64
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 %70
  store i8 %55, ptr %71, align 1
  %72 = load i32, ptr @top, align 4
  %73 = icmp eq i32 %72, -1
  br i1 %73, label %78, label %49, !llvm.loop !10

74:                                               ; preds = %64
  %75 = icmp sgt i32 %50, 100
  br i1 %75, label %76, label %78

76:                                               ; preds = %74
  %77 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

78:                                               ; preds = %67, %46, %74
  %79 = phi i32 [ %50, %74 ], [ -1, %46 ], [ -1, %67 ]
  %80 = phi i32 [ %51, %74 ], [ %12, %46 ], [ %69, %67 ]
  %81 = add nsw i32 %79, 1
  store i32 %81, ptr @top, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %82
  store i32 %15, ptr %83, align 4
  br label %88

84:                                               ; preds = %9
  %85 = add i32 %12, 1
  %86 = zext i32 %12 to i64
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 %86
  store i8 %14, ptr %87, align 1
  br label %88

88:                                               ; preds = %30, %9, %9, %24, %78, %84
  %89 = phi i32 [ %12, %9 ], [ %85, %84 ], [ %12, %24 ], [ %80, %78 ], [ %12, %9 ], [ %32, %30 ]
  %90 = add i32 %11, 1
  %91 = zext i32 %90 to i64
  %92 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #15
  %93 = icmp ugt i64 %92, %91
  br i1 %93, label %9, label %5, !llvm.loop !11

94:                                               ; preds = %5, %94
  %95 = phi i32 [ %105, %94 ], [ %7, %5 ]
  %96 = phi i32 [ %102, %94 ], [ %6, %5 ]
  %97 = add nsw i32 %95, -1
  store i32 %97, ptr @top, align 4
  %98 = sext i32 %95 to i64
  %99 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %98
  %100 = load i32, ptr %99, align 4
  %101 = trunc i32 %100 to i8
  %102 = add i32 %96, 1
  %103 = zext i32 %96 to i64
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 %103
  store i8 %101, ptr %104, align 1
  %105 = load i32, ptr @top, align 4
  %106 = icmp eq i32 %105, -1
  br i1 %106, label %107, label %94, !llvm.loop !12

107:                                              ; preds = %94, %5
  %108 = phi i32 [ %6, %5 ], [ %102, %94 ]
  %109 = zext i32 %108 to i64
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 %109
  store i8 0, ptr %110, align 1
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @evaluatePostfix(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i32, ptr @top, align 4
  %3 = load i8, ptr %0, align 1
  %4 = icmp eq i8 %3, 0
  br i1 %4, label %112, label %5

5:                                                ; preds = %1, %106
  %6 = phi i64 [ %109, %106 ], [ 0, %1 ]
  %7 = phi i32 [ %108, %106 ], [ 0, %1 ]
  %8 = phi i32 [ %107, %106 ], [ %2, %1 ]
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 %6
  %10 = load i8, ptr %9, align 1
  %11 = add i8 %10, -48
  %12 = icmp ult i8 %11, 10
  br i1 %12, label %13, label %22

13:                                               ; preds = %5
  %14 = icmp sgt i32 %8, 100
  br i1 %14, label %15, label %17

15:                                               ; preds = %13
  %16 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

17:                                               ; preds = %13
  %18 = zext nneg i8 %11 to i32
  %19 = add nsw i32 %8, 1
  store i32 %19, ptr @top, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %20
  store i32 %18, ptr %21, align 4
  br label %106

22:                                               ; preds = %5
  %23 = icmp eq i32 %8, -1
  br i1 %23, label %24, label %26

24:                                               ; preds = %22
  %25 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #16
  unreachable

26:                                               ; preds = %22
  %27 = add nsw i32 %8, -1
  store i32 %27, ptr @top, align 4
  %28 = sext i32 %8 to i64
  %29 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %28
  %30 = load i32, ptr %29, align 4
  %31 = icmp eq i32 %8, 0
  br i1 %31, label %32, label %34

32:                                               ; preds = %26
  %33 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #16
  unreachable

34:                                               ; preds = %26
  %35 = add nsw i32 %8, -2
  store i32 %35, ptr @top, align 4
  %36 = sext i32 %27 to i64
  %37 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %36
  %38 = load i32, ptr %37, align 4
  %39 = load i8, ptr %9, align 1
  switch i8 %39, label %106 [
    i8 43, label %40
    i8 45, label %46
    i8 42, label %52
    i8 47, label %58
    i8 37, label %64
    i8 94, label %70
  ]

40:                                               ; preds = %34
  %41 = icmp sgt i32 %8, 102
  br i1 %41, label %42, label %44

42:                                               ; preds = %40
  %43 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

44:                                               ; preds = %40
  %45 = add nsw i32 %38, %30
  store i32 %27, ptr @top, align 4
  store i32 %45, ptr %37, align 4
  br label %106

46:                                               ; preds = %34
  %47 = icmp sgt i32 %8, 102
  br i1 %47, label %48, label %50

48:                                               ; preds = %46
  %49 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

50:                                               ; preds = %46
  %51 = sub nsw i32 %38, %30
  store i32 %27, ptr @top, align 4
  store i32 %51, ptr %37, align 4
  br label %106

52:                                               ; preds = %34
  %53 = icmp sgt i32 %8, 102
  br i1 %53, label %54, label %56

54:                                               ; preds = %52
  %55 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

56:                                               ; preds = %52
  %57 = mul nsw i32 %38, %30
  store i32 %27, ptr @top, align 4
  store i32 %57, ptr %37, align 4
  br label %106

58:                                               ; preds = %34
  %59 = icmp sgt i32 %8, 102
  br i1 %59, label %60, label %62

60:                                               ; preds = %58
  %61 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

62:                                               ; preds = %58
  %63 = sdiv i32 %38, %30
  store i32 %27, ptr @top, align 4
  store i32 %63, ptr %37, align 4
  br label %106

64:                                               ; preds = %34
  %65 = icmp sgt i32 %8, 102
  br i1 %65, label %66, label %68

66:                                               ; preds = %64
  %67 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

68:                                               ; preds = %64
  %69 = srem i32 %38, %30
  store i32 %27, ptr @top, align 4
  store i32 %69, ptr %37, align 4
  br label %106

70:                                               ; preds = %34
  %71 = icmp slt i32 %30, 1
  br i1 %71, label %100, label %72

72:                                               ; preds = %70
  %73 = icmp ult i32 %30, 8
  br i1 %73, label %91, label %74

74:                                               ; preds = %72
  %75 = and i32 %30, 2147483640
  %76 = or disjoint i32 %75, 1
  %77 = insertelement <4 x i32> poison, i32 %38, i64 0
  %78 = shufflevector <4 x i32> %77, <4 x i32> poison, <4 x i32> zeroinitializer
  br label %79

79:                                               ; preds = %79, %74
  %80 = phi i32 [ 0, %74 ], [ %85, %79 ]
  %81 = phi <4 x i32> [ splat (i32 1), %74 ], [ %83, %79 ]
  %82 = phi <4 x i32> [ splat (i32 1), %74 ], [ %84, %79 ]
  %83 = mul <4 x i32> %81, %78
  %84 = mul <4 x i32> %82, %78
  %85 = add nuw i32 %80, 8
  %86 = icmp eq i32 %85, %75
  br i1 %86, label %87, label %79, !llvm.loop !13

87:                                               ; preds = %79
  %88 = mul <4 x i32> %84, %83
  %89 = tail call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %88)
  %90 = icmp eq i32 %30, %75
  br i1 %90, label %100, label %91

91:                                               ; preds = %72, %87
  %92 = phi i32 [ 1, %72 ], [ %89, %87 ]
  %93 = phi i32 [ 1, %72 ], [ %76, %87 ]
  br label %94

94:                                               ; preds = %91, %94
  %95 = phi i32 [ %97, %94 ], [ %92, %91 ]
  %96 = phi i32 [ %98, %94 ], [ %93, %91 ]
  %97 = mul nsw i32 %95, %38
  %98 = add nuw i32 %96, 1
  %99 = icmp eq i32 %96, %30
  br i1 %99, label %100, label %94, !llvm.loop !16

100:                                              ; preds = %94, %87, %70
  %101 = phi i32 [ 1, %70 ], [ %89, %87 ], [ %97, %94 ]
  %102 = icmp sgt i32 %8, 102
  br i1 %102, label %103, label %105

103:                                              ; preds = %100
  %104 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

105:                                              ; preds = %100
  store i32 %27, ptr @top, align 4
  store i32 %101, ptr %37, align 4
  br label %106

106:                                              ; preds = %17, %105, %34, %68, %62, %56, %50, %44
  %107 = phi i32 [ %19, %17 ], [ %27, %105 ], [ %35, %34 ], [ %27, %68 ], [ %27, %62 ], [ %27, %56 ], [ %27, %50 ], [ %27, %44 ]
  %108 = add i32 %7, 1
  %109 = zext i32 %108 to i64
  %110 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #15
  %111 = icmp ugt i64 %110, %109
  br i1 %111, label %5, label %112, !llvm.loop !17

112:                                              ; preds = %106, %1
  %113 = phi i32 [ %2, %1 ], [ %107, %106 ]
  %114 = icmp eq i32 %113, -1
  br i1 %114, label %115, label %117

115:                                              ; preds = %112
  %116 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #16
  unreachable

117:                                              ; preds = %112
  %118 = add nsw i32 %113, -1
  store i32 %118, ptr @top, align 4
  %119 = sext i32 %113 to i64
  %120 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %119
  %121 = load i32, ptr %120, align 4
  ret i32 %121
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @push(i32 noundef %0) local_unnamed_addr #6 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp sgt i32 %2, 100
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #16
  unreachable

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %8
  store i32 %0, ptr %9, align 4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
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

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @pop() local_unnamed_addr #6 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  tail call void @exit(i32 noundef 1) #16
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #9 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local i32 @power(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 {
  %3 = icmp slt i32 %1, 1
  br i1 %3, label %32, label %4

4:                                                ; preds = %2
  %5 = icmp ult i32 %1, 8
  br i1 %5, label %23, label %6

6:                                                ; preds = %4
  %7 = and i32 %1, 2147483640
  %8 = or disjoint i32 %7, 1
  %9 = insertelement <4 x i32> poison, i32 %0, i64 0
  %10 = shufflevector <4 x i32> %9, <4 x i32> poison, <4 x i32> zeroinitializer
  br label %11

11:                                               ; preds = %11, %6
  %12 = phi i32 [ 0, %6 ], [ %17, %11 ]
  %13 = phi <4 x i32> [ splat (i32 1), %6 ], [ %15, %11 ]
  %14 = phi <4 x i32> [ splat (i32 1), %6 ], [ %16, %11 ]
  %15 = mul <4 x i32> %13, %10
  %16 = mul <4 x i32> %14, %10
  %17 = add nuw i32 %12, 8
  %18 = icmp eq i32 %17, %7
  br i1 %18, label %19, label %11, !llvm.loop !18

19:                                               ; preds = %11
  %20 = mul <4 x i32> %16, %15
  %21 = tail call i32 @llvm.vector.reduce.mul.v4i32(<4 x i32> %20)
  %22 = icmp eq i32 %1, %7
  br i1 %22, label %32, label %23

23:                                               ; preds = %4, %19
  %24 = phi i32 [ 1, %4 ], [ %21, %19 ]
  %25 = phi i32 [ 1, %4 ], [ %8, %19 ]
  br label %26

26:                                               ; preds = %23, %26
  %27 = phi i32 [ %29, %26 ], [ %24, %23 ]
  %28 = phi i32 [ %30, %26 ], [ %25, %23 ]
  %29 = mul nsw i32 %27, %0
  %30 = add nuw i32 %28, 1
  %31 = icmp eq i32 %28, %1
  br i1 %31, label %32, label %26, !llvm.loop !19

32:                                               ; preds = %26, %19, %2
  %33 = phi i32 [ 1, %2 ], [ %21, %19 ], [ %29, %26 ]
  ret i32 %33
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #12 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.mul.v4i32(<4 x i32>) #14

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nounwind }
attributes #16 = { cold noreturn nounwind }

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
!13 = distinct !{!13, !9, !14, !15}
!14 = !{!"llvm.loop.isvectorized", i32 1}
!15 = !{!"llvm.loop.unroll.runtime.disable"}
!16 = distinct !{!16, !9, !15, !14}
!17 = distinct !{!17, !9}
!18 = distinct !{!18, !9, !14, !15}
!19 = distinct !{!19, !9, !15, !14}
