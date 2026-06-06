; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_zg3qt3nh\input.ll'
source_filename = "benchmarks\\doubly-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i32, ptr }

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

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = comdat any

$"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@" = comdat any

$"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@" = comdat any

$"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@" = comdat any

$"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@" = comdat any

$"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@" = comdat any

$"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@" = comdat any

$"??_C@_07IGAEAOGD@9?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display List\0A\00", comdat, align 1
@"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [24 x i8] c"2.Insert in empty list\0A\00", comdat, align 1
@"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"3.Insert a node in beginning of the list\0A\00", comdat, align 1
@"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"4.Insert a node at the end of the list\0A\00", comdat, align 1
@"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"5.Insert a node after a specified node\0A\00", comdat, align 1
@"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"6.Insert a node before a specified node\0A\00", comdat, align 1
@"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"7.Delete a node\0A\00", comdat, align 1
@"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"8.Reverse the list\0A\00", comdat, align 1
@"??_C@_07IGAEAOGD@9?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"9.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"List is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Element %d not found\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %3)
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %4)
  call void @llvm.va_end.p0(ptr %3)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  ret i32 %4
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %5)
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %6
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call ptr @createList(ptr noundef null)
  br label %5

5:                                                ; preds = %62, %0
  %.0 = phi ptr [ %4, %0 ], [ %.1, %62 ]
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IGAEAOGD@9?4Quit?6?$AA@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %17 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %18 = load i32, ptr %1, align 4
  %19 = icmp ne i32 %18, 9
  br i1 %19, label %21, label %20

20:                                               ; preds = %5
  br label %63

21:                                               ; preds = %5
  %22 = load i32, ptr %1, align 4
  switch i32 %22, label %60 [
    i32 1, label %23
    i32 2, label %24
    i32 3, label %29
    i32 4, label %34
    i32 5, label %38
    i32 6, label %45
    i32 7, label %53
    i32 8, label %58
  ]

23:                                               ; preds = %21
  call void @displayList(ptr noundef %.0)
  br label %62

24:                                               ; preds = %21
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %27 = load i32, ptr %2, align 4
  %28 = call ptr @insertInEmptyList(ptr noundef %.0, i32 noundef %27)
  br label %62

29:                                               ; preds = %21
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %31 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %32 = load i32, ptr %2, align 4
  %33 = call ptr @insertInBeginning(ptr noundef %.0, i32 noundef %32)
  br label %62

34:                                               ; preds = %21
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %36 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %37 = load i32, ptr %2, align 4
  call void @insertAtEnd(ptr noundef %.0, i32 noundef %37)
  br label %62

38:                                               ; preds = %21
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %40 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %42 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %43 = load i32, ptr %3, align 4
  %44 = load i32, ptr %2, align 4
  call void @insertAfter(ptr noundef %.0, i32 noundef %44, i32 noundef %43)
  br label %62

45:                                               ; preds = %21
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %47 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %48 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %49 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %50 = load i32, ptr %3, align 4
  %51 = load i32, ptr %2, align 4
  %52 = call ptr @insertBefore(ptr noundef %.0, i32 noundef %51, i32 noundef %50)
  br label %62

53:                                               ; preds = %21
  %54 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %55 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %56 = load i32, ptr %2, align 4
  %57 = call ptr @deleteNode(ptr noundef %.0, i32 noundef %56)
  br label %62

58:                                               ; preds = %21
  %59 = call ptr @reverseList(ptr noundef %.0)
  br label %62

60:                                               ; preds = %21
  %61 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %62

62:                                               ; preds = %60, %58, %53, %45, %38, %34, %29, %24, %23
  %.1 = phi ptr [ %.0, %60 ], [ %.0, %23 ], [ %28, %24 ], [ %33, %29 ], [ %.0, %34 ], [ %.0, %38 ], [ %52, %45 ], [ %57, %53 ], [ %59, %58 ]
  br label %5

63:                                               ; preds = %20
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  br label %24

9:                                                ; preds = %1
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %12 = load i32, ptr %3, align 4
  %13 = call ptr @insertInEmptyList(ptr noundef null, i32 noundef %12)
  br label %14

14:                                               ; preds = %21, %9
  %.01 = phi i32 [ 2, %9 ], [ %22, %21 ]
  %15 = load i32, ptr %2, align 4
  %16 = icmp sle i32 %.01, %15
  br i1 %16, label %17, label %23

17:                                               ; preds = %14
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %20 = load i32, ptr %3, align 4
  call void @insertAtEnd(ptr noundef %13, i32 noundef %20)
  br label %21

21:                                               ; preds = %17
  %22 = add nsw i32 %.01, 1
  br label %14, !llvm.loop !8

23:                                               ; preds = %14
  br label %24

24:                                               ; preds = %23, %8
  %.0 = phi ptr [ null, %8 ], [ %13, %23 ]
  ret ptr %.0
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
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %17

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@")
  br label %7

7:                                                ; preds = %9, %5
  %.0 = phi ptr [ %0, %5 ], [ %14, %9 ]
  %8 = icmp ne ptr %.0, null
  br i1 %8, label %9, label %15

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %11 = load i32, ptr %10, align 8
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %11)
  %13 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  br label %7, !llvm.loop !10

15:                                               ; preds = %7
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %17

17:                                               ; preds = %15, %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 24) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store i32 %1, ptr %4, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store ptr null, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 2
  store ptr null, ptr %6, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 24) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store i32 %1, ptr %4, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store ptr null, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 2
  store ptr %0, ptr %6, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 0
  store ptr %3, ptr %7, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 24) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store i32 %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %9, %2
  %.0 = phi ptr [ %0, %2 ], [ %11, %9 ]
  %6 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 2
  %7 = load ptr, ptr %6, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %12

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 2
  %11 = load ptr, ptr %10, align 8
  br label %5, !llvm.loop !11

12:                                               ; preds = %5
  %.0.lcssa = phi ptr [ %.0, %5 ]
  %13 = getelementptr inbounds nuw %struct.node, ptr %.0.lcssa, i32 0, i32 2
  store ptr %3, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 2
  store ptr null, ptr %14, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store ptr %.0.lcssa, ptr %15, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAfter(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = call noalias ptr @malloc(i64 noundef 24) #4
  %5 = getelementptr inbounds nuw %struct.node, ptr %4, i32 0, i32 1
  store i32 %1, ptr %5, align 8
  br label %6

6:                                                ; preds = %13, %3
  %.0 = phi ptr [ %0, %3 ], [ %15, %13 ]
  %7 = icmp ne ptr %.0, null
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %6
  %9 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 1
  %10 = load i32, ptr %9, align 8
  %11 = icmp ne i32 %10, %2
  br i1 %11, label %13, label %12

12:                                               ; preds = %8
  %.0.lcssa1 = phi ptr [ %.0, %8 ]
  br label %16

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw %struct.node, ptr %.0, i32 0, i32 2
  %15 = load ptr, ptr %14, align 8
  br label %6, !llvm.loop !12

.loopexit:                                        ; preds = %6
  %.0.lcssa = phi ptr [ %.0, %6 ]
  br label %16

16:                                               ; preds = %.loopexit, %12
  %.02 = phi ptr [ %.0.lcssa, %.loopexit ], [ %.0.lcssa1, %12 ]
  %17 = icmp eq ptr %.02, null
  br i1 %17, label %18, label %20

18:                                               ; preds = %16
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  br label %34

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw %struct.node, ptr %4, i32 0, i32 0
  store ptr %.02, ptr %21, align 8
  %22 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 2
  %23 = load ptr, ptr %22, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %4, i32 0, i32 2
  store ptr %23, ptr %24, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 2
  %26 = load ptr, ptr %25, align 8
  %27 = icmp ne ptr %26, null
  br i1 %27, label %28, label %32

28:                                               ; preds = %20
  %29 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 2
  %30 = load ptr, ptr %29, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 0
  store ptr %4, ptr %31, align 8
  br label %32

32:                                               ; preds = %28, %20
  %33 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 2
  store ptr %4, ptr %33, align 8
  br label %34

34:                                               ; preds = %32, %18
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertBefore(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %3
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %44

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %9 = load i32, ptr %8, align 8
  %10 = icmp eq i32 %9, %2
  br i1 %10, label %11, label %17

11:                                               ; preds = %7
  %12 = call noalias ptr @malloc(i64 noundef 24) #4
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  store i32 %1, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 0
  store ptr null, ptr %14, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  store ptr %0, ptr %15, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 0
  store ptr %12, ptr %16, align 8
  br label %44

17:                                               ; preds = %7
  br label %18

18:                                               ; preds = %25, %17
  %.01 = phi ptr [ %0, %17 ], [ %27, %25 ]
  %19 = icmp ne ptr %.01, null
  br i1 %19, label %20, label %.loopexit

20:                                               ; preds = %18
  %21 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 1
  %22 = load i32, ptr %21, align 8
  %23 = icmp ne i32 %22, %2
  br i1 %23, label %25, label %24

24:                                               ; preds = %20
  %.01.lcssa2 = phi ptr [ %.01, %20 ]
  br label %28

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw %struct.node, ptr %.01, i32 0, i32 2
  %27 = load ptr, ptr %26, align 8
  br label %18, !llvm.loop !13

.loopexit:                                        ; preds = %18
  %.01.lcssa = phi ptr [ %.01, %18 ]
  br label %28

28:                                               ; preds = %.loopexit, %24
  %.013 = phi ptr [ %.01.lcssa, %.loopexit ], [ %.01.lcssa2, %24 ]
  %29 = icmp eq ptr %.013, null
  br i1 %29, label %30, label %32

30:                                               ; preds = %28
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  br label %43

32:                                               ; preds = %28
  %33 = call noalias ptr @malloc(i64 noundef 24) #4
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 1
  store i32 %1, ptr %34, align 8
  %35 = getelementptr inbounds nuw %struct.node, ptr %.013, i32 0, i32 0
  %36 = load ptr, ptr %35, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 0
  store ptr %36, ptr %37, align 8
  %38 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 2
  store ptr %.013, ptr %38, align 8
  %39 = getelementptr inbounds nuw %struct.node, ptr %.013, i32 0, i32 0
  %40 = load ptr, ptr %39, align 8
  %41 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 2
  store ptr %33, ptr %41, align 8
  %42 = getelementptr inbounds nuw %struct.node, ptr %.013, i32 0, i32 0
  store ptr %33, ptr %42, align 8
  br label %43

43:                                               ; preds = %32, %30
  br label %44

44:                                               ; preds = %43, %11, %5
  %.0 = phi ptr [ %0, %5 ], [ %12, %11 ], [ %0, %43 ]
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %67

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %8 = load ptr, ptr %7, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %18

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %12 = load i32, ptr %11, align 8
  %13 = icmp eq i32 %12, %1
  br i1 %13, label %14, label %15

14:                                               ; preds = %10
  call void @free(ptr noundef %0)
  br label %17

15:                                               ; preds = %10
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  br label %17

17:                                               ; preds = %15, %14
  %.02 = phi ptr [ null, %14 ], [ %0, %15 ]
  br label %67

18:                                               ; preds = %6
  %19 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %20 = load i32, ptr %19, align 8
  %21 = icmp eq i32 %20, %1
  br i1 %21, label %22, label %26

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %24 = load ptr, ptr %23, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %24, i32 0, i32 0
  store ptr null, ptr %25, align 8
  call void @free(ptr noundef %0)
  br label %67

26:                                               ; preds = %18
  br label %27

27:                                               ; preds = %38, %26
  %.sink3 = phi ptr [ %0, %26 ], [ %29, %38 ]
  %28 = getelementptr inbounds nuw %struct.node, ptr %.sink3, i32 0, i32 2
  %29 = load ptr, ptr %28, align 8
  %30 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 2
  %31 = load ptr, ptr %30, align 8
  %32 = icmp ne ptr %31, null
  br i1 %32, label %33, label %.loopexit

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 1
  %35 = load i32, ptr %34, align 8
  %36 = icmp ne i32 %35, %1
  br i1 %36, label %38, label %37

37:                                               ; preds = %33
  %.lcssa4 = phi ptr [ %29, %33 ]
  br label %39

38:                                               ; preds = %33
  br label %27, !llvm.loop !14

.loopexit:                                        ; preds = %27
  %.lcssa = phi ptr [ %29, %27 ]
  br label %39

39:                                               ; preds = %.loopexit, %37
  %40 = phi ptr [ %.lcssa, %.loopexit ], [ %.lcssa4, %37 ]
  %41 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 2
  %42 = load ptr, ptr %41, align 8
  %43 = icmp ne ptr %42, null
  br i1 %43, label %44, label %55

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 2
  %46 = load ptr, ptr %45, align 8
  %47 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 0
  %48 = load ptr, ptr %47, align 8
  %49 = getelementptr inbounds nuw %struct.node, ptr %48, i32 0, i32 2
  store ptr %46, ptr %49, align 8
  %50 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 0
  %51 = load ptr, ptr %50, align 8
  %52 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 2
  %53 = load ptr, ptr %52, align 8
  %54 = getelementptr inbounds nuw %struct.node, ptr %53, i32 0, i32 0
  store ptr %51, ptr %54, align 8
  call void @free(ptr noundef %40)
  br label %66

55:                                               ; preds = %39
  %56 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 1
  %57 = load i32, ptr %56, align 8
  %58 = icmp eq i32 %57, %1
  br i1 %58, label %59, label %63

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 0
  %61 = load ptr, ptr %60, align 8
  %62 = getelementptr inbounds nuw %struct.node, ptr %61, i32 0, i32 2
  store ptr null, ptr %62, align 8
  call void @free(ptr noundef %40)
  br label %65

63:                                               ; preds = %55
  %64 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  br label %65

65:                                               ; preds = %63, %59
  br label %66

66:                                               ; preds = %65, %44
  br label %67

67:                                               ; preds = %66, %22, %17, %4
  %.0 = phi ptr [ %0, %4 ], [ %.02, %17 ], [ %24, %22 ], [ %0, %66 ]
  ret ptr %.0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @reverseList(ptr noundef %0) #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %4

3:                                                ; preds = %1
  br label %19

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  store ptr null, ptr %7, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 0
  store ptr %6, ptr %8, align 8
  br label %9

9:                                                ; preds = %11, %4
  %.02 = phi ptr [ %6, %4 ], [ %17, %11 ]
  %.01 = phi ptr [ %0, %4 ], [ %.02, %11 ]
  %10 = icmp ne ptr %.02, null
  br i1 %10, label %11, label %18

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 2
  %13 = load ptr, ptr %12, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 0
  store ptr %13, ptr %14, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 2
  store ptr %.01, ptr %15, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %.02, i32 0, i32 0
  %17 = load ptr, ptr %16, align 8
  br label %9, !llvm.loop !15

18:                                               ; preds = %9
  %.01.lcssa = phi ptr [ %.01, %9 ]
  br label %19

19:                                               ; preds = %18, %3
  %.0 = phi ptr [ %0, %3 ], [ %.01.lcssa, %18 ]
  ret ptr %.0
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

declare dso_local void @free(ptr noundef) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = call ptr @__local_stdio_printf_options()
  %7 = load i64, ptr %6, align 8
  %8 = or i64 %7, 1
  %9 = call i32 @__stdio_common_vsprintf(i64 noundef %8, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %5
  br label %13

12:                                               ; preds = %5
  br label %13

13:                                               ; preds = %12, %11
  %14 = phi i32 [ -1, %11 ], [ %9, %12 ]
  ret i32 %14
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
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
!1 = !DIFile(filename: "benchmarks\\doubly-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
!15 = distinct !{!15, !9}
