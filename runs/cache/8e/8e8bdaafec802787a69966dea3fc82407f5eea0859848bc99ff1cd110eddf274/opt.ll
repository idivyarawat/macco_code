; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ywa5um21\input.ll'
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
bb:
  %i1 = alloca i32, align 4
  %i2 = alloca i32, align 4
  call void @initializeQueue()
  br label %codeRepl

codeRepl:                                         ; preds = %bb
  call void @main.bb3(ptr %i1, ptr %i2)
  br label %bb14

bb14:                                             ; preds = %codeRepl
  br label %bb36

bb36:                                             ; preds = %bb14
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %arg, ...) #0 comdat {
bb:
  %i2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %i2)
  %i3 = load ptr, ptr %i2, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 1)
  %i6 = call i32 @_vfprintf_l(ptr noundef %i5, ptr noundef %arg, ptr noundef null, ptr noundef %i3)
  call void @llvm.va_end.p0(ptr %i2)
  ret i32 %i6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %arg, ...) #0 comdat {
bb:
  %i2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %i2)
  %i3 = load ptr, ptr %i2, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %i6 = call i32 @_vfscanf_l(ptr noundef %i5, ptr noundef %arg, ptr noundef null, ptr noundef %i3)
  call void @llvm.va_end.p0(ptr %i2)
  ret i32 %i6
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(i32 noundef %arg) #0 {
bb:
  %i2 = call noalias ptr @malloc(i64 noundef 16) #7
  store i32 %arg, ptr %i2, align 8
  %i7 = icmp eq ptr %i2, null
  br i1 %i7, label %bb8, label %bb10

bb8:                                              ; preds = %bb
  %i9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@")
  br label %bb28

bb10:                                             ; preds = %bb
  %i11 = call i32 @isEmpty()
  %i12 = icmp ne i32 %i11, 0
  br i1 %i12, label %bb13, label %bb18

bb13:                                             ; preds = %bb10
  store ptr %i2, ptr @rear, align 8
  %i17 = getelementptr inbounds nuw %struct.node, ptr %i2, i32 0, i32 1
  store ptr %i2, ptr %i17, align 8
  br label %bb28

bb18:                                             ; preds = %bb10
  %i19 = load ptr, ptr @rear, align 8
  %i20 = getelementptr inbounds nuw %struct.node, ptr %i19, i32 0, i32 1
  %i21 = load ptr, ptr %i20, align 8
  %i23 = getelementptr inbounds nuw %struct.node, ptr %i2, i32 0, i32 1
  store ptr %i21, ptr %i23, align 8
  store ptr %i2, ptr %i20, align 8
  store ptr %i2, ptr @rear, align 8
  br label %bb28

bb28:                                             ; preds = %bb18, %bb13, %bb8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @initializeQueue() #0 {
bb:
  store ptr null, ptr @rear, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isEmpty() #0 {
bb:
  %i = alloca i32, align 4
  %i1 = load ptr, ptr @rear, align 8
  %i2 = icmp eq ptr %i1, null
  br i1 %i2, label %bb3, label %bb4

bb3:                                              ; preds = %bb
  store i32 1, ptr %i, align 4
  br label %bb5

bb4:                                              ; preds = %bb
  store i32 0, ptr %i, align 4
  br label %bb5

bb5:                                              ; preds = %bb4, %bb3
  %i6 = load i32, ptr %i, align 4
  ret i32 %i6
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @Delete() #0 {
bb:
  %i1 = alloca ptr, align 8
  %i2 = call i32 @isEmpty()
  %i3 = icmp ne i32 %i2, 0
  br i1 %i3, label %bb4, label %bb6

bb4:                                              ; preds = %bb
  %i5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@")
  call void @exit(i32 noundef 1) #8
  unreachable

bb6:                                              ; preds = %bb
  %i7 = load ptr, ptr @rear, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 1
  %i9 = load ptr, ptr %i8, align 8
  %i11 = icmp eq ptr %i9, %i7
  br i1 %i11, label %bb12, label %bb14

bb12:                                             ; preds = %bb6
  store ptr %i7, ptr %i1, align 8
  store ptr null, ptr @rear, align 8
  br label %bb23

bb14:                                             ; preds = %bb6
  store ptr %i9, ptr %i1, align 8
  %i19 = getelementptr inbounds nuw %struct.node, ptr %i9, i32 0, i32 1
  %i20 = load ptr, ptr %i19, align 8
  store ptr %i20, ptr %i8, align 8
  br label %bb23

bb23:                                             ; preds = %bb14, %bb12
  %i24 = load ptr, ptr %i1, align 8
  %i26 = load i32, ptr %i24, align 8
  call void @free(ptr noundef %i24)
  ret i32 %i26
}

; Function Attrs: noreturn
declare dso_local void @exit(i32 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @peek() #0 {
bb:
  %i = call i32 @isEmpty()
  %i1 = icmp ne i32 %i, 0
  br i1 %i1, label %bb2, label %bb4

bb2:                                              ; preds = %bb
  %i3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@")
  call void @exit(i32 noundef 1) #8
  unreachable

bb4:                                              ; preds = %bb
  %i5 = load ptr, ptr @rear, align 8
  %i6 = getelementptr inbounds nuw %struct.node, ptr %i5, i32 0, i32 1
  %i7 = load ptr, ptr %i6, align 8
  %i9 = load i32, ptr %i7, align 8
  ret i32 %i9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display() #0 {
bb:
  %i = alloca ptr, align 8
  %i1 = call i32 @isEmpty()
  %i2 = icmp ne i32 %i1, 0
  br i1 %i2, label %bb3, label %bb5

bb3:                                              ; preds = %bb
  %i4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@")
  br label %bb26

bb5:                                              ; preds = %bb
  %i6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@")
  %i7 = load ptr, ptr @rear, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 1
  %i9 = load ptr, ptr %i8, align 8
  store ptr %i9, ptr %i, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %bb5
  call void @display.bb10(ptr %i)
  br label %bb24

bb24:                                             ; preds = %codeRepl
  %i25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %bb26

bb26:                                             ; preds = %bb24, %bb3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @size() #0 {
bb:
  %i12.loc = alloca i32, align 4
  %i = alloca i32, align 4
  %i1 = alloca ptr, align 8
  %i2 = alloca i32, align 4
  store i32 0, ptr %i2, align 4
  %i3 = call i32 @isEmpty()
  %i4 = icmp ne i32 %i3, 0
  br i1 %i4, label %bb5, label %bb6

bb5:                                              ; preds = %bb
  store i32 0, ptr %i, align 4
  br label %bb24

bb6:                                              ; preds = %bb
  %i7 = load ptr, ptr @rear, align 8
  %i8 = getelementptr inbounds nuw %struct.node, ptr %i7, i32 0, i32 1
  %i9 = load ptr, ptr %i8, align 8
  store ptr %i9, ptr %i1, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %bb6
  call void @llvm.lifetime.start.p0(i64 -1, ptr %i12.loc)
  call void @size.bb10(ptr %i2, ptr %i1, ptr %i12.loc)
  %i12.reload = load i32, ptr %i12.loc, align 4
  call void @llvm.lifetime.end.p0(i64 -1, ptr %i12.loc)
  br label %bb22

bb22:                                             ; preds = %codeRepl
  %i12.lcssa = phi i32 [ %i12.reload, %codeRepl ]
  store i32 %i12.lcssa, ptr %i, align 4
  br label %bb24

bb24:                                             ; preds = %bb22, %bb5
  %i25 = load i32, ptr %i, align 4
  ret i32 %i25
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
bb:
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @_vfprintf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr %4, ptr %5) #0 {
bb:
  %i11 = call ptr %4()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 %5(i64 noundef %i12, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %i13
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat {
  %1 = tail call i32 @_vfprintf_l.Tgm(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3, ptr @__local_stdio_printf_options, ptr @__stdio_common_vfprintf) #0
  ret i32 %1
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define internal i32 @_vfscanf_l.Tgm(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr %4, ptr %5) #0 {
bb:
  %i11 = call ptr %4()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 %5(i64 noundef %i12, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %i13
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat {
  %1 = tail call i32 @_vfscanf_l.Tgm(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3, ptr @__local_stdio_scanf_options, ptr @__stdio_common_vfscanf) #0
  ret i32 %1
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
bb:
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: minsize noinline nounwind optsize uwtable
define internal i1 @outlined_ir_func_0(ptr %0) #5 {
newFuncRoot:
  br label %bb10_to_outline

bb10_to_outline:                                  ; preds = %newFuncRoot
  %i15 = load ptr, ptr %0, align 8
  %i16 = getelementptr inbounds nuw %struct.node, ptr %i15, i32 0, i32 1
  %i17 = load ptr, ptr %i16, align 8
  store ptr %i17, ptr %0, align 8
  br label %bb18

bb18:                                             ; preds = %bb10_to_outline
  %i20 = load ptr, ptr @rear, align 8
  %i21 = getelementptr inbounds nuw %struct.node, ptr %i20, i32 0, i32 1
  %i22 = load ptr, ptr %i21, align 8
  %i23 = icmp ne ptr %i17, %i22
  br i1 %i23, label %bb10.exitStub, label %bb24.exitStub, !llvm.loop !8

bb10.exitStub:                                    ; preds = %bb18
  ret i1 true

bb24.exitStub:                                    ; preds = %bb18
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.bb3(ptr %i1, ptr %i2) #0 {
newFuncRoot:
  br label %bb3

bb3:                                              ; preds = %newFuncRoot, %bb34
  %i4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@")
  %i5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@")
  %i6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@")
  %i7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@")
  %i8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@")
  %i9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@")
  %i10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %i11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i1)
  %i12 = load i32, ptr %i1, align 4
  %i13 = icmp eq i32 %i12, 6
  br i1 %i13, label %bb14.exitStub, label %bb15

bb15:                                             ; preds = %bb3
  switch i32 %i12, label %bb32 [
    i32 1, label %bb17
    i32 2, label %bb21
    i32 3, label %bb25
    i32 4, label %bb28
    i32 5, label %bb29
  ]

bb29:                                             ; preds = %bb15
  %i30 = call i32 @size()
  %i31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@", i32 noundef %i30)
  br label %bb34

bb28:                                             ; preds = %bb15
  call void @display()
  br label %bb34

bb25:                                             ; preds = %bb15
  %i26 = call i32 @peek()
  %i27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@", i32 noundef %i26)
  br label %bb34

bb21:                                             ; preds = %bb15
  %i22 = call i32 @Delete()
  store i32 %i22, ptr %i2, align 4
  %i24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@", i32 noundef %i22)
  br label %bb34

bb17:                                             ; preds = %bb15
  %i18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %i19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i2)
  %i20 = load i32, ptr %i2, align 4
  call void @insert(i32 noundef %i20)
  br label %bb34

bb32:                                             ; preds = %bb15
  %i33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %bb34

bb34:                                             ; preds = %bb32, %bb29, %bb28, %bb25, %bb21, %bb17
  %i35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %bb3

bb14.exitStub:                                    ; preds = %bb3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.bb10(ptr %i) #0 {
newFuncRoot:
  br label %bb10

bb10:                                             ; preds = %newFuncRoot, %bb10
  %i11 = load ptr, ptr %i, align 8
  %i13 = load i32, ptr %i11, align 8
  %i14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %i13)
  %targetBlock = call i1 @outlined_ir_func_0(ptr %i)
  br i1 %targetBlock, label %bb10, label %bb24.exitStub

bb24.exitStub:                                    ; preds = %bb10
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @size.bb10(ptr %i2, ptr %i1, ptr %i12.out) #0 {
newFuncRoot:
  br label %bb10

bb10:                                             ; preds = %newFuncRoot, %bb10
  %i11 = load i32, ptr %i2, align 4
  %i12 = add nsw i32 %i11, 1
  store i32 %i12, ptr %i12.out, align 4
  store i32 %i12, ptr %i2, align 4
  %targetBlock = call i1 @outlined_ir_func_0(ptr %i1)
  br i1 %targetBlock, label %bb10, label %bb22.exitStub

bb22.exitStub:                                    ; preds = %bb10
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #6

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { allocsize(0) }
attributes #8 = { noreturn }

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
