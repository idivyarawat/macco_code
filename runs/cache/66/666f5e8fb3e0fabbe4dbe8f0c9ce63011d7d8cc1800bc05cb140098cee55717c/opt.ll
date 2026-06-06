; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_pw65rr8d\input.ll'
source_filename = "benchmarks\\circular-queue.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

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

$"??_C@_0BJ@NKNEOJDN@Element?5deleted?5is?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BP@JCKAFBAA@Element?5at?5the?5front?5is?5?5?3?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" = comdat any

$"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = comdat any

$"??_C@_0BH@PEPBONJB@front?5?$DN?5?$CFd?0?5rear?5?$DN?5?$CFd?6?$AA@" = comdat any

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
@"??_C@_0BJ@NKNEOJDN@Element?5deleted?5is?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element deleted is : %d\0A\00", comdat, align 1
@"??_C@_0BP@JCKAFBAA@Element?5at?5the?5front?5is?5?5?3?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Element at the front is  : %d\0A\00", comdat, align 1
@"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Size of queue is %d\0A\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@rear = dso_local global i32 0, align 4
@front = dso_local global i32 0, align 4
@"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue Overflow\0A\00", comdat, align 1
@a = dso_local global [5 x i32] zeroinitializer, align 16
@"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Queue Underflow\0A\00", comdat, align 1
@"??_C@_0BH@PEPBONJB@front?5?$DN?5?$CFd?0?5rear?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"front = %d, rear = %d\0A\00", comdat, align 1
@"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue is empty\0A\00", comdat, align 1
@"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [12 x i8] c"Queue is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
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
  store i32 %0, ptr %2, align 4
  %3 = call i32 @isFull()
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %5, label %7, !structurizecfg.uniform !8

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@")
  br label %22, !structurizecfg.uniform !8

7:                                                ; preds = %1
  %8 = load i32, ptr @front, align 4
  %9 = icmp eq i32 %8, -1
  br i1 %9, label %10, label %11, !structurizecfg.uniform !8

10:                                               ; preds = %7
  store i32 0, ptr @front, align 4
  br label %11, !structurizecfg.uniform !8

11:                                               ; preds = %10, %7
  %12 = load i32, ptr @rear, align 4
  %13 = icmp eq i32 %12, 4
  br i1 %13, label %14, label %15, !structurizecfg.uniform !8

14:                                               ; preds = %11
  store i32 0, ptr @rear, align 4
  br label %17, !structurizecfg.uniform !8

15:                                               ; preds = %11
  %16 = add nsw i32 %12, 1
  store i32 %16, ptr @rear, align 4
  br label %17, !structurizecfg.uniform !8

17:                                               ; preds = %15, %14
  %18 = load i32, ptr %2, align 4
  %19 = load i32, ptr @rear, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %20
  store i32 %18, ptr %21, align 4
  br label %22, !structurizecfg.uniform !8

22:                                               ; preds = %17, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeQueue() #0 {
  store i32 -1, ptr @rear, align 4
  store i32 -1, ptr @front, align 4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @front, align 4
  %3 = icmp eq i32 %2, -1
  br i1 %3, label %4, label %5, !structurizecfg.uniform !8

4:                                                ; preds = %0
  store i32 1, ptr %1, align 4
  br label %6, !structurizecfg.uniform !8

5:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %6, !structurizecfg.uniform !8

6:                                                ; preds = %5, %4
  %7 = load i32, ptr %1, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isFull() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @front, align 4
  %3 = icmp eq i32 %2, 0
  %4 = load i32, ptr @rear, align 4
  br i1 %3, label %5, label %7, !structurizecfg.uniform !8

5:                                                ; preds = %0
  %6 = icmp eq i32 %4, 4
  br i1 %6, label %11, label %7, !structurizecfg.uniform !8

7:                                                ; preds = %5, %0
  %8 = load i32, ptr @front, align 4
  %9 = add nsw i32 %4, 1
  %10 = icmp eq i32 %8, %9
  br i1 %10, label %11, label %12, !structurizecfg.uniform !8

11:                                               ; preds = %7, %5
  store i32 1, ptr %1, align 4
  br label %13, !structurizecfg.uniform !8

12:                                               ; preds = %7
  store i32 0, ptr %1, align 4
  br label %13, !structurizecfg.uniform !8

13:                                               ; preds = %12, %11
  %14 = load i32, ptr %1, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @Delete() #0 {
  %1 = alloca i32, align 4
  %2 = call i32 @isEmpty()
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #4
  unreachable

6:                                                ; preds = %0
  %7 = load i32, ptr @front, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4
  store i32 %10, ptr %1, align 4
  %11 = load i32, ptr @front, align 4
  %12 = load i32, ptr @rear, align 4
  %13 = icmp eq i32 %11, %12
  br i1 %13, label %14, label %15, !structurizecfg.uniform !8

14:                                               ; preds = %6
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  br label %21, !structurizecfg.uniform !8

15:                                               ; preds = %6
  %16 = icmp eq i32 %11, 4
  br i1 %16, label %17, label %18, !structurizecfg.uniform !8

17:                                               ; preds = %15
  store i32 0, ptr @front, align 4
  br label %20, !structurizecfg.uniform !8

18:                                               ; preds = %15
  %19 = add nsw i32 %11, 1
  store i32 %19, ptr @front, align 4
  br label %20, !structurizecfg.uniform !8

20:                                               ; preds = %18, %17
  br label %21, !structurizecfg.uniform !8

21:                                               ; preds = %20, %14
  %22 = load i32, ptr %1, align 4
  ret i32 %22
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @peek() #0 {
  %1 = call i32 @isEmpty()
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #4
  unreachable

5:                                                ; preds = %0
  %6 = load i32, ptr @front, align 4
  %7 = sext i32 %6 to i64
  %8 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @rear, align 4
  %3 = load i32, ptr @front, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@PEPBONJB@front?5?$DN?5?$CFd?0?5rear?5?$DN?5?$CFd?6?$AA@", i32 noundef %3, i32 noundef %2)
  %5 = call i32 @isEmpty()
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %7, label %9, !structurizecfg.uniform !8

7:                                                ; preds = %0
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@")
  br label %22, !structurizecfg.uniform !8

9:                                                ; preds = %0
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@")
  %11 = load i32, ptr @front, align 4
  store i32 %11, ptr %1, align 4
  %12 = load i32, ptr @front, align 4
  %13 = load i32, ptr @rear, align 4
  %14 = icmp sle i32 %12, %13
  br i1 %14, label %15, label %17, !structurizecfg.uniform !8

15:                                               ; preds = %9
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %15
  call void @display.extracted(ptr %1)
  br label %16

16:                                               ; preds = %codeRepl
  br label %20, !structurizecfg.uniform !8

17:                                               ; preds = %9
  br label %codeRepl2, !structurizecfg.uniform !8

codeRepl2:                                        ; preds = %17
  call void @display.extracted.2(ptr %1)
  br label %18

18:                                               ; preds = %codeRepl2
  store i32 0, ptr %1, align 4
  br label %codeRepl1, !structurizecfg.uniform !8

codeRepl1:                                        ; preds = %18
  call void @display.extracted.1(ptr %1)
  br label %19

19:                                               ; preds = %codeRepl1
  br label %20, !structurizecfg.uniform !8

20:                                               ; preds = %19, %16
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %22, !structurizecfg.uniform !8

22:                                               ; preds = %20, %7
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @size() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call i32 @isEmpty()
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %6, label %7, !structurizecfg.uniform !8

6:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %23, !structurizecfg.uniform !8

7:                                                ; preds = %0
  %8 = call i32 @isFull()
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %11, !structurizecfg.uniform !8

10:                                               ; preds = %7
  store i32 5, ptr %1, align 4
  br label %23, !structurizecfg.uniform !8

11:                                               ; preds = %7
  %12 = load i32, ptr @front, align 4
  store i32 %12, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %13 = load i32, ptr @front, align 4
  %14 = load i32, ptr @rear, align 4
  %15 = icmp sle i32 %13, %14
  br i1 %15, label %16, label %18, !structurizecfg.uniform !8

16:                                               ; preds = %11
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %16
  call void @size.extracted(ptr %2, ptr %3)
  br label %17

17:                                               ; preds = %codeRepl
  br label %21, !structurizecfg.uniform !8

18:                                               ; preds = %11
  br label %codeRepl2, !structurizecfg.uniform !8

codeRepl2:                                        ; preds = %18
  call void @size.extracted.4(ptr %2, ptr %3)
  br label %19

19:                                               ; preds = %codeRepl2
  store i32 0, ptr %2, align 4
  br label %codeRepl1, !structurizecfg.uniform !8

codeRepl1:                                        ; preds = %19
  call void @size.extracted.3(ptr %2, ptr %3)
  br label %20

20:                                               ; preds = %codeRepl1
  br label %21, !structurizecfg.uniform !8

21:                                               ; preds = %20, %17
  %22 = load i32, ptr %3, align 4
  store i32 %22, ptr %1, align 4
  br label %23, !structurizecfg.uniform !8

23:                                               ; preds = %21, %10, %6
  %24 = load i32, ptr %1, align 4
  ret i32 %24
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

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
  %12 = call ptr @__local_stdio_printf_options()
  %13 = load i64, ptr %12, align 8
  %14 = call i32 @__stdio_common_vfprintf(i64 noundef %13, ptr noundef %0, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %14
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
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
  %12 = call ptr @__local_stdio_scanf_options()
  %13 = load i64, ptr %12, align 8
  %14 = call i32 @__stdio_common_vfscanf(i64 noundef %13, ptr noundef %0, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %14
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
  br i1 %12, label %.exitStub, label %13, !structurizecfg.uniform !8

13:                                               ; preds = %2
  switch i32 %11, label %28 [
    i32 1, label %24
    i32 2, label %21
    i32 3, label %18
    i32 4, label %17
    i32 5, label %14
  ], !structurizecfg.uniform !8

14:                                               ; preds = %13
  %15 = call i32 @size()
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@", i32 noundef %15)
  br label %30, !structurizecfg.uniform !8

17:                                               ; preds = %13
  call void @display()
  br label %30, !structurizecfg.uniform !8

18:                                               ; preds = %13
  %19 = call i32 @peek()
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@JCKAFBAA@Element?5at?5the?5front?5is?5?5?3?5?$CFd?6?$AA@", i32 noundef %19)
  br label %30, !structurizecfg.uniform !8

21:                                               ; preds = %13
  %22 = call i32 @Delete()
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@NKNEOJDN@Element?5deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %22)
  br label %30, !structurizecfg.uniform !8

24:                                               ; preds = %13
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %27 = load i32, ptr %1, align 4
  call void @insert(i32 noundef %27)
  br label %30, !structurizecfg.uniform !8

28:                                               ; preds = %13
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %30, !structurizecfg.uniform !8

30:                                               ; preds = %28, %14, %17, %18, %21, %24
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %2, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %5
  %2 = load i32, ptr %0, align 4
  %3 = load i32, ptr @rear, align 4
  %4 = icmp sle i32 %2, %3
  br i1 %4, label %5, label %.exitStub, !structurizecfg.uniform !8

5:                                                ; preds = %1
  %6 = add nsw i32 %2, 1
  store i32 %6, ptr %0, align 4
  %7 = sext i32 %2 to i64
  %8 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %9)
  br label %1, !llvm.loop !9, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted.1(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %5
  %2 = load i32, ptr %0, align 4
  %3 = load i32, ptr @rear, align 4
  %4 = icmp sle i32 %2, %3
  br i1 %4, label %5, label %.exitStub, !structurizecfg.uniform !8

5:                                                ; preds = %1
  %6 = add nsw i32 %2, 1
  store i32 %6, ptr %0, align 4
  %7 = sext i32 %2 to i64
  %8 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %9)
  br label %1, !llvm.loop !11, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted.2(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %4
  %2 = load i32, ptr %0, align 4
  %3 = icmp sle i32 %2, 4
  br i1 %3, label %4, label %.exitStub, !structurizecfg.uniform !8

4:                                                ; preds = %1
  %5 = add nsw i32 %2, 1
  store i32 %5, ptr %0, align 4
  %6 = sext i32 %2 to i64
  %7 = getelementptr inbounds [5 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %8)
  br label %1, !llvm.loop !12, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @size.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %6
  %3 = load i32, ptr %0, align 4
  %4 = load i32, ptr @rear, align 4
  %5 = icmp sle i32 %3, %4
  br i1 %5, label %6, label %.exitStub, !structurizecfg.uniform !8

6:                                                ; preds = %2
  %7 = load i32, ptr %1, align 4
  %8 = add nsw i32 %7, 1
  store i32 %8, ptr %1, align 4
  %9 = load i32, ptr %0, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr %0, align 4
  br label %2, !llvm.loop !13, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @size.extracted.3(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %6
  %3 = load i32, ptr %0, align 4
  %4 = load i32, ptr @rear, align 4
  %5 = icmp sle i32 %3, %4
  br i1 %5, label %6, label %.exitStub, !structurizecfg.uniform !8

6:                                                ; preds = %2
  %7 = load i32, ptr %1, align 4
  %8 = add nsw i32 %7, 1
  store i32 %8, ptr %1, align 4
  %9 = load i32, ptr %0, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr %0, align 4
  br label %2, !llvm.loop !14, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @size.extracted.4(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %5
  %3 = load i32, ptr %0, align 4
  %4 = icmp sle i32 %3, 4
  br i1 %4, label %5, label %.exitStub, !structurizecfg.uniform !8

5:                                                ; preds = %2
  %6 = load i32, ptr %1, align 4
  %7 = add nsw i32 %6, 1
  store i32 %7, ptr %1, align 4
  %8 = load i32, ptr %0, align 4
  %9 = add nsw i32 %8, 1
  store i32 %9, ptr %0, align 4
  br label %2, !llvm.loop !15, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %2
  ret void
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\circular-queue.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
!13 = distinct !{!13, !10}
!14 = distinct !{!14, !10}
!15 = distinct !{!15, !10}
