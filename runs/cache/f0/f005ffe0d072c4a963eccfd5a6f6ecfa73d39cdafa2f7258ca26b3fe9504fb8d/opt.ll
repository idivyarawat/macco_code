; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ftmzthzo\input.ll'
source_filename = "benchmarks\\circular-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { i32, ptr }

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

$"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@" = comdat any

$"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@" = comdat any

$"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@" = comdat any

$"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@" = comdat any

$"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display List\0A\00", comdat, align 1
@"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"2.Insert in  empty list\0A\00", comdat, align 1
@"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [27 x i8] c"3.Insert in the beginning\0A\00", comdat, align 1
@"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"4.Insert at the end\0A\00", comdat, align 1
@"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"5.Insert after a node\0A\00", comdat, align 1
@"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"6.Delete a node\0A\00", comdat, align 1
@"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"7.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Element %d not found\0A\00", comdat, align 1
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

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
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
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
  ret i32 %12
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
  store ptr null, ptr %5, align 8
  %6 = call ptr @createList(ptr noundef null)
  store ptr %6, ptr %5, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr %2, ptr %3, ptr %5, ptr %4)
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
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  store ptr null, ptr %3, align 8
  %9 = load i32, ptr %5, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %1
  store ptr null, ptr %2, align 8
  br label %33

12:                                               ; preds = %1
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %14 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %15 = load i32, ptr %6, align 4
  %16 = load ptr, ptr %3, align 8
  %17 = call ptr @insertInEmptyList(ptr noundef %16, i32 noundef %15)
  store ptr %17, ptr %3, align 8
  store i32 2, ptr %4, align 4
  br label %18

18:                                               ; preds = %28, %12
  %19 = load i32, ptr %4, align 4
  %20 = load i32, ptr %5, align 4
  %21 = icmp sle i32 %19, %20
  br i1 %21, label %22, label %31

22:                                               ; preds = %18
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %24 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %25 = load i32, ptr %6, align 4
  %26 = load ptr, ptr %3, align 8
  %27 = call ptr @insertAtEnd(ptr noundef %26, i32 noundef %25)
  store ptr %27, ptr %3, align 8
  br label %28

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, ptr %4, align 4
  br label %18, !llvm.loop !8

31:                                               ; preds = %18
  %32 = load ptr, ptr %3, align 8
  store ptr %32, ptr %2, align 8
  br label %33

33:                                               ; preds = %31, %11
  %34 = load ptr, ptr %2, align 8
  ret ptr %34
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
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %24

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %3, align 8
  br label %10

10:                                               ; preds = %17, %7
  %11 = load ptr, ptr %3, align 8
  %12 = load i32, ptr %11, align 8
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %12)
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds nuw %0, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %3, align 8
  br label %17

17:                                               ; preds = %10
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds nuw %0, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  %21 = icmp ne ptr %16, %20
  br i1 %21, label %10, label %22, !llvm.loop !10

22:                                               ; preds = %17
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %24

24:                                               ; preds = %22, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  store i32 %7, ptr %6, align 8
  %8 = load ptr, ptr %5, align 8
  store ptr %8, ptr %4, align 8
  %9 = getelementptr inbounds nuw %0, ptr %8, i32 0, i32 1
  store ptr %8, ptr %9, align 8
  %10 = load ptr, ptr %4, align 8
  ret ptr %10
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  store i32 %7, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds nuw %0, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds nuw %0, ptr %11, i32 0, i32 1
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %0, ptr %14, i32 0, i32 1
  store ptr %13, ptr %15, align 8
  %16 = load ptr, ptr %4, align 8
  ret ptr %16
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  store i32 %7, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds nuw %0, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds nuw %0, ptr %11, i32 0, i32 1
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %0, ptr %14, i32 0, i32 1
  store ptr %13, ptr %15, align 8
  %16 = load ptr, ptr %5, align 8
  store ptr %16, ptr %4, align 8
  ret ptr %16
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAfter(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %9 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %8, align 8
  br label %11

11:                                               ; preds = %20, %3
  %12 = load ptr, ptr %8, align 8
  %13 = load i32, ptr %12, align 8
  %14 = load i32, ptr %4, align 4
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %17

16:                                               ; preds = %11
  br label %25

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  store ptr %19, ptr %8, align 8
  br label %20

20:                                               ; preds = %17
  %21 = load ptr, ptr %6, align 8
  %22 = getelementptr inbounds nuw %0, ptr %21, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  %24 = icmp ne ptr %19, %23
  br i1 %24, label %11, label %.loopexit, !llvm.loop !11

.loopexit:                                        ; preds = %20
  br label %25

25:                                               ; preds = %.loopexit, %16
  %26 = load ptr, ptr %8, align 8
  %27 = load ptr, ptr %6, align 8
  %28 = getelementptr inbounds nuw %0, ptr %27, i32 0, i32 1
  %29 = load ptr, ptr %28, align 8
  %30 = icmp eq ptr %26, %29
  br i1 %30, label %31, label %37

31:                                               ; preds = %25
  %32 = load i32, ptr %26, align 8
  %33 = load i32, ptr %4, align 4
  %34 = icmp ne i32 %32, %33
  br i1 %34, label %35, label %37

35:                                               ; preds = %31
  %36 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %33)
  br label %54

37:                                               ; preds = %31, %25
  %38 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %38, ptr %7, align 8
  %39 = load i32, ptr %5, align 4
  store i32 %39, ptr %38, align 8
  %40 = load ptr, ptr %8, align 8
  %41 = getelementptr inbounds nuw %0, ptr %40, i32 0, i32 1
  %42 = load ptr, ptr %41, align 8
  %43 = load ptr, ptr %7, align 8
  %44 = getelementptr inbounds nuw %0, ptr %43, i32 0, i32 1
  store ptr %42, ptr %44, align 8
  %45 = load ptr, ptr %7, align 8
  %46 = load ptr, ptr %8, align 8
  %47 = getelementptr inbounds nuw %0, ptr %46, i32 0, i32 1
  store ptr %45, ptr %47, align 8
  %48 = load ptr, ptr %8, align 8
  %49 = load ptr, ptr %6, align 8
  %50 = icmp eq ptr %48, %49
  br i1 %50, label %51, label %53

51:                                               ; preds = %37
  %52 = load ptr, ptr %7, align 8
  store ptr %52, ptr %6, align 8
  br label %53

53:                                               ; preds = %51, %37
  br label %54

54:                                               ; preds = %53, %35
  %55 = load ptr, ptr %6, align 8
  ret ptr %55
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %8 = icmp eq ptr %0, null
  br i1 %8, label %9, label %12

9:                                                ; preds = %2
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %3, align 8
  br label %79

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  %15 = icmp eq ptr %14, %0
  br i1 %15, label %16, label %23

16:                                               ; preds = %12
  %17 = load i32, ptr %0, align 8
  %18 = load i32, ptr %4, align 4
  %19 = icmp eq i32 %17, %18
  br i1 %19, label %20, label %23

20:                                               ; preds = %16
  store ptr %0, ptr %6, align 8
  store ptr null, ptr %5, align 8
  %21 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %21)
  %22 = load ptr, ptr %5, align 8
  store ptr %22, ptr %3, align 8
  br label %79

23:                                               ; preds = %16, %12
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds nuw %0, ptr %24, i32 0, i32 1
  %26 = load ptr, ptr %25, align 8
  %27 = load i32, ptr %26, align 8
  %28 = load i32, ptr %4, align 4
  %29 = icmp eq i32 %27, %28
  br i1 %29, label %30, label %37

30:                                               ; preds = %23
  store ptr %26, ptr %6, align 8
  %31 = getelementptr inbounds nuw %0, ptr %26, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = load ptr, ptr %5, align 8
  %34 = getelementptr inbounds nuw %0, ptr %33, i32 0, i32 1
  store ptr %32, ptr %34, align 8
  %35 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %35)
  %36 = load ptr, ptr %5, align 8
  store ptr %36, ptr %3, align 8
  br label %79

37:                                               ; preds = %23
  store ptr %26, ptr %7, align 8
  br label %38

38:                                               ; preds = %49, %37
  %39 = load ptr, ptr %7, align 8
  %40 = getelementptr inbounds nuw %0, ptr %39, i32 0, i32 1
  %41 = load ptr, ptr %40, align 8
  %42 = load ptr, ptr %5, align 8
  %43 = icmp ne ptr %41, %42
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %38
  %45 = load i32, ptr %41, align 8
  %46 = load i32, ptr %4, align 4
  %47 = icmp eq i32 %45, %46
  br i1 %47, label %48, label %49

48:                                               ; preds = %44
  br label %50

49:                                               ; preds = %44
  store ptr %41, ptr %7, align 8
  br label %38, !llvm.loop !12

.loopexit:                                        ; preds = %38
  br label %50

50:                                               ; preds = %.loopexit, %48
  %51 = load ptr, ptr %7, align 8
  %52 = getelementptr inbounds nuw %0, ptr %51, i32 0, i32 1
  %53 = load ptr, ptr %52, align 8
  %54 = load ptr, ptr %5, align 8
  %55 = icmp ne ptr %53, %54
  br i1 %55, label %56, label %62

56:                                               ; preds = %50
  store ptr %53, ptr %6, align 8
  %57 = getelementptr inbounds nuw %0, ptr %53, i32 0, i32 1
  %58 = load ptr, ptr %57, align 8
  %59 = load ptr, ptr %7, align 8
  %60 = getelementptr inbounds nuw %0, ptr %59, i32 0, i32 1
  store ptr %58, ptr %60, align 8
  %61 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %61)
  br label %77

62:                                               ; preds = %50
  %63 = load i32, ptr %54, align 8
  %64 = load i32, ptr %4, align 4
  %65 = icmp eq i32 %63, %64
  br i1 %65, label %66, label %74

66:                                               ; preds = %62
  store ptr %54, ptr %6, align 8
  %67 = load ptr, ptr %5, align 8
  %68 = getelementptr inbounds nuw %0, ptr %67, i32 0, i32 1
  %69 = load ptr, ptr %68, align 8
  %70 = load ptr, ptr %7, align 8
  %71 = getelementptr inbounds nuw %0, ptr %70, i32 0, i32 1
  store ptr %69, ptr %71, align 8
  %72 = load ptr, ptr %7, align 8
  store ptr %72, ptr %5, align 8
  %73 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %73)
  br label %76

74:                                               ; preds = %62
  %75 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %64)
  br label %76

76:                                               ; preds = %74, %66
  br label %77

77:                                               ; preds = %76, %56
  %78 = load ptr, ptr %5, align 8
  store ptr %78, ptr %3, align 8
  br label %79

79:                                               ; preds = %77, %30, %20, %9
  %80 = load ptr, ptr %3, align 8
  ret ptr %80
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
  %12 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %12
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
  %16 = call ptr @__local_stdio_printf_options()
  %17 = load i64, ptr %16, align 8
  %18 = or i64 %17, 1
  %19 = call i32 @__stdio_common_vsprintf(i64 noundef %18, ptr noundef %0, i64 noundef %15, ptr noundef %14, ptr noundef %13, ptr noundef %12)
  store i32 %19, ptr %11, align 4
  %20 = icmp slt i32 %19, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %5
  br label %23

22:                                               ; preds = %5
  br label %23

23:                                               ; preds = %22, %21
  %24 = phi i32 [ -1, %21 ], [ %19, %22 ]
  ret i32 %24
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @0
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
  %12 = call ptr @__local_stdio_scanf_options()
  %13 = load i64, ptr %12, align 8
  %14 = call i32 @__stdio_common_vfscanf(i64 noundef %13, ptr noundef %0, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @1
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1, ptr %2, ptr %3) #0 {
newFuncRoot:
  br label %4

4:                                                ; preds = %newFuncRoot, %54
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07JDIOBMFB@7?4Quit?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %13 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %0)
  %14 = load i32, ptr %0, align 4
  %15 = icmp eq i32 %14, 7
  br i1 %15, label %.exitStub, label %16

16:                                               ; preds = %4
  switch i32 %14, label %52 [
    i32 1, label %50
    i32 2, label %44
    i32 3, label %38
    i32 4, label %32
    i32 5, label %23
    i32 6, label %17
  ]

17:                                               ; preds = %16
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %20 = load i32, ptr %1, align 4
  %21 = load ptr, ptr %2, align 8
  %22 = call ptr @deleteNode(ptr noundef %21, i32 noundef %20)
  store ptr %22, ptr %2, align 8
  br label %54

23:                                               ; preds = %16
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %27 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %28 = load i32, ptr %3, align 4
  %29 = load i32, ptr %1, align 4
  %30 = load ptr, ptr %2, align 8
  %31 = call ptr @insertAfter(ptr noundef %30, i32 noundef %29, i32 noundef %28)
  store ptr %31, ptr %2, align 8
  br label %54

32:                                               ; preds = %16
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %34 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %35 = load i32, ptr %1, align 4
  %36 = load ptr, ptr %2, align 8
  %37 = call ptr @insertAtEnd(ptr noundef %36, i32 noundef %35)
  store ptr %37, ptr %2, align 8
  br label %54

38:                                               ; preds = %16
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %40 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %41 = load i32, ptr %1, align 4
  %42 = load ptr, ptr %2, align 8
  %43 = call ptr @insertInBeginning(ptr noundef %42, i32 noundef %41)
  store ptr %43, ptr %2, align 8
  br label %54

44:                                               ; preds = %16
  %45 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %46 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %47 = load i32, ptr %1, align 4
  %48 = load ptr, ptr %2, align 8
  %49 = call ptr @insertInEmptyList(ptr noundef %48, i32 noundef %47)
  store ptr %49, ptr %2, align 8
  br label %54

50:                                               ; preds = %16
  %51 = load ptr, ptr %2, align 8
  call void @displayList(ptr noundef %51)
  br label %54

52:                                               ; preds = %16
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %54

54:                                               ; preds = %52, %17, %23, %32, %38, %44, %50
  br label %4

.exitStub:                                        ; preds = %4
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
!1 = !DIFile(filename: "benchmarks\\circular-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
