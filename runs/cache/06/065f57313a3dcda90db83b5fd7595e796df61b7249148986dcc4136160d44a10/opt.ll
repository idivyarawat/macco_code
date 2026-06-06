; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ud55g44_\input.ll'
source_filename = "benchmarks\\queue-using-circular-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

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
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 0, ptr %1, align 4
  call void @initializeQueue()
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr %2, ptr %3)
  br label %4

4:                                                ; preds = %codeRepl
  br label %5

5:                                                ; preds = %4
  %6 = load i32, ptr %1, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 0)
  %8 = call i32 @_vfscanf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 %0, ptr %2, align 4
  %4 = call noalias ptr @malloc(i64 noundef 16) #9
  store ptr %4, ptr %3, align 8
  %5 = load i32, ptr %2, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 0
  store i32 %5, ptr %7, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %12

10:                                               ; preds = %1
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@")
  br label %30

12:                                               ; preds = %1
  %13 = call i32 @isEmpty()
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %20

15:                                               ; preds = %12
  %16 = load ptr, ptr %3, align 8
  store ptr %16, ptr @rear, align 8
  %17 = load ptr, ptr @rear, align 8
  %18 = load ptr, ptr @rear, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  store ptr %17, ptr %19, align 8
  br label %30

20:                                               ; preds = %12
  %21 = load ptr, ptr @rear, align 8
  %22 = getelementptr inbounds nuw %struct.node, ptr %21, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %24, i32 0, i32 1
  store ptr %23, ptr %25, align 8
  %26 = load ptr, ptr %3, align 8
  %27 = load ptr, ptr @rear, align 8
  %28 = getelementptr inbounds nuw %struct.node, ptr %27, i32 0, i32 1
  store ptr %26, ptr %28, align 8
  %29 = load ptr, ptr %3, align 8
  store ptr %29, ptr @rear, align 8
  br label %30

30:                                               ; preds = %20, %15, %10
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeQueue() #1 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr null, ptr @rear, align 8
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local i32 @isEmpty() #2 {
  %1 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
declare dso_local noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @Delete() #0 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %3 = call i32 @isEmpty()
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %0
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@")
  call void @exit(i32 noundef 1) #10
  unreachable

7:                                                ; preds = %0
  %8 = load ptr, ptr @rear, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = load ptr, ptr @rear, align 8
  %12 = icmp eq ptr %10, %11
  br i1 %12, label %13, label %15

13:                                               ; preds = %7
  %14 = load ptr, ptr @rear, align 8
  store ptr %14, ptr %2, align 8
  store ptr null, ptr @rear, align 8
  br label %24

15:                                               ; preds = %7
  %16 = load ptr, ptr @rear, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  %18 = load ptr, ptr %17, align 8
  store ptr %18, ptr %2, align 8
  %19 = load ptr, ptr %2, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  %22 = load ptr, ptr @rear, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  store ptr %21, ptr %23, align 8
  br label %24

24:                                               ; preds = %15, %13
  %25 = load ptr, ptr %2, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 8
  store i32 %27, ptr %1, align 4
  %28 = load ptr, ptr %2, align 8
  call void @free(ptr noundef %28)
  %29 = load i32, ptr %1, align 4
  ret i32 %29
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #4

declare dso_local void @free(ptr noundef) #5

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @peek() #0 {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  %1 = call i32 @isEmpty()
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@")
  call void @exit(i32 noundef 1) #10
  unreachable

5:                                                ; preds = %0
  %6 = load ptr, ptr @rear, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  %10 = load i32, ptr %9, align 8
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display() #0 {
  %1 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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

; Function Attrs: nofree noinline norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @size() #6 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 0, ptr %3, align 4
  %4 = call i32 @isEmpty()
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %13

7:                                                ; preds = %0
  %8 = load ptr, ptr @rear, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %2, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %7
  call void @size.extracted(ptr %3, ptr %2)
  br label %11

11:                                               ; preds = %codeRepl
  %12 = load i32, ptr %3, align 4
  store i32 %12, ptr %1, align 4
  br label %13

13:                                               ; preds = %11, %6
  %14 = load i32, ptr %1, align 4
  ret i32 %14
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
declare void @llvm.va_end.p0(ptr) #7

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
  %"reg2mem alloca point" = bitcast i32 0 to i32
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

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #5

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = call ptr @__local_stdio_scanf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfscanf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %15
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %32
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
  %14 = load i32, ptr %0, align 4
  switch i32 %14, label %30 [
    i32 1, label %26
    i32 2, label %22
    i32 3, label %19
    i32 4, label %18
    i32 5, label %15
  ]

15:                                               ; preds = %13
  %16 = call i32 @size()
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@", i32 noundef %16)
  br label %32

18:                                               ; preds = %13
  call void @display()
  br label %32

19:                                               ; preds = %13
  %20 = call i32 @peek()
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@", i32 noundef %20)
  br label %32

22:                                               ; preds = %13
  %23 = call i32 @Delete()
  store i32 %23, ptr %1, align 4
  %24 = load i32, ptr %1, align 4
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %24)
  br label %32

26:                                               ; preds = %13
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %28 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %29 = load i32, ptr %1, align 4
  call void @insert(i32 noundef %29)
  br label %32

30:                                               ; preds = %13
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %32

32:                                               ; preds = %30, %15, %18, %19, %22, %26
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %2

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted(ptr captures(none) %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %._crit_edge
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 0
  %4 = load i32, ptr %3, align 8
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %4)
  %6 = load ptr, ptr %0, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  store ptr %8, ptr %0, align 8
  br label %9

9:                                                ; preds = %1
  %10 = load ptr, ptr %0, align 8
  %11 = load ptr, ptr @rear, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = icmp ne ptr %10, %13
  br i1 %14, label %._crit_edge, label %.exitStub, !llvm.loop !8

._crit_edge:                                      ; preds = %9
  br label %1, !llvm.loop !8

.exitStub:                                        ; preds = %9
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) uwtable
define internal void @size.extracted(ptr captures(none) %0, ptr captures(none) %1) #8 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %._crit_edge
  %3 = load i32, ptr %0, align 4
  %4 = add nsw i32 %3, 1
  store i32 %4, ptr %0, align 4
  %5 = load ptr, ptr %1, align 8
  %6 = getelementptr inbounds nuw %struct.node, ptr %5, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  store ptr %7, ptr %1, align 8
  br label %8

8:                                                ; preds = %2
  %9 = load ptr, ptr %1, align 8
  %10 = load ptr, ptr @rear, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = icmp ne ptr %9, %12
  br i1 %13, label %._crit_edge, label %.exitStub, !llvm.loop !10

._crit_edge:                                      ; preds = %8
  br label %2, !llvm.loop !10

.exitStub:                                        ; preds = %8
  ret void
}

declare void @acosf(...)

declare void @acos(...)

declare void @acosl(...)

declare void @__addsf3(...)

declare void @__adddf3(...)

declare void @__addxf3(...)

declare void @__addtf3(...)

declare void @asinf(...)

declare void @asin(...)

declare void @asinl(...)

declare void @atan2f(...)

declare void @atan2(...)

declare void @atan2l(...)

declare void @atanf(...)

declare void @atan(...)

declare void @atanl(...)

declare void @__atomic_compare_exchange(...)

declare void @__atomic_compare_exchange_1(...)

declare void @__atomic_compare_exchange_2(...)

declare void @__atomic_compare_exchange_4(...)

declare void @__atomic_compare_exchange_8(...)

declare void @__atomic_compare_exchange_16(...)

declare void @__atomic_exchange(...)

declare void @__atomic_exchange_1(...)

declare void @__atomic_exchange_2(...)

declare void @__atomic_exchange_4(...)

declare void @__atomic_exchange_8(...)

declare void @__atomic_exchange_16(...)

declare void @__atomic_fetch_add_1(...)

declare void @__atomic_fetch_add_2(...)

declare void @__atomic_fetch_add_4(...)

declare void @__atomic_fetch_add_8(...)

declare void @__atomic_fetch_add_16(...)

declare void @__atomic_fetch_and_1(...)

declare void @__atomic_fetch_and_2(...)

declare void @__atomic_fetch_and_4(...)

declare void @__atomic_fetch_and_8(...)

declare void @__atomic_fetch_and_16(...)

declare void @__atomic_fetch_nand_1(...)

declare void @__atomic_fetch_nand_2(...)

declare void @__atomic_fetch_nand_4(...)

declare void @__atomic_fetch_nand_8(...)

declare void @__atomic_fetch_nand_16(...)

declare void @__atomic_fetch_or_1(...)

declare void @__atomic_fetch_or_2(...)

declare void @__atomic_fetch_or_4(...)

declare void @__atomic_fetch_or_8(...)

declare void @__atomic_fetch_or_16(...)

declare void @__atomic_fetch_sub_1(...)

declare void @__atomic_fetch_sub_2(...)

declare void @__atomic_fetch_sub_4(...)

declare void @__atomic_fetch_sub_8(...)

declare void @__atomic_fetch_sub_16(...)

declare void @__atomic_fetch_xor_1(...)

declare void @__atomic_fetch_xor_2(...)

declare void @__atomic_fetch_xor_4(...)

declare void @__atomic_fetch_xor_8(...)

declare void @__atomic_fetch_xor_16(...)

declare void @__atomic_load(...)

declare void @__atomic_load_1(...)

declare void @__atomic_load_2(...)

declare void @__atomic_load_4(...)

declare void @__atomic_load_8(...)

declare void @__atomic_load_16(...)

declare void @__atomic_store(...)

declare void @__atomic_store_1(...)

declare void @__atomic_store_2(...)

declare void @__atomic_store_4(...)

declare void @__atomic_store_8(...)

declare void @__atomic_store_16(...)

declare void @calloc(...)

declare void @cbrtf(...)

declare void @cbrt(...)

declare void @cbrtl(...)

declare void @ceilf(...)

declare void @ceil(...)

declare void @ceill(...)

declare void @__clear_cache(...)

declare void @copysignf(...)

declare void @copysign(...)

declare void @copysignl(...)

declare void @coshf(...)

declare void @cosh(...)

declare void @coshl(...)

declare void @cosf(...)

declare void @cos(...)

declare void @cosl(...)

declare void @__clzsi2(...)

declare void @__clzdi2(...)

declare void @__clzti2(...)

declare void @__popcountsi2(...)

declare void @__popcountdi2(...)

declare void @__popcountti2(...)

declare void @__cxa_end_cleanup(...)

declare void @__llvm_deoptimize(...)

declare void @__divsf3(...)

declare void @__divdf3(...)

declare void @__divxf3(...)

declare void @__divtf3(...)

declare void @exp2f(...)

declare void @exp2(...)

declare void @exp2l(...)

declare void @__exp2f_finite(...)

declare void @__exp2_finite(...)

declare void @__exp2l_finite(...)

declare void @exp10f(...)

declare void @exp10(...)

declare void @exp10l(...)

declare void @expf(...)

declare void @exp(...)

declare void @expl(...)

declare void @__expf_finite(...)

declare void @__exp_finite(...)

declare void @__expl_finite(...)

declare void @fegetenv(...)

declare void @fegetmode(...)

declare void @fesetenv(...)

declare void @fesetmode(...)

declare void @floorf(...)

declare void @floor(...)

declare void @floorl(...)

declare void @fmaximumf(...)

declare void @fmaximum(...)

declare void @fmaximuml(...)

declare void @fmaximum_numf(...)

declare void @fmaximum_num(...)

declare void @fmaximum_numl(...)

declare void @fmaxf(...)

declare void @fmax(...)

declare void @fmaxl(...)

declare void @fmaf(...)

declare void @fma(...)

declare void @fmal(...)

declare void @fminimumf(...)

declare void @fminimum(...)

declare void @fminimuml(...)

declare void @fminimum_numf(...)

declare void @fminimum_num(...)

declare void @fminimum_numl(...)

declare void @fminf(...)

declare void @fmin(...)

declare void @fminl(...)

declare void @__extendbfsf2(...)

declare void @__extendhfsf2(...)

declare void @__extendhfdf2(...)

declare void @__extendhfxf2(...)

declare void @__extendhftf2(...)

declare void @__extendsfdf2(...)

declare void @__extendsftf2(...)

declare void @__extenddftf2(...)

declare void @__extendxftf2(...)

declare void @__truncsfbf2(...)

declare void @__truncsfhf2(...)

declare void @__truncdfbf2(...)

declare void @__truncdfhf2(...)

declare void @__truncdfsf2(...)

declare void @__truncxfbf2(...)

declare void @__truncxfhf2(...)

declare void @__truncxfsf2(...)

declare void @__truncxfdf2(...)

declare void @__trunctfbf2(...)

declare void @__trunctfhf2(...)

declare void @__trunctfsf2(...)

declare void @__trunctfdf2(...)

declare void @__trunctfxf2(...)

declare void @__fixhfsi(...)

declare void @__fixhfdi(...)

declare void @__fixhfti(...)

declare void @__fixsfsi(...)

declare void @__fixsfdi(...)

declare void @__fixsfti(...)

declare void @__fixdfsi(...)

declare void @__fixdfdi(...)

declare void @__fixdfti(...)

declare void @__fixxfsi(...)

declare void @__fixxfdi(...)

declare void @__fixxfti(...)

declare void @__fixtfsi(...)

declare void @__fixtfdi(...)

declare void @__fixtfti(...)

declare void @__fixunshfsi(...)

declare void @__fixunshfdi(...)

declare void @__fixunshfti(...)

declare void @__fixunssfsi(...)

declare void @__fixunssfdi(...)

declare void @__fixunssfti(...)

declare void @__fixunsdfsi(...)

declare void @__fixunsdfdi(...)

declare void @__fixunsdfti(...)

declare void @__fixunsxfsi(...)

declare void @__fixunsxfdi(...)

declare void @__fixunsxfti(...)

declare void @__fixunstfsi(...)

declare void @__fixunstfdi(...)

declare void @__fixunstfti(...)

declare void @frexp(...)

declare void @ldexp(...)

declare void @llrintf(...)

declare void @llrint(...)

declare void @llrintl(...)

declare void @llroundf(...)

declare void @llround(...)

declare void @llroundl(...)

declare void @log2f(...)

declare void @log2(...)

declare void @log2l(...)

declare void @__log2f_finite(...)

declare void @__log2_finite(...)

declare void @__log2l_finite(...)

declare void @log10f(...)

declare void @log10(...)

declare void @log10l(...)

declare void @__log10f_finite(...)

declare void @__log10_finite(...)

declare void @__log10l_finite(...)

declare void @logf(...)

declare void @log(...)

declare void @logl(...)

declare void @__logf_finite(...)

declare void @__log_finite(...)

declare void @__logl_finite(...)

declare void @lrintf(...)

declare void @lrint(...)

declare void @lrintl(...)

declare void @lroundf(...)

declare void @lround(...)

declare void @lroundl(...)

declare void @memcpy(...)

declare void @__llvm_memcpy_element_unordered_atomic_1(...)

declare void @__llvm_memcpy_element_unordered_atomic_2(...)

declare void @__llvm_memcpy_element_unordered_atomic_4(...)

declare void @__llvm_memcpy_element_unordered_atomic_8(...)

declare void @__llvm_memcpy_element_unordered_atomic_16(...)

declare void @memmove(...)

declare void @__llvm_memmove_element_unordered_atomic_1(...)

declare void @__llvm_memmove_element_unordered_atomic_2(...)

declare void @__llvm_memmove_element_unordered_atomic_4(...)

declare void @__llvm_memmove_element_unordered_atomic_8(...)

declare void @__llvm_memmove_element_unordered_atomic_16(...)

declare void @memset(...)

declare void @__llvm_memset_element_unordered_atomic_1(...)

declare void @__llvm_memset_element_unordered_atomic_2(...)

declare void @__llvm_memset_element_unordered_atomic_4(...)

declare void @__llvm_memset_element_unordered_atomic_8(...)

declare void @__llvm_memset_element_unordered_atomic_16(...)

declare void @modff(...)

declare void @modf(...)

declare void @modfl(...)

declare void @__mulosi4(...)

declare void @__mulsf3(...)

declare void @__muldf3(...)

declare void @__mulxf3(...)

declare void @__multf3(...)

declare void @__mulqi3(...)

declare void @__mulhi3(...)

declare void @__mulsi3(...)

declare void @__muldi3(...)

declare void @__multi3(...)

declare void @nearbyintf(...)

declare void @nearbyint(...)

declare void @nearbyintl(...)

declare void @__negsi2(...)

declare void @__negdi2(...)

declare void @__eqsf2(...)

declare void @__eqdf2(...)

declare void @__eqtf2(...)

declare void @__gesf2(...)

declare void @__gedf2(...)

declare void @__getf2(...)

declare void @__gtsf2(...)

declare void @__gtdf2(...)

declare void @__gttf2(...)

declare void @__lesf2(...)

declare void @__ledf2(...)

declare void @__letf2(...)

declare void @__ltsf2(...)

declare void @__ltdf2(...)

declare void @__lttf2(...)

declare void @__powitf2(...)

declare void @powf(...)

declare void @pow(...)

declare void @powl(...)

declare void @__powf_finite(...)

declare void @__pow_finite(...)

declare void @__powl_finite(...)

declare void @fmodf(...)

declare void @fmod(...)

declare void @fmodl(...)

declare void @rintf(...)

declare void @rint(...)

declare void @rintl(...)

declare void @roundevenf(...)

declare void @roundeven(...)

declare void @roundevenl(...)

declare void @roundf(...)

declare void @round(...)

declare void @roundl(...)

declare void @__safestack_pointer_address(...)

declare void @__divqi3(...)

declare void @__divhi3(...)

declare void @__divsi3(...)

declare void @__divdi3(...)

declare void @__divti3(...)

declare void @__ashlhi3(...)

declare void @__ashlsi3(...)

declare void @__ashldi3(...)

declare void @__ashlti3(...)

declare void @sincospif(...)

declare void @sincospi(...)

declare void @sincospil(...)

declare void @sinhf(...)

declare void @sinh(...)

declare void @sinhl(...)

declare void @__floatsihf(...)

declare void @__floatsisf(...)

declare void @__floatsidf(...)

declare void @__floatsixf(...)

declare void @__floatsitf(...)

declare void @__floatdibf(...)

declare void @__floatdihf(...)

declare void @__floatdisf(...)

declare void @__floatdidf(...)

declare void @__floatdixf(...)

declare void @__floatditf(...)

declare void @__floattihf(...)

declare void @__floattisf(...)

declare void @__floattidf(...)

declare void @__floattixf(...)

declare void @__floattitf(...)

declare void @sinf(...)

declare void @sin(...)

declare void @sinl(...)

declare void @sqrtf(...)

declare void @sqrt(...)

declare void @sqrtl(...)

declare void @__ashrhi3(...)

declare void @__ashrsi3(...)

declare void @__ashrdi3(...)

declare void @__ashrti3(...)

declare void @__modqi3(...)

declare void @__modhi3(...)

declare void @__modsi3(...)

declare void @__moddi3(...)

declare void @__modti3(...)

declare void @__lshrhi3(...)

declare void @__lshrsi3(...)

declare void @__lshrdi3(...)

declare void @__lshrti3(...)

declare void @__stack_chk_fail(...)

declare void @__subsf3(...)

declare void @__subdf3(...)

declare void @__subxf3(...)

declare void @__subtf3(...)

declare void @__sync_fetch_and_add_1(...)

declare void @__sync_fetch_and_add_2(...)

declare void @__sync_fetch_and_add_4(...)

declare void @__sync_fetch_and_add_8(...)

declare void @__sync_fetch_and_add_16(...)

declare void @__sync_fetch_and_and_1(...)

declare void @__sync_fetch_and_and_2(...)

declare void @__sync_fetch_and_and_4(...)

declare void @__sync_fetch_and_and_8(...)

declare void @__sync_fetch_and_and_16(...)

declare void @__sync_fetch_and_max_1(...)

declare void @__sync_fetch_and_max_2(...)

declare void @__sync_fetch_and_max_4(...)

declare void @__sync_fetch_and_max_8(...)

declare void @__sync_fetch_and_max_16(...)

declare void @__sync_fetch_and_min_1(...)

declare void @__sync_fetch_and_min_2(...)

declare void @__sync_fetch_and_min_4(...)

declare void @__sync_fetch_and_min_8(...)

declare void @__sync_fetch_and_min_16(...)

declare void @__sync_fetch_and_nand_1(...)

declare void @__sync_fetch_and_nand_2(...)

declare void @__sync_fetch_and_nand_4(...)

declare void @__sync_fetch_and_nand_8(...)

declare void @__sync_fetch_and_nand_16(...)

declare void @__sync_fetch_and_or_1(...)

declare void @__sync_fetch_and_or_2(...)

declare void @__sync_fetch_and_or_4(...)

declare void @__sync_fetch_and_or_8(...)

declare void @__sync_fetch_and_or_16(...)

declare void @__sync_fetch_and_sub_1(...)

declare void @__sync_fetch_and_sub_2(...)

declare void @__sync_fetch_and_sub_4(...)

declare void @__sync_fetch_and_sub_8(...)

declare void @__sync_fetch_and_sub_16(...)

declare void @__sync_fetch_and_umax_1(...)

declare void @__sync_fetch_and_umax_2(...)

declare void @__sync_fetch_and_umax_4(...)

declare void @__sync_fetch_and_umax_8(...)

declare void @__sync_fetch_and_umax_16(...)

declare void @__sync_fetch_and_umin_1(...)

declare void @__sync_fetch_and_umin_2(...)

declare void @__sync_fetch_and_umin_4(...)

declare void @__sync_fetch_and_umin_8(...)

declare void @__sync_fetch_and_umin_16(...)

declare void @__sync_fetch_and_xor_1(...)

declare void @__sync_fetch_and_xor_2(...)

declare void @__sync_fetch_and_xor_4(...)

declare void @__sync_fetch_and_xor_8(...)

declare void @__sync_fetch_and_xor_16(...)

declare void @__sync_lock_test_and_set_1(...)

declare void @__sync_lock_test_and_set_2(...)

declare void @__sync_lock_test_and_set_4(...)

declare void @__sync_lock_test_and_set_8(...)

declare void @__sync_lock_test_and_set_16(...)

declare void @__sync_val_compare_and_swap_1(...)

declare void @__sync_val_compare_and_swap_2(...)

declare void @__sync_val_compare_and_swap_4(...)

declare void @__sync_val_compare_and_swap_8(...)

declare void @__sync_val_compare_and_swap_16(...)

declare void @tanhf(...)

declare void @tanh(...)

declare void @tanhl(...)

declare void @tanf(...)

declare void @tan(...)

declare void @tanl(...)

declare void @truncf(...)

declare void @trunc(...)

declare void @truncl(...)

declare void @__udivqi3(...)

declare void @__udivhi3(...)

declare void @__udivsi3(...)

declare void @__udivdi3(...)

declare void @__udivti3(...)

declare void @__floatunsihf(...)

declare void @__floatunsisf(...)

declare void @__floatunsidf(...)

declare void @__floatunsixf(...)

declare void @__floatunsitf(...)

declare void @__floatundibf(...)

declare void @__floatundihf(...)

declare void @__floatundisf(...)

declare void @__floatundidf(...)

declare void @__floatundixf(...)

declare void @__floatunditf(...)

declare void @__floatuntihf(...)

declare void @__floatuntisf(...)

declare void @__floatuntidf(...)

declare void @__floatuntixf(...)

declare void @__floatuntitf(...)

declare void @__nesf2(...)

declare void @__nedf2(...)

declare void @__netf2(...)

declare void @_Unwind_Resume(...)

declare void @__unordsf2(...)

declare void @__unorddf2(...)

declare void @__unordtf2(...)

declare void @__umodqi3(...)

declare void @__umodhi3(...)

declare void @__umodsi3(...)

declare void @__umoddi3(...)

declare void @__umodti3(...)

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree noinline norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nocallback nofree nosync nounwind willreturn }
attributes #8 = { nofree noinline norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { allocsize(0) }
attributes #10 = { noreturn }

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
