; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_y1hz9byc\input.ll'
source_filename = "benchmarks\\sequential-search-sorted-array.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@" = comdat any

$"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@" = comdat any

$"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@" = comdat any

$"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Enter the elements(in sorted order) : \0A\00", comdat, align 1
@"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the value to be searched : \00", comdat, align 1
@"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"%d not found in array\0A\00", comdat, align 1
@"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d found at index %d\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca [50 x i32], align 16
  %6 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %3)
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@")
  store i32 0, ptr %2, align 4
  br label %10

10:                                               ; preds = %Flow1, %0
  %11 = load i32, ptr %2, align 4
  %12 = load i32, ptr %3, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %14, label %Flow1

14:                                               ; preds = %10
  %15 = load i32, ptr %2, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [50 x i32], ptr %5, i64 0, i64 %16
  %18 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %17)
  br label %20

Flow1:                                            ; preds = %20, %10
  %19 = phi i1 [ false, %20 ], [ true, %10 ]
  br i1 %19, label %23, label %10

20:                                               ; preds = %14
  %21 = load i32, ptr %2, align 4
  %22 = add nsw i32 %21, 1
  store i32 %22, ptr %2, align 4
  br label %Flow1

23:                                               ; preds = %Flow1
  %24 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %4)
  %26 = load i32, ptr %4, align 4
  %27 = load i32, ptr %3, align 4
  %28 = getelementptr inbounds [50 x i32], ptr %5, i64 0, i64 0
  %29 = call i32 @Search(ptr noundef %28, i32 noundef %27, i32 noundef %26)
  store i32 %29, ptr %6, align 4
  %30 = load i32, ptr %6, align 4
  %31 = icmp ne i32 %30, -1
  br i1 %31, label %36, label %Flow

Flow:                                             ; preds = %36, %23
  %32 = phi i1 [ false, %36 ], [ true, %23 ]
  br i1 %32, label %33, label %40

33:                                               ; preds = %Flow
  %34 = load i32, ptr %4, align 4
  %35 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@", i32 noundef %34)
  br label %40

36:                                               ; preds = %23
  %37 = load i32, ptr %6, align 4
  %38 = load i32, ptr %4, align 4
  %39 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %38, i32 noundef %37)
  br label %Flow

40:                                               ; preds = %33, %Flow
  %41 = load i32, ptr %1, align 4
  ret i32 %41
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #0 comdat {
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
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #0 comdat {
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
define dso_local i32 @Search(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store i32 %2, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store ptr %0, ptr %7, align 8
  store i32 0, ptr %8, align 4
  br label %9

9:                                                ; preds = %Flow2, %3
  %10 = load i32, ptr %8, align 4
  %11 = load i32, ptr %6, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %14, label %Flow2

Flow1:                                            ; preds = %22, %loop.exit.guard
  %13 = phi i1 [ false, %22 ], [ true, %loop.exit.guard ]
  br i1 %13, label %._crit_edge, label %30

._crit_edge:                                      ; preds = %Flow1
  br label %30

14:                                               ; preds = %9
  %15 = load ptr, ptr %7, align 8
  %16 = load i32, ptr %8, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i32, ptr %15, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = load i32, ptr %5, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %25, label %Flow3

22:                                               ; preds = %loop.exit.guard
  br label %Flow1

Flow2:                                            ; preds = %Flow3, %9
  %23 = phi i1 [ false, %Flow3 ], [ true, %9 ]
  %24 = phi i1 [ %26, %Flow3 ], [ true, %9 ]
  br i1 %24, label %loop.exit.guard, label %9

25:                                               ; preds = %14
  br label %27

Flow3:                                            ; preds = %27, %14
  %26 = phi i1 [ false, %27 ], [ true, %14 ]
  br label %Flow2

27:                                               ; preds = %25
  %28 = load i32, ptr %8, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %8, align 4
  br label %Flow3

30:                                               ; preds = %._crit_edge, %Flow1
  %31 = load ptr, ptr %7, align 8
  %32 = load i32, ptr %8, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds i32, ptr %31, i64 %33
  %35 = load i32, ptr %34, align 4
  %36 = load i32, ptr %5, align 4
  %37 = icmp ne i32 %35, %36
  br i1 %37, label %41, label %Flow

Flow:                                             ; preds = %41, %30
  %38 = phi i1 [ false, %41 ], [ true, %30 ]
  br i1 %38, label %39, label %42

39:                                               ; preds = %Flow
  %40 = load i32, ptr %8, align 4
  store i32 %40, ptr %4, align 4
  br label %42

41:                                               ; preds = %30
  store i32 -1, ptr %4, align 4
  br label %Flow

42:                                               ; preds = %39, %Flow
  %43 = load i32, ptr %4, align 4
  ret i32 %43

loop.exit.guard:                                  ; preds = %Flow2
  %Guard.._crit_edge.inv = xor i1 %23, true
  br i1 %Guard.._crit_edge.inv, label %22, label %Flow1
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 comdat {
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

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 comdat {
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

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\sequential-search-sorted-array.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
