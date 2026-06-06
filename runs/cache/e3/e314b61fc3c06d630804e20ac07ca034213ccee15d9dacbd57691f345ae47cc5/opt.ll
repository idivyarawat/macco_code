; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ek6gefu3\input.ll'
source_filename = "benchmarks\\infix-to-postfix.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" = comdat any

$"??_C@_02PCIJFNDE@?$AN?6?$AA@" = comdat any

$"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" = comdat any

$"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" = comdat any

$"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@" = comdat any

$"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@" = comdat any

@top = dso_local global i32 -1, align 4
@"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Enter infix expression: \00", comdat, align 1
@"??_C@_02PCIJFNDE@?$AN?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0D\0A\00", comdat, align 1
@"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"Postfix expression is : %s\0A\00", comdat, align 1
@"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"Value of expression : %ld\0A\00", comdat, align 1
@stack = dso_local global [100 x i32] zeroinitializer, align 16
@"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Stack overflow\0A\00", comdat, align 1
@"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Stack underflow\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.va_start.p0(ptr %6)
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = call i32 @_vsprintf_l(ptr noundef %9, ptr noundef %8, ptr noundef null, ptr noundef %7)
  store i32 %10, ptr %5, align 4
  call void @llvm.va_end.p0(ptr %6)
  %11 = load i32, ptr %5, align 4
  ret i32 %11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = call i32 @_vsnprintf_l(ptr noundef %9, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  call void @llvm.va_start.p0(ptr %8)
  %9 = load ptr, ptr %8, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = load i64, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call i32 @_vsnprintf(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef %9)
  store i32 %13, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  %14 = load i32, ptr %7, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load i64, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  ret i32 %13
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i8], align 16
  %3 = alloca [100 x i8], align 16
  store i32 0, ptr %1, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@")
  %5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %6 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 0
  %7 = call ptr @fgets(ptr noundef %6, i32 noundef 100, ptr noundef %5)
  %8 = icmp ne ptr %7, null
  br i1 %8, label %10, label %9

9:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %21

10:                                               ; preds = %0
  %11 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 0
  %12 = call i64 @strcspn(ptr noundef %11, ptr noundef @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %13 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 %12
  store i8 0, ptr %13, align 1
  %14 = getelementptr inbounds nuw [100 x i8], ptr %3, i64 0, i64 0
  %15 = getelementptr inbounds nuw [100 x i8], ptr %2, i64 0, i64 0
  call void @infixToPostfix(ptr noundef %15, ptr noundef %14)
  %16 = getelementptr inbounds nuw [100 x i8], ptr %3, i64 0, i64 0
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@", ptr noundef %16)
  %18 = getelementptr inbounds nuw [100 x i8], ptr %3, i64 0, i64 0
  %19 = call i32 @evaluatePostfix(ptr noundef %18)
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@", i32 noundef %19)
  br label %21

21:                                               ; preds = %10, %9
  %22 = load i32, ptr %1, align 4
  ret i32 %22
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 1)
  %8 = call i32 @_vfprintf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

declare dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #1

declare dso_local ptr @__acrt_iob_func(i32 noundef) #1

declare dso_local i64 @strcspn(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @infixToPostfix(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i8, align 1
  %8 = alloca i8, align 1
  %.reg2mem = alloca i1, align 1
  %.reg2mem9 = alloca i1, align 1
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  store i32 0, ptr %6, align 4
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %83, %2
  %10 = load i32, ptr %5, align 4
  %11 = zext i32 %10 to i64
  %12 = load ptr, ptr %4, align 8
  %13 = call i64 @strlen(ptr noundef %12) #5
  %14 = icmp ult i64 %11, %13
  br i1 %14, label %15, label %86

15:                                               ; preds = %9
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %5, align 4
  %18 = zext i32 %17 to i64
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 %18
  %20 = load i8, ptr %19, align 1
  store i8 %20, ptr %8, align 1
  %21 = load i8, ptr %8, align 1
  %22 = sext i8 %21 to i32
  %23 = icmp eq i32 %22, 32
  br i1 %23, label %._crit_edge, label %24

._crit_edge:                                      ; preds = %15
  br label %28

24:                                               ; preds = %15
  %25 = load i8, ptr %8, align 1
  %26 = sext i8 %25 to i32
  %27 = icmp eq i32 %26, 9
  br i1 %27, label %._crit_edge1, label %29

._crit_edge1:                                     ; preds = %24
  br label %28

28:                                               ; preds = %._crit_edge1, %._crit_edge
  br label %83

29:                                               ; preds = %24
  %30 = load i8, ptr %8, align 1
  %31 = sext i8 %30 to i32
  br label %NodeBlock29

NodeBlock29:                                      ; preds = %29
  %Pivot30 = icmp slt i32 %31, 43
  br i1 %Pivot30, label %NodeBlock13, label %NodeBlock27

NodeBlock27:                                      ; preds = %NodeBlock29
  %Pivot28 = icmp slt i32 %31, 47
  br i1 %Pivot28, label %NodeBlock19, label %NodeBlock25

NodeBlock25:                                      ; preds = %NodeBlock27
  %Pivot26 = icmp slt i32 %31, 94
  br i1 %Pivot26, label %LeafBlock21, label %LeafBlock23

LeafBlock23:                                      ; preds = %NodeBlock25
  %SwitchLeaf24 = icmp eq i32 %31, 94
  br i1 %SwitchLeaf24, label %._crit_edge7, label %75

LeafBlock21:                                      ; preds = %NodeBlock25
  %SwitchLeaf22 = icmp eq i32 %31, 47
  br i1 %SwitchLeaf22, label %._crit_edge5, label %75

NodeBlock19:                                      ; preds = %NodeBlock27
  %Pivot20 = icmp slt i32 %31, 45
  br i1 %Pivot20, label %LeafBlock15, label %LeafBlock17

LeafBlock17:                                      ; preds = %NodeBlock19
  %SwitchLeaf18 = icmp eq i32 %31, 45
  br i1 %SwitchLeaf18, label %._crit_edge3, label %75

LeafBlock15:                                      ; preds = %NodeBlock19
  %SwitchLeaf16 = icmp eq i32 %31, 43
  br i1 %SwitchLeaf16, label %._crit_edge2, label %75

NodeBlock13:                                      ; preds = %NodeBlock29
  %Pivot14 = icmp slt i32 %31, 41
  br i1 %Pivot14, label %NodeBlock, label %NodeBlock11

NodeBlock11:                                      ; preds = %NodeBlock13
  %Pivot12 = icmp slt i32 %31, 42
  br i1 %Pivot12, label %35, label %._crit_edge4

NodeBlock:                                        ; preds = %NodeBlock13
  %Pivot = icmp slt i32 %31, 40
  br i1 %Pivot, label %LeafBlock, label %32

LeafBlock:                                        ; preds = %NodeBlock
  %SwitchLeaf = icmp eq i32 %31, 37
  br i1 %SwitchLeaf, label %._crit_edge6, label %75

._crit_edge7:                                     ; preds = %LeafBlock23
  br label %49

._crit_edge6:                                     ; preds = %LeafBlock
  br label %49

._crit_edge5:                                     ; preds = %LeafBlock21
  br label %49

._crit_edge4:                                     ; preds = %NodeBlock11
  br label %49

._crit_edge3:                                     ; preds = %LeafBlock17
  br label %49

._crit_edge2:                                     ; preds = %LeafBlock15
  br label %49

32:                                               ; preds = %NodeBlock
  %33 = load i8, ptr %8, align 1
  %34 = sext i8 %33 to i32
  call void @push(i32 noundef %34)
  br label %82

35:                                               ; preds = %NodeBlock11
  br label %36

36:                                               ; preds = %41, %35
  %37 = call i32 @pop()
  %38 = trunc i32 %37 to i8
  store i8 %38, ptr %7, align 1
  %39 = sext i8 %38 to i32
  %40 = icmp ne i32 %39, 40
  br i1 %40, label %41, label %48

41:                                               ; preds = %36
  %42 = load i8, ptr %7, align 1
  %43 = load ptr, ptr %3, align 8
  %44 = load i32, ptr %6, align 4
  %45 = add i32 %44, 1
  store i32 %45, ptr %6, align 4
  %46 = zext i32 %44 to i64
  %47 = getelementptr inbounds nuw i8, ptr %43, i64 %46
  store i8 %42, ptr %47, align 1
  br label %36, !llvm.loop !8

48:                                               ; preds = %36
  br label %82

49:                                               ; preds = %._crit_edge7, %._crit_edge6, %._crit_edge5, %._crit_edge4, %._crit_edge3, %._crit_edge2
  br label %50

50:                                               ; preds = %64, %49
  %51 = call i32 @isEmpty()
  %52 = icmp ne i32 %51, 0
  br i1 %52, label %._crit_edge8, label %53

._crit_edge8:                                     ; preds = %50
  store i1 false, ptr %.reg2mem9, align 1
  br label %63

53:                                               ; preds = %50
  %54 = load i32, ptr @top, align 4
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %55
  %57 = load i32, ptr %56, align 4
  %58 = trunc i32 %57 to i8
  %59 = call i32 @precedence(i8 noundef %58)
  %60 = load i8, ptr %8, align 1
  %61 = call i32 @precedence(i8 noundef %60)
  %62 = icmp sge i32 %59, %61
  store i1 %62, ptr %.reg2mem, align 1
  %.reload = load i1, ptr %.reg2mem, align 1
  store i1 %.reload, ptr %.reg2mem9, align 1
  br label %63

63:                                               ; preds = %._crit_edge8, %53
  %.reload10 = load i1, ptr %.reg2mem9, align 1
  br i1 %.reload10, label %64, label %72

64:                                               ; preds = %63
  %65 = call i32 @pop()
  %66 = trunc i32 %65 to i8
  %67 = load ptr, ptr %3, align 8
  %68 = load i32, ptr %6, align 4
  %69 = add i32 %68, 1
  store i32 %69, ptr %6, align 4
  %70 = zext i32 %68 to i64
  %71 = getelementptr inbounds nuw i8, ptr %67, i64 %70
  store i8 %66, ptr %71, align 1
  br label %50, !llvm.loop !10

72:                                               ; preds = %63
  %73 = load i8, ptr %8, align 1
  %74 = sext i8 %73 to i32
  call void @push(i32 noundef %74)
  br label %82

75:                                               ; preds = %LeafBlock23, %LeafBlock21, %LeafBlock17, %LeafBlock15, %LeafBlock
  %76 = load i8, ptr %8, align 1
  %77 = load ptr, ptr %3, align 8
  %78 = load i32, ptr %6, align 4
  %79 = add i32 %78, 1
  store i32 %79, ptr %6, align 4
  %80 = zext i32 %78 to i64
  %81 = getelementptr inbounds nuw i8, ptr %77, i64 %80
  store i8 %76, ptr %81, align 1
  br label %82

82:                                               ; preds = %75, %72, %48, %32
  br label %83

83:                                               ; preds = %82, %28
  %84 = load i32, ptr %5, align 4
  %85 = add i32 %84, 1
  store i32 %85, ptr %5, align 4
  br label %9, !llvm.loop !11

86:                                               ; preds = %9
  br label %87

87:                                               ; preds = %91, %86
  %88 = call i32 @isEmpty()
  %89 = icmp ne i32 %88, 0
  %90 = xor i1 %89, true
  br i1 %90, label %91, label %99

91:                                               ; preds = %87
  %92 = call i32 @pop()
  %93 = trunc i32 %92 to i8
  %94 = load ptr, ptr %3, align 8
  %95 = load i32, ptr %6, align 4
  %96 = add i32 %95, 1
  store i32 %96, ptr %6, align 4
  %97 = zext i32 %95 to i64
  %98 = getelementptr inbounds nuw i8, ptr %94, i64 %97
  store i8 %93, ptr %98, align 1
  br label %87, !llvm.loop !12

99:                                               ; preds = %87
  %100 = load ptr, ptr %3, align 8
  %101 = load i32, ptr %6, align 4
  %102 = zext i32 %101 to i64
  %103 = getelementptr inbounds nuw i8, ptr %100, i64 %102
  store i8 0, ptr %103, align 1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @evaluatePostfix(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %6, align 4
  br label %7

7:                                                ; preds = %72, %1
  %8 = load i32, ptr %6, align 4
  %9 = zext i32 %8 to i64
  %10 = load ptr, ptr %2, align 8
  %11 = call i64 @strlen(ptr noundef %10) #5
  %12 = icmp ult i64 %9, %11
  br i1 %12, label %13, label %75

13:                                               ; preds = %7
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %6, align 4
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 %16
  %18 = load i8, ptr %17, align 1
  %19 = sext i8 %18 to i32
  %20 = icmp sle i32 %19, 57
  br i1 %20, label %21, label %._crit_edge

._crit_edge:                                      ; preds = %13
  br label %37

21:                                               ; preds = %13
  %22 = load ptr, ptr %2, align 8
  %23 = load i32, ptr %6, align 4
  %24 = zext i32 %23 to i64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 %24
  %26 = load i8, ptr %25, align 1
  %27 = sext i8 %26 to i32
  %28 = icmp sge i32 %27, 48
  br i1 %28, label %29, label %._crit_edge1

._crit_edge1:                                     ; preds = %21
  br label %37

29:                                               ; preds = %21
  %30 = load ptr, ptr %2, align 8
  %31 = load i32, ptr %6, align 4
  %32 = zext i32 %31 to i64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 %32
  %34 = load i8, ptr %33, align 1
  %35 = sext i8 %34 to i32
  %36 = sub nsw i32 %35, 48
  call void @push(i32 noundef %36)
  br label %71

37:                                               ; preds = %._crit_edge1, %._crit_edge
  %38 = call i32 @pop()
  store i32 %38, ptr %3, align 4
  %39 = call i32 @pop()
  store i32 %39, ptr %4, align 4
  %40 = load ptr, ptr %2, align 8
  %41 = load i32, ptr %6, align 4
  %42 = zext i32 %41 to i64
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 %42
  %44 = load i8, ptr %43, align 1
  %45 = sext i8 %44 to i32
  br label %NodeBlock17

NodeBlock17:                                      ; preds = %37
  %Pivot18 = icmp slt i32 %45, 45
  br i1 %Pivot18, label %NodeBlock5, label %NodeBlock15

NodeBlock15:                                      ; preds = %NodeBlock17
  %Pivot16 = icmp slt i32 %45, 47
  br i1 %Pivot16, label %LeafBlock7, label %NodeBlock13

NodeBlock13:                                      ; preds = %NodeBlock15
  %Pivot14 = icmp slt i32 %45, 94
  br i1 %Pivot14, label %LeafBlock9, label %LeafBlock11

LeafBlock11:                                      ; preds = %NodeBlock13
  %SwitchLeaf12 = icmp eq i32 %45, 94
  br i1 %SwitchLeaf12, label %66, label %._crit_edge2

LeafBlock9:                                       ; preds = %NodeBlock13
  %SwitchLeaf10 = icmp eq i32 %45, 47
  br i1 %SwitchLeaf10, label %58, label %._crit_edge2

LeafBlock7:                                       ; preds = %NodeBlock15
  %SwitchLeaf8 = icmp eq i32 %45, 45
  br i1 %SwitchLeaf8, label %50, label %._crit_edge2

NodeBlock5:                                       ; preds = %NodeBlock17
  %Pivot6 = icmp slt i32 %45, 42
  br i1 %Pivot6, label %LeafBlock, label %NodeBlock

NodeBlock:                                        ; preds = %NodeBlock5
  %Pivot = icmp slt i32 %45, 43
  br i1 %Pivot, label %54, label %LeafBlock3

LeafBlock3:                                       ; preds = %NodeBlock
  %SwitchLeaf4 = icmp eq i32 %45, 43
  br i1 %SwitchLeaf4, label %46, label %._crit_edge2

LeafBlock:                                        ; preds = %NodeBlock5
  %SwitchLeaf = icmp eq i32 %45, 37
  br i1 %SwitchLeaf, label %62, label %._crit_edge2

._crit_edge2:                                     ; preds = %LeafBlock11, %LeafBlock9, %LeafBlock7, %LeafBlock3, %LeafBlock
  br label %70

46:                                               ; preds = %LeafBlock3
  %47 = load i32, ptr %4, align 4
  %48 = load i32, ptr %3, align 4
  %49 = add nsw i32 %47, %48
  call void @push(i32 noundef %49)
  br label %70

50:                                               ; preds = %LeafBlock7
  %51 = load i32, ptr %4, align 4
  %52 = load i32, ptr %3, align 4
  %53 = sub nsw i32 %51, %52
  call void @push(i32 noundef %53)
  br label %70

54:                                               ; preds = %NodeBlock
  %55 = load i32, ptr %4, align 4
  %56 = load i32, ptr %3, align 4
  %57 = mul nsw i32 %55, %56
  call void @push(i32 noundef %57)
  br label %70

58:                                               ; preds = %LeafBlock9
  %59 = load i32, ptr %4, align 4
  %60 = load i32, ptr %3, align 4
  %61 = sdiv i32 %59, %60
  call void @push(i32 noundef %61)
  br label %70

62:                                               ; preds = %LeafBlock
  %63 = load i32, ptr %4, align 4
  %64 = load i32, ptr %3, align 4
  %65 = srem i32 %63, %64
  call void @push(i32 noundef %65)
  br label %70

66:                                               ; preds = %LeafBlock11
  %67 = load i32, ptr %3, align 4
  %68 = load i32, ptr %4, align 4
  %69 = call i32 @power(i32 noundef %68, i32 noundef %67)
  call void @push(i32 noundef %69)
  br label %70

70:                                               ; preds = %._crit_edge2, %66, %62, %58, %54, %50, %46
  br label %71

71:                                               ; preds = %70, %29
  br label %72

72:                                               ; preds = %71
  %73 = load i32, ptr %6, align 4
  %74 = add i32 %73, 1
  store i32 %74, ptr %6, align 4
  br label %7, !llvm.loop !13

75:                                               ; preds = %7
  %76 = call i32 @pop()
  store i32 %76, ptr %5, align 4
  %77 = load i32, ptr %5, align 4
  ret i32 %77
}

; Function Attrs: nounwind
declare dso_local i64 @strlen(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr @top, align 4
  %4 = icmp sgt i32 %3, 100
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

7:                                                ; preds = %1
  %8 = load i32, ptr %2, align 4
  %9 = load i32, ptr @top, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr @top, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %11
  store i32 %8, ptr %12, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @precedence(i8 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  %4 = load i8, ptr %3, align 1
  %5 = sext i8 %4 to i32
  br label %NodeBlock23

NodeBlock23:                                      ; preds = %1
  %Pivot24 = icmp slt i32 %5, 43
  br i1 %Pivot24, label %NodeBlock7, label %NodeBlock21

NodeBlock21:                                      ; preds = %NodeBlock23
  %Pivot22 = icmp slt i32 %5, 47
  br i1 %Pivot22, label %NodeBlock13, label %NodeBlock19

NodeBlock19:                                      ; preds = %NodeBlock21
  %Pivot20 = icmp slt i32 %5, 94
  br i1 %Pivot20, label %LeafBlock15, label %LeafBlock17

LeafBlock17:                                      ; preds = %NodeBlock19
  %SwitchLeaf18 = icmp eq i32 %5, 94
  br i1 %SwitchLeaf18, label %9, label %10

LeafBlock15:                                      ; preds = %NodeBlock19
  %SwitchLeaf16 = icmp eq i32 %5, 47
  br i1 %SwitchLeaf16, label %._crit_edge3, label %10

NodeBlock13:                                      ; preds = %NodeBlock21
  %Pivot14 = icmp slt i32 %5, 45
  br i1 %Pivot14, label %LeafBlock9, label %LeafBlock11

LeafBlock11:                                      ; preds = %NodeBlock13
  %SwitchLeaf12 = icmp eq i32 %5, 45
  br i1 %SwitchLeaf12, label %._crit_edge1, label %10

LeafBlock9:                                       ; preds = %NodeBlock13
  %SwitchLeaf10 = icmp eq i32 %5, 43
  br i1 %SwitchLeaf10, label %._crit_edge, label %10

NodeBlock7:                                       ; preds = %NodeBlock23
  %Pivot8 = icmp slt i32 %5, 40
  br i1 %Pivot8, label %LeafBlock, label %NodeBlock

NodeBlock:                                        ; preds = %NodeBlock7
  %Pivot = icmp slt i32 %5, 42
  br i1 %Pivot, label %LeafBlock5, label %._crit_edge2

LeafBlock5:                                       ; preds = %NodeBlock
  %SwitchLeaf6 = icmp eq i32 %5, 40
  br i1 %SwitchLeaf6, label %6, label %10

LeafBlock:                                        ; preds = %NodeBlock7
  %SwitchLeaf = icmp eq i32 %5, 37
  br i1 %SwitchLeaf, label %._crit_edge4, label %10

._crit_edge4:                                     ; preds = %LeafBlock
  br label %8

._crit_edge3:                                     ; preds = %LeafBlock15
  br label %8

._crit_edge2:                                     ; preds = %NodeBlock
  br label %8

._crit_edge1:                                     ; preds = %LeafBlock11
  br label %7

._crit_edge:                                      ; preds = %LeafBlock9
  br label %7

6:                                                ; preds = %LeafBlock5
  store i32 0, ptr %2, align 4
  br label %11

7:                                                ; preds = %._crit_edge1, %._crit_edge
  store i32 1, ptr %2, align 4
  br label %11

8:                                                ; preds = %._crit_edge4, %._crit_edge3, %._crit_edge2
  store i32 2, ptr %2, align 4
  br label %11

9:                                                ; preds = %LeafBlock17
  store i32 3, ptr %2, align 4
  br label %11

10:                                               ; preds = %LeafBlock17, %LeafBlock15, %LeafBlock11, %LeafBlock9, %LeafBlock5, %LeafBlock
  store i32 0, ptr %2, align 4
  br label %11

11:                                               ; preds = %10, %9, %8, %7, %6
  %12 = load i32, ptr %2, align 4
  ret i32 %12
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @pop() #0 {
  %1 = call i32 @isEmpty()
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr @top, align 4
  %7 = add nsw i32 %6, -1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %6 to i64
  %9 = getelementptr inbounds [100 x i32], ptr @stack, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, -1
  br i1 %3, label %4, label %5

4:                                                ; preds = %0
  store i32 1, ptr %1, align 4
  br label %6

5:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %6

6:                                                ; preds = %5, %4
  %7 = load i32, ptr %1, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @power(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store i32 1, ptr %6, align 4
  store i32 1, ptr %5, align 4
  br label %7

7:                                                ; preds = %15, %2
  %8 = load i32, ptr %5, align 4
  %9 = load i32, ptr %3, align 4
  %10 = icmp sle i32 %8, %9
  br i1 %10, label %11, label %18

11:                                               ; preds = %7
  %12 = load i32, ptr %6, align 4
  %13 = load i32, ptr %4, align 4
  %14 = mul nsw i32 %12, %13
  store i32 %14, ptr %6, align 4
  br label %15

15:                                               ; preds = %11
  %16 = load i32, ptr %5, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, ptr %5, align 4
  br label %7, !llvm.loop !14

18:                                               ; preds = %7
  %19 = load i32, ptr %6, align 4
  ret i32 %19
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem1 = alloca i32, align 4
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i64, ptr %9, align 8
  %16 = load ptr, ptr %10, align 8
  %17 = call ptr @__local_stdio_printf_options()
  %18 = load i64, ptr %17, align 8
  %19 = or i64 %18, 1
  %20 = call i32 @__stdio_common_vsprintf(i64 noundef %19, ptr noundef %16, i64 noundef %15, ptr noundef %14, ptr noundef %13, ptr noundef %12)
  store i32 %20, ptr %11, align 4
  %21 = load i32, ptr %11, align 4
  %22 = icmp slt i32 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem1, align 4
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  store i32 %25, ptr %.reg2mem, align 4
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %.reg2mem1, align 4
  br label %26

26:                                               ; preds = %24, %23
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call ptr @__local_stdio_printf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfprintf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %15
}

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { nounwind }
attributes #6 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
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
