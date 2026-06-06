; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_szqdgj_6\input.ll'
source_filename = "benchmarks\\bubble-sort-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@" = comdat any

$"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Create first list \0A\00", comdat, align 1
@"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Create second list \0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca ptr, align 8
  %2 = alloca ptr, align 8
  store ptr null, ptr %1, align 8
  store ptr null, ptr %2, align 8
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@")
  %4 = load ptr, ptr %1, align 8
  %5 = call ptr @createList(ptr noundef %4)
  store ptr %5, ptr %1, align 8
  %6 = load ptr, ptr %1, align 8
  call void @SortByExchangingData(ptr noundef %6)
  %7 = load ptr, ptr %1, align 8
  call void @displayList(ptr noundef %7)
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@")
  %9 = load ptr, ptr %2, align 8
  %10 = call ptr @createList(ptr noundef %9)
  store ptr %10, ptr %2, align 8
  %11 = load ptr, ptr %2, align 8
  %12 = call ptr @SortByExchangingLinks(ptr noundef %11)
  store ptr %12, ptr %2, align 8
  %13 = load ptr, ptr %2, align 8
  call void @displayList(ptr noundef %13)
  ret i32 0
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
  %10 = icmp sle i32 %9, 0
  br i1 %10, label %11, label %13

11:                                               ; preds = %1
  %12 = load ptr, ptr %3, align 8
  store ptr %12, ptr %2, align 8
  br label %33

13:                                               ; preds = %1
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %16 = load i32, ptr %6, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = call ptr @insertInBeginning(ptr noundef %17, i32 noundef %16)
  store ptr %18, ptr %3, align 8
  store i32 2, ptr %4, align 4
  br label %19

19:                                               ; preds = %28, %13
  %20 = load i32, ptr %4, align 4
  %21 = load i32, ptr %5, align 4
  %22 = icmp sle i32 %20, %21
  br i1 %22, label %23, label %31

23:                                               ; preds = %19
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %6)
  %26 = load i32, ptr %6, align 4
  %27 = load ptr, ptr %3, align 8
  call void @insertAtEnd(ptr noundef %27, i32 noundef %26)
  br label %28

28:                                               ; preds = %23
  %29 = load i32, ptr %4, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, ptr %4, align 4
  br label %19, !llvm.loop !8

31:                                               ; preds = %19
  %32 = load ptr, ptr %3, align 8
  store ptr %32, ptr %2, align 8
  br label %33

33:                                               ; preds = %31, %11
  %34 = load ptr, ptr %2, align 8
  ret ptr %34
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @SortByExchangingData(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store ptr null, ptr %3, align 8
  br label %7

7:                                                ; preds = %50, %1
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  %12 = icmp ne ptr %8, %11
  br i1 %12, label %13, label %52

13:                                               ; preds = %7
  %14 = load ptr, ptr %2, align 8
  store ptr %14, ptr %4, align 8
  br label %15

15:                                               ; preds = %45, %13
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.node, ptr %16, i32 0, i32 1
  %18 = load ptr, ptr %17, align 8
  %19 = load ptr, ptr %3, align 8
  %20 = icmp ne ptr %18, %19
  br i1 %20, label %21, label %49

21:                                               ; preds = %15
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds nuw %struct.node, ptr %22, i32 0, i32 1
  %24 = load ptr, ptr %23, align 8
  store ptr %24, ptr %5, align 8
  %25 = load ptr, ptr %4, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds nuw %struct.node, ptr %28, i32 0, i32 0
  %30 = load i32, ptr %29, align 8
  %31 = icmp sgt i32 %27, %30
  br i1 %31, label %32, label %._crit_edge

._crit_edge:                                      ; preds = %21
  br label %44

32:                                               ; preds = %21
  %33 = load ptr, ptr %4, align 8
  %34 = getelementptr inbounds nuw %struct.node, ptr %33, i32 0, i32 0
  %35 = load i32, ptr %34, align 8
  store i32 %35, ptr %6, align 4
  %36 = load ptr, ptr %5, align 8
  %37 = getelementptr inbounds nuw %struct.node, ptr %36, i32 0, i32 0
  %38 = load i32, ptr %37, align 8
  %39 = load ptr, ptr %4, align 8
  %40 = getelementptr inbounds nuw %struct.node, ptr %39, i32 0, i32 0
  store i32 %38, ptr %40, align 8
  %41 = load i32, ptr %6, align 4
  %42 = load ptr, ptr %5, align 8
  %43 = getelementptr inbounds nuw %struct.node, ptr %42, i32 0, i32 0
  store i32 %41, ptr %43, align 8
  br label %44

44:                                               ; preds = %._crit_edge, %32
  br label %45

45:                                               ; preds = %44
  %46 = load ptr, ptr %4, align 8
  %47 = getelementptr inbounds nuw %struct.node, ptr %46, i32 0, i32 1
  %48 = load ptr, ptr %47, align 8
  store ptr %48, ptr %4, align 8
  br label %15, !llvm.loop !10

49:                                               ; preds = %15
  br label %50

50:                                               ; preds = %49
  %51 = load ptr, ptr %4, align 8
  store ptr %51, ptr %3, align 8
  br label %7, !llvm.loop !11

52:                                               ; preds = %7
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %24

8:                                                ; preds = %1
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  %10 = load ptr, ptr %2, align 8
  store ptr %10, ptr %3, align 8
  br label %11

11:                                               ; preds = %14, %8
  %12 = load ptr, ptr %3, align 8
  %13 = icmp ne ptr %12, null
  br i1 %13, label %14, label %22

14:                                               ; preds = %11
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds nuw %struct.node, ptr %15, i32 0, i32 0
  %17 = load i32, ptr %16, align 8
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %17)
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds nuw %struct.node, ptr %19, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  store ptr %21, ptr %3, align 8
  br label %11, !llvm.loop !12

22:                                               ; preds = %11
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %24

24:                                               ; preds = %22, %6
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @SortByExchangingLinks(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr null, ptr %3, align 8
  br label %8

8:                                                ; preds = %62, %1
  %9 = load ptr, ptr %3, align 8
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = icmp ne ptr %9, %12
  br i1 %13, label %14, label %64

14:                                               ; preds = %8
  %15 = load ptr, ptr %2, align 8
  store ptr %15, ptr %5, align 8
  store ptr %15, ptr %4, align 8
  br label %16

16:                                               ; preds = %56, %14
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %struct.node, ptr %17, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  %20 = load ptr, ptr %3, align 8
  %21 = icmp ne ptr %19, %20
  br i1 %21, label %22, label %61

22:                                               ; preds = %16
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 1
  %25 = load ptr, ptr %24, align 8
  store ptr %25, ptr %6, align 8
  %26 = load ptr, ptr %5, align 8
  %27 = getelementptr inbounds nuw %struct.node, ptr %26, i32 0, i32 0
  %28 = load i32, ptr %27, align 8
  %29 = load ptr, ptr %6, align 8
  %30 = getelementptr inbounds nuw %struct.node, ptr %29, i32 0, i32 0
  %31 = load i32, ptr %30, align 8
  %32 = icmp sgt i32 %28, %31
  br i1 %32, label %33, label %._crit_edge

._crit_edge:                                      ; preds = %22
  br label %55

33:                                               ; preds = %22
  %34 = load ptr, ptr %6, align 8
  %35 = getelementptr inbounds nuw %struct.node, ptr %34, i32 0, i32 1
  %36 = load ptr, ptr %35, align 8
  %37 = load ptr, ptr %5, align 8
  %38 = getelementptr inbounds nuw %struct.node, ptr %37, i32 0, i32 1
  store ptr %36, ptr %38, align 8
  %39 = load ptr, ptr %5, align 8
  %40 = load ptr, ptr %6, align 8
  %41 = getelementptr inbounds nuw %struct.node, ptr %40, i32 0, i32 1
  store ptr %39, ptr %41, align 8
  %42 = load ptr, ptr %5, align 8
  %43 = load ptr, ptr %2, align 8
  %44 = icmp ne ptr %42, %43
  br i1 %44, label %45, label %49

45:                                               ; preds = %33
  %46 = load ptr, ptr %6, align 8
  %47 = load ptr, ptr %4, align 8
  %48 = getelementptr inbounds nuw %struct.node, ptr %47, i32 0, i32 1
  store ptr %46, ptr %48, align 8
  br label %51

49:                                               ; preds = %33
  %50 = load ptr, ptr %6, align 8
  store ptr %50, ptr %2, align 8
  br label %51

51:                                               ; preds = %49, %45
  %52 = load ptr, ptr %5, align 8
  store ptr %52, ptr %7, align 8
  %53 = load ptr, ptr %6, align 8
  store ptr %53, ptr %5, align 8
  %54 = load ptr, ptr %7, align 8
  store ptr %54, ptr %6, align 8
  br label %55

55:                                               ; preds = %._crit_edge, %51
  br label %56

56:                                               ; preds = %55
  %57 = load ptr, ptr %5, align 8
  store ptr %57, ptr %4, align 8
  %58 = load ptr, ptr %5, align 8
  %59 = getelementptr inbounds nuw %struct.node, ptr %58, i32 0, i32 1
  %60 = load ptr, ptr %59, align 8
  store ptr %60, ptr %5, align 8
  br label %16, !llvm.loop !13

61:                                               ; preds = %16
  br label %62

62:                                               ; preds = %61
  %63 = load ptr, ptr %5, align 8
  store ptr %63, ptr %3, align 8
  br label %8, !llvm.loop !14

64:                                               ; preds = %8
  %65 = load ptr, ptr %2, align 8
  ret ptr %65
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
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %8, i32 0, i32 0
  store i32 %7, ptr %9, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds nuw %struct.node, ptr %11, i32 0, i32 1
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %5, align 8
  store ptr %13, ptr %4, align 8
  %14 = load ptr, ptr %4, align 8
  ret ptr %14
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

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
  %9 = load ptr, ptr %6, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 0
  store i32 %8, ptr %10, align 8
  %11 = load ptr, ptr %4, align 8
  store ptr %11, ptr %5, align 8
  br label %12

12:                                               ; preds = %17, %2
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %13, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %21

17:                                               ; preds = %12
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw %struct.node, ptr %18, i32 0, i32 1
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %5, align 8
  br label %12, !llvm.loop !15

21:                                               ; preds = %12
  %22 = load ptr, ptr %6, align 8
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw %struct.node, ptr %23, i32 0, i32 1
  store ptr %22, ptr %24, align 8
  %25 = load ptr, ptr %6, align 8
  %26 = getelementptr inbounds nuw %struct.node, ptr %25, i32 0, i32 1
  store ptr null, ptr %26, align 8
  ret void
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

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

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

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

declare void @acosf(...)

declare void @acos(...)

declare void @acosl(...)

declare void @__addsf3(...)

declare void @__adddf3(...)

declare void @__addxf3(...)

declare void @__addtf3(...)

declare void @asinf(...)

declare void @asin(...)

declare void @asinl(...)

declare void @atan2f(...)

declare void @atan2(...)

declare void @atan2l(...)

declare void @atanf(...)

declare void @atan(...)

declare void @atanl(...)

declare void @__atomic_compare_exchange(...)

declare void @__atomic_compare_exchange_1(...)

declare void @__atomic_compare_exchange_2(...)

declare void @__atomic_compare_exchange_4(...)

declare void @__atomic_compare_exchange_8(...)

declare void @__atomic_compare_exchange_16(...)

declare void @__atomic_exchange(...)

declare void @__atomic_exchange_1(...)

declare void @__atomic_exchange_2(...)

declare void @__atomic_exchange_4(...)

declare void @__atomic_exchange_8(...)

declare void @__atomic_exchange_16(...)

declare void @__atomic_fetch_add_1(...)

declare void @__atomic_fetch_add_2(...)

declare void @__atomic_fetch_add_4(...)

declare void @__atomic_fetch_add_8(...)

declare void @__atomic_fetch_add_16(...)

declare void @__atomic_fetch_and_1(...)

declare void @__atomic_fetch_and_2(...)

declare void @__atomic_fetch_and_4(...)

declare void @__atomic_fetch_and_8(...)

declare void @__atomic_fetch_and_16(...)

declare void @__atomic_fetch_nand_1(...)

declare void @__atomic_fetch_nand_2(...)

declare void @__atomic_fetch_nand_4(...)

declare void @__atomic_fetch_nand_8(...)

declare void @__atomic_fetch_nand_16(...)

declare void @__atomic_fetch_or_1(...)

declare void @__atomic_fetch_or_2(...)

declare void @__atomic_fetch_or_4(...)

declare void @__atomic_fetch_or_8(...)

declare void @__atomic_fetch_or_16(...)

declare void @__atomic_fetch_sub_1(...)

declare void @__atomic_fetch_sub_2(...)

declare void @__atomic_fetch_sub_4(...)

declare void @__atomic_fetch_sub_8(...)

declare void @__atomic_fetch_sub_16(...)

declare void @__atomic_fetch_xor_1(...)

declare void @__atomic_fetch_xor_2(...)

declare void @__atomic_fetch_xor_4(...)

declare void @__atomic_fetch_xor_8(...)

declare void @__atomic_fetch_xor_16(...)

declare void @__atomic_load(...)

declare void @__atomic_load_1(...)

declare void @__atomic_load_2(...)

declare void @__atomic_load_4(...)

declare void @__atomic_load_8(...)

declare void @__atomic_load_16(...)

declare void @__atomic_store(...)

declare void @__atomic_store_1(...)

declare void @__atomic_store_2(...)

declare void @__atomic_store_4(...)

declare void @__atomic_store_8(...)

declare void @__atomic_store_16(...)

declare void @calloc(...)

declare void @cbrtf(...)

declare void @cbrt(...)

declare void @cbrtl(...)

declare void @ceilf(...)

declare void @ceil(...)

declare void @ceill(...)

declare void @__clear_cache(...)

declare void @copysignf(...)

declare void @copysign(...)

declare void @copysignl(...)

declare void @coshf(...)

declare void @cosh(...)

declare void @coshl(...)

declare void @cosf(...)

declare void @cos(...)

declare void @cosl(...)

declare void @__clzsi2(...)

declare void @__clzdi2(...)

declare void @__clzti2(...)

declare void @__popcountsi2(...)

declare void @__popcountdi2(...)

declare void @__popcountti2(...)

declare void @__cxa_end_cleanup(...)

declare void @__llvm_deoptimize(...)

declare void @__divsf3(...)

declare void @__divdf3(...)

declare void @__divxf3(...)

declare void @__divtf3(...)

declare void @exp2f(...)

declare void @exp2(...)

declare void @exp2l(...)

declare void @__exp2f_finite(...)

declare void @__exp2_finite(...)

declare void @__exp2l_finite(...)

declare void @exp10f(...)

declare void @exp10(...)

declare void @exp10l(...)

declare void @expf(...)

declare void @exp(...)

declare void @expl(...)

declare void @__expf_finite(...)

declare void @__exp_finite(...)

declare void @__expl_finite(...)

declare void @fegetenv(...)

declare void @fegetmode(...)

declare void @fesetenv(...)

declare void @fesetmode(...)

declare void @floorf(...)

declare void @floor(...)

declare void @floorl(...)

declare void @fmaximumf(...)

declare void @fmaximum(...)

declare void @fmaximuml(...)

declare void @fmaximum_numf(...)

declare void @fmaximum_num(...)

declare void @fmaximum_numl(...)

declare void @fmaxf(...)

declare void @fmax(...)

declare void @fmaxl(...)

declare void @fmaf(...)

declare void @fma(...)

declare void @fmal(...)

declare void @fminimumf(...)

declare void @fminimum(...)

declare void @fminimuml(...)

declare void @fminimum_numf(...)

declare void @fminimum_num(...)

declare void @fminimum_numl(...)

declare void @fminf(...)

declare void @fmin(...)

declare void @fminl(...)

declare void @__extendbfsf2(...)

declare void @__extendhfsf2(...)

declare void @__extendhfdf2(...)

declare void @__extendhfxf2(...)

declare void @__extendhftf2(...)

declare void @__extendsfdf2(...)

declare void @__extendsftf2(...)

declare void @__extenddftf2(...)

declare void @__extendxftf2(...)

declare void @__truncsfbf2(...)

declare void @__truncsfhf2(...)

declare void @__truncdfbf2(...)

declare void @__truncdfhf2(...)

declare void @__truncdfsf2(...)

declare void @__truncxfbf2(...)

declare void @__truncxfhf2(...)

declare void @__truncxfsf2(...)

declare void @__truncxfdf2(...)

declare void @__trunctfbf2(...)

declare void @__trunctfhf2(...)

declare void @__trunctfsf2(...)

declare void @__trunctfdf2(...)

declare void @__trunctfxf2(...)

declare void @__fixhfsi(...)

declare void @__fixhfdi(...)

declare void @__fixhfti(...)

declare void @__fixsfsi(...)

declare void @__fixsfdi(...)

declare void @__fixsfti(...)

declare void @__fixdfsi(...)

declare void @__fixdfdi(...)

declare void @__fixdfti(...)

declare void @__fixxfsi(...)

declare void @__fixxfdi(...)

declare void @__fixxfti(...)

declare void @__fixtfsi(...)

declare void @__fixtfdi(...)

declare void @__fixtfti(...)

declare void @__fixunshfsi(...)

declare void @__fixunshfdi(...)

declare void @__fixunshfti(...)

declare void @__fixunssfsi(...)

declare void @__fixunssfdi(...)

declare void @__fixunssfti(...)

declare void @__fixunsdfsi(...)

declare void @__fixunsdfdi(...)

declare void @__fixunsdfti(...)

declare void @__fixunsxfsi(...)

declare void @__fixunsxfdi(...)

declare void @__fixunsxfti(...)

declare void @__fixunstfsi(...)

declare void @__fixunstfdi(...)

declare void @__fixunstfti(...)

declare void @frexp(...)

declare void @ldexp(...)

declare void @llrintf(...)

declare void @llrint(...)

declare void @llrintl(...)

declare void @llroundf(...)

declare void @llround(...)

declare void @llroundl(...)

declare void @log2f(...)

declare void @log2(...)

declare void @log2l(...)

declare void @__log2f_finite(...)

declare void @__log2_finite(...)

declare void @__log2l_finite(...)

declare void @log10f(...)

declare void @log10(...)

declare void @log10l(...)

declare void @__log10f_finite(...)

declare void @__log10_finite(...)

declare void @__log10l_finite(...)

declare void @logf(...)

declare void @log(...)

declare void @logl(...)

declare void @__logf_finite(...)

declare void @__log_finite(...)

declare void @__logl_finite(...)

declare void @lrintf(...)

declare void @lrint(...)

declare void @lrintl(...)

declare void @lroundf(...)

declare void @lround(...)

declare void @lroundl(...)

declare void @memcpy(...)

declare void @__llvm_memcpy_element_unordered_atomic_1(...)

declare void @__llvm_memcpy_element_unordered_atomic_2(...)

declare void @__llvm_memcpy_element_unordered_atomic_4(...)

declare void @__llvm_memcpy_element_unordered_atomic_8(...)

declare void @__llvm_memcpy_element_unordered_atomic_16(...)

declare void @memmove(...)

declare void @__llvm_memmove_element_unordered_atomic_1(...)

declare void @__llvm_memmove_element_unordered_atomic_2(...)

declare void @__llvm_memmove_element_unordered_atomic_4(...)

declare void @__llvm_memmove_element_unordered_atomic_8(...)

declare void @__llvm_memmove_element_unordered_atomic_16(...)

declare void @memset(...)

declare void @__llvm_memset_element_unordered_atomic_1(...)

declare void @__llvm_memset_element_unordered_atomic_2(...)

declare void @__llvm_memset_element_unordered_atomic_4(...)

declare void @__llvm_memset_element_unordered_atomic_8(...)

declare void @__llvm_memset_element_unordered_atomic_16(...)

declare void @modff(...)

declare void @modf(...)

declare void @modfl(...)

declare void @__mulosi4(...)

declare void @__mulsf3(...)

declare void @__muldf3(...)

declare void @__mulxf3(...)

declare void @__multf3(...)

declare void @__mulqi3(...)

declare void @__mulhi3(...)

declare void @__mulsi3(...)

declare void @__muldi3(...)

declare void @__multi3(...)

declare void @nearbyintf(...)

declare void @nearbyint(...)

declare void @nearbyintl(...)

declare void @__negsi2(...)

declare void @__negdi2(...)

declare void @__eqsf2(...)

declare void @__eqdf2(...)

declare void @__eqtf2(...)

declare void @__gesf2(...)

declare void @__gedf2(...)

declare void @__getf2(...)

declare void @__gtsf2(...)

declare void @__gtdf2(...)

declare void @__gttf2(...)

declare void @__lesf2(...)

declare void @__ledf2(...)

declare void @__letf2(...)

declare void @__ltsf2(...)

declare void @__ltdf2(...)

declare void @__lttf2(...)

declare void @__powitf2(...)

declare void @powf(...)

declare void @pow(...)

declare void @powl(...)

declare void @__powf_finite(...)

declare void @__pow_finite(...)

declare void @__powl_finite(...)

declare void @fmodf(...)

declare void @fmod(...)

declare void @fmodl(...)

declare void @rintf(...)

declare void @rint(...)

declare void @rintl(...)

declare void @roundevenf(...)

declare void @roundeven(...)

declare void @roundevenl(...)

declare void @roundf(...)

declare void @round(...)

declare void @roundl(...)

declare void @__safestack_pointer_address(...)

declare void @__divqi3(...)

declare void @__divhi3(...)

declare void @__divsi3(...)

declare void @__divdi3(...)

declare void @__divti3(...)

declare void @__ashlhi3(...)

declare void @__ashlsi3(...)

declare void @__ashldi3(...)

declare void @__ashlti3(...)

declare void @sincospif(...)

declare void @sincospi(...)

declare void @sincospil(...)

declare void @sinhf(...)

declare void @sinh(...)

declare void @sinhl(...)

declare void @__floatsihf(...)

declare void @__floatsisf(...)

declare void @__floatsidf(...)

declare void @__floatsixf(...)

declare void @__floatsitf(...)

declare void @__floatdibf(...)

declare void @__floatdihf(...)

declare void @__floatdisf(...)

declare void @__floatdidf(...)

declare void @__floatdixf(...)

declare void @__floatditf(...)

declare void @__floattihf(...)

declare void @__floattisf(...)

declare void @__floattidf(...)

declare void @__floattixf(...)

declare void @__floattitf(...)

declare void @sinf(...)

declare void @sin(...)

declare void @sinl(...)

declare void @sqrtf(...)

declare void @sqrt(...)

declare void @sqrtl(...)

declare void @__ashrhi3(...)

declare void @__ashrsi3(...)

declare void @__ashrdi3(...)

declare void @__ashrti3(...)

declare void @__modqi3(...)

declare void @__modhi3(...)

declare void @__modsi3(...)

declare void @__moddi3(...)

declare void @__modti3(...)

declare void @__lshrhi3(...)

declare void @__lshrsi3(...)

declare void @__lshrdi3(...)

declare void @__lshrti3(...)

declare void @__stack_chk_fail(...)

declare void @__subsf3(...)

declare void @__subdf3(...)

declare void @__subxf3(...)

declare void @__subtf3(...)

declare void @__sync_fetch_and_add_1(...)

declare void @__sync_fetch_and_add_2(...)

declare void @__sync_fetch_and_add_4(...)

declare void @__sync_fetch_and_add_8(...)

declare void @__sync_fetch_and_add_16(...)

declare void @__sync_fetch_and_and_1(...)

declare void @__sync_fetch_and_and_2(...)

declare void @__sync_fetch_and_and_4(...)

declare void @__sync_fetch_and_and_8(...)

declare void @__sync_fetch_and_and_16(...)

declare void @__sync_fetch_and_max_1(...)

declare void @__sync_fetch_and_max_2(...)

declare void @__sync_fetch_and_max_4(...)

declare void @__sync_fetch_and_max_8(...)

declare void @__sync_fetch_and_max_16(...)

declare void @__sync_fetch_and_min_1(...)

declare void @__sync_fetch_and_min_2(...)

declare void @__sync_fetch_and_min_4(...)

declare void @__sync_fetch_and_min_8(...)

declare void @__sync_fetch_and_min_16(...)

declare void @__sync_fetch_and_nand_1(...)

declare void @__sync_fetch_and_nand_2(...)

declare void @__sync_fetch_and_nand_4(...)

declare void @__sync_fetch_and_nand_8(...)

declare void @__sync_fetch_and_nand_16(...)

declare void @__sync_fetch_and_or_1(...)

declare void @__sync_fetch_and_or_2(...)

declare void @__sync_fetch_and_or_4(...)

declare void @__sync_fetch_and_or_8(...)

declare void @__sync_fetch_and_or_16(...)

declare void @__sync_fetch_and_sub_1(...)

declare void @__sync_fetch_and_sub_2(...)

declare void @__sync_fetch_and_sub_4(...)

declare void @__sync_fetch_and_sub_8(...)

declare void @__sync_fetch_and_sub_16(...)

declare void @__sync_fetch_and_umax_1(...)

declare void @__sync_fetch_and_umax_2(...)

declare void @__sync_fetch_and_umax_4(...)

declare void @__sync_fetch_and_umax_8(...)

declare void @__sync_fetch_and_umax_16(...)

declare void @__sync_fetch_and_umin_1(...)

declare void @__sync_fetch_and_umin_2(...)

declare void @__sync_fetch_and_umin_4(...)

declare void @__sync_fetch_and_umin_8(...)

declare void @__sync_fetch_and_umin_16(...)

declare void @__sync_fetch_and_xor_1(...)

declare void @__sync_fetch_and_xor_2(...)

declare void @__sync_fetch_and_xor_4(...)

declare void @__sync_fetch_and_xor_8(...)

declare void @__sync_fetch_and_xor_16(...)

declare void @__sync_lock_test_and_set_1(...)

declare void @__sync_lock_test_and_set_2(...)

declare void @__sync_lock_test_and_set_4(...)

declare void @__sync_lock_test_and_set_8(...)

declare void @__sync_lock_test_and_set_16(...)

declare void @__sync_val_compare_and_swap_1(...)

declare void @__sync_val_compare_and_swap_2(...)

declare void @__sync_val_compare_and_swap_4(...)

declare void @__sync_val_compare_and_swap_8(...)

declare void @__sync_val_compare_and_swap_16(...)

declare void @tanhf(...)

declare void @tanh(...)

declare void @tanhl(...)

declare void @tanf(...)

declare void @tan(...)

declare void @tanl(...)

declare void @truncf(...)

declare void @trunc(...)

declare void @truncl(...)

declare void @__udivqi3(...)

declare void @__udivhi3(...)

declare void @__udivsi3(...)

declare void @__udivdi3(...)

declare void @__udivti3(...)

declare void @__floatunsihf(...)

declare void @__floatunsisf(...)

declare void @__floatunsidf(...)

declare void @__floatunsixf(...)

declare void @__floatunsitf(...)

declare void @__floatundibf(...)

declare void @__floatundihf(...)

declare void @__floatundisf(...)

declare void @__floatundidf(...)

declare void @__floatundixf(...)

declare void @__floatunditf(...)

declare void @__floatuntihf(...)

declare void @__floatuntisf(...)

declare void @__floatuntidf(...)

declare void @__floatuntixf(...)

declare void @__floatuntitf(...)

declare void @__nesf2(...)

declare void @__nedf2(...)

declare void @__netf2(...)

declare void @_Unwind_Resume(...)

declare void @__unordsf2(...)

declare void @__unorddf2(...)

declare void @__unordtf2(...)

declare void @__umodqi3(...)

declare void @__umodhi3(...)

declare void @__umodsi3(...)

declare void @__umoddi3(...)

declare void @__umodti3(...)

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\bubble-sort-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
