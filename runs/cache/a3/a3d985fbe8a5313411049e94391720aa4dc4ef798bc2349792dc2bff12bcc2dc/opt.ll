; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_7_e5ncz_\input.ll'
source_filename = "benchmarks\\linked-list.c"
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

$"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = comdat any

$"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@" = comdat any

$"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@" = comdat any

$"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@" = comdat any

$"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@" = comdat any

$"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@" = comdat any

$"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@" = comdat any

$"??_C@_07EKKOAOPN@8?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_02PHMGELLB@?6?6?$AA@" = comdat any

$"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@" = comdat any

$"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@" = comdat any

$"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = comdat any

$"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@" = comdat any

$"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display List\0A\00", comdat, align 1
@"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@" = linkonce_odr dso_local unnamed_addr constant [33 x i8] c"2.Display List in reverse order\0A\00", comdat, align 1
@"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"3.Count nodes\0A\00", comdat, align 1
@"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"4.Sum of elements of the list\0A\00", comdat, align 1
@"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"5.Search for an element\0A\00", comdat, align 1
@"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@" = linkonce_odr dso_local unnamed_addr constant [33 x i8] c"6.Insert at the end of the list\0A\00", comdat, align 1
@"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"7.Delete the last node of the list\0A\00", comdat, align 1
@"??_C@_07EKKOAOPN@8?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"8.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_02PHMGELLB@?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0A\0A\00", comdat, align 1
@"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Number of nodes=%d\0A\0A\00", comdat, align 1
@"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"Sum of elements = %d\0A\0A\00", comdat, align 1
@"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be searched : \00", comdat, align 1
@"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"%d present in list\0A\0A\00", comdat, align 1
@"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"%d not present in the list\0A\0A\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Last node deleted......\0A\00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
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
  call void @llvm.va_start.p0(ptr nonnull %6)
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = call i32 @_vsprintf_l(ptr noundef %9, ptr noundef %8, ptr noundef null, ptr noundef %7)
  store i32 %10, ptr %5, align 4
  call void @llvm.va_end.p0(ptr nonnull %6)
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
  call void @llvm.va_start.p0(ptr nonnull %8)
  %9 = load ptr, ptr %8, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = load i64, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call i32 @_vsnprintf(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef %9)
  store i32 %13, ptr %7, align 4
  call void @llvm.va_end.p0(ptr nonnull %8)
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
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store ptr null, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = call ptr @createList(ptr noundef %5)
  store ptr %6, ptr %2, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr nonnull %3, ptr nonnull %2, ptr nonnull %4)
  br label %7

7:                                                ; preds = %codeRepl
  br label %8

8:                                                ; preds = %7
  %9 = load i32, ptr %1, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %9 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  store i32 1, ptr %3, align 4
  br label %10

10:                                               ; preds = %33, %1
  %11 = load i32, ptr %3, align 4
  %12 = load i32, ptr %4, align 4
  %13 = icmp sle i32 %11, %12
  br i1 %13, label %14, label %36

14:                                               ; preds = %10
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %16 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %5)
  %17 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %17, ptr %7, align 8
  %18 = load i32, ptr %5, align 4
  %19 = load ptr, ptr %7, align 8
  store i32 %18, ptr %19, align 8
  %20 = load ptr, ptr %7, align 8
  %21 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 1
  store ptr null, ptr %21, align 8
  %22 = load ptr, ptr %2, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %26

24:                                               ; preds = %14
  %25 = load ptr, ptr %7, align 8
  store ptr %25, ptr %2, align 8
  br label %32

26:                                               ; preds = %14
  %27 = load ptr, ptr %2, align 8
  store ptr %27, ptr %6, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %26
  call void @createList.extracted(ptr nonnull %6)
  br label %28

28:                                               ; preds = %codeRepl
  %29 = load ptr, ptr %7, align 8
  %30 = load ptr, ptr %6, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  store ptr %29, ptr %31, align 8
  br label %32

32:                                               ; preds = %28, %24
  br label %33

33:                                               ; preds = %32
  %34 = load i32, ptr %3, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, ptr %3, align 4
  br label %10, !llvm.loop !8

36:                                               ; preds = %10
  %37 = load ptr, ptr %2, align 8
  ret ptr %37
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 1)
  %8 = call i32 @_vfprintf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr nonnull %4)
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 0)
  %8 = call i32 @_vfscanf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr nonnull %4)
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %13

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = load i32, ptr %7, align 8
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %8)
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  call void @displayList(ptr noundef %12)
  br label %13

13:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayListR(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %13

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  call void @displayListR(ptr noundef %9)
  %10 = load ptr, ptr %2, align 8
  %11 = load i32, ptr %10, align 8
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %11)
  br label %13

13:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @countNodes(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %13

7:                                                ; preds = %1
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = call i32 @countNodes(ptr noundef %10)
  %12 = add nsw i32 1, %11
  store i32 %12, ptr %2, align 4
  br label %13

13:                                               ; preds = %7, %6
  %14 = load i32, ptr %2, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @sum(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %15

7:                                                ; preds = %1
  %8 = load ptr, ptr %3, align 8
  %9 = load i32, ptr %8, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = call i32 @sum(ptr noundef %12)
  %14 = add nsw i32 %9, %13
  store i32 %14, ptr %2, align 4
  br label %15

15:                                               ; preds = %7, %6
  %16 = load i32, ptr %2, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @search(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  store i32 0, ptr %3, align 4
  br label %21

9:                                                ; preds = %2
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %10, align 8
  %12 = load i32, ptr %4, align 4
  %13 = icmp eq i32 %11, %12
  br i1 %13, label %14, label %15

14:                                               ; preds = %9
  store i32 1, ptr %3, align 4
  br label %21

15:                                               ; preds = %9
  %16 = load i32, ptr %4, align 4
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  %20 = call i32 @search(ptr noundef %19, i32 noundef %16)
  store i32 %20, ptr %3, align 4
  br label %21

21:                                               ; preds = %15, %14, %8
  %22 = load i32, ptr %3, align 4
  ret i32 %22
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertLast(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %16

9:                                                ; preds = %2
  %10 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %10, ptr %6, align 8
  %11 = load i32, ptr %4, align 4
  %12 = load ptr, ptr %6, align 8
  store i32 %11, ptr %12, align 8
  %13 = load ptr, ptr %6, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  store ptr null, ptr %14, align 8
  %15 = load ptr, ptr %6, align 8
  store ptr %15, ptr %3, align 8
  br label %25

16:                                               ; preds = %2
  %17 = load i32, ptr %4, align 4
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  %21 = call ptr @insertLast(ptr noundef %20, i32 noundef %17)
  %22 = load ptr, ptr %5, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  store ptr %21, ptr %23, align 8
  %24 = load ptr, ptr %5, align 8
  store ptr %24, ptr %3, align 8
  br label %25

25:                                               ; preds = %16, %9
  %26 = load ptr, ptr %3, align 8
  ret ptr %26
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @delLast(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %4, i32 0, i32 1
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %10

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  call void @free(ptr noundef %9)
  store ptr null, ptr %2, align 8
  br label %18

10:                                               ; preds = %1
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = call ptr @delLast(ptr noundef %13)
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 1
  store ptr %14, ptr %16, align 8
  %17 = load ptr, ptr %3, align 8
  store ptr %17, ptr %2, align 8
  br label %18

18:                                               ; preds = %10, %8
  %19 = load ptr, ptr %2, align 8
  ret ptr %19
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

declare dso_local void @free(ptr noundef) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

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
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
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
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  br label %26

26:                                               ; preds = %24, %23
  %27 = phi i32 [ -1, %23 ], [ %25, %24 ]
  ret i32 %27
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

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
  ret i32 %15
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

3:                                                ; preds = %newFuncRoot, %59
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@")
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07EKKOAOPN@8?4Quit?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %0)
  %14 = load i32, ptr %0, align 4
  %15 = icmp ne i32 %14, 8
  br i1 %15, label %16, label %.exitStub

16:                                               ; preds = %3
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %18 = load i32, ptr %0, align 4
  switch i32 %18, label %57 [
    i32 1, label %54
    i32 2, label %51
    i32 3, label %47
    i32 4, label %43
    i32 5, label %29
    i32 6, label %23
    i32 7, label %19
  ]

19:                                               ; preds = %16
  %20 = load ptr, ptr %1, align 8
  %21 = call ptr @delLast(ptr noundef %20)
  store ptr %21, ptr %1, align 8
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@")
  br label %59

23:                                               ; preds = %16
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %26 = load i32, ptr %2, align 4
  %27 = load ptr, ptr %1, align 8
  %28 = call ptr @insertLast(ptr noundef %27, i32 noundef %26)
  store ptr %28, ptr %1, align 8
  br label %59

29:                                               ; preds = %16
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@")
  %31 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %32 = load i32, ptr %2, align 4
  %33 = load ptr, ptr %1, align 8
  %34 = call i32 @search(ptr noundef %33, i32 noundef %32)
  %35 = icmp eq i32 %34, 1
  br i1 %35, label %39, label %36

36:                                               ; preds = %29
  %37 = load i32, ptr %2, align 4
  %38 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@", i32 noundef %37)
  br label %42

39:                                               ; preds = %29
  %40 = load i32, ptr %2, align 4
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@", i32 noundef %40)
  br label %42

42:                                               ; preds = %36, %39
  br label %59

43:                                               ; preds = %16
  %44 = load ptr, ptr %1, align 8
  %45 = call i32 @sum(ptr noundef %44)
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@", i32 noundef %45)
  br label %59

47:                                               ; preds = %16
  %48 = load ptr, ptr %1, align 8
  %49 = call i32 @countNodes(ptr noundef %48)
  %50 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@", i32 noundef %49)
  br label %59

51:                                               ; preds = %16
  %52 = load ptr, ptr %1, align 8
  call void @displayListR(ptr noundef %52)
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %59

54:                                               ; preds = %16
  %55 = load ptr, ptr %1, align 8
  call void @displayList(ptr noundef %55)
  %56 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %59

57:                                               ; preds = %16
  %58 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %59

59:                                               ; preds = %57, %19, %23, %42, %43, %47, %51, %54
  br label %3

.exitStub:                                        ; preds = %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @createList.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %6
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 1
  %4 = load ptr, ptr %3, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %1
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %0, align 8
  br label %1, !llvm.loop !10

.exitStub:                                        ; preds = %1
  ret void
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
