; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_oufqafbq\input.ll'
source_filename = "benchmarks\\doubly-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { ptr, i32, ptr }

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
  call void @llvm.va_start.p0(ptr nonnull %6)
  %7 = load ptr, ptr %6, align 8
  %8 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %7)
  store i32 %8, ptr %5, align 4
  call void @llvm.va_end.p0(ptr nonnull %6)
  call void @llvm.pseudoprobe(i64 -2178657047614540164, i64 1, i32 0, i64 -1)
  ret i32 %8
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = tail call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  call void @llvm.pseudoprobe(i64 -6033521565664902890, i64 1, i32 0, i64 -1)
  ret i32 %7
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
  %10 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %9)
  store i32 %10, ptr %7, align 4
  call void @llvm.va_end.p0(ptr nonnull %8)
  call void @llvm.pseudoprobe(i64 1240600777177905098, i64 1, i32 0, i64 -1)
  ret i32 %10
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
  %9 = tail call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 5230459023540845933, i64 1, i32 0, i64 -1)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %.reg2mem = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store ptr null, ptr %5, align 8
  %6 = tail call ptr @createList(ptr noundef null)
  store ptr %6, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1)
  br label %7

7:                                                ; preds = %89, %0
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@")
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@")
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07IGAEAOGD@9?4Quit?6?$AA@")
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %20 = load i32, ptr %2, align 4
  %21 = icmp eq i32 %20, 9
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1)
  br i1 %21, label %22, label %23

22:                                               ; preds = %7
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 16, i32 0, i64 -1)
  br label %90

23:                                               ; preds = %7
  store i32 %20, ptr %.reg2mem, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 17, i32 0, i64 -1)
  br label %24

24:                                               ; preds = %23
  %25 = icmp slt i32 %20, 5
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 18, i32 0, i64 -1)
  br i1 %25, label %34, label %26

26:                                               ; preds = %24
  %27 = icmp samesign ult i32 %20, 7
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 19, i32 0, i64 -1)
  br i1 %27, label %32, label %28

28:                                               ; preds = %26
  %29 = icmp samesign ult i32 %20, 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 20, i32 0, i64 -1)
  br i1 %29, label %78, label %30

30:                                               ; preds = %28
  %31 = icmp eq i32 %20, 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 21, i32 0, i64 -1)
  br i1 %31, label %84, label %._crit_edge

._crit_edge:                                      ; preds = %30
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 22, i32 0, i64 -1)
  br label %87

32:                                               ; preds = %26
  %33 = icmp samesign ult i32 %20, 6
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 23, i32 0, i64 -1)
  br i1 %33, label %61, label %69

34:                                               ; preds = %24
  %35 = icmp slt i32 %20, 3
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 24, i32 0, i64 -1)
  br i1 %35, label %38, label %36

36:                                               ; preds = %34
  %37 = icmp samesign ult i32 %20, 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 25, i32 0, i64 -1)
  br i1 %37, label %50, label %56

38:                                               ; preds = %34
  %39 = icmp slt i32 %20, 2
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 26, i32 0, i64 -1)
  br i1 %39, label %40, label %44

40:                                               ; preds = %38
  %41 = icmp eq i32 %20, 1
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 27, i32 0, i64 -1)
  br i1 %41, label %42, label %._crit_edge15

._crit_edge15:                                    ; preds = %40
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 28, i32 0, i64 -1)
  br label %87

42:                                               ; preds = %40
  %43 = load ptr, ptr %5, align 8
  call void @displayList(ptr noundef %43)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 29, i32 0, i64 -1)
  br label %89

44:                                               ; preds = %38
  %45 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %46 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %47 = load i32, ptr %3, align 4
  %48 = load ptr, ptr %5, align 8
  %49 = call ptr @insertInEmptyList(ptr noundef %48, i32 noundef %47)
  store ptr %49, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 31, i32 0, i64 -1)
  br label %89

50:                                               ; preds = %36
  %51 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %52 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %53 = load i32, ptr %3, align 4
  %54 = load ptr, ptr %5, align 8
  %55 = call ptr @insertInBeginning(ptr noundef %54, i32 noundef %53)
  store ptr %55, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 35, i32 0, i64 -1)
  br label %89

56:                                               ; preds = %36
  %57 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %58 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %59 = load i32, ptr %3, align 4
  %60 = load ptr, ptr %5, align 8
  call void @insertAtEnd(ptr noundef %60, i32 noundef %59)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 39, i32 0, i64 -1)
  br label %89

61:                                               ; preds = %32
  %62 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %63 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %64 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %65 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %66 = load i32, ptr %4, align 4
  %67 = load i32, ptr %3, align 4
  %68 = load ptr, ptr %5, align 8
  call void @insertAfter(ptr noundef %68, i32 noundef %67, i32 noundef %66)
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 43, i32 0, i64 -1)
  br label %89

69:                                               ; preds = %32
  %70 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %71 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %72 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %73 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %74 = load i32, ptr %4, align 4
  %75 = load i32, ptr %3, align 4
  %76 = load ptr, ptr %5, align 8
  %77 = call ptr @insertBefore(ptr noundef %76, i32 noundef %75, i32 noundef %74)
  store ptr %77, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 49, i32 0, i64 -1)
  br label %89

78:                                               ; preds = %28
  %79 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %80 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %81 = load i32, ptr %3, align 4
  %82 = load ptr, ptr %5, align 8
  %83 = call ptr @deleteNode(ptr noundef %82, i32 noundef %81)
  store ptr %83, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 55, i32 0, i64 -1)
  br label %89

84:                                               ; preds = %30
  %85 = load ptr, ptr %5, align 8
  %86 = call ptr @reverseList(ptr noundef %85)
  store ptr %86, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 59, i32 0, i64 -1)
  br label %89

87:                                               ; preds = %._crit_edge15, %._crit_edge
  %88 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 61, i32 0, i64 -1)
  br label %89

89:                                               ; preds = %87, %84, %78, %69, %61, %56, %50, %44, %42
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 63, i32 0, i64 -1)
  br label %7

90:                                               ; preds = %22
  %91 = load i32, ptr %1, align 4
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 64, i32 0, i64 -1)
  ret i32 %91
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %5)
  store ptr null, ptr %3, align 8
  %9 = load i32, ptr %5, align 4
  %10 = icmp eq i32 %9, 0
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 1, i32 0, i64 -1)
  br i1 %10, label %11, label %12

11:                                               ; preds = %1
  store ptr null, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 4, i32 0, i64 -1)
  br label %28

12:                                               ; preds = %1
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %14 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %6)
  %15 = load i32, ptr %6, align 4
  %16 = call ptr @insertInEmptyList(ptr noundef null, i32 noundef %15)
  store ptr %16, ptr %3, align 8
  store i32 2, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 5, i32 0, i64 -1)
  br label %17

17:                                               ; preds = %25, %12
  %18 = load i32, ptr %4, align 4
  %19 = load i32, ptr %5, align 4
  %20 = icmp sle i32 %18, %19
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 9, i32 0, i64 -1)
  br i1 %20, label %21, label %27

21:                                               ; preds = %17
  %22 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %23 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %6)
  %24 = load i32, ptr %6, align 4
  call void @insertAtEnd(ptr noundef %16, i32 noundef %24)
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 10, i32 0, i64 -1)
  br label %25

25:                                               ; preds = %21
  %26 = add nsw i32 %18, 1
  store i32 %26, ptr %4, align 4
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 14, i32 0, i64 -1)
  br label %17, !llvm.loop !30

27:                                               ; preds = %17
  store ptr %16, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 15, i32 0, i64 -1)
  br label %28

28:                                               ; preds = %27, %11
  %29 = load ptr, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 -579796838798805386, i64 16, i32 0, i64 -1)
  ret ptr %29
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call ptr @__acrt_iob_func(i32 noundef 1)
  %7 = call i32 @_vfprintf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.pseudoprobe(i64 7383291119112528047, i64 1, i32 0, i64 -1)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr nonnull %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call ptr @__acrt_iob_func(i32 noundef 0)
  %7 = call i32 @_vfscanf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr nonnull %4)
  call void @llvm.pseudoprobe(i64 4001416940554001468, i64 1, i32 0, i64 -1)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 1, i32 0, i64 -1)
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 2, i32 0, i64 -1)
  br label %20

7:                                                ; preds = %1
  store ptr %0, ptr %3, align 8
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 4, i32 0, i64 -1)
  br label %9

9:                                                ; preds = %12, %7
  %10 = load ptr, ptr %3, align 8
  %11 = icmp ne ptr %10, null
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 6, i32 0, i64 -1)
  br i1 %11, label %12, label %18

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 1
  %14 = load i32, ptr %13, align 8
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %14)
  %16 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  store ptr %17, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 7, i32 0, i64 -1)
  br label %9, !llvm.loop !32

18:                                               ; preds = %9
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 9, i32 0, i64 -1)
  br label %20

20:                                               ; preds = %18, %5
  call void @llvm.pseudoprobe(i64 3153621217108028480, i64 11, i32 0, i64 -1)
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = tail call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %6, ptr %5, align 8
  %7 = getelementptr inbounds nuw %0, ptr %6, i32 0, i32 1
  store i32 %1, ptr %7, align 8
  store ptr null, ptr %6, align 8
  %8 = getelementptr inbounds nuw %0, ptr %6, i32 0, i32 2
  store ptr null, ptr %8, align 8
  store ptr %6, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 6218662787341196528, i64 1, i32 0, i64 -1)
  ret ptr %6
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = tail call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %6, ptr %5, align 8
  %7 = getelementptr inbounds nuw %0, ptr %6, i32 0, i32 1
  store i32 %1, ptr %7, align 8
  store ptr null, ptr %6, align 8
  %8 = getelementptr inbounds nuw %0, ptr %6, i32 0, i32 2
  store ptr %0, ptr %8, align 8
  store ptr %6, ptr %0, align 8
  store ptr %6, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8832586404703937423, i64 1, i32 0, i64 -1)
  ret ptr %6
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %7 = tail call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %7, ptr %5, align 8
  %8 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 1
  store i32 %1, ptr %8, align 8
  store ptr %0, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 1, i32 0, i64 -1)
  br label %9

9:                                                ; preds = %14, %2
  %10 = load ptr, ptr %6, align 8
  %11 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  %13 = icmp ne ptr %12, null
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 3, i32 0, i64 -1)
  br i1 %13, label %14, label %15

14:                                               ; preds = %9
  store ptr %12, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 4, i32 0, i64 -1)
  br label %9, !llvm.loop !33

15:                                               ; preds = %9
  store ptr %7, ptr %11, align 8
  %16 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 2
  store ptr null, ptr %16, align 8
  store ptr %10, ptr %7, align 8
  call void @llvm.pseudoprobe(i64 2513028884163909665, i64 5, i32 0, i64 -1)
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
  %9 = tail call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %9, ptr %7, align 8
  %10 = getelementptr inbounds nuw %0, ptr %9, i32 0, i32 1
  store i32 %1, ptr %10, align 8
  store ptr %0, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 1, i32 0, i64 -1)
  br label %11

11:                                               ; preds = %19, %3
  %12 = load ptr, ptr %8, align 8
  %13 = icmp ne ptr %12, null
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 3, i32 0, i64 -1)
  br i1 %13, label %14, label %._crit_edge

._crit_edge:                                      ; preds = %11
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 4, i32 0, i64 -1)
  br label %22

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 1
  %16 = load i32, ptr %15, align 8
  %17 = icmp eq i32 %16, %2
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 5, i32 0, i64 -1)
  br i1 %17, label %18, label %19

18:                                               ; preds = %14
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 6, i32 0, i64 -1)
  br label %22

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 2
  %21 = load ptr, ptr %20, align 8
  store ptr %21, ptr %8, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 7, i32 0, i64 -1)
  br label %11, !llvm.loop !34

22:                                               ; preds = %._crit_edge, %18
  %23 = icmp eq ptr %12, null
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 8, i32 0, i64 -1)
  br i1 %23, label %24, label %26

24:                                               ; preds = %22
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 9, i32 0, i64 -1)
  br label %34

26:                                               ; preds = %22
  store ptr %12, ptr %9, align 8
  %27 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 2
  %28 = load ptr, ptr %27, align 8
  %29 = getelementptr inbounds nuw %0, ptr %9, i32 0, i32 2
  store ptr %28, ptr %29, align 8
  %30 = load ptr, ptr %27, align 8
  %31 = icmp ne ptr %30, null
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 11, i32 0, i64 -1)
  br i1 %31, label %32, label %._crit_edge1

._crit_edge1:                                     ; preds = %26
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 12, i32 0, i64 -1)
  br label %33

32:                                               ; preds = %26
  store ptr %9, ptr %30, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 13, i32 0, i64 -1)
  br label %33

33:                                               ; preds = %._crit_edge1, %32
  store ptr %9, ptr %27, align 8
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 14, i32 0, i64 -1)
  br label %34

34:                                               ; preds = %33, %24
  call void @llvm.pseudoprobe(i64 -9015482139287053774, i64 15, i32 0, i64 -1)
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
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 1, i32 0, i64 -1)
  br i1 %10, label %11, label %13

11:                                               ; preds = %3
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  store ptr %0, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 2, i32 0, i64 -1)
  br label %45

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = icmp eq i32 %15, %2
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 4, i32 0, i64 -1)
  br i1 %16, label %17, label %21

17:                                               ; preds = %13
  %18 = tail call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %18, ptr %8, align 8
  %19 = getelementptr inbounds nuw %0, ptr %18, i32 0, i32 1
  store i32 %1, ptr %19, align 8
  store ptr null, ptr %18, align 8
  %20 = getelementptr inbounds nuw %0, ptr %18, i32 0, i32 2
  store ptr %0, ptr %20, align 8
  store ptr %18, ptr %0, align 8
  store ptr %18, ptr %7, align 8
  store ptr %18, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 5, i32 0, i64 -1)
  br label %45

21:                                               ; preds = %13
  store ptr %0, ptr %9, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 7, i32 0, i64 -1)
  br label %22

22:                                               ; preds = %30, %21
  %23 = load ptr, ptr %9, align 8
  %24 = icmp ne ptr %23, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 8, i32 0, i64 -1)
  br i1 %24, label %25, label %._crit_edge

._crit_edge:                                      ; preds = %22
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 9, i32 0, i64 -1)
  br label %33

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw %0, ptr %23, i32 0, i32 1
  %27 = load i32, ptr %26, align 8
  %28 = icmp eq i32 %27, %2
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 10, i32 0, i64 -1)
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 11, i32 0, i64 -1)
  br label %33

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw %0, ptr %23, i32 0, i32 2
  %32 = load ptr, ptr %31, align 8
  store ptr %32, ptr %9, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 12, i32 0, i64 -1)
  br label %22, !llvm.loop !35

33:                                               ; preds = %._crit_edge, %29
  %34 = icmp eq ptr %23, null
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 13, i32 0, i64 -1)
  br i1 %34, label %35, label %37

35:                                               ; preds = %33
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 14, i32 0, i64 -1)
  br label %44

37:                                               ; preds = %33
  %38 = tail call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %38, ptr %8, align 8
  %39 = getelementptr inbounds nuw %0, ptr %38, i32 0, i32 1
  store i32 %1, ptr %39, align 8
  %40 = load ptr, ptr %23, align 8
  store ptr %40, ptr %38, align 8
  %41 = getelementptr inbounds nuw %0, ptr %38, i32 0, i32 2
  store ptr %23, ptr %41, align 8
  %42 = load ptr, ptr %23, align 8
  %43 = getelementptr inbounds nuw %0, ptr %42, i32 0, i32 2
  store ptr %38, ptr %43, align 8
  store ptr %38, ptr %23, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 16, i32 0, i64 -1)
  br label %44

44:                                               ; preds = %37, %35
  store ptr %0, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 18, i32 0, i64 -1)
  br label %45

45:                                               ; preds = %44, %17, %11
  %46 = load ptr, ptr %4, align 8
  call void @llvm.pseudoprobe(i64 -8686580269943458519, i64 19, i32 0, i64 -1)
  ret ptr %46
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %7 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 1, i32 0, i64 -1)
  br i1 %7, label %8, label %10

8:                                                ; preds = %2
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  store ptr %0, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 2, i32 0, i64 -1)
  br label %57

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 4, i32 0, i64 -1)
  br i1 %13, label %14, label %23

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %16 = load i32, ptr %15, align 8
  %17 = icmp eq i32 %16, %1
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 5, i32 0, i64 -1)
  br i1 %17, label %18, label %19

18:                                               ; preds = %14
  store ptr %0, ptr %6, align 8
  store ptr null, ptr %5, align 8
  tail call void @free(ptr noundef nonnull %0)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 6, i32 0, i64 -1)
  br label %21

19:                                               ; preds = %14
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 8, i32 0, i64 -1)
  br label %21

21:                                               ; preds = %19, %18
  %22 = load ptr, ptr %5, align 8
  store ptr %22, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 10, i32 0, i64 -1)
  br label %57

23:                                               ; preds = %10
  %24 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 1
  %25 = load i32, ptr %24, align 8
  %26 = icmp eq i32 %25, %1
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 11, i32 0, i64 -1)
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  store ptr %0, ptr %6, align 8
  store ptr %12, ptr %5, align 8
  store ptr null, ptr %12, align 8
  tail call void @free(ptr noundef nonnull %0)
  store ptr %12, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 12, i32 0, i64 -1)
  br label %57

28:                                               ; preds = %23
  store ptr %12, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 14, i32 0, i64 -1)
  br label %29

29:                                               ; preds = %39, %28
  %30 = load ptr, ptr %6, align 8
  %31 = getelementptr inbounds nuw %0, ptr %30, i32 0, i32 2
  %32 = load ptr, ptr %31, align 8
  %33 = icmp ne ptr %32, null
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 15, i32 0, i64 -1)
  br i1 %33, label %34, label %._crit_edge

._crit_edge:                                      ; preds = %29
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 16, i32 0, i64 -1)
  br label %40

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw %0, ptr %30, i32 0, i32 1
  %36 = load i32, ptr %35, align 8
  %37 = icmp eq i32 %36, %1
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 17, i32 0, i64 -1)
  br i1 %37, label %38, label %39

38:                                               ; preds = %34
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 18, i32 0, i64 -1)
  br label %40

39:                                               ; preds = %34
  store ptr %32, ptr %6, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 19, i32 0, i64 -1)
  br label %29, !llvm.loop !36

40:                                               ; preds = %._crit_edge, %38
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 20, i32 0, i64 -1)
  br i1 %33, label %41, label %46

41:                                               ; preds = %40
  %42 = load ptr, ptr %30, align 8
  %43 = getelementptr inbounds nuw %0, ptr %42, i32 0, i32 2
  store ptr %32, ptr %43, align 8
  %44 = load ptr, ptr %30, align 8
  %45 = load ptr, ptr %31, align 8
  store ptr %44, ptr %45, align 8
  tail call void @free(ptr noundef nonnull %30)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 21, i32 0, i64 -1)
  br label %56

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw %0, ptr %30, i32 0, i32 1
  %48 = load i32, ptr %47, align 8
  %49 = icmp eq i32 %48, %1
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 23, i32 0, i64 -1)
  br i1 %49, label %50, label %53

50:                                               ; preds = %46
  %51 = load ptr, ptr %30, align 8
  %52 = getelementptr inbounds nuw %0, ptr %51, i32 0, i32 2
  store ptr null, ptr %52, align 8
  tail call void @free(ptr noundef nonnull %30)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 24, i32 0, i64 -1)
  br label %55

53:                                               ; preds = %46
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 26, i32 0, i64 -1)
  br label %55

55:                                               ; preds = %53, %50
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 28, i32 0, i64 -1)
  br label %56

56:                                               ; preds = %55, %41
  store ptr %0, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 29, i32 0, i64 -1)
  br label %57

57:                                               ; preds = %56, %27, %21, %8
  %58 = load ptr, ptr %3, align 8
  call void @llvm.pseudoprobe(i64 8137270386883048695, i64 30, i32 0, i64 -1)
  ret ptr %58
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @reverseList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %6 = icmp eq ptr %0, null
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 1, i32 0, i64 -1)
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  store ptr %0, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 2, i32 0, i64 -1)
  br label %21

8:                                                ; preds = %1
  store ptr %0, ptr %4, align 8
  %9 = getelementptr inbounds nuw %0, ptr %0, i32 0, i32 2
  %10 = load ptr, ptr %9, align 8
  store ptr %10, ptr %5, align 8
  store ptr null, ptr %9, align 8
  store ptr %10, ptr %0, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 3, i32 0, i64 -1)
  br label %11

11:                                               ; preds = %14, %8
  %12 = load ptr, ptr %5, align 8
  %13 = icmp ne ptr %12, null
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 4, i32 0, i64 -1)
  br i1 %13, label %14, label %19

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %12, align 8
  %17 = load ptr, ptr %4, align 8
  store ptr %17, ptr %15, align 8
  store ptr %12, ptr %4, align 8
  %18 = load ptr, ptr %12, align 8
  store ptr %18, ptr %5, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 5, i32 0, i64 -1)
  br label %11, !llvm.loop !37

19:                                               ; preds = %11
  %20 = load ptr, ptr %4, align 8
  store ptr %20, ptr %3, align 8
  store ptr %20, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 6, i32 0, i64 -1)
  br label %21

21:                                               ; preds = %19, %7
  %22 = load ptr, ptr %2, align 8
  call void @llvm.pseudoprobe(i64 8973317739345246896, i64 7, i32 0, i64 -1)
  ret ptr %22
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
  %9 = tail call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 4600520502581911801, i64 1, i32 0, i64 -1)
  ret i32 %9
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
  %.reg2mem = alloca i32, align 4
  %.reg2mem1 = alloca i32, align 4
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %12 = tail call ptr @__local_stdio_printf_options()
  %13 = load i64, ptr %12, align 8
  %14 = or i64 %13, 1
  %15 = tail call i32 @__stdio_common_vsprintf(i64 noundef %14, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  store i32 %15, ptr %11, align 4
  %16 = icmp slt i32 %15, 0
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 1, i32 0, i64 -1)
  br i1 %16, label %17, label %18

17:                                               ; preds = %5
  store i32 -1, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 4, i32 0, i64 -1)
  br label %19

18:                                               ; preds = %5
  store i32 %15, ptr %.reg2mem, align 4
  store i32 %15, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 5, i32 0, i64 -1)
  br label %19

19:                                               ; preds = %18, %17
  %.reload2 = load i32, ptr %.reg2mem1, align 4
  call void @llvm.pseudoprobe(i64 1897431810639763529, i64 6, i32 0, i64 -1)
  ret i32 %.reload2
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2737992687029287256, i64 1, i32 0, i64 -1)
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
  %9 = tail call ptr @__local_stdio_printf_options()
  %10 = load i64, ptr %9, align 8
  %11 = tail call i32 @__stdio_common_vfprintf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 3267398248104778570, i64 1, i32 0, i64 -1)
  ret i32 %11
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
  %9 = tail call ptr @__local_stdio_scanf_options()
  %10 = load i64, ptr %9, align 8
  %11 = tail call i32 @__stdio_common_vfscanf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  call void @llvm.pseudoprobe(i64 4531308752831133499, i64 1, i32 0, i64 -1)
  ret i32 %11
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  call void @llvm.pseudoprobe(i64 -2414486288874940241, i64 1, i32 0, i64 -1)
  ret ptr @1
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

; Function Attrs: noreturn
declare void @llvm.wasm.throw(i32 immarg, ptr) #5

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #5 = { noreturn }
attributes #6 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}
!llvm.pseudo_probe_desc = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\doubly-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!12 = !{i64 -2624081020897602054, i64 10696651721079363, !"main"}
!13 = !{i64 -579796838798805386, i64 2251954879650522, !"createList"}
!14 = !{i64 7383291119112528047, i64 562954248388607, !"printf"}
!15 = !{i64 4001416940554001468, i64 562954248388607, !"scanf"}
!16 = !{i64 3153621217108028480, i64 1126040162866962, !"displayList"}
!17 = !{i64 6218662787341196528, i64 281479271677951, !"insertInEmptyList"}
!18 = !{i64 -8832586404703937423, i64 281479271677951, !"insertInBeginning"}
!19 = !{i64 2513028884163909665, i64 281545371785901, !"insertAtEnd"}
!20 = !{i64 -9015482139287053774, i64 563225219047344, !"insertAfter"}
!21 = !{i64 -8686580269943458519, i64 1126228631584612, !"insertBefore"}
!22 = !{i64 8137270386883048695, i64 1970843303421009, !"deleteNode"}
!23 = !{i64 8973317739345246896, i64 138242306811, !"reverseList"}
!24 = !{i64 4600520502581911801, i64 281479271677951, !"_vsprintf_l"}
!25 = !{i64 1897431810639763529, i64 563021840832870, !"_vsnprintf_l"}
!26 = !{i64 -2737992687029287256, i64 4294967295, !"__local_stdio_printf_options"}
!27 = !{i64 3267398248104778570, i64 562954248388607, !"_vfprintf_l"}
!28 = !{i64 4531308752831133499, i64 562954248388607, !"_vfscanf_l"}
!29 = !{i64 -2414486288874940241, i64 4294967295, !"__local_stdio_scanf_options"}
!30 = distinct !{!30, !31}
!31 = !{!"llvm.loop.mustprogress"}
!32 = distinct !{!32, !31}
!33 = distinct !{!33, !31}
!34 = distinct !{!34, !31}
!35 = distinct !{!35, !31}
!36 = distinct !{!36, !31}
!37 = distinct !{!37, !31}
