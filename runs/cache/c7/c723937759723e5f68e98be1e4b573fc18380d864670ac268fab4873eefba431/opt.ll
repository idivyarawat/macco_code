; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_rr485737\input.ll'
source_filename = "benchmarks\\queue-using-circular-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@" = comdat any

$"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@" = comdat any

$"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@" = comdat any

$"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@" = comdat any

$"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@" = comdat any

$"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@" = comdat any

$"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@" = comdat any

$"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@" = comdat any

$"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = comdat any

$"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"1.Insert an element in the queue\0A\00", comdat, align 1
@"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"2.Delete an element from the queue\0A\00", comdat, align 1
@"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"3.Display element at the front\0A\00", comdat, align 1
@"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@" = linkonce_odr dso_local unnamed_addr constant [37 x i8] c"4.Display all elements of the queue\0A\00", comdat, align 1
@"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"5.Display size of the queue\0A\00", comdat, align 1
@"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"6.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element Deleted is : %d\0A\00", comdat, align 1
@"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Element at the front is : %d\0A\00", comdat, align 1
@"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Size of the queue is %d\0A\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@rear = dso_local global ptr null, align 8
@"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Memory not available\0A\00", comdat, align 1
@"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Queue underflow\0A\00", comdat, align 1
@"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue is Empty\0A\00", comdat, align 1
@"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue is empty\0A\00", comdat, align 1
@"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [12 x i8] c"Queue is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @initializeQueue()
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr %1, ptr %2)
  br label %3

3:                                                ; preds = %codeRepl
  br label %4

4:                                                ; preds = %3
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
define dso_local void @insert(i32 noundef %0) #0 {
  %2 = call noalias ptr @malloc(i64 noundef 16) #6
  store i32 %0, ptr %2, align 8
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@")
  br label %16

6:                                                ; preds = %1
  %7 = call i32 @isEmpty()
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %6
  store ptr %2, ptr @rear, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 1
  store ptr %2, ptr %10, align 8
  br label %16

11:                                               ; preds = %6
  %12 = load ptr, ptr @rear, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 1
  store ptr %14, ptr %15, align 8
  store ptr %2, ptr %13, align 8
  store ptr %2, ptr @rear, align 8
  br label %16

16:                                               ; preds = %11, %9, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeQueue() #0 {
  store ptr null, ptr @rear, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load ptr, ptr @rear, align 8
  %3 = icmp eq ptr %2, null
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

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @Delete() #0 {
  %1 = alloca ptr, align 8
  %2 = call i32 @isEmpty()
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@")
  call void @exit(i32 noundef 1) #7
  unreachable

6:                                                ; preds = %0
  %7 = load ptr, ptr @rear, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = icmp eq ptr %9, %7
  br i1 %10, label %11, label %12

11:                                               ; preds = %6
  store ptr %7, ptr %1, align 8
  store ptr null, ptr @rear, align 8
  br label %15

12:                                               ; preds = %6
  store ptr %9, ptr %1, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %8, align 8
  br label %15

15:                                               ; preds = %12, %11
  %16 = load ptr, ptr %1, align 8
  %17 = load i32, ptr %16, align 8
  call void @free(ptr noundef %16)
  ret i32 %17
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @peek() #0 {
  %1 = call i32 @isEmpty()
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@")
  call void @exit(i32 noundef 1) #7
  unreachable

5:                                                ; preds = %0
  %6 = load ptr, ptr @rear, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  %9 = load i32, ptr %8, align 8
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display() #0 {
  %1 = alloca ptr, align 8
  %2 = call i32 @isEmpty()
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@")
  br label %13

6:                                                ; preds = %0
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@")
  %8 = load ptr, ptr @rear, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %1, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %6
  call void @display.extracted(ptr %1)
  br label %11

11:                                               ; preds = %codeRepl
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %13

13:                                               ; preds = %11, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @size() #0 {
  %.loc = alloca i32, align 4
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  %4 = call i32 @isEmpty()
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %12

7:                                                ; preds = %0
  %8 = load ptr, ptr @rear, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %2, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %7
  call void @llvm.lifetime.start.p0(i64 -1, ptr %.loc)
  call void @size.extracted(ptr %3, ptr %2, ptr %10, ptr %.loc)
  %.reload = load i32, ptr %.loc, align 4
  call void @llvm.lifetime.end.p0(i64 -1, ptr %.loc)
  br label %11

11:                                               ; preds = %codeRepl
  %.lcssa = phi i32 [ %.reload, %codeRepl ]
  store i32 %.lcssa, ptr %1, align 4
  br label %12

12:                                               ; preds = %11, %6
  %13 = load i32, ptr %1, align 4
  ret i32 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @_vfprintf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr %4, ptr %5) #0 {
  %7 = call ptr %4()
  %8 = load i64, ptr %7, align 8
  %9 = call i32 %5(i64 noundef %8, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call i32 @_vfprintf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr @__local_stdio_printf_options, ptr @__stdio_common_vfprintf) #0
  ret i32 %5
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define internal i32 @_vfscanf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr %4, ptr %5) #0 {
  %7 = call ptr %4()
  %8 = load i64, ptr %7, align 8
  %9 = call i32 %5(i64 noundef %8, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call i32 @_vfscanf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr @__local_stdio_scanf_options, ptr @__stdio_common_vfscanf) #0
  ret i32 %5
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %30
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@")
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@")
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@")
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %0)
  %11 = load i32, ptr %0, align 4
  %12 = icmp eq i32 %11, 6
  br i1 %12, label %.exitStub, label %13

13:                                               ; preds = %2
  br label %NodeBlock7

NodeBlock7:                                       ; preds = %13
  %Pivot8 = icmp slt i32 %11, 3
  br i1 %Pivot8, label %NodeBlock, label %NodeBlock5

NodeBlock5:                                       ; preds = %NodeBlock7
  %Pivot6 = icmp slt i32 %11, 4
  br i1 %Pivot6, label %18, label %NodeBlock3

NodeBlock3:                                       ; preds = %NodeBlock5
  %Pivot4 = icmp slt i32 %11, 5
  br i1 %Pivot4, label %17, label %LeafBlock1

LeafBlock1:                                       ; preds = %NodeBlock3
  %SwitchLeaf2 = icmp eq i32 %11, 5
  br i1 %SwitchLeaf2, label %14, label %24

14:                                               ; preds = %LeafBlock1
  %15 = call i32 @size()
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@", i32 noundef %15)
  br label %30

17:                                               ; preds = %NodeBlock3
  call void @display()
  br label %30

18:                                               ; preds = %NodeBlock5
  %19 = call i32 @peek()
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@", i32 noundef %19)
  br label %30

NodeBlock:                                        ; preds = %NodeBlock7
  %Pivot = icmp slt i32 %11, 2
  br i1 %Pivot, label %LeafBlock, label %21

21:                                               ; preds = %NodeBlock
  %22 = call i32 @Delete()
  store i32 %22, ptr %1, align 4
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %22)
  br label %30

LeafBlock:                                        ; preds = %NodeBlock
  %SwitchLeaf = icmp eq i32 %11, 1
  br i1 %SwitchLeaf, label %26, label %24

24:                                               ; preds = %LeafBlock1, %LeafBlock
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %30

26:                                               ; preds = %LeafBlock
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %28 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %29 = load i32, ptr %1, align 4
  call void @insert(i32 noundef %29)
  br label %30

30:                                               ; preds = %24, %14, %17, %18, %21, %26
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %2

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %._crit_edge
  %2 = load ptr, ptr %0, align 8
  %3 = load i32, ptr %2, align 8
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %3)
  %5 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 1
  %6 = load ptr, ptr %5, align 8
  store ptr %6, ptr %0, align 8
  br label %7

7:                                                ; preds = %1
  %8 = load ptr, ptr @rear, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = icmp ne ptr %6, %10
  br i1 %11, label %._crit_edge, label %.exitStub, !llvm.loop !8

._crit_edge:                                      ; preds = %7
  br label %1, !llvm.loop !8

.exitStub:                                        ; preds = %7
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @size.extracted(ptr %0, ptr %1, ptr %2, ptr %.out) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %._crit_edge
  %4 = load i32, ptr %0, align 4
  %5 = add nsw i32 %4, 1
  store i32 %5, ptr %.out, align 4
  store i32 %5, ptr %0, align 4
  %6 = load ptr, ptr %1, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  store ptr %8, ptr %1, align 8
  br label %9

9:                                                ; preds = %3
  %10 = icmp ne ptr %8, %2
  br i1 %10, label %._crit_edge, label %.exitStub, !llvm.loop !10

._crit_edge:                                      ; preds = %9
  br label %3, !llvm.loop !10

.exitStub:                                        ; preds = %9
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #5

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { allocsize(0) }
attributes #7 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\queue-using-circular-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
