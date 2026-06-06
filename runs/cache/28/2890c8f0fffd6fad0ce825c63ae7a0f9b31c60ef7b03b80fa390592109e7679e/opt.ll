; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_e8g3pyas\input.ll'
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
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 0, ptr %1, align 4
  store ptr null, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = call ptr @createList(ptr noundef %5)
  store ptr %6, ptr %2, align 8
  br label %7

7:                                                ; preds = %64, %0
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07EKKOAOPN@8?4Quit?6?$AA@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %17 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %18 = load i32, ptr %3, align 4
  %19 = icmp eq i32 %18, 8
  br i1 %19, label %20, label %21

20:                                               ; preds = %7
  br label %65

21:                                               ; preds = %7
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %23 = load i32, ptr %3, align 4
  switch i32 %23, label %62 [
    i32 1, label %24
    i32 2, label %27
    i32 3, label %30
    i32 4, label %34
    i32 5, label %38
    i32 6, label %52
    i32 7, label %58
  ]

24:                                               ; preds = %21
  %25 = load ptr, ptr %2, align 8
  call void @displayList(ptr noundef %25)
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %64

27:                                               ; preds = %21
  %28 = load ptr, ptr %2, align 8
  call void @displayListR(ptr noundef %28)
  %29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %64

30:                                               ; preds = %21
  %31 = load ptr, ptr %2, align 8
  %32 = call i32 @countNodes(ptr noundef %31)
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@", i32 noundef %32)
  br label %64

34:                                               ; preds = %21
  %35 = load ptr, ptr %2, align 8
  %36 = call i32 @sum(ptr noundef %35)
  %37 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@", i32 noundef %36)
  br label %64

38:                                               ; preds = %21
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@")
  %40 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %41 = load i32, ptr %4, align 4
  %42 = load ptr, ptr %2, align 8
  %43 = call i32 @search(ptr noundef %42, i32 noundef %41)
  %44 = icmp eq i32 %43, 1
  br i1 %44, label %45, label %48

45:                                               ; preds = %38
  %46 = load i32, ptr %4, align 4
  %47 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@", i32 noundef %46)
  br label %51

48:                                               ; preds = %38
  %49 = load i32, ptr %4, align 4
  %50 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@", i32 noundef %49)
  br label %51

51:                                               ; preds = %48, %45
  br label %64

52:                                               ; preds = %21
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %54 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %55 = load i32, ptr %4, align 4
  %56 = load ptr, ptr %2, align 8
  %57 = call ptr @insertLast(ptr noundef %56, i32 noundef %55)
  store ptr %57, ptr %2, align 8
  br label %64

58:                                               ; preds = %21
  %59 = load ptr, ptr %2, align 8
  %60 = call ptr @delLast(ptr noundef %59)
  store ptr %60, ptr %2, align 8
  %61 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@")
  br label %64

62:                                               ; preds = %21
  %63 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %64

64:                                               ; preds = %62, %58, %52, %51, %34, %30, %27, %24
  br label %7

65:                                               ; preds = %20
  %66 = load i32, ptr %1, align 4
  ret i32 %66
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %9 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  store i32 1, ptr %3, align 4
  br label %10

10:                                               ; preds = %43, %1
  %11 = load i32, ptr %3, align 4
  %12 = load i32, ptr %4, align 4
  %13 = icmp sle i32 %11, %12
  br i1 %13, label %14, label %46

14:                                               ; preds = %10
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %16 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %5)
  %17 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %17, ptr %7, align 8
  %18 = load i32, ptr %5, align 4
  %19 = load ptr, ptr %7, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 0
  store i32 %18, ptr %20, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = getelementptr inbounds nuw %struct.node, ptr %21, i32 0, i32 1
  store ptr null, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %27

25:                                               ; preds = %14
  %26 = load ptr, ptr %7, align 8
  store ptr %26, ptr %2, align 8
  br label %42

27:                                               ; preds = %14
  %28 = load ptr, ptr %2, align 8
  store ptr %28, ptr %6, align 8
  br label %29

29:                                               ; preds = %34, %27
  %30 = load ptr, ptr %6, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = icmp ne ptr %32, null
  br i1 %33, label %34, label %38

34:                                               ; preds = %29
  %35 = load ptr, ptr %6, align 8
  %36 = getelementptr inbounds nuw %struct.node, ptr %35, i32 0, i32 1
  %37 = load ptr, ptr %36, align 8
  store ptr %37, ptr %6, align 8
  br label %29, !llvm.loop !8

38:                                               ; preds = %29
  %39 = load ptr, ptr %7, align 8
  %40 = load ptr, ptr %6, align 8
  %41 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 1
  store ptr %39, ptr %41, align 8
  br label %42

42:                                               ; preds = %38, %25
  br label %43

43:                                               ; preds = %42
  %44 = load i32, ptr %3, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %3, align 4
  br label %10, !llvm.loop !10

46:                                               ; preds = %10
  %47 = load ptr, ptr %2, align 8
  ret ptr %47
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
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %14

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 0
  %9 = load i32, ptr %8, align 8
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %9)
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  call void @displayList(ptr noundef %13)
  br label %14

14:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayListR(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %14

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  call void @displayListR(ptr noundef %9)
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  %12 = load i32, ptr %11, align 8
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %12)
  br label %14

14:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @countNodes(ptr noundef %0) #1 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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

; Function Attrs: nofree noinline nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @sum(ptr noundef %0) #1 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %16

7:                                                ; preds = %1
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  %10 = load i32, ptr %9, align 8
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = call i32 @sum(ptr noundef %13)
  %15 = add nsw i32 %10, %14
  store i32 %15, ptr %2, align 4
  br label %16

16:                                               ; preds = %7, %6
  %17 = load i32, ptr %2, align 4
  ret i32 %17
}

; Function Attrs: nofree noinline nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @search(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  store i32 0, ptr %3, align 4
  br label %22

9:                                                ; preds = %2
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  %12 = load i32, ptr %11, align 8
  %13 = load i32, ptr %4, align 4
  %14 = icmp eq i32 %12, %13
  br i1 %14, label %15, label %16

15:                                               ; preds = %9
  store i32 1, ptr %3, align 4
  br label %22

16:                                               ; preds = %9
  %17 = load i32, ptr %4, align 4
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  %21 = call i32 @search(ptr noundef %20, i32 noundef %17)
  store i32 %21, ptr %3, align 4
  br label %22

22:                                               ; preds = %16, %15, %8
  %23 = load i32, ptr %3, align 4
  ret i32 %23
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertLast(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %17

9:                                                ; preds = %2
  %10 = call noalias ptr @malloc(i64 noundef 16) #5
  store ptr %10, ptr %6, align 8
  %11 = load i32, ptr %4, align 4
  %12 = load ptr, ptr %6, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 0
  store i32 %11, ptr %13, align 8
  %14 = load ptr, ptr %6, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 1
  store ptr null, ptr %15, align 8
  %16 = load ptr, ptr %6, align 8
  store ptr %16, ptr %3, align 8
  br label %26

17:                                               ; preds = %2
  %18 = load i32, ptr %4, align 4
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  %22 = call ptr @insertLast(ptr noundef %21, i32 noundef %18)
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 1
  store ptr %22, ptr %24, align 8
  %25 = load ptr, ptr %5, align 8
  store ptr %25, ptr %3, align 8
  br label %26

26:                                               ; preds = %17, %9
  %27 = load ptr, ptr %3, align 8
  ret ptr %27
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @delLast(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %"reg2mem alloca point" = bitcast i32 0 to i32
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
declare dso_local noalias ptr @malloc(i64 noundef) #2

declare dso_local void @free(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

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
declare void @llvm.va_end.p0(ptr) #4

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

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #3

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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  %"reg2mem alloca point" = bitcast i32 0 to i32
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { allocsize(0) }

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
