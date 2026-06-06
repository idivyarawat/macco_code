; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_qu93ge9c\input.ll'
source_filename = "benchmarks\\binary-tree-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i32, ptr }

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$scanf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" = comdat any

$"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"\0ASorted list is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Tree is empty\0A\00", comdat, align 1
@top = dso_local global i32 0, align 4
@"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Stack Overflow\0A\00", comdat, align 1
@stack = dso_local global [100 x ptr] zeroinitializer, align 16
@"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Stack Underflow\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %3)
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %4)
  call void @llvm.va_end.p0(ptr %3)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  ret i32 %4
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %5)
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca ptr, align 8
  %2 = alloca [100 x i32], align 16
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr null, ptr %1, align 8
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %6 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  store i32 0, ptr %4, align 4
  br label %codeRepl2

codeRepl2:                                        ; preds = %0
  call void @main.extracted.2(ptr %4, ptr %3, ptr %2)
  br label %7

7:                                                ; preds = %codeRepl2
  store i32 0, ptr %4, align 4
  br label %codeRepl1

codeRepl1:                                        ; preds = %7
  call void @main.extracted.1(ptr %4, ptr %3, ptr %2, ptr %1)
  br label %8

8:                                                ; preds = %codeRepl1
  %9 = load ptr, ptr %1, align 8
  call void @inorder(ptr noundef %9, ptr noundef %2)
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@")
  store i32 0, ptr %4, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %8
  call void @main.extracted(ptr %4, ptr %3, ptr %2)
  br label %11

11:                                               ; preds = %codeRepl
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %13 = load ptr, ptr %1, align 8
  %14 = call ptr @Destroy(ptr noundef %13)
  store ptr %14, ptr %1, align 8
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %5, align 8
  store ptr null, ptr %4, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %2
  call void @insertNode.extracted(ptr %5, ptr %4, ptr %3)
  br label %6

6:                                                ; preds = %codeRepl
  %7 = load i32, ptr %3, align 4
  %8 = call ptr @getnode(i32 noundef %7)
  %9 = load ptr, ptr %4, align 8
  %10 = icmp eq ptr %9, null
  br i1 %10, label %11, label %12

11:                                               ; preds = %6
  br label %21

12:                                               ; preds = %6
  %13 = load i32, ptr %3, align 4
  %14 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = icmp slt i32 %13, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %12
  store ptr %8, ptr %9, align 8
  br label %20

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 2
  store ptr %8, ptr %19, align 8
  br label %20

20:                                               ; preds = %18, %17
  br label %21

21:                                               ; preds = %20, %11
  %.0 = phi ptr [ %8, %11 ], [ %0, %20 ]
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @inorder(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %1, ptr %3, align 8
  %6 = icmp eq ptr %0, null
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %11

9:                                                ; preds = %2
  call void @initializeStack()
  store ptr %0, ptr %4, align 8
  store i32 0, ptr %5, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %9
  call void @inorder.extracted(ptr %4, ptr %3, ptr %5)
  br label %10

10:                                               ; preds = %codeRepl
  br label %11

11:                                               ; preds = %10, %7
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @Destroy(ptr noundef %0) #0 {
  %2 = icmp ne ptr %0, null
  br i1 %2, label %3, label %9

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8
  %5 = call ptr @Destroy(ptr noundef %4)
  %6 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %7 = load ptr, ptr %6, align 8
  %8 = call ptr @Destroy(ptr noundef %7)
  call void @free(ptr noundef %0)
  br label %9

9:                                                ; preds = %3, %1
  ret ptr null
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @getnode(i32 noundef %0) #0 {
  %2 = call noalias ptr @malloc(i64 noundef 24) #5
  %3 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 1
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 2
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @push(ptr noundef %0) #0 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, 99
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@")
  br label %10

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %8
  store ptr %0, ptr %9, align 8
  br label %10

10:                                               ; preds = %6, %4
  ret void
}

declare dso_local void @free(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeStack() #0 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @pop() #0 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x ptr], ptr @stack, i64 0, i64 %7
  %9 = load ptr, ptr %8, align 8
  ret ptr %9
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @empty() #0 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %4

3:                                                ; preds = %0
  br label %5

4:                                                ; preds = %0
  br label %5

5:                                                ; preds = %4, %3
  %.0 = phi i32 [ 1, %3 ], [ 0, %4 ]
  ret i32 %.0
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = call ptr @__local_stdio_printf_options()
  %7 = load i64, ptr %6, align 8
  %8 = or i64 %7, 1
  %9 = call i32 @__stdio_common_vsprintf(i64 noundef %8, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  br label %13

12:                                               ; preds = %5
  br label %13

13:                                               ; preds = %12, %11
  %14 = phi i32 [ -1, %11 ], [ %9, %12 ]
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %7
  %4 = load i32, ptr %0, align 4
  %5 = load i32, ptr %1, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %7, label %.exitStub

7:                                                ; preds = %3
  %8 = sext i32 %4 to i64
  %9 = getelementptr inbounds [100 x i32], ptr %2, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %10)
  %12 = load i32, ptr %0, align 4
  %13 = add nsw i32 %12, 1
  store i32 %13, ptr %0, align 4
  br label %3, !llvm.loop !8

.exitStub:                                        ; preds = %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted.1(ptr %0, ptr %1, ptr %2, ptr %3) #0 {
newFuncRoot:
  br label %4

4:                                                ; preds = %newFuncRoot, %8
  %5 = load i32, ptr %0, align 4
  %6 = load i32, ptr %1, align 4
  %7 = icmp slt i32 %5, %6
  br i1 %7, label %8, label %.exitStub

8:                                                ; preds = %4
  %9 = sext i32 %5 to i64
  %10 = getelementptr inbounds [100 x i32], ptr %2, i64 0, i64 %9
  %11 = load i32, ptr %10, align 4
  %12 = load ptr, ptr %3, align 8
  %13 = call ptr @insertNode(ptr noundef %12, i32 noundef %11)
  store ptr %13, ptr %3, align 8
  %14 = load i32, ptr %0, align 4
  %15 = add nsw i32 %14, 1
  store i32 %15, ptr %0, align 4
  br label %4, !llvm.loop !10

.exitStub:                                        ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted.2(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %7
  %4 = load i32, ptr %0, align 4
  %5 = load i32, ptr %1, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %7, label %.exitStub

7:                                                ; preds = %3
  %8 = add nsw i32 %4, 1
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %8)
  %10 = load i32, ptr %0, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds [100 x i32], ptr %2, i64 0, i64 %11
  %13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %12)
  %14 = load i32, ptr %0, align 4
  %15 = add nsw i32 %14, 1
  store i32 %15, ptr %0, align 4
  br label %3, !llvm.loop !11

.exitStub:                                        ; preds = %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @insertNode.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %17
  %4 = load ptr, ptr %0, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %3
  store ptr %4, ptr %1, align 8
  %7 = load i32, ptr %2, align 4
  %8 = load ptr, ptr %0, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load i32, ptr %9, align 8
  %11 = icmp slt i32 %7, %10
  br i1 %11, label %15, label %12

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %0, align 8
  br label %17

15:                                               ; preds = %6
  %16 = load ptr, ptr %8, align 8
  store ptr %16, ptr %0, align 8
  br label %17

17:                                               ; preds = %12, %15
  br label %3, !llvm.loop !12

.exitStub:                                        ; preds = %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @inorder.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %14
  br label %4

4:                                                ; preds = %38, %3
  %5 = load ptr, ptr %0, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = icmp ne ptr %6, null
  br i1 %7, label %38, label %8

8:                                                ; preds = %4
  br label %9

9:                                                ; preds = %36, %8
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %26, label %loop.exit.guard

14:                                               ; preds = %loop.exit.guard
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 1
  %17 = load i32, ptr %16, align 8
  %18 = load ptr, ptr %1, align 8
  %19 = load i32, ptr %2, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, ptr %2, align 4
  %21 = sext i32 %19 to i64
  %22 = getelementptr inbounds i32, ptr %18, i64 %21
  store i32 %17, ptr %22, align 4
  %23 = load ptr, ptr %0, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 2
  %25 = load ptr, ptr %24, align 8
  store ptr %25, ptr %0, align 8
  br label %3

26:                                               ; preds = %9
  %27 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %28 = load i32, ptr %27, align 8
  %29 = load ptr, ptr %1, align 8
  %30 = load i32, ptr %2, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, ptr %2, align 4
  %32 = sext i32 %30 to i64
  %33 = getelementptr inbounds i32, ptr %29, i64 %32
  store i32 %28, ptr %33, align 4
  %34 = call i32 @empty()
  %35 = icmp ne i32 %34, 0
  br i1 %35, label %loop.exit.guard, label %36

36:                                               ; preds = %26
  %37 = call ptr @pop()
  store ptr %37, ptr %0, align 8
  br label %9, !llvm.loop !13

38:                                               ; preds = %4
  call void @push(ptr noundef %5)
  %39 = load ptr, ptr %0, align 8
  %40 = load ptr, ptr %39, align 8
  store ptr %40, ptr %0, align 8
  br label %4, !llvm.loop !14

.exitStub:                                        ; preds = %loop.exit.guard
  ret void

loop.exit.guard:                                  ; preds = %26, %9
  %Guard. = phi i1 [ true, %9 ], [ false, %26 ]
  br i1 %Guard., label %14, label %.exitStub
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { allocsize(0) }
attributes #6 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-tree-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
