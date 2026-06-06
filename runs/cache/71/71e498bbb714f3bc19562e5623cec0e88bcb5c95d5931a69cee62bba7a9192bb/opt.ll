; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_zszuf974\input.ll'
source_filename = "benchmarks\\sorted-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = comdat any

$"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@" = comdat any

$"??_C@_09CKHCFEL@3?4Search?6?$AA@" = comdat any

$"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = comdat any

$"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = comdat any

$"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_02PHMGELLB@?6?6?$AA@" = comdat any

@"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"1.Display List\0A\00", comdat, align 1
@"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"2.Insert a new node\0A\00", comdat, align 1
@"??_C@_09CKHCFEL@3?4Search?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [10 x i8] c"3.Search\0A\00", comdat, align 1
@"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [8 x i8] c"4.Exit\0A\00", comdat, align 1
@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be searched : \00", comdat, align 1
@"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Wrong choice\0A\00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d not found in list\0A\00", comdat, align 1
@"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d is at position %d\0A\00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_02PHMGELLB@?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0A\0A\00", comdat, align 1
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
  store ptr null, ptr %4, align 8
  br label %5

5:                                                ; preds = %31, %0
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@")
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_09CKHCFEL@3?4Search?6?$AA@")
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %2)
  %12 = load i32, ptr %2, align 4
  %13 = icmp eq i32 %12, 4
  br i1 %13, label %14, label %15

14:                                               ; preds = %5
  br label %32

15:                                               ; preds = %5
  switch i32 %12, label %29 [
    i32 1, label %16
    i32 2, label %18
    i32 3, label %24
  ]

16:                                               ; preds = %15
  %17 = load ptr, ptr %4, align 8
  call void @displayList(ptr noundef %17)
  br label %31

18:                                               ; preds = %15
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %20 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %21 = load i32, ptr %3, align 4
  %22 = load ptr, ptr %4, align 8
  %23 = call ptr @insertInOrder(ptr noundef %22, i32 noundef %21)
  store ptr %23, ptr %4, align 8
  br label %31

24:                                               ; preds = %15
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@")
  %26 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %27 = load i32, ptr %3, align 4
  %28 = load ptr, ptr %4, align 8
  call void @search(ptr noundef %28, i32 noundef %27)
  br label %31

29:                                               ; preds = %15
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@")
  br label %31

31:                                               ; preds = %29, %24, %18, %16
  br label %5

32:                                               ; preds = %14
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
  %6 = call ptr @__acrt_iob_func(i32 noundef 1)
  %7 = call i32 @_vfprintf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call ptr @__acrt_iob_func(i32 noundef 0)
  %7 = call i32 @_vfscanf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %7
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
  br label %19

7:                                                ; preds = %1
  %8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  store ptr %0, ptr %3, align 8
  br label %9

9:                                                ; preds = %12, %7
  %10 = load ptr, ptr %3, align 8
  %11 = icmp ne ptr %10, null
  br i1 %11, label %12, label %17

12:                                               ; preds = %9
  %13 = load i32, ptr %10, align 8
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %13)
  %15 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %3, align 8
  br label %9, !llvm.loop !6

17:                                               ; preds = %9
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  br label %19

19:                                               ; preds = %17, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInOrder(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i1, align 1
  %9 = alloca i1, align 1
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %10 = call noalias ptr @malloc(i64 noundef 16) #4
  store ptr %10, ptr %7, align 8
  store i32 %1, ptr %10, align 8
  %11 = icmp eq ptr %0, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %2
  br label %17

13:                                               ; preds = %2
  %14 = load i32, ptr %0, align 8
  %15 = icmp slt i32 %1, %14
  br i1 %15, label %16, label %19

16:                                               ; preds = %13
  br label %17

17:                                               ; preds = %16, %12
  %18 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 1
  store ptr %0, ptr %18, align 8
  store ptr %10, ptr %5, align 8
  store ptr %10, ptr %3, align 8
  br label %34

19:                                               ; preds = %13
  store ptr %0, ptr %6, align 8
  br label %20

20:                                               ; preds = %31, %19
  %21 = load ptr, ptr %6, align 8
  %22 = getelementptr inbounds nuw %0, ptr %21, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  %24 = icmp ne ptr %23, null
  br i1 %24, label %26, label %25

25:                                               ; preds = %20
  store i1 false, ptr %9, align 1
  br label %29

26:                                               ; preds = %20
  %27 = load i32, ptr %23, align 8
  %28 = icmp sle i32 %27, %1
  store i1 %28, ptr %8, align 1
  store i1 %28, ptr %9, align 1
  br label %29

29:                                               ; preds = %25, %26
  %30 = load i1, ptr %9, align 1
  br i1 %30, label %31, label %32

31:                                               ; preds = %29
  store ptr %23, ptr %6, align 8
  br label %20, !llvm.loop !8

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 1
  store ptr %23, ptr %33, align 8
  store ptr %10, ptr %22, align 8
  store ptr %0, ptr %3, align 8
  br label %34

34:                                               ; preds = %32, %17
  %35 = load ptr, ptr %3, align 8
  ret ptr %35
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @search(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i1, align 1
  %8 = alloca i1, align 1
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %9 = icmp eq ptr %0, null
  br i1 %9, label %10, label %12

10:                                               ; preds = %2
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %44

12:                                               ; preds = %2
  store ptr %0, ptr %5, align 8
  store i32 1, ptr %6, align 4
  br label %13

13:                                               ; preds = %27, %12
  %14 = load ptr, ptr %5, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %17, label %16

16:                                               ; preds = %13
  store i1 false, ptr %8, align 1
  br label %20

17:                                               ; preds = %13
  %18 = load i32, ptr %14, align 8
  %19 = icmp sle i32 %18, %1
  store i1 %19, ptr %7, align 1
  store i1 %19, ptr %8, align 1
  br label %20

20:                                               ; preds = %16, %17
  %21 = load i1, ptr %8, align 1
  br i1 %21, label %23, label %22

22:                                               ; preds = %20
  br label %32

23:                                               ; preds = %20
  %24 = load i32, ptr %14, align 8
  %25 = icmp eq i32 %24, %1
  br i1 %25, label %26, label %27

26:                                               ; preds = %23
  br label %32

27:                                               ; preds = %23
  %28 = load i32, ptr %6, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %6, align 4
  %30 = getelementptr inbounds nuw %0, ptr %14, i32 0, i32 1
  %31 = load ptr, ptr %30, align 8
  store ptr %31, ptr %5, align 8
  br label %13, !llvm.loop !9

32:                                               ; preds = %22, %26
  %33 = icmp eq ptr %14, null
  br i1 %33, label %34, label %35

34:                                               ; preds = %32
  br label %39

35:                                               ; preds = %32
  %36 = load i32, ptr %14, align 8
  %37 = icmp ne i32 %36, %1
  br i1 %37, label %38, label %41

38:                                               ; preds = %35
  br label %39

39:                                               ; preds = %38, %34
  %40 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %1)
  br label %44

41:                                               ; preds = %35
  %42 = load i32, ptr %6, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %1, i32 noundef %42)
  br label %44

44:                                               ; preds = %41, %39, %10
  ret void
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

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
  %9 = call ptr @__local_stdio_printf_options()
  %10 = load i64, ptr %9, align 8
  %11 = call i32 @__stdio_common_vfprintf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %11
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
  %9 = call ptr @__local_stdio_scanf_options()
  %10 = load i64, ptr %9, align 8
  %11 = call i32 @__stdio_common_vfscanf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %11
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @1
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { allocsize(0) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !{i32 1, !"wchar_size", i32 2}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 1, !"MaxTLSAlign", i32 65536}
!5 = !{!"clang version 21.1.8"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
