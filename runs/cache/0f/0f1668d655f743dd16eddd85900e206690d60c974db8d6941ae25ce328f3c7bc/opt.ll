; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_r1chhw4q\input.ll'
source_filename = "benchmarks\\single-linked-list.c"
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

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@" = comdat any

$"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@" = comdat any

$"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@" = comdat any

$"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@" = comdat any

$"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@" = comdat any

$"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@" = comdat any

$"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@" = comdat any

$"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@" = comdat any

$"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@" = comdat any

$"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = comdat any

$"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" = comdat any

@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display list\0A\00", comdat, align 1
@"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"2.Count the number of nodes\0A\00", comdat, align 1
@"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"3.Search for an element\0A\00", comdat, align 1
@"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@" = linkonce_odr dso_local unnamed_addr constant [58 x i8] c"4.Insert in empty list / Insert in beginning of the list\0A\00", comdat, align 1
@"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"5.Insert a node at the end of the list\0A\00", comdat, align 1
@"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"6.Insert a node after a specified node\0A\00", comdat, align 1
@"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"7.Insert a node before a specified node\0A\00", comdat, align 1
@"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@" = linkonce_odr dso_local unnamed_addr constant [37 x i8] c"8.Insert a node at a given position\0A\00", comdat, align 1
@"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"9.Delete a node\0A\00", comdat, align 1
@"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"10.Reverse the list\0A\00", comdat, align 1
@"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"11.Quit\0A\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be searched : \00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the position at which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"You can insert only upto %dth position\0A\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Number of nodes in list = %d\0A\00", comdat, align 1
@"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d not found in list\0A\00", comdat, align 1
@"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d is at position %d\0A\00", comdat, align 1
@"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element %d not in list\0A\0A\00", comdat, align 1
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
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store ptr null, ptr %2, align 8
  %7 = call ptr @createList(ptr noundef null)
  store ptr %7, ptr %2, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr %3, ptr %2, ptr %4, ptr %6, ptr %5)
  br label %8

8:                                                ; preds = %codeRepl
  br label %9

9:                                                ; preds = %8
  %10 = load i32, ptr %1, align 4
  ret i32 %10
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
  %9 = load i32, ptr %5, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %13, !structurizecfg.uniform !8

11:                                               ; preds = %1
  %12 = load ptr, ptr %3, align 8
  store ptr %12, ptr %2, align 8
  br label %21, !structurizecfg.uniform !8

13:                                               ; preds = %1
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %16 = load i32, ptr %6, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = call ptr @insertInBeginning(ptr noundef %17, i32 noundef %16)
  store ptr %18, ptr %3, align 8
  store i32 2, ptr %4, align 4
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %13
  call void @createList.extracted(ptr %4, ptr %5, ptr %6, ptr %3)
  br label %19, !structurizecfg.uniform !8

19:                                               ; preds = %codeRepl
  %20 = load ptr, ptr %3, align 8
  store ptr %20, ptr %2, align 8
  br label %21, !structurizecfg.uniform !8

21:                                               ; preds = %19, %11
  %22 = load ptr, ptr %2, align 8
  ret ptr %22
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
  br i1 %4, label %5, label %7, !structurizecfg.uniform !8

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %12, !structurizecfg.uniform !8

7:                                                ; preds = %1
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  %9 = load ptr, ptr %2, align 8
  store ptr %9, ptr %3, align 8
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %7
  call void @displayList.extracted(ptr %3)
  br label %10, !structurizecfg.uniform !8

10:                                               ; preds = %codeRepl
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %12, !structurizecfg.uniform !8

12:                                               ; preds = %10, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @countNodes(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %3, align 4
  %5 = load ptr, ptr %2, align 8
  store ptr %5, ptr %4, align 8
  br label %6

6:                                                ; preds = %9, %1
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %15, !structurizecfg.uniform !8

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4
  %11 = add nsw i32 %10, 1
  store i32 %11, ptr %3, align 4
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %4, align 8
  br label %6, !llvm.loop !9, !structurizecfg.uniform !8

15:                                               ; preds = %6
  %16 = load i32, ptr %3, align 4
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@", i32 noundef %16)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @search(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  store i32 1, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  store ptr %7, ptr %5, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %2
  %targetBlock = call i1 @search.extracted(ptr %5, ptr %3, ptr %6)
  br i1 %targetBlock, label %.loopexit, label %8, !structurizecfg.uniform !8

8:                                                ; preds = %codeRepl
  br label %9, !structurizecfg.uniform !8

.loopexit:                                        ; preds = %codeRepl
  br label %9, !structurizecfg.uniform !8

9:                                                ; preds = %.loopexit, %8
  %10 = load ptr, ptr %5, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %15, !structurizecfg.uniform !8

12:                                               ; preds = %9
  %13 = load i32, ptr %3, align 4
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %13)
  br label %19, !structurizecfg.uniform !8

15:                                               ; preds = %9
  %16 = load i32, ptr %6, align 4
  %17 = load i32, ptr %3, align 4
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %17, i32 noundef %16)
  br label %19, !structurizecfg.uniform !8

19:                                               ; preds = %15, %12
  ret void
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
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  store ptr %8, ptr %10, align 8
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %4, align 8
  ret ptr %11
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %7, ptr %6, align 8
  %8 = load i32, ptr %3, align 4
  store i32 %8, ptr %7, align 8
  %9 = load ptr, ptr %4, align 8
  store ptr %9, ptr %5, align 8
  br label %10

10:                                               ; preds = %15, %2
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = icmp ne ptr %13, null
  br i1 %14, label %15, label %16, !structurizecfg.uniform !8

15:                                               ; preds = %10
  store ptr %13, ptr %5, align 8
  br label %10, !llvm.loop !11, !structurizecfg.uniform !8

16:                                               ; preds = %10
  %.lcssa = phi ptr [ %12, %10 ]
  %17 = load ptr, ptr %6, align 8
  store ptr %17, ptr %.lcssa, align 8
  %18 = load ptr, ptr %6, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  store ptr null, ptr %19, align 8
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
  store ptr %0, ptr %8, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %3
  %targetBlock = call i1 @insertAfter.extracted(ptr %8, ptr %4)
  br i1 %targetBlock, label %.loopexit, label %9, !structurizecfg.uniform !8

9:                                                ; preds = %codeRepl
  br label %10, !structurizecfg.uniform !8

.loopexit:                                        ; preds = %codeRepl
  br label %10, !structurizecfg.uniform !8

10:                                               ; preds = %.loopexit, %9
  %11 = load ptr, ptr %8, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %16, !structurizecfg.uniform !8

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %14)
  br label %27, !structurizecfg.uniform !8

16:                                               ; preds = %10
  %17 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %17, ptr %7, align 8
  %18 = load i32, ptr %5, align 4
  store i32 %18, ptr %17, align 8
  %19 = load ptr, ptr %8, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  %22 = load ptr, ptr %7, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  store ptr %21, ptr %23, align 8
  %24 = load ptr, ptr %7, align 8
  %25 = load ptr, ptr %8, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  store ptr %24, ptr %26, align 8
  br label %27, !structurizecfg.uniform !8

27:                                               ; preds = %16, %13
  ret void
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
  %10 = icmp eq ptr %0, null
  br i1 %10, label %11, label %14, !structurizecfg.uniform !8

11:                                               ; preds = %3
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %13 = load ptr, ptr %7, align 8
  store ptr %13, ptr %4, align 8
  br label %48, !structurizecfg.uniform !8

14:                                               ; preds = %3
  %15 = load i32, ptr %5, align 4
  %16 = load i32, ptr %0, align 8
  %17 = icmp eq i32 %15, %16
  br i1 %17, label %18, label %25, !structurizecfg.uniform !8

18:                                               ; preds = %14
  %19 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %19, ptr %8, align 8
  %20 = load i32, ptr %6, align 4
  store i32 %20, ptr %19, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = load ptr, ptr %8, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  store ptr %21, ptr %23, align 8
  %24 = load ptr, ptr %8, align 8
  store ptr %24, ptr %7, align 8
  store ptr %24, ptr %4, align 8
  br label %48, !structurizecfg.uniform !8

25:                                               ; preds = %14
  store ptr %0, ptr %9, align 8
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %25
  %targetBlock = call i1 @insertBefore.extracted(ptr %9, ptr %5)
  br i1 %targetBlock, label %.loopexit, label %26, !structurizecfg.uniform !8

26:                                               ; preds = %codeRepl
  br label %27, !structurizecfg.uniform !8

.loopexit:                                        ; preds = %codeRepl
  br label %27, !structurizecfg.uniform !8

27:                                               ; preds = %.loopexit, %26
  %28 = load ptr, ptr %9, align 8
  %29 = getelementptr inbounds nuw %struct.node, ptr %28, i32 0, i32 1
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %35, !structurizecfg.uniform !8

32:                                               ; preds = %27
  %33 = load i32, ptr %5, align 4
  %34 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %33)
  br label %46, !structurizecfg.uniform !8

35:                                               ; preds = %27
  %36 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %36, ptr %8, align 8
  %37 = load i32, ptr %6, align 4
  store i32 %37, ptr %36, align 8
  %38 = load ptr, ptr %9, align 8
  %39 = getelementptr inbounds nuw %struct.node, ptr %38, i32 0, i32 1
  %40 = load ptr, ptr %39, align 8
  %41 = load ptr, ptr %8, align 8
  %42 = getelementptr inbounds nuw %struct.node, ptr %41, i32 0, i32 1
  store ptr %40, ptr %42, align 8
  %43 = load ptr, ptr %8, align 8
  %44 = load ptr, ptr %9, align 8
  %45 = getelementptr inbounds nuw %struct.node, ptr %44, i32 0, i32 1
  store ptr %43, ptr %45, align 8
  br label %46, !structurizecfg.uniform !8

46:                                               ; preds = %35, %32
  %47 = load ptr, ptr %7, align 8
  store ptr %47, ptr %4, align 8
  br label %48, !structurizecfg.uniform !8

48:                                               ; preds = %46, %18, %11
  %49 = load ptr, ptr %4, align 8
  ret ptr %49
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAtPosition(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store i32 %2, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store ptr %0, ptr %7, align 8
  %11 = load i32, ptr %5, align 4
  %12 = icmp eq i32 %11, 1
  br i1 %12, label %13, label %20, !structurizecfg.uniform !8

13:                                               ; preds = %3
  %14 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %14, ptr %8, align 8
  %15 = load i32, ptr %6, align 4
  store i32 %15, ptr %14, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = load ptr, ptr %8, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  store ptr %16, ptr %18, align 8
  %19 = load ptr, ptr %8, align 8
  store ptr %19, ptr %7, align 8
  store ptr %19, ptr %4, align 8
  br label %40, !structurizecfg.uniform !8

20:                                               ; preds = %3
  store ptr %0, ptr %9, align 8
  store i32 1, ptr %10, align 4
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %20
  call void @insertAtPosition.extracted(ptr %10, ptr %5, ptr %9)
  br label %21, !structurizecfg.uniform !8

21:                                               ; preds = %codeRepl
  %22 = load ptr, ptr %9, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %27, !structurizecfg.uniform !8

24:                                               ; preds = %21
  %25 = load i32, ptr %10, align 4
  %26 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@", i32 noundef %25)
  br label %38, !structurizecfg.uniform !8

27:                                               ; preds = %21
  %28 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %28, ptr %8, align 8
  %29 = load i32, ptr %6, align 4
  store i32 %29, ptr %28, align 8
  %30 = load ptr, ptr %9, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = load ptr, ptr %8, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 1
  store ptr %32, ptr %34, align 8
  %35 = load ptr, ptr %8, align 8
  %36 = load ptr, ptr %9, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %36, i32 0, i32 1
  store ptr %35, ptr %37, align 8
  br label %38, !structurizecfg.uniform !8

38:                                               ; preds = %27, %24
  %39 = load ptr, ptr %7, align 8
  store ptr %39, ptr %4, align 8
  br label %40, !structurizecfg.uniform !8

40:                                               ; preds = %38, %13
  %41 = load ptr, ptr %4, align 8
  ret ptr %41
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
  br i1 %8, label %9, label %12, !structurizecfg.uniform !8

9:                                                ; preds = %2
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %3, align 8
  br label %40, !structurizecfg.uniform !8

12:                                               ; preds = %2
  %13 = load i32, ptr %0, align 8
  %14 = load i32, ptr %4, align 4
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %22, !structurizecfg.uniform !8

16:                                               ; preds = %12
  store ptr %0, ptr %6, align 8
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  store ptr %19, ptr %5, align 8
  %20 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %20)
  %21 = load ptr, ptr %5, align 8
  store ptr %21, ptr %3, align 8
  br label %40, !structurizecfg.uniform !8

22:                                               ; preds = %12
  store ptr %0, ptr %7, align 8
  br label %codeRepl, !structurizecfg.uniform !8

codeRepl:                                         ; preds = %22
  %targetBlock = call i1 @deleteNode.extracted(ptr %7, ptr %4)
  br i1 %targetBlock, label %.loopexit, label %23, !structurizecfg.uniform !8

23:                                               ; preds = %codeRepl
  br label %24, !structurizecfg.uniform !8

.loopexit:                                        ; preds = %codeRepl
  br label %24, !structurizecfg.uniform !8

24:                                               ; preds = %.loopexit, %23
  %25 = load ptr, ptr %7, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %32, !structurizecfg.uniform !8

29:                                               ; preds = %24
  %30 = load i32, ptr %4, align 4
  %31 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@", i32 noundef %30)
  br label %38, !structurizecfg.uniform !8

32:                                               ; preds = %24
  store ptr %27, ptr %6, align 8
  %33 = getelementptr inbounds nuw %struct.node, ptr %27, i32 0, i32 1
  %34 = load ptr, ptr %33, align 8
  %35 = load ptr, ptr %7, align 8
  %36 = getelementptr inbounds nuw %struct.node, ptr %35, i32 0, i32 1
  store ptr %34, ptr %36, align 8
  %37 = load ptr, ptr %6, align 8
  call void @free(ptr noundef %37)
  br label %38, !structurizecfg.uniform !8

38:                                               ; preds = %32, %29
  %39 = load ptr, ptr %5, align 8
  store ptr %39, ptr %3, align 8
  br label %40, !structurizecfg.uniform !8

40:                                               ; preds = %38, %16, %9
  %41 = load ptr, ptr %3, align 8
  ret ptr %41
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @reverseList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr null, ptr %3, align 8
  %6 = load ptr, ptr %2, align 8
  store ptr %6, ptr %4, align 8
  br label %7

7:                                                ; preds = %10, %1
  %8 = load ptr, ptr %4, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %18, !structurizecfg.uniform !8

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  store ptr %12, ptr %5, align 8
  %13 = load ptr, ptr %3, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 1
  store ptr %13, ptr %15, align 8
  %16 = load ptr, ptr %4, align 8
  store ptr %16, ptr %3, align 8
  %17 = load ptr, ptr %5, align 8
  store ptr %17, ptr %4, align 8
  br label %7, !llvm.loop !12, !structurizecfg.uniform !8

18:                                               ; preds = %7
  %19 = load ptr, ptr %3, align 8
  store ptr %19, ptr %2, align 8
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
  br i1 %20, label %21, label %22, !structurizecfg.uniform !8

21:                                               ; preds = %5
  br label %23, !structurizecfg.uniform !8

22:                                               ; preds = %5
  br label %23, !structurizecfg.uniform !8

23:                                               ; preds = %22, %21
  %24 = phi i32 [ -1, %21 ], [ %19, %22 ]
  ret i32 %24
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
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4) #0 {
newFuncRoot:
  br label %5

5:                                                ; preds = %newFuncRoot, %80
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@")
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@")
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %0)
  %20 = load i32, ptr %0, align 4
  %21 = icmp ne i32 %20, 11
  br i1 %21, label %22, label %.exitStub, !structurizecfg.uniform !8

22:                                               ; preds = %5
  switch i32 %20, label %78 [
    i32 1, label %76
    i32 2, label %74
    i32 3, label %69
    i32 4, label %63
    i32 5, label %58
    i32 6, label %50
    i32 7, label %41
    i32 8, label %32
    i32 9, label %26
    i32 10, label %23
  ], !structurizecfg.uniform !8

23:                                               ; preds = %22
  %24 = load ptr, ptr %1, align 8
  %25 = call ptr @reverseList(ptr noundef %24)
  store ptr %25, ptr %1, align 8
  br label %80, !structurizecfg.uniform !8

26:                                               ; preds = %22
  %27 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %28 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %29 = load i32, ptr %2, align 4
  %30 = load ptr, ptr %1, align 8
  %31 = call ptr @deleteNode(ptr noundef %30, i32 noundef %29)
  store ptr %31, ptr %1, align 8
  br label %80, !structurizecfg.uniform !8

32:                                               ; preds = %22
  %33 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %34 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@")
  %36 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %37 = load i32, ptr %3, align 4
  %38 = load i32, ptr %2, align 4
  %39 = load ptr, ptr %1, align 8
  %40 = call ptr @insertAtPosition(ptr noundef %39, i32 noundef %38, i32 noundef %37)
  store ptr %40, ptr %1, align 8
  br label %80, !structurizecfg.uniform !8

41:                                               ; preds = %22
  %42 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %43 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %44 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %45 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %46 = load i32, ptr %4, align 4
  %47 = load i32, ptr %2, align 4
  %48 = load ptr, ptr %1, align 8
  %49 = call ptr @insertBefore(ptr noundef %48, i32 noundef %47, i32 noundef %46)
  store ptr %49, ptr %1, align 8
  br label %80, !structurizecfg.uniform !8

50:                                               ; preds = %22
  %51 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %52 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %53 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %54 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %55 = load i32, ptr %4, align 4
  %56 = load i32, ptr %2, align 4
  %57 = load ptr, ptr %1, align 8
  call void @insertAfter(ptr noundef %57, i32 noundef %56, i32 noundef %55)
  br label %80, !structurizecfg.uniform !8

58:                                               ; preds = %22
  %59 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %60 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %61 = load i32, ptr %2, align 4
  %62 = load ptr, ptr %1, align 8
  call void @insertAtEnd(ptr noundef %62, i32 noundef %61)
  br label %80, !structurizecfg.uniform !8

63:                                               ; preds = %22
  %64 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %65 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %66 = load i32, ptr %2, align 4
  %67 = load ptr, ptr %1, align 8
  %68 = call ptr @insertInBeginning(ptr noundef %67, i32 noundef %66)
  store ptr %68, ptr %1, align 8
  br label %80, !structurizecfg.uniform !8

69:                                               ; preds = %22
  %70 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@")
  %71 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %72 = load i32, ptr %2, align 4
  %73 = load ptr, ptr %1, align 8
  call void @search(ptr noundef %73, i32 noundef %72)
  br label %80, !structurizecfg.uniform !8

74:                                               ; preds = %22
  %75 = load ptr, ptr %1, align 8
  call void @countNodes(ptr noundef %75)
  br label %80, !structurizecfg.uniform !8

76:                                               ; preds = %22
  %77 = load ptr, ptr %1, align 8
  call void @displayList(ptr noundef %77)
  br label %80, !structurizecfg.uniform !8

78:                                               ; preds = %22
  %79 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %80, !structurizecfg.uniform !8

80:                                               ; preds = %78, %23, %26, %32, %41, %50, %58, %63, %69, %74, %76
  br label %5, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @createList.extracted(ptr %0, ptr %1, ptr %2, ptr %3) #0 {
newFuncRoot:
  br label %4

4:                                                ; preds = %newFuncRoot, %13
  %5 = load i32, ptr %0, align 4
  %6 = load i32, ptr %1, align 4
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %8, label %.exitStub, !structurizecfg.uniform !8

8:                                                ; preds = %4
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %11 = load i32, ptr %2, align 4
  %12 = load ptr, ptr %3, align 8
  call void @insertAtEnd(ptr noundef %12, i32 noundef %11)
  br label %13, !structurizecfg.uniform !8

13:                                               ; preds = %8
  %14 = load i32, ptr %0, align 4
  %15 = add nsw i32 %14, 1
  store i32 %15, ptr %0, align 4
  br label %4, !llvm.loop !13, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @displayList.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %4
  %2 = load ptr, ptr %0, align 8
  %3 = icmp ne ptr %2, null
  br i1 %3, label %4, label %.exitStub, !structurizecfg.uniform !8

4:                                                ; preds = %1
  %5 = load i32, ptr %2, align 8
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %5)
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %0, align 8
  br label %1, !llvm.loop !14, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @search.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %10
  %4 = load ptr, ptr %0, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %.loopexit.exitStub

6:                                                ; preds = %3
  %7 = load i32, ptr %4, align 8
  %8 = load i32, ptr %1, align 4
  %9 = icmp ne i32 %7, %8
  br i1 %9, label %10, label %.exitStub

10:                                               ; preds = %6
  %11 = load i32, ptr %2, align 4
  %12 = add nsw i32 %11, 1
  store i32 %12, ptr %2, align 4
  %13 = load ptr, ptr %0, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  store ptr %15, ptr %0, align 8
  br label %3, !llvm.loop !15

.loopexit.exitStub:                               ; preds = %3
  ret i1 true

.exitStub:                                        ; preds = %6
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @insertAfter.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %9
  %3 = load ptr, ptr %0, align 8
  %4 = icmp ne ptr %3, null
  br i1 %4, label %5, label %.loopexit.exitStub

5:                                                ; preds = %2
  %6 = load i32, ptr %3, align 8
  %7 = load i32, ptr %1, align 4
  %8 = icmp ne i32 %6, %7
  br i1 %8, label %9, label %.exitStub

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  store ptr %11, ptr %0, align 8
  br label %2, !llvm.loop !16

.loopexit.exitStub:                               ; preds = %2
  ret i1 true

.exitStub:                                        ; preds = %5
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @insertBefore.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %11
  %3 = load ptr, ptr %0, align 8
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  %5 = load ptr, ptr %4, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %.loopexit.exitStub

7:                                                ; preds = %2
  %8 = load i32, ptr %5, align 8
  %9 = load i32, ptr %1, align 4
  %10 = icmp ne i32 %8, %9
  br i1 %10, label %11, label %.exitStub

11:                                               ; preds = %7
  store ptr %5, ptr %0, align 8
  br label %2, !llvm.loop !17

.loopexit.exitStub:                               ; preds = %2
  ret i1 true

.exitStub:                                        ; preds = %7
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal void @insertAtPosition.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %17
  %4 = load i32, ptr %0, align 4
  %5 = load i32, ptr %1, align 4
  %6 = sub nsw i32 %5, 1
  %7 = icmp slt i32 %4, %6
  br i1 %7, label %8, label %11, !structurizecfg.uniform !8

8:                                                ; preds = %3
  %9 = load ptr, ptr %2, align 8
  %10 = icmp ne ptr %9, null
  br label %11, !structurizecfg.uniform !8

11:                                               ; preds = %8, %3
  %12 = phi i1 [ false, %3 ], [ %10, %8 ]
  br i1 %12, label %13, label %.exitStub, !structurizecfg.uniform !8

13:                                               ; preds = %11
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds nuw %struct.node, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %2, align 8
  br label %17, !structurizecfg.uniform !8

17:                                               ; preds = %13
  %18 = load i32, ptr %0, align 4
  %19 = add nsw i32 %18, 1
  store i32 %19, ptr %0, align 4
  br label %3, !llvm.loop !18, !structurizecfg.uniform !8

.exitStub:                                        ; preds = %11
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @deleteNode.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %11
  %3 = load ptr, ptr %0, align 8
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  %5 = load ptr, ptr %4, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %.loopexit.exitStub

7:                                                ; preds = %2
  %8 = load i32, ptr %5, align 8
  %9 = load i32, ptr %1, align 4
  %10 = icmp ne i32 %8, %9
  br i1 %10, label %11, label %.exitStub

11:                                               ; preds = %7
  store ptr %5, ptr %0, align 8
  br label %2, !llvm.loop !19

.loopexit.exitStub:                               ; preds = %2
  ret i1 true

.exitStub:                                        ; preds = %7
  ret i1 false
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
!1 = !DIFile(filename: "benchmarks\\single-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!16 = distinct !{!16, !10}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !10}
!19 = distinct !{!19, !10}
