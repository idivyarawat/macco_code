; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_ia2xyb3t\input.ll'
source_filename = "benchmarks\\concatenate-circular-linked-lists.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { i32, ptr }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@" = comdat any

$"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@" = comdat any

$"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"First list is :  \00", comdat, align 1
@"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Second list is :  \00", comdat, align 1
@"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Concatenated list is  : \00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"List is empty\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = call ptr @createList(ptr noundef null)
  %2 = call ptr @createList(ptr noundef null)
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@")
  call void @displayList(ptr noundef %1)
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@")
  call void @displayList(ptr noundef %2)
  %5 = call ptr @concatenate(ptr noundef %1, ptr noundef %2)
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@")
  call void @displayList(ptr noundef %5)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @createList(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %.reg2mem = alloca i32, align 4
  %.reg2mem3 = alloca ptr, align 8
  %.01.reg2mem = alloca ptr, align 8
  %.02.reg2mem = alloca i32, align 4
  %.reg2mem7 = alloca ptr, align 8
  %.0.reg2mem = alloca ptr, align 8
  %.01.reg2mem9 = alloca ptr, align 8
  %.02.reg2mem11 = alloca i32, align 4
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  store ptr null, ptr %.0.reg2mem, align 8
  br label %24

9:                                                ; preds = %1
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %11 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %12 = load i32, ptr %3, align 4
  %13 = call ptr @insertInEmptyList(ptr noundef null, i32 noundef %12)
  store ptr %13, ptr %.reg2mem7, align 8
  %.reload8 = load ptr, ptr %.reg2mem7, align 8
  store ptr %.reload8, ptr %.01.reg2mem9, align 8
  store i32 2, ptr %.02.reg2mem11, align 4
  br label %14

14:                                               ; preds = %17, %9
  %.02.reload12 = load i32, ptr %.02.reg2mem11, align 4
  %.01.reload10 = load ptr, ptr %.01.reg2mem9, align 8
  store i32 %.02.reload12, ptr %.02.reg2mem, align 4
  store ptr %.01.reload10, ptr %.01.reg2mem, align 8
  %15 = load i32, ptr %2, align 4
  %.02.reload6 = load i32, ptr %.02.reg2mem, align 4
  %16 = icmp sle i32 %.02.reload6, %15
  br i1 %16, label %17, label %23

17:                                               ; preds = %14
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %20 = load i32, ptr %3, align 4
  %.01.reload5 = load ptr, ptr %.01.reg2mem, align 8
  %21 = call ptr @insertAtEnd(ptr noundef %.01.reload5, i32 noundef %20)
  store ptr %21, ptr %.reg2mem3, align 8
  %.02.reload = load i32, ptr %.02.reg2mem, align 4
  %22 = add nsw i32 %.02.reload, 1
  store i32 %22, ptr %.reg2mem, align 4
  %.reload = load i32, ptr %.reg2mem, align 4
  %.reload4 = load ptr, ptr %.reg2mem3, align 8
  store ptr %.reload4, ptr %.01.reg2mem9, align 8
  store i32 %.reload, ptr %.02.reg2mem11, align 4
  br label %14, !llvm.loop !8

23:                                               ; preds = %14
  %.01.reload = load ptr, ptr %.01.reg2mem, align 8
  store ptr %.01.reload, ptr %.0.reg2mem, align 8
  br label %24

24:                                               ; preds = %23, %8
  %.0.reload = load ptr, ptr %.0.reg2mem, align 8
  ret ptr %.0.reload
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1)
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @displayList(ptr noundef %0) #0 {
  %.reg2mem = alloca ptr, align 8
  %.reg2mem2 = alloca ptr, align 8
  %.0.reg2mem = alloca ptr, align 8
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@")
  br label %19

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  store ptr %7, ptr %.reg2mem2, align 8
  %.reload3 = load ptr, ptr %.reg2mem2, align 8
  store ptr %.reload3, ptr %.0.reg2mem, align 8
  br label %8

8:                                                ; preds = %._crit_edge, %5
  %.0.reload = load ptr, ptr %.0.reg2mem, align 8
  %9 = getelementptr inbounds nuw %struct.node, ptr %.0.reload, i32 0, i32 0
  %10 = load i32, ptr %9, align 8
  %11 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw %struct.node, ptr %.0.reload, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  store ptr %13, ptr %.reg2mem, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %15 = load ptr, ptr %14, align 8
  %.reload1 = load ptr, ptr %.reg2mem, align 8
  %16 = icmp ne ptr %.reload1, %15
  br i1 %16, label %._crit_edge, label %17, !llvm.loop !10

._crit_edge:                                      ; preds = %8
  %.reload = load ptr, ptr %.reg2mem, align 8
  store ptr %.reload, ptr %.0.reg2mem, align 8
  br label %8, !llvm.loop !10

17:                                               ; preds = %8
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  br label %19

19:                                               ; preds = %17, %3
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @concatenate(ptr noundef %0, ptr noundef %1) #0 {
  %.0.reg2mem = alloca ptr, align 8
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %2
  store ptr %1, ptr %.0.reg2mem, align 8
  br label %15

5:                                                ; preds = %2
  %6 = icmp eq ptr %1, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %5
  store ptr %0, ptr %.0.reg2mem, align 8
  br label %15

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  %11 = getelementptr inbounds nuw %struct.node, ptr %1, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  store ptr %12, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.node, ptr %1, i32 0, i32 1
  store ptr %10, ptr %14, align 8
  store ptr %1, ptr %.0.reg2mem, align 8
  br label %15

15:                                               ; preds = %8, %7, %4
  %.0.reload = load ptr, ptr %.0.reg2mem, align 8
  ret ptr %.0.reload
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0)
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertInEmptyList(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %1, ptr %4, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %3, ptr %5, align 8
  ret ptr %3
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @insertAtEnd(ptr noundef %0, i32 noundef %1) #0 {
  %3 = call noalias ptr @malloc(i64 noundef 16) #4
  %4 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 0
  store i32 %1, ptr %4, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %struct.node, ptr %3, i32 0, i32 1
  store ptr %6, ptr %7, align 8
  %8 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  store ptr %3, ptr %8, align 8
  ret ptr %3
}

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #1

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
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #3

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\concatenate-circular-linked-lists.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
