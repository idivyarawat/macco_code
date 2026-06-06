; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_uvzzqhai\input.ll'
source_filename = "benchmarks\\shell-sort.c"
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

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@" = comdat any

$"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@" = linkonce_odr dso_local unnamed_addr constant [38 x i8] c"Enter maximum increment(odd value) : \00", comdat, align 1
@"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [18 x i8] c"Sorted list is :\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local noundef i32 @main() #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  br label %5

5:                                                ; preds = %Flow4._crit_edge, %0
  %.sink = phi ptr [ %12, %Flow4._crit_edge ], [ %2, %0 ]
  %indvars.iv = phi i64 [ %indvars.iv.next, %Flow4._crit_edge ], [ 0, %0 ]
  %6 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %.sink)
  %7 = load i32, ptr %2, align 4
  %8 = sext i32 %7 to i64
  %9 = icmp slt i64 %indvars.iv, %8
  br i1 %9, label %Flow4._crit_edge, label %13

Flow4._crit_edge:                                 ; preds = %5
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %10 = trunc nuw i64 %indvars.iv.next to i32
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv
  br label %5

13:                                               ; preds = %5
  %14 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@")
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %.pr = load i32, ptr %3, align 4
  %16 = load i32, ptr %2, align 4
  %17 = sext i32 %.pr to i64
  %18 = sext i32 %16 to i64
  br label %19

19:                                               ; preds = %Flow3._crit_edge, %13
  %indvars.iv50 = phi i64 [ %indvars.iv.next51, %Flow3._crit_edge ], [ %17, %13 ]
  %indvars55 = trunc i64 %indvars.iv50 to i32
  %20 = icmp sgt i32 %indvars55, 0
  br i1 %20, label %.preheader, label %36

Flow3._crit_edge:                                 ; preds = %.preheader
  %indvars.iv.next51 = add nsw i64 %indvars.iv50, -2
  %indvars = trunc i64 %indvars.iv.next51 to i32
  store i32 %indvars, ptr %3, align 4
  br label %19

.preheader:                                       ; preds = %19, %Flow2._crit_edge
  %indvars.iv52 = phi i64 [ %indvars.iv.next53, %Flow2._crit_edge ], [ %indvars.iv50, %19 ]
  %21 = icmp slt i64 %indvars.iv52, %18
  br i1 %21, label %22, label %Flow3._crit_edge

22:                                               ; preds = %.preheader
  %23 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %indvars.iv52
  %24 = load i32, ptr %23, align 4
  %25 = trunc nsw i64 %indvars.iv52 to i32
  br label %28

Flow2._crit_edge:                                 ; preds = %28, %._crit_edge
  %26 = sext i32 %.1.pn to i64
  %27 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %26
  store i32 %24, ptr %27, align 4
  %indvars.iv.next53 = add nsw i64 %indvars.iv52, 1
  br label %.preheader

28:                                               ; preds = %Flow1._crit_edge, %22
  %.1.pn = phi i32 [ %25, %22 ], [ %.036, %Flow1._crit_edge ]
  %.036 = sub nsw i32 %.1.pn, %indvars55
  %29 = icmp sgt i32 %.036, -1
  br i1 %29, label %._crit_edge, label %Flow2._crit_edge

._crit_edge:                                      ; preds = %28
  %30 = zext nneg i32 %.036 to i64
  %31 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %30
  %32 = load i32, ptr %31, align 4
  %33 = icmp sgt i32 %32, %24
  br i1 %33, label %Flow1._crit_edge, label %Flow2._crit_edge

Flow1._crit_edge:                                 ; preds = %._crit_edge
  %34 = sext i32 %.1.pn to i64
  %35 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %34
  store i32 %32, ptr %35, align 4
  br label %28

36:                                               ; preds = %19
  %puts = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %37

37:                                               ; preds = %Flow._crit_edge, %36
  %indvars.iv56 = phi i64 [ %indvars.iv.next57, %Flow._crit_edge ], [ 0, %36 ]
  %38 = load i32, ptr %2, align 4
  %39 = sext i32 %38 to i64
  %40 = icmp slt i64 %indvars.iv56, %39
  br i1 %40, label %Flow._crit_edge, label %44

Flow._crit_edge:                                  ; preds = %37
  %41 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv56
  %42 = load i32, ptr %41, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %42)
  %indvars.iv.next57 = add nuw nsw i64 %indvars.iv56, 1
  br label %37

44:                                               ; preds = %37
  %putchar = call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #4
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #4
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #4
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #4
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) #3

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) #3

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\shell-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
