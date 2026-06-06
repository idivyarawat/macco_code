; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_j9d7a028\input.ll'
source_filename = "benchmarks\\heap.c"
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

$"??_C@_09IIGJAOID@1?4Insert?6?$AA@" = comdat any

$"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@" = comdat any

$"??_C@_0L@JAILMPPO@3?4Display?6?$AA@" = comdat any

$"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" = comdat any

$"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@" = comdat any

$"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_09IIGJAOID@1?4Insert?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"1.Insert\0A\00", comdat, align 1
@"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"2.Delete root\0A\00", comdat, align 1
@"??_C@_0L@JAILMPPO@3?4Display?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"3.Display\0A\00", comdat, align 1
@"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"4.Exit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the value to be inserted : \00", comdat, align 1
@"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap is empty \0A\00", comdat, align 1
@"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Maximum value is %d\0A\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Heap is empty\0A\00", comdat, align 1
@"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap size = %d\0A\00", comdat, align 1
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
  %9 = load ptr, ptr %6, align 8
  %10 = call i32 @_vsnprintf_l(ptr noundef %9, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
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
  %12 = load ptr, ptr %8, align 8
  %13 = call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %13
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [50 x i32], align 16
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %3, align 4
  %6 = getelementptr inbounds [50 x i32], ptr %2, i64 0, i64 0
  store i32 99999, ptr %6, align 16
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %7

7:                                                ; preds = %40, %0
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09IIGJAOID@1?4Insert?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@JAILMPPO@3?4Display?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %14 = load i32, ptr %4, align 4
  %15 = icmp eq i32 %14, 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 2, i32 0, i64 -1)
  br i1 %15, label %16, label %17

16:                                               ; preds = %7
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 9, i32 0, i64 -1)
  br label %41

17:                                               ; preds = %7
  %18 = load i32, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 10, i32 0, i64 -1)
  br label %NodeBlock3

NodeBlock3:                                       ; preds = %17
  %Pivot4 = icmp slt i32 %18, 2
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 11, i32 0, i64 -1)
  br i1 %Pivot4, label %LeafBlock, label %NodeBlock

NodeBlock:                                        ; preds = %NodeBlock3
  %Pivot = icmp slt i32 %18, 3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 12, i32 0, i64 -1)
  br i1 %Pivot, label %24, label %LeafBlock1

LeafBlock1:                                       ; preds = %NodeBlock
  %SwitchLeaf2 = icmp eq i32 %18, 3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 13, i32 0, i64 -1)
  br i1 %SwitchLeaf2, label %35, label %38

LeafBlock:                                        ; preds = %NodeBlock3
  %SwitchLeaf = icmp eq i32 %18, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 14, i32 0, i64 -1)
  br i1 %SwitchLeaf, label %19, label %38

19:                                               ; preds = %LeafBlock
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@")
  %21 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %22 = getelementptr inbounds [50 x i32], ptr %2, i64 0, i64 0
  %23 = load i32, ptr %5, align 4
  call void @insert(i32 noundef %23, ptr noundef %22, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 15, i32 0, i64 -1)
  br label %40

24:                                               ; preds = %NodeBlock
  %25 = load i32, ptr %3, align 4
  %26 = icmp eq i32 %25, 0
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 19, i32 0, i64 -1)
  br i1 %26, label %27, label %29

27:                                               ; preds = %24
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br label %34

29:                                               ; preds = %24
  %30 = getelementptr inbounds [50 x i32], ptr %2, i64 0, i64 0
  %31 = call i32 @deleteRoot(ptr noundef %30, ptr noundef %3)
  store i32 %31, ptr %5, align 4
  %32 = load i32, ptr %5, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@", i32 noundef %32)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  br label %34

34:                                               ; preds = %29, %27
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 25, i32 0, i64 -1)
  br label %40

35:                                               ; preds = %LeafBlock1
  %36 = load i32, ptr %3, align 4
  %37 = getelementptr inbounds [50 x i32], ptr %2, i64 0, i64 0
  call void @display(ptr noundef %37, i32 noundef %36)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 26, i32 0, i64 -1)
  br label %40

38:                                               ; preds = %LeafBlock1, %LeafBlock
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 28, i32 0, i64 -1)
  br label %40

40:                                               ; preds = %38, %35, %34, %19
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 30, i32 0, i64 -1)
  br label %7

41:                                               ; preds = %16
  %42 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 31, i32 0, i64 -1)
  ret i32 %42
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
define dso_local void @insert(i32 noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %0, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr %7, align 4
  %9 = add nsw i32 %8, 1
  store i32 %9, ptr %7, align 4
  %10 = load i32, ptr %6, align 4
  %11 = load ptr, ptr %5, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = load i32, ptr %12, align 4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds i32, ptr %11, i64 %14
  store i32 %10, ptr %15, align 4
  %16 = load ptr, ptr %4, align 8
  %17 = load i32, ptr %16, align 4
  %18 = load ptr, ptr %5, align 8
  call void @restoreUp(ptr noundef %18, i32 noundef %17)
  call void @llvm.pseudoprobe(i64 -5886161843874963488, i64 1, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @deleteRoot(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds i32, ptr %6, i64 1
  %8 = load i32, ptr %7, align 4
  store i32 %8, ptr %5, align 4
  %9 = load ptr, ptr %4, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = load i32, ptr %10, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i32, ptr %9, i64 %12
  %14 = load i32, ptr %13, align 4
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds i32, ptr %15, i64 1
  store i32 %14, ptr %16, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = load i32, ptr %17, align 4
  %19 = add nsw i32 %18, -1
  store i32 %19, ptr %17, align 4
  %20 = load ptr, ptr %3, align 8
  %21 = load i32, ptr %20, align 4
  %22 = load ptr, ptr %4, align 8
  call void @restoreDown(ptr noundef %22, i32 noundef 1, i32 noundef %21)
  %23 = load i32, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 -7446563455295717569, i64 1, i32 0, i64 -1)
  ret i32 %23
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = icmp eq i32 %6, 0
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 1, i32 0, i64 -1)
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@")
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 2, i32 0, i64 -1)
  br label %29

10:                                               ; preds = %2
  %11 = load i32, ptr %3, align 4
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %11)
  store i32 1, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 4, i32 0, i64 -1)
  br label %13

13:                                               ; preds = %24, %10
  %14 = load i32, ptr %5, align 4
  %15 = load i32, ptr %3, align 4
  %16 = icmp sle i32 %14, %15
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 6, i32 0, i64 -1)
  br i1 %16, label %17, label %27

17:                                               ; preds = %13
  %18 = load ptr, ptr %4, align 8
  %19 = load i32, ptr %5, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds i32, ptr %18, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %22)
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 7, i32 0, i64 -1)
  br label %24

24:                                               ; preds = %17
  %25 = load i32, ptr %5, align 4
  %26 = add nsw i32 %25, 1
  store i32 %26, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 9, i32 0, i64 -1)
  br label %13, !llvm.loop !26

27:                                               ; preds = %13
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 10, i32 0, i64 -1)
  br label %29

29:                                               ; preds = %27, %8
  call void @llvm.pseudoprobe(i64 5619966915797317611, i64 12, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @restoreUp(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr %3, align 4
  %9 = sext i32 %8 to i64
  %10 = getelementptr inbounds i32, ptr %7, i64 %9
  %11 = load i32, ptr %10, align 4
  store i32 %11, ptr %5, align 4
  %12 = load i32, ptr %3, align 4
  %13 = sdiv i32 %12, 2
  store i32 %13, ptr %6, align 4
  call void @llvm.pseudoprobe(i64 -4541796081007901657, i64 1, i32 0, i64 -1)
  br label %14

14:                                               ; preds = %22, %2
  %15 = load ptr, ptr %4, align 8
  %16 = load i32, ptr %6, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i32, ptr %15, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = load i32, ptr %5, align 4
  %21 = icmp slt i32 %19, %20
  call void @llvm.pseudoprobe(i64 -4541796081007901657, i64 2, i32 0, i64 -1)
  br i1 %21, label %22, label %35

22:                                               ; preds = %14
  %23 = load ptr, ptr %4, align 8
  %24 = load i32, ptr %6, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds i32, ptr %23, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = load ptr, ptr %4, align 8
  %29 = load i32, ptr %3, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds i32, ptr %28, i64 %30
  store i32 %27, ptr %31, align 4
  %32 = load i32, ptr %6, align 4
  store i32 %32, ptr %3, align 4
  %33 = load i32, ptr %3, align 4
  %34 = sdiv i32 %33, 2
  store i32 %34, ptr %6, align 4
  call void @llvm.pseudoprobe(i64 -4541796081007901657, i64 3, i32 0, i64 -1)
  br label %14, !llvm.loop !28

35:                                               ; preds = %14
  %36 = load i32, ptr %5, align 4
  %37 = load ptr, ptr %4, align 8
  %38 = load i32, ptr %3, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i32, ptr %37, i64 %39
  store i32 %36, ptr %40, align 4
  call void @llvm.pseudoprobe(i64 -4541796081007901657, i64 4, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @restoreDown(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load i32, ptr %5, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i32, ptr %10, i64 %12
  %14 = load i32, ptr %13, align 4
  store i32 %14, ptr %7, align 4
  %15 = load i32, ptr %5, align 4
  %16 = mul nsw i32 2, %15
  store i32 %16, ptr %8, align 4
  %17 = load i32, ptr %8, align 4
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr %9, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 1, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %80, %3
  %20 = load i32, ptr %9, align 4
  %21 = load i32, ptr %4, align 4
  %22 = icmp sle i32 %20, %21
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 2, i32 0, i64 -1)
  br i1 %22, label %23, label %loop.exit.guard

23:                                               ; preds = %19
  %24 = load i32, ptr %7, align 4
  %25 = load ptr, ptr %6, align 8
  %26 = load i32, ptr %8, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds i32, ptr %25, i64 %27
  %29 = load i32, ptr %28, align 4
  %30 = icmp sge i32 %24, %29
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 3, i32 0, i64 -1)
  br i1 %30, label %31, label %._crit_edge

._crit_edge:                                      ; preds = %23
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 4, i32 0, i64 -1)
  br label %45

31:                                               ; preds = %23
  %32 = load i32, ptr %7, align 4
  %33 = load ptr, ptr %6, align 8
  %34 = load i32, ptr %9, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i32, ptr %33, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = icmp sge i32 %32, %37
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 5, i32 0, i64 -1)
  br i1 %38, label %loop.exit.guard, label %._crit_edge1

._crit_edge1:                                     ; preds = %31
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 6, i32 0, i64 -1)
  br label %45

39:                                               ; preds = %loop.exit.guard
  %40 = load i32, ptr %7, align 4
  %41 = load ptr, ptr %6, align 8
  %42 = load i32, ptr %5, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i32, ptr %41, i64 %43
  store i32 %40, ptr %44, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 7, i32 0, i64 -1)
  br label %114

45:                                               ; preds = %._crit_edge1, %._crit_edge
  %46 = load ptr, ptr %6, align 8
  %47 = load i32, ptr %8, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds i32, ptr %46, i64 %48
  %50 = load i32, ptr %49, align 4
  %51 = load ptr, ptr %6, align 8
  %52 = load i32, ptr %9, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i32, ptr %51, i64 %53
  %55 = load i32, ptr %54, align 4
  %56 = icmp sgt i32 %50, %55
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 8, i32 0, i64 -1)
  br i1 %56, label %57, label %68

57:                                               ; preds = %45
  %58 = load ptr, ptr %6, align 8
  %59 = load i32, ptr %8, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds i32, ptr %58, i64 %60
  %62 = load i32, ptr %61, align 4
  %63 = load ptr, ptr %6, align 8
  %64 = load i32, ptr %5, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds i32, ptr %63, i64 %65
  store i32 %62, ptr %66, align 4
  %67 = load i32, ptr %8, align 4
  store i32 %67, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 9, i32 0, i64 -1)
  br label %79

68:                                               ; preds = %45
  %69 = load ptr, ptr %6, align 8
  %70 = load i32, ptr %9, align 4
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds i32, ptr %69, i64 %71
  %73 = load i32, ptr %72, align 4
  %74 = load ptr, ptr %6, align 8
  %75 = load i32, ptr %5, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i32, ptr %74, i64 %76
  store i32 %73, ptr %77, align 4
  %78 = load i32, ptr %9, align 4
  store i32 %78, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 10, i32 0, i64 -1)
  br label %79

79:                                               ; preds = %68, %57
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 11, i32 0, i64 -1)
  br label %80

80:                                               ; preds = %79
  %81 = load i32, ptr %5, align 4
  %82 = mul nsw i32 2, %81
  store i32 %82, ptr %8, align 4
  %83 = load i32, ptr %8, align 4
  %84 = add nsw i32 %83, 1
  store i32 %84, ptr %9, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 12, i32 0, i64 -1)
  br label %19, !llvm.loop !29

85:                                               ; preds = %loop.exit.guard
  %86 = load i32, ptr %8, align 4
  %87 = load i32, ptr %4, align 4
  %88 = icmp eq i32 %86, %87
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 13, i32 0, i64 -1)
  br i1 %88, label %89, label %._crit_edge2

._crit_edge2:                                     ; preds = %85
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 14, i32 0, i64 -1)
  br label %108

89:                                               ; preds = %85
  %90 = load i32, ptr %7, align 4
  %91 = load ptr, ptr %6, align 8
  %92 = load i32, ptr %8, align 4
  %93 = sext i32 %92 to i64
  %94 = getelementptr inbounds i32, ptr %91, i64 %93
  %95 = load i32, ptr %94, align 4
  %96 = icmp slt i32 %90, %95
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 15, i32 0, i64 -1)
  br i1 %96, label %97, label %._crit_edge3

._crit_edge3:                                     ; preds = %89
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 16, i32 0, i64 -1)
  br label %108

97:                                               ; preds = %89
  %98 = load ptr, ptr %6, align 8
  %99 = load i32, ptr %8, align 4
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds i32, ptr %98, i64 %100
  %102 = load i32, ptr %101, align 4
  %103 = load ptr, ptr %6, align 8
  %104 = load i32, ptr %5, align 4
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds i32, ptr %103, i64 %105
  store i32 %102, ptr %106, align 4
  %107 = load i32, ptr %8, align 4
  store i32 %107, ptr %5, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 17, i32 0, i64 -1)
  br label %108

108:                                              ; preds = %._crit_edge3, %._crit_edge2, %97
  %109 = load i32, ptr %7, align 4
  %110 = load ptr, ptr %6, align 8
  %111 = load i32, ptr %5, align 4
  %112 = sext i32 %111 to i64
  %113 = getelementptr inbounds i32, ptr %110, i64 %112
  store i32 %109, ptr %113, align 4
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 18, i32 0, i64 -1)
  br label %114

114:                                              ; preds = %108, %39
  call void @llvm.pseudoprobe(i64 5750737179966644385, i64 19, i32 0, i64 -1)
  ret void

loop.exit.guard:                                  ; preds = %31, %19
  %Guard. = phi i1 [ true, %19 ], [ false, %31 ]
  br i1 %Guard., label %85, label %39
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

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
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
  ret i32 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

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
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  br i1 %22, label %23, label %24

23:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 4, i32 0, i64 -1)
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  store i32 %25, ptr %.reg2mem, align 4
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 5, i32 0, i64 -1)
  br label %26

26:                                               ; preds = %24, %23
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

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
  %12 = load ptr, ptr %8, align 8
  %13 = call ptr @__local_stdio_printf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfprintf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
  ret i32 %15
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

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
  %12 = load ptr, ptr %8, align 8
  %13 = call ptr @__local_stdio_scanf_options()
  %14 = load i64, ptr %13, align 8
  %15 = call i32 @__stdio_common_vfscanf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %15
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #3

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\heap.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!12 = !{i64 -2624081020897602054, i64 3941028974686405, !"main"}
!13 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!14 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!15 = !{i64 -5886161843874963488, i64 281479271677951, !"insert"}
!16 = !{i64 -7446563455295717569, i64 281479271677951, !"deleteRoot"}
!17 = !{i64 5619966915797317611, i64 1126057393596086, !"display"}
!18 = !{i64 -4541796081007901657, i64 72162575688, !"restoreUp"}
!19 = !{i64 5750737179966644385, i64 414118678348, !"restoreDown"}
!20 = !{i64 4600520502581911801, i64 281479271677951, !"_vsprintf_l"}
!21 = !{i64 1897431810639763529, i64 563021840832870, !"_vsnprintf_l"}
!22 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!23 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!24 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!25 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!29, !27}
