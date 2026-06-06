; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_phwlxsov\input.ll'
source_filename = "benchmarks\\binary-search-tree-non-recursive-op.c"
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

$"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" = comdat any

$"??_C@_09ONGFEOHF@2?4Search?6?$AA@" = comdat any

$"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" = comdat any

$"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" = comdat any

$"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@" = comdat any

$"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@" = comdat any

$"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = comdat any

$"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" = comdat any

$"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = comdat any

$"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = comdat any

$"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = comdat any

$"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display Tree\0A\00", comdat, align 1
@"??_C@_09ONGFEOHF@2?4Search?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"2.Search\0A\00", comdat, align 1
@"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"3.Insert a new node\0A\00", comdat, align 1
@"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"4.Delete a node\0A\00", comdat, align 1
@"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"5.Find minimum\0A\00", comdat, align 1
@"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"6.Find maximum\0A\00", comdat, align 1
@"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"7.Quit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be searched : \00", comdat, align 1
@"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Key not found\0A\00", comdat, align 1
@"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"Key found\0A\00", comdat, align 1
@"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be inserted : \00", comdat, align 1
@"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Enter the key to be deleted : \00", comdat, align 1
@"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Tree is empty\0A\00", comdat, align 1
@"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Minimum key is %d\0A\00", comdat, align 1
@"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Maximum key is %d\0A\00", comdat, align 1
@"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"%d already present in the tree\0A\00", comdat, align 1
@"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"%d not found\0A\00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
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
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store ptr null, ptr %2, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %0
  call void @main.extracted(ptr nonnull %4, ptr nonnull %2, ptr nonnull %3, ptr nonnull %5)
  br label %6

6:                                                ; preds = %codeRepl
  br label %7

7:                                                ; preds = %6
  %8 = load i32, ptr %1, align 4
  ret i32 %8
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
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  br label %26

9:                                                ; preds = %2
  %10 = load i32, ptr %3, align 4
  %11 = add nsw i32 %10, 1
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  call void @display(ptr noundef %14, i32 noundef %11)
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  store i32 0, ptr %5, align 4
  br label %codeRepl

codeRepl:                                         ; preds = %9
  call void @display.extracted(ptr nonnull %5, ptr nonnull %3)
  br label %16

16:                                               ; preds = %codeRepl
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load i32, ptr %18, align 8
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %19)
  %21 = load i32, ptr %3, align 4
  %22 = add nsw i32 %21, 1
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 0
  %25 = load ptr, ptr %24, align 8
  call void @display(ptr noundef %25, i32 noundef %22)
  br label %26

26:                                               ; preds = %16, %8
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @search(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %2
  %targetBlock = call i1 @search.extracted(ptr nonnull %5, ptr nonnull %4)
  br i1 %targetBlock, label %8, label %6

6:                                                ; preds = %codeRepl
  %7 = load ptr, ptr %5, align 8
  store ptr %7, ptr %3, align 8
  br label %9

8:                                                ; preds = %codeRepl
  store ptr null, ptr %3, align 8
  br label %9

9:                                                ; preds = %8, %6
  %10 = load ptr, ptr %3, align 8
  ret ptr %10
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %9 = load ptr, ptr %5, align 8
  store ptr %9, ptr %8, align 8
  store ptr null, ptr %7, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %2
  %targetBlock = call i1 @insertNode.extracted(ptr nonnull %8, ptr nonnull %7, ptr nonnull %4)
  br i1 %targetBlock, label %14, label %10

10:                                               ; preds = %codeRepl
  %11 = load i32, ptr %4, align 4
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@", i32 noundef %11)
  %13 = load ptr, ptr %5, align 8
  store ptr %13, ptr %3, align 8
  br label %38

14:                                               ; preds = %codeRepl
  %15 = load i32, ptr %4, align 4
  %16 = call ptr @getnode(i32 noundef %15)
  store ptr %16, ptr %6, align 8
  %17 = load ptr, ptr %7, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %21

19:                                               ; preds = %14
  %20 = load ptr, ptr %6, align 8
  store ptr %20, ptr %5, align 8
  br label %36

21:                                               ; preds = %14
  %22 = load i32, ptr %4, align 4
  %23 = load ptr, ptr %7, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 1
  %25 = load i32, ptr %24, align 8
  %26 = icmp slt i32 %22, %25
  br i1 %26, label %27, label %31

27:                                               ; preds = %21
  %28 = load ptr, ptr %6, align 8
  %29 = load ptr, ptr %7, align 8
  %30 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 0
  store ptr %28, ptr %30, align 8
  br label %35

31:                                               ; preds = %21
  %32 = load ptr, ptr %6, align 8
  %33 = load ptr, ptr %7, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 2
  store ptr %32, ptr %34, align 8
  br label %35

35:                                               ; preds = %31, %27
  br label %36

36:                                               ; preds = %35, %19
  %37 = load ptr, ptr %5, align 8
  store ptr %37, ptr %3, align 8
  br label %38

38:                                               ; preds = %36, %10
  %39 = load ptr, ptr %3, align 8
  ret ptr %39
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %7, align 8
  store ptr null, ptr %6, align 8
  br label %12

12:                                               ; preds = %37, %2
  %13 = load ptr, ptr %7, align 8
  %14 = icmp ne ptr %13, null
  br i1 %14, label %15, label %38

15:                                               ; preds = %12
  %16 = load i32, ptr %4, align 4
  %17 = load ptr, ptr %7, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load i32, ptr %18, align 8
  %20 = icmp eq i32 %16, %19
  br i1 %20, label %21, label %22

21:                                               ; preds = %15
  br label %38

22:                                               ; preds = %15
  %23 = load ptr, ptr %7, align 8
  store ptr %23, ptr %6, align 8
  %24 = load i32, ptr %4, align 4
  %25 = load ptr, ptr %7, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  %27 = load i32, ptr %26, align 8
  %28 = icmp slt i32 %24, %27
  br i1 %28, label %29, label %33

29:                                               ; preds = %22
  %30 = load ptr, ptr %7, align 8
  %31 = getelementptr inbounds nuw %struct.node, ptr %30, i32 0, i32 0
  %32 = load ptr, ptr %31, align 8
  store ptr %32, ptr %7, align 8
  br label %37

33:                                               ; preds = %22
  %34 = load ptr, ptr %7, align 8
  %35 = getelementptr inbounds nuw %struct.node, ptr %34, i32 0, i32 2
  %36 = load ptr, ptr %35, align 8
  store ptr %36, ptr %7, align 8
  br label %37

37:                                               ; preds = %33, %29
  br label %12, !llvm.loop !8

38:                                               ; preds = %21, %12
  %39 = load ptr, ptr %7, align 8
  %40 = icmp eq ptr %39, null
  br i1 %40, label %41, label %45

41:                                               ; preds = %38
  %42 = load i32, ptr %4, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %42)
  %44 = load ptr, ptr %5, align 8
  store ptr %44, ptr %3, align 8
  br label %104

45:                                               ; preds = %38
  %46 = load ptr, ptr %7, align 8
  %47 = getelementptr inbounds nuw %struct.node, ptr %46, i32 0, i32 0
  %48 = load ptr, ptr %47, align 8
  %49 = icmp ne ptr %48, null
  br i1 %49, label %50, label %68

50:                                               ; preds = %45
  %51 = load ptr, ptr %7, align 8
  %52 = getelementptr inbounds nuw %struct.node, ptr %51, i32 0, i32 2
  %53 = load ptr, ptr %52, align 8
  %54 = icmp ne ptr %53, null
  br i1 %54, label %55, label %68

55:                                               ; preds = %50
  %56 = load ptr, ptr %7, align 8
  store ptr %56, ptr %10, align 8
  %57 = load ptr, ptr %7, align 8
  %58 = getelementptr inbounds nuw %struct.node, ptr %57, i32 0, i32 2
  %59 = load ptr, ptr %58, align 8
  store ptr %59, ptr %9, align 8
  br label %codeRepl

codeRepl:                                         ; preds = %55
  call void @deleteNode.extracted(ptr nonnull %9, ptr nonnull %10)
  br label %60

60:                                               ; preds = %codeRepl
  %61 = load ptr, ptr %9, align 8
  %62 = getelementptr inbounds nuw %struct.node, ptr %61, i32 0, i32 1
  %63 = load i32, ptr %62, align 8
  %64 = load ptr, ptr %7, align 8
  %65 = getelementptr inbounds nuw %struct.node, ptr %64, i32 0, i32 1
  store i32 %63, ptr %65, align 8
  %66 = load ptr, ptr %9, align 8
  store ptr %66, ptr %7, align 8
  %67 = load ptr, ptr %10, align 8
  store ptr %67, ptr %6, align 8
  br label %68

68:                                               ; preds = %60, %50, %45
  %69 = load ptr, ptr %7, align 8
  %70 = getelementptr inbounds nuw %struct.node, ptr %69, i32 0, i32 0
  %71 = load ptr, ptr %70, align 8
  %72 = icmp ne ptr %71, null
  br i1 %72, label %73, label %77

73:                                               ; preds = %68
  %74 = load ptr, ptr %7, align 8
  %75 = getelementptr inbounds nuw %struct.node, ptr %74, i32 0, i32 0
  %76 = load ptr, ptr %75, align 8
  store ptr %76, ptr %8, align 8
  br label %81

77:                                               ; preds = %68
  %78 = load ptr, ptr %7, align 8
  %79 = getelementptr inbounds nuw %struct.node, ptr %78, i32 0, i32 2
  %80 = load ptr, ptr %79, align 8
  store ptr %80, ptr %8, align 8
  br label %81

81:                                               ; preds = %77, %73
  %82 = load ptr, ptr %6, align 8
  %83 = icmp eq ptr %82, null
  br i1 %83, label %84, label %86

84:                                               ; preds = %81
  %85 = load ptr, ptr %8, align 8
  store ptr %85, ptr %5, align 8
  br label %101

86:                                               ; preds = %81
  %87 = load ptr, ptr %7, align 8
  %88 = load ptr, ptr %6, align 8
  %89 = getelementptr inbounds nuw %struct.node, ptr %88, i32 0, i32 0
  %90 = load ptr, ptr %89, align 8
  %91 = icmp eq ptr %87, %90
  br i1 %91, label %92, label %96

92:                                               ; preds = %86
  %93 = load ptr, ptr %8, align 8
  %94 = load ptr, ptr %6, align 8
  %95 = getelementptr inbounds nuw %struct.node, ptr %94, i32 0, i32 0
  store ptr %93, ptr %95, align 8
  br label %100

96:                                               ; preds = %86
  %97 = load ptr, ptr %8, align 8
  %98 = load ptr, ptr %6, align 8
  %99 = getelementptr inbounds nuw %struct.node, ptr %98, i32 0, i32 2
  store ptr %97, ptr %99, align 8
  br label %100

100:                                              ; preds = %96, %92
  br label %101

101:                                              ; preds = %100, %84
  %102 = load ptr, ptr %7, align 8
  call void @free(ptr noundef %102)
  %103 = load ptr, ptr %5, align 8
  store ptr %103, ptr %3, align 8
  br label %104

104:                                              ; preds = %101, %41
  %105 = load ptr, ptr %3, align 8
  ret ptr %105
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @Min(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %10

7:                                                ; preds = %1
  br label %codeRepl

codeRepl:                                         ; preds = %7
  call void @Min.extracted(ptr nonnull %3)
  br label %8

8:                                                ; preds = %codeRepl
  %9 = load ptr, ptr %3, align 8
  store ptr %9, ptr %2, align 8
  br label %10

10:                                               ; preds = %8, %6
  %11 = load ptr, ptr %2, align 8
  ret ptr %11
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @Max(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store ptr null, ptr %2, align 8
  br label %10

7:                                                ; preds = %1
  br label %codeRepl

codeRepl:                                         ; preds = %7
  call void @Max.extracted(ptr nonnull %3)
  br label %8

8:                                                ; preds = %codeRepl
  %9 = load ptr, ptr %3, align 8
  store ptr %9, ptr %2, align 8
  br label %10

10:                                               ; preds = %8, %6
  %11 = load ptr, ptr %2, align 8
  ret ptr %11
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @getnode(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  %4 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %4, ptr %3, align 8
  %5 = load i32, ptr %2, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %6, i32 0, i32 1
  store i32 %5, ptr %7, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  store ptr null, ptr %9, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 2
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %3, align 8
  ret ptr %12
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
define internal void @main.extracted(ptr %0, ptr %1, ptr %2, ptr %3) #0 {
newFuncRoot:
  br label %4

4:                                                ; preds = %newFuncRoot, %72
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09ONGFEOHF@2?4Search?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@")
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@")
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07JDIOBMFB@7?4Quit?6?$AA@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %14 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %0)
  %15 = load i32, ptr %0, align 4
  %16 = icmp eq i32 %15, 7
  br i1 %16, label %.exitStub, label %17

17:                                               ; preds = %4
  %18 = load i32, ptr %0, align 4
  switch i32 %18, label %72 [
    i32 1, label %70
    i32 2, label %57
    i32 3, label %51
    i32 4, label %45
    i32 5, label %32
    i32 6, label %19
  ]

19:                                               ; preds = %17
  %20 = load ptr, ptr %1, align 8
  %21 = call ptr @Max(ptr noundef %20)
  store ptr %21, ptr %2, align 8
  %22 = load ptr, ptr %2, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %29, label %24

24:                                               ; preds = %19
  %25 = load ptr, ptr %2, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  %27 = load i32, ptr %26, align 8
  %28 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %27)
  br label %31

29:                                               ; preds = %19
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %31

31:                                               ; preds = %24, %29
  br label %72

32:                                               ; preds = %17
  %33 = load ptr, ptr %1, align 8
  %34 = call ptr @Min(ptr noundef %33)
  store ptr %34, ptr %2, align 8
  %35 = load ptr, ptr %2, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %42, label %37

37:                                               ; preds = %32
  %38 = load ptr, ptr %2, align 8
  %39 = getelementptr inbounds nuw %struct.node, ptr %38, i32 0, i32 1
  %40 = load i32, ptr %39, align 8
  %41 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %40)
  br label %44

42:                                               ; preds = %32
  %43 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %44

44:                                               ; preds = %37, %42
  br label %72

45:                                               ; preds = %17
  %46 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@")
  %47 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %48 = load i32, ptr %3, align 4
  %49 = load ptr, ptr %1, align 8
  %50 = call ptr @deleteNode(ptr noundef %49, i32 noundef %48)
  store ptr %50, ptr %1, align 8
  br label %72

51:                                               ; preds = %17
  %52 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@")
  %53 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %54 = load i32, ptr %3, align 4
  %55 = load ptr, ptr %1, align 8
  %56 = call ptr @insertNode(ptr noundef %55, i32 noundef %54)
  store ptr %56, ptr %1, align 8
  br label %72

57:                                               ; preds = %17
  %58 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@")
  %59 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %60 = load i32, ptr %3, align 4
  %61 = load ptr, ptr %1, align 8
  %62 = call ptr @search(ptr noundef %61, i32 noundef %60)
  store ptr %62, ptr %2, align 8
  %63 = load ptr, ptr %2, align 8
  %64 = icmp eq ptr %63, null
  br i1 %64, label %67, label %65

65:                                               ; preds = %57
  %66 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@")
  br label %69

67:                                               ; preds = %57
  %68 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@")
  br label %69

69:                                               ; preds = %65, %67
  br label %72

70:                                               ; preds = %17
  %71 = load ptr, ptr %1, align 8
  call void @display(ptr noundef %71, i32 noundef 0)
  br label %72

72:                                               ; preds = %31, %44, %45, %51, %69, %70, %17
  br label %4

.exitStub:                                        ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @display.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %8
  %3 = load i32, ptr %0, align 4
  %4 = load i32, ptr %1, align 4
  %5 = icmp slt i32 %3, %4
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %2
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  br label %8

8:                                                ; preds = %6
  %9 = load i32, ptr %0, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr %0, align 4
  br label %2, !llvm.loop !10

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @search.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %26
  %3 = load ptr, ptr %0, align 8
  %4 = icmp ne ptr %3, null
  br i1 %4, label %5, label %.exitStub

5:                                                ; preds = %2
  %6 = load i32, ptr %1, align 4
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 1
  %9 = load i32, ptr %8, align 8
  %10 = icmp slt i32 %6, %9
  br i1 %10, label %22, label %11

11:                                               ; preds = %5
  %12 = load i32, ptr %1, align 4
  %13 = load ptr, ptr %0, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = icmp sgt i32 %12, %15
  br i1 %16, label %17, label %.exitStub1

17:                                               ; preds = %11
  %18 = load ptr, ptr %0, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 2
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %0, align 8
  br label %21

21:                                               ; preds = %17
  br label %26

22:                                               ; preds = %5
  %23 = load ptr, ptr %0, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 0
  %25 = load ptr, ptr %24, align 8
  store ptr %25, ptr %0, align 8
  br label %26

26:                                               ; preds = %21, %22
  br label %2, !llvm.loop !11

.exitStub:                                        ; preds = %2
  ret i1 true

.exitStub1:                                       ; preds = %11
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal i1 @insertNode.extracted(ptr %0, ptr %1, ptr %2) #0 {
newFuncRoot:
  br label %3

3:                                                ; preds = %newFuncRoot, %28
  %4 = load ptr, ptr %0, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %3
  %7 = load ptr, ptr %0, align 8
  store ptr %7, ptr %1, align 8
  %8 = load i32, ptr %2, align 4
  %9 = load ptr, ptr %0, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  %11 = load i32, ptr %10, align 8
  %12 = icmp slt i32 %8, %11
  br i1 %12, label %24, label %13

13:                                               ; preds = %6
  %14 = load i32, ptr %2, align 4
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 1
  %17 = load i32, ptr %16, align 8
  %18 = icmp sgt i32 %14, %17
  br i1 %18, label %19, label %.exitStub1

19:                                               ; preds = %13
  %20 = load ptr, ptr %0, align 8
  %21 = getelementptr inbounds nuw %struct.node, ptr %20, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  store ptr %22, ptr %0, align 8
  br label %23

23:                                               ; preds = %19
  br label %28

24:                                               ; preds = %6
  %25 = load ptr, ptr %0, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26, align 8
  store ptr %27, ptr %0, align 8
  br label %28

28:                                               ; preds = %23, %24
  br label %3, !llvm.loop !12

.exitStub:                                        ; preds = %3
  ret i1 true

.exitStub1:                                       ; preds = %13
  ret i1 false
}

; Function Attrs: noinline nounwind uwtable
define internal void @deleteNode.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %newFuncRoot, %7
  %3 = load ptr, ptr %0, align 8
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  %5 = load ptr, ptr %4, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %.exitStub

7:                                                ; preds = %2
  %8 = load ptr, ptr %0, align 8
  store ptr %8, ptr %1, align 8
  %9 = load ptr, ptr %0, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 0
  %11 = load ptr, ptr %10, align 8
  store ptr %11, ptr %0, align 8
  br label %2, !llvm.loop !13

.exitStub:                                        ; preds = %2
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @Min.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %6
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 0
  %4 = load ptr, ptr %3, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %1
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %0, align 8
  br label %1, !llvm.loop !14

.exitStub:                                        ; preds = %1
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @Max.extracted(ptr %0) #0 {
newFuncRoot:
  br label %1

1:                                                ; preds = %newFuncRoot, %6
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 2
  %4 = load ptr, ptr %3, align 8
  %5 = icmp ne ptr %4, null
  br i1 %5, label %6, label %.exitStub

6:                                                ; preds = %1
  %7 = load ptr, ptr %0, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %0, align 8
  br label %1, !llvm.loop !15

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
!1 = !DIFile(filename: "benchmarks\\binary-search-tree-non-recursive-op.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
