; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_r3z28ao9\input.ll'
source_filename = "benchmarks\\queue-using-linked-list.c"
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

$"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = comdat any

$"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = comdat any

$"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_02PHMGELLB@?6?6?$AA@" = comdat any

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
@front = dso_local global ptr null, align 8
@rear = dso_local global ptr null, align 8
@"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Memory not available\0A\00", comdat, align 1
@"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Queue Underflow\0A\00", comdat, align 1
@"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue is empty\0A\00", comdat, align 1
@"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"Queue is :\0A\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_02PHMGELLB@?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0A\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @initializeQueue()
  br label %4

4:                                                ; preds = %33, %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@")
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %12 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %13 = load i32, ptr %2, align 4
  %14 = icmp eq i32 %13, 6
  br i1 %14, label %15, label %16

15:                                               ; preds = %4
  br label %35

16:                                               ; preds = %4
  switch i32 %13, label %31 [
    i32 1, label %17
    i32 2, label %21
    i32 3, label %24
    i32 4, label %27
    i32 5, label %28
  ]

17:                                               ; preds = %16
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %20 = load i32, ptr %3, align 4
  call void @insert(i32 noundef %20)
  br label %33

21:                                               ; preds = %16
  %22 = call i32 @Delete()
  store i32 %22, ptr %3, align 4
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %22)
  br label %33

24:                                               ; preds = %16
  %25 = call i32 @peek()
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@", i32 noundef %25)
  br label %33

27:                                               ; preds = %16
  call void @display()
  br label %33

28:                                               ; preds = %16
  %29 = call i32 @size()
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@", i32 noundef %29)
  br label %33

31:                                               ; preds = %16
  %32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %33

33:                                               ; preds = %31, %28, %27, %24, %21, %17
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %4

35:                                               ; preds = %15
  %36 = load i32, ptr %1, align 4
  ret i32 %36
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
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  %4 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %4, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@")
  br label %22

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4
  store i32 %9, ptr %4, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr @front, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %16

14:                                               ; preds = %8
  %15 = load ptr, ptr %3, align 8
  store ptr %15, ptr @front, align 8
  br label %20

16:                                               ; preds = %8
  %17 = load ptr, ptr %3, align 8
  %18 = load ptr, ptr @rear, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  store ptr %17, ptr %19, align 8
  br label %20

20:                                               ; preds = %16, %14
  %21 = load ptr, ptr %3, align 8
  store ptr %21, ptr @rear, align 8
  br label %22

22:                                               ; preds = %20, %6
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeQueue() #0 {
  store ptr null, ptr @front, align 8
  store ptr null, ptr @rear, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @size() #0 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
  %3 = load ptr, ptr @front, align 8
  store ptr %3, ptr %2, align 8
  br label %4

4:                                                ; preds = %7, %0
  %5 = load ptr, ptr %2, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %13

7:                                                ; preds = %4
  %8 = load i32, ptr %1, align 4
  %9 = add nsw i32 %8, 1
  store i32 %9, ptr %1, align 4
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  store ptr %12, ptr %2, align 8
  br label %4, !llvm.loop !8

13:                                               ; preds = %4
  %14 = load i32, ptr %1, align 4
  ret i32 %14
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @Delete() #0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = call i32 @isEmpty()
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %0
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

7:                                                ; preds = %0
  %8 = load ptr, ptr @front, align 8
  store ptr %8, ptr %1, align 8
  %9 = load i32, ptr %8, align 8
  store i32 %9, ptr %2, align 4
  %10 = load ptr, ptr @front, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  store ptr %12, ptr @front, align 8
  %13 = load ptr, ptr %1, align 8
  call void @free(ptr noundef %13)
  %14 = load i32, ptr %2, align 4
  ret i32 %14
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
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #6
  unreachable

5:                                                ; preds = %0
  %6 = load ptr, ptr @front, align 8
  %7 = load i32, ptr %6, align 8
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load ptr, ptr @front, align 8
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

; Function Attrs: noinline nounwind uwtable
define dso_local void @display() #0 {
  %1 = alloca ptr, align 8
  %2 = load ptr, ptr @front, align 8
  store ptr %2, ptr %1, align 8
  %3 = call i32 @isEmpty()
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %0
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@")
  br label %20

7:                                                ; preds = %0
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@")
  br label %9

9:                                                ; preds = %12, %7
  %10 = load ptr, ptr %1, align 8
  %11 = icmp ne ptr %10, null
  br i1 %11, label %12, label %18

12:                                               ; preds = %9
  %13 = load i32, ptr %10, align 8
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %13)
  %15 = load ptr, ptr %1, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 1
  %17 = load ptr, ptr %16, align 8
  store ptr %17, ptr %1, align 8
  br label %9, !llvm.loop !10

18:                                               ; preds = %9
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %20

20:                                               ; preds = %18, %5
  ret void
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

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { allocsize(0) }
attributes #6 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\queue-using-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
