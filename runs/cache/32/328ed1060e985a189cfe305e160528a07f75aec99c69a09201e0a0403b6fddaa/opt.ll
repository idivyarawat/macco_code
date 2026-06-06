; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_8bd2h8uw\input.ll'
source_filename = "benchmarks\\deque.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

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

$"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@" = comdat any

$"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@" = comdat any

$"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@" = comdat any

$"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@" = comdat any

$"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@" = comdat any

$"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@" = comdat any

$"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" = comdat any

$"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = comdat any

$"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = comdat any

$"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"1.Insert at the front end\0A\00", comdat, align 1
@"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [26 x i8] c"2.Insert at the rear end\0A\00", comdat, align 1
@"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"3.Delete from front end\0A\00", comdat, align 1
@"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"4.Delete from rear end\0A\00", comdat, align 1
@"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@" = linkonce_odr dso_local unnamed_addr constant [33 x i8] c"5.Display all elements of deque\0A\00", comdat, align 1
@"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"6.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Element deleted from front end is : %d\0A\00", comdat, align 1
@"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@" = linkonce_odr dso_local unnamed_addr constant [39 x i8] c"Element deleted from rear end is : %d\0A\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@front = dso_local global i32 0, align 4
@rear = dso_local global i32 0, align 4
@"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue Overflow\0A\00", comdat, align 1
@a = dso_local global [10 x i32] zeroinitializer, align 16
@"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Queue Underflow\0A\00", comdat, align 1
@"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue is empty\0A\00", comdat, align 1
@"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"Queue is : \0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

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
  call void @llvm.pseudoprobe(i64 -2178657047614540164, i64 1, i32 0, i64 -1)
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
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
  ret i32 %9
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
  call void @llvm.pseudoprobe(i64 1240600777177905098, i64 1, i32 0, i64 -1)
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
  %12 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %12
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @initializeQueue()
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr %2, ptr %3)
  br label %4

4:                                                ; preds = %codeRepl
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 12, i32 0, i64 -1)
  br label %5

5:                                                ; preds = %4
  %6 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 33, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertFront(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = call i32 @isFull()
  %4 = icmp ne i32 %3, 0
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 1, i32 0, i64 -1)
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@")
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 3, i32 0, i64 -1)
  br label %22

7:                                                ; preds = %1
  %8 = load i32, ptr @front, align 4
  %9 = icmp eq i32 %8, -1
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 5, i32 0, i64 -1)
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  store i32 0, ptr @front, align 4
  store i32 0, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 6, i32 0, i64 -1)
  br label %17

11:                                               ; preds = %7
  %12 = icmp eq i32 %8, 0
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 7, i32 0, i64 -1)
  br i1 %12, label %13, label %14

13:                                               ; preds = %11
  store i32 9, ptr @front, align 4
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 8, i32 0, i64 -1)
  br label %16

14:                                               ; preds = %11
  %15 = sub nsw i32 %8, 1
  store i32 %15, ptr @front, align 4
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 9, i32 0, i64 -1)
  br label %16

16:                                               ; preds = %14, %13
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 10, i32 0, i64 -1)
  br label %17

17:                                               ; preds = %16, %10
  %18 = load i32, ptr %2, align 4
  %19 = load i32, ptr @front, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %20
  store i32 %18, ptr %21, align 4
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 11, i32 0, i64 -1)
  br label %22

22:                                               ; preds = %17, %5
  call void @llvm.pseudoprobe(i64 683435724535365663, i64 12, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertRear(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = call i32 @isFull()
  %4 = icmp ne i32 %3, 0
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 1, i32 0, i64 -1)
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@")
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 3, i32 0, i64 -1)
  br label %22

7:                                                ; preds = %1
  %8 = load i32, ptr @front, align 4
  %9 = icmp eq i32 %8, -1
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 5, i32 0, i64 -1)
  br i1 %9, label %10, label %._crit_edge

._crit_edge:                                      ; preds = %7
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 6, i32 0, i64 -1)
  br label %11

10:                                               ; preds = %7
  store i32 0, ptr @front, align 4
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 7, i32 0, i64 -1)
  br label %11

11:                                               ; preds = %._crit_edge, %10
  %12 = load i32, ptr @rear, align 4
  %13 = icmp eq i32 %12, 9
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 8, i32 0, i64 -1)
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  store i32 0, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 9, i32 0, i64 -1)
  br label %17

15:                                               ; preds = %11
  %16 = add nsw i32 %12, 1
  store i32 %16, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 10, i32 0, i64 -1)
  br label %17

17:                                               ; preds = %15, %14
  %18 = load i32, ptr %2, align 4
  %19 = load i32, ptr @rear, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %20
  store i32 %18, ptr %21, align 4
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 11, i32 0, i64 -1)
  br label %22

22:                                               ; preds = %17, %5
  call void @llvm.pseudoprobe(i64 -6054164372433808057, i64 12, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeQueue() #0 {
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 3299605067396721534, i64 1, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @deleteFront() #0 {
  %1 = alloca i32, align 4
  %2 = call i32 @isEmpty()
  %3 = icmp ne i32 %2, 0
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #5
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 3, i32 0, i64 -1)
  unreachable

6:                                                ; preds = %0
  %7 = load i32, ptr @front, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4
  store i32 %10, ptr %1, align 4
  %11 = load i32, ptr @front, align 4
  %12 = load i32, ptr @rear, align 4
  %13 = icmp eq i32 %11, %12
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 6, i32 0, i64 -1)
  br i1 %13, label %14, label %15

14:                                               ; preds = %6
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 7, i32 0, i64 -1)
  br label %21

15:                                               ; preds = %6
  %16 = icmp eq i32 %11, 9
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 8, i32 0, i64 -1)
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  store i32 0, ptr @front, align 4
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 9, i32 0, i64 -1)
  br label %20

18:                                               ; preds = %15
  %19 = add nsw i32 %11, 1
  store i32 %19, ptr @front, align 4
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 10, i32 0, i64 -1)
  br label %20

20:                                               ; preds = %18, %17
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 11, i32 0, i64 -1)
  br label %21

21:                                               ; preds = %20, %14
  %22 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 7461797368796251411, i64 12, i32 0, i64 -1)
  ret i32 %22
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @deleteRear() #0 {
  %1 = alloca i32, align 4
  %2 = call i32 @isEmpty()
  %3 = icmp ne i32 %2, 0
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  call void @exit(i32 noundef 1) #5
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 3, i32 0, i64 -1)
  unreachable

6:                                                ; preds = %0
  %7 = load i32, ptr @rear, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4
  store i32 %10, ptr %1, align 4
  %11 = load i32, ptr @front, align 4
  %12 = load i32, ptr @rear, align 4
  %13 = icmp eq i32 %11, %12
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 6, i32 0, i64 -1)
  br i1 %13, label %14, label %15

14:                                               ; preds = %6
  store i32 -1, ptr @front, align 4
  store i32 -1, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 7, i32 0, i64 -1)
  br label %21

15:                                               ; preds = %6
  %16 = icmp eq i32 %12, 0
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 8, i32 0, i64 -1)
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  store i32 9, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 9, i32 0, i64 -1)
  br label %20

18:                                               ; preds = %15
  %19 = sub nsw i32 %12, 1
  store i32 %19, ptr @rear, align 4
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 10, i32 0, i64 -1)
  br label %20

20:                                               ; preds = %18, %17
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 11, i32 0, i64 -1)
  br label %21

21:                                               ; preds = %20, %14
  %22 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 8842964642262142296, i64 12, i32 0, i64 -1)
  ret i32 %22
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isFull() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @front, align 4
  %3 = icmp eq i32 %2, 0
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %._crit_edge

._crit_edge:                                      ; preds = %0
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 2, i32 0, i64 -1)
  br label %7

4:                                                ; preds = %0
  %5 = load i32, ptr @rear, align 4
  %6 = icmp eq i32 %5, 9
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 3, i32 0, i64 -1)
  br i1 %6, label %._crit_edge1, label %._crit_edge2

._crit_edge2:                                     ; preds = %4
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 4, i32 0, i64 -1)
  br label %7

._crit_edge1:                                     ; preds = %4
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 5, i32 0, i64 -1)
  br label %12

7:                                                ; preds = %._crit_edge2, %._crit_edge
  %8 = load i32, ptr @front, align 4
  %9 = load i32, ptr @rear, align 4
  %10 = add nsw i32 %9, 1
  %11 = icmp eq i32 %8, %10
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 6, i32 0, i64 -1)
  br i1 %11, label %._crit_edge3, label %13

._crit_edge3:                                     ; preds = %7
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 7, i32 0, i64 -1)
  br label %12

12:                                               ; preds = %._crit_edge3, %._crit_edge1
  store i32 1, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 8, i32 0, i64 -1)
  br label %14

13:                                               ; preds = %7
  store i32 0, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 9, i32 0, i64 -1)
  br label %14

14:                                               ; preds = %13, %12
  %15 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -6518130797079484569, i64 10, i32 0, i64 -1)
  ret i32 %15
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @front, align 4
  %3 = icmp eq i32 %2, -1
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %5

4:                                                ; preds = %0
  store i32 1, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 2, i32 0, i64 -1)
  br label %6

5:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 3, i32 0, i64 -1)
  br label %6

6:                                                ; preds = %5, %4
  %7 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -702527689381045705, i64 4, i32 0, i64 -1)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display() #0 {
  %1 = alloca i32, align 4
  %2 = call i32 @isEmpty()
  %3 = icmp ne i32 %2, 0
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 1, i32 0, i64 -1)
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@")
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 3, i32 0, i64 -1)
  br label %19

6:                                                ; preds = %0
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@")
  %8 = load i32, ptr @front, align 4
  store i32 %8, ptr %1, align 4
  %9 = load i32, ptr @front, align 4
  %10 = load i32, ptr @rear, align 4
  %11 = icmp sle i32 %9, %10
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 5, i32 0, i64 -1)
  br i1 %11, label %12, label %14

12:                                               ; preds = %6
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 7, i32 0, i64 -1)
  br label %codeRepl

codeRepl:                                         ; preds = %12
  call void @display.extracted(ptr %1)
  br label %13

13:                                               ; preds = %codeRepl
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 11, i32 0, i64 -1)
  br label %17

14:                                               ; preds = %6
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 12, i32 0, i64 -1)
  br label %codeRepl2

codeRepl2:                                        ; preds = %14
  call void @display.extracted.2(ptr %1)
  br label %15

15:                                               ; preds = %codeRepl2
  store i32 0, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 16, i32 0, i64 -1)
  br label %codeRepl1

codeRepl1:                                        ; preds = %15
  call void @display.extracted.1(ptr %1)
  br label %16

16:                                               ; preds = %codeRepl1
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 20, i32 0, i64 -1)
  br label %17

17:                                               ; preds = %16, %13
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 21, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %17, %4
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 23, i32 0, i64 -1)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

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
  %12 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
  ret i32 %12
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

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
  %16 = call ptr @__local_stdio_printf_options()
  %17 = load i64, ptr %16, align 8
  %18 = or i64 %17, 1
  %19 = call i32 @__stdio_common_vsprintf(i64 noundef %18, ptr noundef %0, i64 noundef %15, ptr noundef %14, ptr noundef %13, ptr noundef %12)
  store i32 %19, ptr %11, align 4
  %20 = icmp slt i32 %19, 0
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  br i1 %20, label %21, label %22

21:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 4, i32 0, i64 -1)
  br label %23

22:                                               ; preds = %5
  store i32 %19, ptr %.reg2mem, align 4
  store i32 %19, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 5, i32 0, i64 -1)
  br label %23

23:                                               ; preds = %22, %21
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %31
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@")
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@")
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@")
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %0)
  %11 = load i32, ptr %0, align 4
  %12 = icmp eq i32 %11, 6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br i1 %12, label %.exitStub, label %13

13:                                               ; preds = %2
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 13, i32 0, i64 -1)
  switch i32 %11, label %29 [
    i32 1, label %25
    i32 2, label %21
    i32 3, label %18
    i32 4, label %15
    i32 5, label %14
  ]

14:                                               ; preds = %13
  call void @display()
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 28, i32 0, i64 -1)
  br label %31

15:                                               ; preds = %13
  %16 = call i32 @deleteRear()
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@", i32 noundef %16)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 25, i32 0, i64 -1)
  br label %31

18:                                               ; preds = %13
  %19 = call i32 @deleteFront()
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@", i32 noundef %19)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  br label %31

21:                                               ; preds = %13
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %23 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %24 = load i32, ptr %1, align 4
  call void @insertRear(i32 noundef %24)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 18, i32 0, i64 -1)
  br label %31

25:                                               ; preds = %13
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %27 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %28 = load i32, ptr %1, align 4
  call void @insertFront(i32 noundef %28)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 14, i32 0, i64 -1)
  br label %31

29:                                               ; preds = %13
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 30, i32 0, i64 -1)
  br label %31

31:                                               ; preds = %29, %14, %15, %18, %21, %25
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 32, i32 0, i64 -1)
  br label %2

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
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 8, i32 0, i64 -1)
  br i1 %4, label %5, label %.exitStub

5:                                                ; preds = %1
  %6 = add nsw i32 %2, 1
  store i32 %6, ptr %0, align 4
  %7 = sext i32 %2 to i64
  %8 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %9)
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 9, i32 0, i64 -1)
  br label %1, !llvm.loop !29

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
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 17, i32 0, i64 -1)
  br i1 %4, label %5, label %.exitStub

5:                                                ; preds = %1
  %6 = add nsw i32 %2, 1
  store i32 %6, ptr %0, align 4
  %7 = sext i32 %2 to i64
  %8 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %9)
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 18, i32 0, i64 -1)
  br label %1, !llvm.loop !31

.exitStub:                                        ; preds = %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted.2(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %4
  %2 = load i32, ptr %0, align 4
  %3 = icmp sle i32 %2, 9
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 13, i32 0, i64 -1)
  br i1 %3, label %4, label %.exitStub

4:                                                ; preds = %1
  %5 = add nsw i32 %2, 1
  store i32 %5, ptr %0, align 4
  %6 = sext i32 %2 to i64
  %7 = getelementptr inbounds [10 x i32], ptr @a, i64 0, i64 %6
  %8 = load i32, ptr %7, align 4
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %8)
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 14, i32 0, i64 -1)
  br label %1, !llvm.loop !32

.exitStub:                                        ; preds = %1
  ret void
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #5 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\deque.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2178657047614540164, i64 281479271677951, !"sprintf"}
!9 = !{i64 -6033521565664902890, i64 281479271677951, !"vsprintf"}
!10 = !{i64 1240600777177905098, i64 281479271677951, !"_snprintf"}
!11 = !{i64 5230459023540845933, i64 281479271677951, !"_vsnprintf"}
!12 = !{i64 -2624081020897602054, i64 5911268121363480, !"main"}
!13 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!14 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!15 = !{i64 683435724535365663, i64 563157159528587, !"insertFront"}
!16 = !{i64 -6054164372433808057, i64 563159394145020, !"insertRear"}
!17 = !{i64 3299605067396721534, i64 4294967295, !"initializeQueue"}
!18 = !{i64 7461797368796251411, i64 844599169879454, !"deleteFront"}
!19 = !{i64 8842964642262142296, i64 844599169879454, !"deleteRear"}
!20 = !{i64 -6518130797079484569, i64 208404082205, !"isFull"}
!21 = !{i64 -702527689381045705, i64 72617220756, !"isEmpty"}
!22 = !{i64 5619966915797317611, i64 1970670770025759, !"display"}
!23 = !{i64 4600520502581911801, i64 281479271677951, !"_vsprintf_l"}
!24 = !{i64 1897431810639763529, i64 563021840832870, !"_vsnprintf_l"}
!25 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!26 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!27 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!28 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!29 = distinct !{!29, !30}
!30 = !{!"llvm.loop.mustprogress"}
!31 = distinct !{!31, !30}
!32 = distinct !{!32, !30}
