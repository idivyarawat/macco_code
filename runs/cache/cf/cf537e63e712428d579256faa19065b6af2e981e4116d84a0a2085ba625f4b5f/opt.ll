; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_7woyprw8\input.ll'
source_filename = "benchmarks\\base-conversion.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@" = comdat any

$"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@" = comdat any

$"??_C@_02HAOIJKIC@?$CFc?$AA@" = comdat any

@"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter a positive decimal number : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Binary form : \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"Octal form : \00", comdat, align 1
@"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Hexadecimal form : \00", comdat, align 1
@"??_C@_02HAOIJKIC@?$CFc?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%c\00", comdat, align 1
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() local_unnamed_addr #0 !guid !8 {
  %1 = alloca i32, align 4
  %2 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@")
  %3 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %1)
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@")
  %5 = load i32, ptr %1, align 4
  call void @toBinary(i32 noundef %5)
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@")
  %8 = load i32, ptr %1, align 4
  call void @convertBase(i32 noundef %8, i32 noundef 2)
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@")
  %11 = load i32, ptr %1, align 4
  call void @convertBase(i32 noundef %11, i32 noundef 8)
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@")
  %14 = load i32, ptr %1, align 4
  call void @convertBase(i32 noundef %14, i32 noundef 16)
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #0 comdat !guid !9 {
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
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #0 comdat !guid !10 {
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
define dso_local void @toBinary(i32 noundef %0) local_unnamed_addr #0 !guid !11 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %8, label %5

5:                                                ; preds = %8, %1
  %6 = phi i1 [ false, %8 ], [ true, %1 ]
  br i1 %6, label %7, label %14

7:                                                ; preds = %5
  br label %14

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4
  %10 = sdiv i32 %9, 2
  call void @toBinary(i32 noundef %10)
  %11 = load i32, ptr %2, align 4
  %12 = srem i32 %11, 2
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %12)
  br label %5

14:                                               ; preds = %7, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @convertBase(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !guid !12 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  %6 = load i32, ptr %4, align 4
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %31, %2
  %9 = phi i1 [ false, %31 ], [ true, %2 ]
  br i1 %9, label %10, label %32

10:                                               ; preds = %8
  br label %32

11:                                               ; preds = %2
  %12 = load i32, ptr %3, align 4
  %13 = load i32, ptr %4, align 4
  %14 = load i32, ptr %3, align 4
  %15 = sdiv i32 %13, %14
  call void @convertBase(i32 noundef %15, i32 noundef %12)
  %16 = load i32, ptr %4, align 4
  %17 = load i32, ptr %3, align 4
  %18 = srem i32 %16, %17
  store i32 %18, ptr %5, align 4
  %19 = load i32, ptr %5, align 4
  %20 = icmp sge i32 %19, 10
  br i1 %20, label %26, label %21

21:                                               ; preds = %26, %11
  %22 = phi i1 [ false, %26 ], [ true, %11 ]
  br i1 %22, label %23, label %31

23:                                               ; preds = %21
  %24 = load i32, ptr %5, align 4
  %25 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %24)
  br label %31

26:                                               ; preds = %11
  %27 = load i32, ptr %5, align 4
  %28 = sub nsw i32 %27, 10
  %29 = add nsw i32 %28, 65
  %30 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02HAOIJKIC@?$CFc?$AA@", i32 noundef %29)
  br label %21

31:                                               ; preds = %23, %21
  br label %8

32:                                               ; preds = %10, %8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #0 comdat !guid !13 {
  ret ptr @0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 comdat !guid !14 {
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
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 comdat !guid !15 {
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
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #0 comdat !guid !16 {
  ret ptr @1
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\base-conversion.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2624081020897602054}
!9 = !{i64 7383291119112528047}
!10 = !{i64 4001416940554001468}
!11 = !{i64 -8467678060299690470}
!12 = !{i64 1296355471676747295}
!13 = !{i64 -2737992687029287256}
!14 = !{i64 3267398248104778570}
!15 = !{i64 4531308752831133499}
!16 = !{i64 -2414486288874940241}
