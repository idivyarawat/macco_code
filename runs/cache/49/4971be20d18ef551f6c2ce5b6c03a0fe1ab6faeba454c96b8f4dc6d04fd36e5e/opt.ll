; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_a2utl_z1\input.ll'
source_filename = "benchmarks\\doubly-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i32, ptr }

$printf = comdat any

$scanf = comdat any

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
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
  store ptr null, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = call ptr @createList(ptr noundef %6)
  store ptr %7, ptr %5, align 8
  br label %8

8:                                                ; preds = %Flow9, %0
  %9 = phi i1 [ poison, %0 ], [ %124, %Flow9 ]
  %10 = phi i1 [ poison, %0 ], [ %123, %Flow9 ]
  %11 = phi i1 [ poison, %0 ], [ %122, %Flow9 ]
  %12 = phi i1 [ poison, %0 ], [ %121, %Flow9 ]
  %13 = phi i1 [ poison, %0 ], [ %120, %Flow9 ]
  %14 = phi i1 [ poison, %0 ], [ %119, %Flow9 ]
  %15 = phi i1 [ poison, %0 ], [ %118, %Flow9 ]
  %16 = phi i1 [ poison, %0 ], [ %117, %Flow9 ]
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@")
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@")
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@")
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@")
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@")
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@")
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@")
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IGAEAOGD@9?4Quit?6?$AA@")
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %28 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %29 = load i32, ptr %2, align 4
  %30 = icmp ne i32 %29, 9
  br i1 %30, label %32, label %Flow9

31:                                               ; preds = %Flow9
  br label %127

32:                                               ; preds = %8
  %33 = load i32, ptr %2, align 4
  br i1 false, label %111, label %Flow

Flow6:                                            ; preds = %Flow7, %51
  %34 = phi i1 [ %114, %Flow7 ], [ %9, %51 ]
  %35 = phi i1 [ false, %Flow7 ], [ %10, %51 ]
  br label %Flow5

36:                                               ; preds = %41
  %37 = load ptr, ptr %5, align 8
  call void @displayList(ptr noundef %37)
  br i1 %9, label %115, label %Flow8

Flow5:                                            ; preds = %Flow6, %62
  %38 = phi i1 [ %34, %Flow6 ], [ %9, %62 ]
  %39 = phi i1 [ %35, %Flow6 ], [ %10, %62 ]
  %40 = phi i1 [ false, %Flow6 ], [ %11, %62 ]
  br label %Flow4

41:                                               ; preds = %51
  %42 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %43 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %44 = load i32, ptr %3, align 4
  %45 = load ptr, ptr %5, align 8
  %46 = call ptr @insertInEmptyList(ptr noundef %45, i32 noundef %44)
  store ptr %46, ptr %5, align 8
  br i1 %10, label %36, label %Flow7

Flow4:                                            ; preds = %Flow5, %73
  %47 = phi i1 [ %38, %Flow5 ], [ %9, %73 ]
  %48 = phi i1 [ %39, %Flow5 ], [ %10, %73 ]
  %49 = phi i1 [ %40, %Flow5 ], [ %11, %73 ]
  %50 = phi i1 [ false, %Flow5 ], [ %12, %73 ]
  br label %Flow3

51:                                               ; preds = %62
  %52 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %53 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %54 = load i32, ptr %3, align 4
  %55 = load ptr, ptr %5, align 8
  %56 = call ptr @insertInBeginning(ptr noundef %55, i32 noundef %54)
  store ptr %56, ptr %5, align 8
  br i1 %11, label %41, label %Flow6

Flow3:                                            ; preds = %Flow4, %88
  %57 = phi i1 [ %47, %Flow4 ], [ %9, %88 ]
  %58 = phi i1 [ %48, %Flow4 ], [ %10, %88 ]
  %59 = phi i1 [ %49, %Flow4 ], [ %11, %88 ]
  %60 = phi i1 [ %50, %Flow4 ], [ %12, %88 ]
  %61 = phi i1 [ false, %Flow4 ], [ %13, %88 ]
  br label %Flow2

62:                                               ; preds = %73
  %63 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %64 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %65 = load i32, ptr %3, align 4
  %66 = load ptr, ptr %5, align 8
  call void @insertAtEnd(ptr noundef %66, i32 noundef %65)
  br i1 %12, label %51, label %Flow5

Flow2:                                            ; preds = %Flow3, %105
  %67 = phi i1 [ %57, %Flow3 ], [ %9, %105 ]
  %68 = phi i1 [ %58, %Flow3 ], [ %10, %105 ]
  %69 = phi i1 [ %59, %Flow3 ], [ %11, %105 ]
  %70 = phi i1 [ %60, %Flow3 ], [ %12, %105 ]
  %71 = phi i1 [ %61, %Flow3 ], [ %13, %105 ]
  %72 = phi i1 [ false, %Flow3 ], [ %14, %105 ]
  br label %Flow1

73:                                               ; preds = %88
  %74 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %75 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %76 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %77 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %78 = load i32, ptr %4, align 4
  %79 = load i32, ptr %3, align 4
  %80 = load ptr, ptr %5, align 8
  call void @insertAfter(ptr noundef %80, i32 noundef %79, i32 noundef %78)
  br i1 %13, label %62, label %Flow4

Flow1:                                            ; preds = %Flow2, %111
  %81 = phi i1 [ %67, %Flow2 ], [ %9, %111 ]
  %82 = phi i1 [ %68, %Flow2 ], [ %10, %111 ]
  %83 = phi i1 [ %69, %Flow2 ], [ %11, %111 ]
  %84 = phi i1 [ %70, %Flow2 ], [ %12, %111 ]
  %85 = phi i1 [ %71, %Flow2 ], [ %13, %111 ]
  %86 = phi i1 [ %72, %Flow2 ], [ %14, %111 ]
  %87 = phi i1 [ false, %Flow2 ], [ %15, %111 ]
  br label %Flow

88:                                               ; preds = %105
  %89 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %90 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %91 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %92 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %93 = load i32, ptr %4, align 4
  %94 = load i32, ptr %3, align 4
  %95 = load ptr, ptr %5, align 8
  %96 = call ptr @insertBefore(ptr noundef %95, i32 noundef %94, i32 noundef %93)
  store ptr %96, ptr %5, align 8
  br i1 %14, label %73, label %Flow3

Flow:                                             ; preds = %Flow1, %32
  %97 = phi i1 [ %81, %Flow1 ], [ %9, %32 ]
  %98 = phi i1 [ %82, %Flow1 ], [ %10, %32 ]
  %99 = phi i1 [ %83, %Flow1 ], [ %11, %32 ]
  %100 = phi i1 [ %84, %Flow1 ], [ %12, %32 ]
  %101 = phi i1 [ %85, %Flow1 ], [ %13, %32 ]
  %102 = phi i1 [ %86, %Flow1 ], [ %14, %32 ]
  %103 = phi i1 [ %87, %Flow1 ], [ %15, %32 ]
  %104 = phi i1 [ false, %Flow1 ], [ %16, %32 ]
  br label %126

105:                                              ; preds = %111
  %106 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %107 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %108 = load i32, ptr %3, align 4
  %109 = load ptr, ptr %5, align 8
  %110 = call ptr @deleteNode(ptr noundef %109, i32 noundef %108)
  store ptr %110, ptr %5, align 8
  br i1 %15, label %88, label %Flow2

111:                                              ; preds = %32
  %112 = load ptr, ptr %5, align 8
  %113 = call ptr @reverseList(ptr noundef %112)
  store ptr %113, ptr %5, align 8
  br i1 %16, label %105, label %Flow1

Flow7:                                            ; preds = %Flow8, %41
  %114 = phi i1 [ false, %Flow8 ], [ %9, %41 ]
  br label %Flow6

115:                                              ; preds = %36
  %116 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %Flow8

Flow8:                                            ; preds = %115, %36
  br label %Flow7

Flow9:                                            ; preds = %126, %8
  %117 = phi i1 [ %104, %126 ], [ poison, %8 ]
  %118 = phi i1 [ %103, %126 ], [ poison, %8 ]
  %119 = phi i1 [ %102, %126 ], [ poison, %8 ]
  %120 = phi i1 [ %101, %126 ], [ poison, %8 ]
  %121 = phi i1 [ %100, %126 ], [ poison, %8 ]
  %122 = phi i1 [ %99, %126 ], [ poison, %8 ]
  %123 = phi i1 [ %98, %126 ], [ poison, %8 ]
  %124 = phi i1 [ %97, %126 ], [ poison, %8 ]
  %125 = phi i1 [ false, %126 ], [ true, %8 ]
  br i1 %125, label %31, label %8

126:                                              ; preds = %Flow
  br label %Flow9

127:                                              ; preds = %31
  %128 = load i32, ptr %1, align 4
  ret i32 %128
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
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %13, label %Flow1

11:                                               ; preds = %Flow1
  %12 = load ptr, ptr %3, align 8
  store ptr %12, ptr %2, align 8
  br label %35

13:                                               ; preds = %1
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %16 = load i32, ptr %6, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = call ptr @insertInEmptyList(ptr noundef %17, i32 noundef %16)
  store ptr %18, ptr %3, align 8
  store i32 2, ptr %4, align 4
  br label %20

Flow1:                                            ; preds = %33, %1
  %19 = phi i1 [ false, %33 ], [ true, %1 ]
  br i1 %19, label %11, label %35

20:                                               ; preds = %13, %Flow
  %21 = load i32, ptr %4, align 4
  %22 = load i32, ptr %5, align 4
  %23 = icmp sle i32 %21, %22
  br i1 %23, label %24, label %Flow

24:                                               ; preds = %20
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %27 = load i32, ptr %6, align 4
  %28 = load ptr, ptr %3, align 8
  call void @insertAtEnd(ptr noundef %28, i32 noundef %27)
  br label %30

Flow:                                             ; preds = %30, %20
  %29 = phi i1 [ false, %30 ], [ true, %20 ]
  br i1 %29, label %33, label %20

30:                                               ; preds = %24
  %31 = load i32, ptr %4, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %4, align 4
  br label %Flow

33:                                               ; preds = %Flow
  %34 = load ptr, ptr %3, align 8
  store ptr %34, ptr %2, align 8
  br label %Flow1

35:                                               ; preds = %11, %Flow1
  %36 = load ptr, ptr %2, align 8
  ret ptr %36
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
  %4 = load ptr, ptr %2, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %8, label %Flow1

6:                                                ; preds = %Flow1
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %26

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8
  store ptr %9, ptr %3, align 8
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@")
  br label %12

Flow1:                                            ; preds = %24, %1
  %11 = phi i1 [ false, %24 ], [ true, %1 ]
  br i1 %11, label %6, label %26

12:                                               ; preds = %8, %Flow
  %13 = load ptr, ptr %3, align 8
  %14 = icmp ne ptr %13, null
  br i1 %14, label %15, label %Flow

15:                                               ; preds = %12
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %18)
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  store ptr %22, ptr %3, align 8
  br label %Flow

Flow:                                             ; preds = %15, %12
  %23 = phi i1 [ false, %15 ], [ true, %12 ]
  br i1 %23, label %24, label %12

24:                                               ; preds = %Flow
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %Flow1

26:                                               ; preds = %6, %Flow1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  store ptr null, ptr %13, align 8
  %14 = load ptr, ptr %5, align 8
  store ptr %14, ptr %4, align 8
  %15 = load ptr, ptr %4, align 8
  ret ptr %15
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %6, ptr %5, align 8
  %7 = load i32, ptr %3, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 0
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 2
  store ptr %12, ptr %14, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 0
  store ptr %15, ptr %17, align 8
  %18 = load ptr, ptr %5, align 8
  store ptr %18, ptr %4, align 8
  %19 = load ptr, ptr %4, align 8
  ret ptr %19
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %7, ptr %5, align 8
  %8 = load i32, ptr %3, align 4
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  store i32 %8, ptr %10, align 8
  %11 = load ptr, ptr %4, align 8
  store ptr %11, ptr %6, align 8
  br label %12

12:                                               ; preds = %Flow, %2
  %13 = load ptr, ptr %6, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 2
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %Flow

17:                                               ; preds = %12
  %18 = load ptr, ptr %6, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 2
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %6, align 8
  br label %Flow

Flow:                                             ; preds = %17, %12
  %21 = phi i1 [ false, %17 ], [ true, %12 ]
  br i1 %21, label %22, label %12

22:                                               ; preds = %Flow
  %23 = load ptr, ptr %5, align 8
  %24 = load ptr, ptr %6, align 8
  %25 = getelementptr inbounds nuw %struct.node, ptr %24, i32 0, i32 2
  store ptr %23, ptr %25, align 8
  %26 = load ptr, ptr %5, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %26, i32 0, i32 2
  store ptr null, ptr %27, align 8
  %28 = load ptr, ptr %6, align 8
  %29 = load ptr, ptr %5, align 8
  %30 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 0
  store ptr %28, ptr %30, align 8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAfter(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i32 %2, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store ptr %0, ptr %6, align 8
  %9 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %9, ptr %7, align 8
  %10 = load i32, ptr %5, align 4
  %11 = load ptr, ptr %7, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  store i32 %10, ptr %12, align 8
  %13 = load ptr, ptr %6, align 8
  store ptr %13, ptr %8, align 8
  br label %14

14:                                               ; preds = %Flow4, %3
  %15 = load ptr, ptr %8, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %18, label %Flow4

Flow3:                                            ; preds = %24, %loop.exit.guard
  %17 = phi i1 [ false, %24 ], [ true, %loop.exit.guard ]
  br i1 %17, label %._crit_edge, label %31

._crit_edge:                                      ; preds = %Flow3
  br label %31

18:                                               ; preds = %14
  %19 = load ptr, ptr %8, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 8
  %22 = load i32, ptr %4, align 4
  %23 = icmp ne i32 %21, %22
  br i1 %23, label %27, label %Flow5

24:                                               ; preds = %loop.exit.guard
  br label %Flow3

Flow4:                                            ; preds = %Flow5, %14
  %25 = phi i1 [ false, %Flow5 ], [ true, %14 ]
  %26 = phi i1 [ %63, %Flow5 ], [ true, %14 ]
  br i1 %26, label %loop.exit.guard, label %14

27:                                               ; preds = %18
  %28 = load ptr, ptr %8, align 8
  %29 = getelementptr inbounds nuw %struct.node, ptr %28, i32 0, i32 2
  %30 = load ptr, ptr %29, align 8
  store ptr %30, ptr %8, align 8
  br label %Flow5

31:                                               ; preds = %._crit_edge, %Flow3
  %32 = load ptr, ptr %8, align 8
  %33 = icmp ne ptr %32, null
  br i1 %33, label %37, label %Flow2

34:                                               ; preds = %Flow2
  %35 = load i32, ptr %4, align 4
  %36 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %35)
  br label %62

37:                                               ; preds = %31
  %38 = load ptr, ptr %8, align 8
  %39 = load ptr, ptr %7, align 8
  %40 = getelementptr inbounds nuw %struct.node, ptr %39, i32 0, i32 0
  store ptr %38, ptr %40, align 8
  %41 = load ptr, ptr %8, align 8
  %42 = getelementptr inbounds nuw %struct.node, ptr %41, i32 0, i32 2
  %43 = load ptr, ptr %42, align 8
  %44 = load ptr, ptr %7, align 8
  %45 = getelementptr inbounds nuw %struct.node, ptr %44, i32 0, i32 2
  store ptr %43, ptr %45, align 8
  %46 = load ptr, ptr %8, align 8
  %47 = getelementptr inbounds nuw %struct.node, ptr %46, i32 0, i32 2
  %48 = load ptr, ptr %47, align 8
  %49 = icmp eq ptr %48, null
  br i1 %49, label %._crit_edge1, label %Flow

._crit_edge1:                                     ; preds = %37
  br label %Flow

Flow:                                             ; preds = %._crit_edge1, %37
  %50 = phi i1 [ false, %._crit_edge1 ], [ true, %37 ]
  br i1 %50, label %51, label %58

51:                                               ; preds = %Flow
  %52 = load ptr, ptr %7, align 8
  %53 = load ptr, ptr %8, align 8
  %54 = getelementptr inbounds nuw %struct.node, ptr %53, i32 0, i32 2
  %55 = load ptr, ptr %54, align 8
  %56 = getelementptr inbounds nuw %struct.node, ptr %55, i32 0, i32 0
  store ptr %52, ptr %56, align 8
  br label %58

Flow2:                                            ; preds = %58, %31
  %57 = phi i1 [ false, %58 ], [ true, %31 ]
  br i1 %57, label %34, label %62

58:                                               ; preds = %51, %Flow
  %59 = load ptr, ptr %7, align 8
  %60 = load ptr, ptr %8, align 8
  %61 = getelementptr inbounds nuw %struct.node, ptr %60, i32 0, i32 2
  store ptr %59, ptr %61, align 8
  br label %Flow2

62:                                               ; preds = %34, %Flow2
  ret void

Flow5:                                            ; preds = %27, %18
  %63 = phi i1 [ false, %27 ], [ true, %18 ]
  br label %Flow4

loop.exit.guard:                                  ; preds = %Flow4
  %.lcssa = phi i1 [ %25, %Flow4 ]
  %Guard.._crit_edge.inv = xor i1 %.lcssa, true
  br i1 %Guard.._crit_edge.inv, label %24, label %Flow3
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertBefore(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store i32 %2, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store ptr %0, ptr %7, align 8
  %10 = load ptr, ptr %7, align 8
  %11 = icmp ne ptr %10, null
  br i1 %11, label %16, label %Flow6

Flow6:                                            ; preds = %Flow5, %3
  %12 = phi i1 [ false, %Flow5 ], [ true, %3 ]
  br i1 %12, label %13, label %87

13:                                               ; preds = %Flow6
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %15 = load ptr, ptr %7, align 8
  store ptr %15, ptr %4, align 8
  br label %87

16:                                               ; preds = %3
  %17 = load ptr, ptr %7, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load i32, ptr %18, align 8
  %20 = load i32, ptr %5, align 4
  %21 = icmp ne i32 %19, %20
  br i1 %21, label %37, label %Flow4

22:                                               ; preds = %Flow4
  %23 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %23, ptr %8, align 8
  %24 = load i32, ptr %6, align 4
  %25 = load ptr, ptr %8, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  store i32 %24, ptr %26, align 8
  %27 = load ptr, ptr %8, align 8
  %28 = getelementptr inbounds nuw %struct.node, ptr %27, i32 0, i32 0
  store ptr null, ptr %28, align 8
  %29 = load ptr, ptr %7, align 8
  %30 = load ptr, ptr %8, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 2
  store ptr %29, ptr %31, align 8
  %32 = load ptr, ptr %8, align 8
  %33 = load ptr, ptr %7, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 0
  store ptr %32, ptr %34, align 8
  %35 = load ptr, ptr %8, align 8
  store ptr %35, ptr %7, align 8
  %36 = load ptr, ptr %7, align 8
  store ptr %36, ptr %4, align 8
  br label %Flow5

37:                                               ; preds = %16
  %38 = load ptr, ptr %7, align 8
  store ptr %38, ptr %9, align 8
  br label %40

Flow4:                                            ; preds = %85, %16
  %39 = phi i1 [ false, %85 ], [ true, %16 ]
  br i1 %39, label %22, label %Flow5

40:                                               ; preds = %37, %Flow2
  %41 = load ptr, ptr %9, align 8
  %42 = icmp ne ptr %41, null
  br i1 %42, label %44, label %Flow2

Flow1:                                            ; preds = %50, %loop.exit.guard
  %43 = phi i1 [ false, %50 ], [ true, %loop.exit.guard ]
  br i1 %43, label %._crit_edge, label %57

._crit_edge:                                      ; preds = %Flow1
  br label %57

44:                                               ; preds = %40
  %45 = load ptr, ptr %9, align 8
  %46 = getelementptr inbounds nuw %struct.node, ptr %45, i32 0, i32 1
  %47 = load i32, ptr %46, align 8
  %48 = load i32, ptr %5, align 4
  %49 = icmp ne i32 %47, %48
  br i1 %49, label %53, label %Flow3

50:                                               ; preds = %loop.exit.guard
  br label %Flow1

Flow2:                                            ; preds = %Flow3, %40
  %51 = phi i1 [ false, %Flow3 ], [ true, %40 ]
  %52 = phi i1 [ %89, %Flow3 ], [ true, %40 ]
  br i1 %52, label %loop.exit.guard, label %40

53:                                               ; preds = %44
  %54 = load ptr, ptr %9, align 8
  %55 = getelementptr inbounds nuw %struct.node, ptr %54, i32 0, i32 2
  %56 = load ptr, ptr %55, align 8
  store ptr %56, ptr %9, align 8
  br label %Flow3

57:                                               ; preds = %._crit_edge, %Flow1
  %58 = load ptr, ptr %9, align 8
  %59 = icmp ne ptr %58, null
  br i1 %59, label %64, label %Flow

Flow:                                             ; preds = %64, %57
  %60 = phi i1 [ false, %64 ], [ true, %57 ]
  br i1 %60, label %61, label %85

61:                                               ; preds = %Flow
  %62 = load i32, ptr %5, align 4
  %63 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %62)
  br label %85

64:                                               ; preds = %57
  %65 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %65, ptr %8, align 8
  %66 = load i32, ptr %6, align 4
  %67 = load ptr, ptr %8, align 8
  %68 = getelementptr inbounds nuw %struct.node, ptr %67, i32 0, i32 1
  store i32 %66, ptr %68, align 8
  %69 = load ptr, ptr %9, align 8
  %70 = getelementptr inbounds nuw %struct.node, ptr %69, i32 0, i32 0
  %71 = load ptr, ptr %70, align 8
  %72 = load ptr, ptr %8, align 8
  %73 = getelementptr inbounds nuw %struct.node, ptr %72, i32 0, i32 0
  store ptr %71, ptr %73, align 8
  %74 = load ptr, ptr %9, align 8
  %75 = load ptr, ptr %8, align 8
  %76 = getelementptr inbounds nuw %struct.node, ptr %75, i32 0, i32 2
  store ptr %74, ptr %76, align 8
  %77 = load ptr, ptr %8, align 8
  %78 = load ptr, ptr %9, align 8
  %79 = getelementptr inbounds nuw %struct.node, ptr %78, i32 0, i32 0
  %80 = load ptr, ptr %79, align 8
  %81 = getelementptr inbounds nuw %struct.node, ptr %80, i32 0, i32 2
  store ptr %77, ptr %81, align 8
  %82 = load ptr, ptr %8, align 8
  %83 = load ptr, ptr %9, align 8
  %84 = getelementptr inbounds nuw %struct.node, ptr %83, i32 0, i32 0
  store ptr %82, ptr %84, align 8
  br label %Flow

85:                                               ; preds = %61, %Flow
  %86 = load ptr, ptr %7, align 8
  store ptr %86, ptr %4, align 8
  br label %Flow4

Flow5:                                            ; preds = %22, %Flow4
  br label %Flow6

87:                                               ; preds = %13, %Flow6
  %88 = load ptr, ptr %4, align 8
  ret ptr %88

Flow3:                                            ; preds = %53, %44
  %89 = phi i1 [ false, %53 ], [ true, %44 ]
  br label %Flow2

loop.exit.guard:                                  ; preds = %Flow2
  %.lcssa = phi i1 [ %51, %Flow2 ]
  %Guard.._crit_edge.inv = xor i1 %.lcssa, true
  br i1 %Guard.._crit_edge.inv, label %50, label %Flow1
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %13, label %Flow10

Flow10:                                           ; preds = %Flow9, %2
  %9 = phi i1 [ false, %Flow9 ], [ true, %2 ]
  br i1 %9, label %10, label %114

10:                                               ; preds = %Flow10
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %12 = load ptr, ptr %5, align 8
  store ptr %12, ptr %3, align 8
  br label %114

13:                                               ; preds = %2
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  %17 = icmp ne ptr %16, null
  br i1 %17, label %34, label %Flow8

Flow8:                                            ; preds = %Flow6, %13
  %18 = phi i1 [ false, %Flow6 ], [ true, %13 ]
  br i1 %18, label %19, label %Flow9

19:                                               ; preds = %Flow8
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 1
  %22 = load i32, ptr %21, align 8
  %23 = load i32, ptr %4, align 4
  %24 = icmp ne i32 %22, %23
  br i1 %24, label %29, label %Flow7

Flow7:                                            ; preds = %29, %19
  %25 = phi i1 [ false, %29 ], [ true, %19 ]
  br i1 %25, label %26, label %32

26:                                               ; preds = %Flow7
  %27 = load ptr, ptr %5, align 8
  store ptr %27, ptr %6, align 8
  store ptr null, ptr %5, align 8
  %28 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %28)
  br label %32

29:                                               ; preds = %19
  %30 = load i32, ptr %4, align 4
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %30)
  br label %Flow7

Flow9:                                            ; preds = %32, %Flow8
  br label %Flow10

32:                                               ; preds = %26, %Flow7
  %33 = load ptr, ptr %5, align 8
  store ptr %33, ptr %3, align 8
  br label %Flow9

34:                                               ; preds = %13
  %35 = load ptr, ptr %5, align 8
  %36 = getelementptr inbounds nuw %struct.node, ptr %35, i32 0, i32 1
  %37 = load i32, ptr %36, align 8
  %38 = load i32, ptr %4, align 4
  %39 = icmp ne i32 %37, %38
  br i1 %39, label %49, label %Flow5

40:                                               ; preds = %Flow5
  %41 = load ptr, ptr %5, align 8
  store ptr %41, ptr %6, align 8
  %42 = load ptr, ptr %5, align 8
  %43 = getelementptr inbounds nuw %struct.node, ptr %42, i32 0, i32 2
  %44 = load ptr, ptr %43, align 8
  store ptr %44, ptr %5, align 8
  %45 = load ptr, ptr %5, align 8
  %46 = getelementptr inbounds nuw %struct.node, ptr %45, i32 0, i32 0
  store ptr null, ptr %46, align 8
  %47 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %47)
  %48 = load ptr, ptr %5, align 8
  store ptr %48, ptr %3, align 8
  br label %Flow6

49:                                               ; preds = %34
  %50 = load ptr, ptr %5, align 8
  %51 = getelementptr inbounds nuw %struct.node, ptr %50, i32 0, i32 2
  %52 = load ptr, ptr %51, align 8
  store ptr %52, ptr %6, align 8
  br label %54

Flow5:                                            ; preds = %112, %34
  %53 = phi i1 [ false, %112 ], [ true, %34 ]
  br i1 %53, label %40, label %Flow6

54:                                               ; preds = %49, %Flow3
  %55 = load ptr, ptr %6, align 8
  %56 = getelementptr inbounds nuw %struct.node, ptr %55, i32 0, i32 2
  %57 = load ptr, ptr %56, align 8
  %58 = icmp ne ptr %57, null
  br i1 %58, label %60, label %Flow3

Flow2:                                            ; preds = %66, %loop.exit.guard
  %59 = phi i1 [ false, %66 ], [ true, %loop.exit.guard ]
  br i1 %59, label %._crit_edge, label %73

._crit_edge:                                      ; preds = %Flow2
  br label %73

60:                                               ; preds = %54
  %61 = load ptr, ptr %6, align 8
  %62 = getelementptr inbounds nuw %struct.node, ptr %61, i32 0, i32 1
  %63 = load i32, ptr %62, align 8
  %64 = load i32, ptr %4, align 4
  %65 = icmp ne i32 %63, %64
  br i1 %65, label %69, label %Flow4

66:                                               ; preds = %loop.exit.guard
  br label %Flow2

Flow3:                                            ; preds = %Flow4, %54
  %67 = phi i1 [ false, %Flow4 ], [ true, %54 ]
  %68 = phi i1 [ %116, %Flow4 ], [ true, %54 ]
  br i1 %68, label %loop.exit.guard, label %54

69:                                               ; preds = %60
  %70 = load ptr, ptr %6, align 8
  %71 = getelementptr inbounds nuw %struct.node, ptr %70, i32 0, i32 2
  %72 = load ptr, ptr %71, align 8
  store ptr %72, ptr %6, align 8
  br label %Flow4

73:                                               ; preds = %._crit_edge, %Flow2
  %74 = load ptr, ptr %6, align 8
  %75 = getelementptr inbounds nuw %struct.node, ptr %74, i32 0, i32 2
  %76 = load ptr, ptr %75, align 8
  %77 = icmp eq ptr %76, null
  br i1 %77, label %94, label %Flow1

78:                                               ; preds = %Flow1
  %79 = load ptr, ptr %6, align 8
  %80 = getelementptr inbounds nuw %struct.node, ptr %79, i32 0, i32 2
  %81 = load ptr, ptr %80, align 8
  %82 = load ptr, ptr %6, align 8
  %83 = getelementptr inbounds nuw %struct.node, ptr %82, i32 0, i32 0
  %84 = load ptr, ptr %83, align 8
  %85 = getelementptr inbounds nuw %struct.node, ptr %84, i32 0, i32 2
  store ptr %81, ptr %85, align 8
  %86 = load ptr, ptr %6, align 8
  %87 = getelementptr inbounds nuw %struct.node, ptr %86, i32 0, i32 0
  %88 = load ptr, ptr %87, align 8
  %89 = load ptr, ptr %6, align 8
  %90 = getelementptr inbounds nuw %struct.node, ptr %89, i32 0, i32 2
  %91 = load ptr, ptr %90, align 8
  %92 = getelementptr inbounds nuw %struct.node, ptr %91, i32 0, i32 0
  store ptr %88, ptr %92, align 8
  %93 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %93)
  br label %112

94:                                               ; preds = %73
  %95 = load ptr, ptr %6, align 8
  %96 = getelementptr inbounds nuw %struct.node, ptr %95, i32 0, i32 1
  %97 = load i32, ptr %96, align 8
  %98 = load i32, ptr %4, align 4
  %99 = icmp ne i32 %97, %98
  br i1 %99, label %107, label %Flow

Flow:                                             ; preds = %107, %94
  %100 = phi i1 [ false, %107 ], [ true, %94 ]
  br i1 %100, label %101, label %111

101:                                              ; preds = %Flow
  %102 = load ptr, ptr %6, align 8
  %103 = getelementptr inbounds nuw %struct.node, ptr %102, i32 0, i32 0
  %104 = load ptr, ptr %103, align 8
  %105 = getelementptr inbounds nuw %struct.node, ptr %104, i32 0, i32 2
  store ptr null, ptr %105, align 8
  %106 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %106)
  br label %111

107:                                              ; preds = %94
  %108 = load i32, ptr %4, align 4
  %109 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %108)
  br label %Flow

Flow1:                                            ; preds = %111, %73
  %110 = phi i1 [ false, %111 ], [ true, %73 ]
  br i1 %110, label %78, label %112

111:                                              ; preds = %101, %Flow
  br label %Flow1

112:                                              ; preds = %78, %Flow1
  %113 = load ptr, ptr %5, align 8
  store ptr %113, ptr %3, align 8
  br label %Flow5

Flow6:                                            ; preds = %40, %Flow5
  br label %Flow8

114:                                              ; preds = %10, %Flow10
  %115 = load ptr, ptr %3, align 8
  ret ptr %115

Flow4:                                            ; preds = %69, %60
  %116 = phi i1 [ false, %69 ], [ true, %60 ]
  br label %Flow3

loop.exit.guard:                                  ; preds = %Flow3
  %.lcssa = phi i1 [ %67, %Flow3 ]
  %Guard.._crit_edge.inv = xor i1 %.lcssa, true
  br i1 %Guard.._crit_edge.inv, label %66, label %Flow2
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @reverseList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = icmp ne ptr %6, null
  br i1 %7, label %10, label %Flow1

8:                                                ; preds = %Flow1
  %9 = load ptr, ptr %3, align 8
  store ptr %9, ptr %2, align 8
  br label %41

10:                                               ; preds = %1
  %11 = load ptr, ptr %3, align 8
  store ptr %11, ptr %4, align 8
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %5, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 2
  store ptr null, ptr %16, align 8
  %17 = load ptr, ptr %5, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 0
  store ptr %17, ptr %19, align 8
  br label %21

Flow1:                                            ; preds = %38, %1
  %20 = phi i1 [ false, %38 ], [ true, %1 ]
  br i1 %20, label %8, label %41

21:                                               ; preds = %10, %Flow
  %22 = load ptr, ptr %5, align 8
  %23 = icmp ne ptr %22, null
  br i1 %23, label %24, label %Flow

24:                                               ; preds = %21
  %25 = load ptr, ptr %5, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 2
  %27 = load ptr, ptr %26, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds nuw %struct.node, ptr %28, i32 0, i32 0
  store ptr %27, ptr %29, align 8
  %30 = load ptr, ptr %4, align 8
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds nuw %struct.node, ptr %31, i32 0, i32 2
  store ptr %30, ptr %32, align 8
  %33 = load ptr, ptr %5, align 8
  store ptr %33, ptr %4, align 8
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds nuw %struct.node, ptr %34, i32 0, i32 0
  %36 = load ptr, ptr %35, align 8
  store ptr %36, ptr %5, align 8
  br label %Flow

Flow:                                             ; preds = %24, %21
  %37 = phi i1 [ false, %24 ], [ true, %21 ]
  br i1 %37, label %38, label %21

38:                                               ; preds = %Flow
  %39 = load ptr, ptr %4, align 8
  store ptr %39, ptr %3, align 8
  %40 = load ptr, ptr %3, align 8
  store ptr %40, ptr %2, align 8
  br label %Flow1

41:                                               ; preds = %8, %Flow1
  %42 = load ptr, ptr %2, align 8
  ret ptr %42
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

declare dso_local void @free(ptr noundef) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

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
