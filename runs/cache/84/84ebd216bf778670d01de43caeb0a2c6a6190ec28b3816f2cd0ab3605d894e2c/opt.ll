; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_nal1jbey\input.ll'
source_filename = "benchmarks\\quick-sort.c"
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

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local noundef i32 @main() #0 {
  %.loc = alloca i32, align 4
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  br label %codeRepl12

codeRepl12:                                       ; preds = %0
  call void @llvm.lifetime.start.p0(i64 -1, ptr %.loc)
  call void @main.extracted.1(ptr %2, ptr %1, ptr %.loc)
  %.reload = load i32, ptr %.loc, align 4
  call void @llvm.lifetime.end.p0(i64 -1, ptr %.loc)
  br label %4

4:                                                ; preds = %codeRepl12
  %5 = add nsw i32 %.reload, -1
  call void @quickSort(ptr noundef nonnull %1, i32 noundef 0, i32 noundef %5)
  %puts = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %codeRepl

codeRepl:                                         ; preds = %4
  call void @main.extracted(ptr %2, ptr %1)
  br label %6

6:                                                ; preds = %codeRepl
  %putchar = call i32 @putchar(i32 10)
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #8
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #8
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3)
  call void @llvm.va_end.p0(ptr nonnull %2)
  ret i32 %5
}

; Function Attrs: nofree noinline nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @quickSort(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) #1 {
  br label %tailrecurse

tailrecurse:                                      ; preds = %Flow, %3
  %.tr10 = phi i32 [ %1, %3 ], [ %8, %Flow ]
  %.not = icmp slt i32 %.tr10, %2
  br i1 %.not, label %4, label %Flow

4:                                                ; preds = %tailrecurse
  %5 = tail call i32 @partition(ptr noundef %0, i32 noundef %.tr10, i32 noundef %2)
  %6 = add nsw i32 %5, -1
  tail call void @quickSort(ptr noundef %0, i32 noundef %.tr10, i32 noundef %6)
  %7 = add nsw i32 %5, 1
  br label %Flow

Flow:                                             ; preds = %4, %tailrecurse
  %8 = phi i32 [ %7, %4 ], [ poison, %tailrecurse ]
  %9 = phi i1 [ false, %4 ], [ true, %tailrecurse ]
  br i1 %9, label %10, label %tailrecurse

10:                                               ; preds = %Flow
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local i32 @partition(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) #2 {
  %.loc59 = alloca i32, align 4
  %.loc58 = alloca ptr, align 8
  %indvars.iv47.loc = alloca i64, align 8
  %.loc55 = alloca i32, align 4
  %.loc = alloca ptr, align 8
  %indvars.iv.next.loc = alloca i64, align 8
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds i32, ptr %0, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = sext i32 %2 to i64
  br label %8

8:                                                ; preds = %Flow, %3
  %.036 = phi i32 [ %2, %3 ], [ %11, %Flow ]
  %.0.in = phi i32 [ %1, %3 ], [ %10, %Flow ]
  %.not.not = icmp slt i32 %.0.in, %.036
  br i1 %.not.not, label %.preheader.preheader, label %Flow

.preheader.preheader:                             ; preds = %8
  %9 = sext i32 %.0.in to i64
  br label %codeRepl

Flow:                                             ; preds = %Flow62, %8
  %10 = phi i32 [ %20, %Flow62 ], [ poison, %8 ]
  %11 = phi i32 [ %21, %Flow62 ], [ %.036, %8 ]
  %12 = phi i1 [ %22, %Flow62 ], [ true, %8 ]
  br i1 %12, label %23, label %8

codeRepl:                                         ; preds = %.preheader.preheader
  call void @llvm.lifetime.start.p0(i64 -1, ptr %indvars.iv.next.loc)
  call void @llvm.lifetime.start.p0(i64 -1, ptr %.loc)
  call void @llvm.lifetime.start.p0(i64 -1, ptr %.loc55)
  call void @partition..preheader(i64 %9, ptr %0, i32 %6, i64 %7, ptr %indvars.iv.next.loc, ptr %.loc, ptr %.loc55)
  %indvars.iv.next.reload = load i64, ptr %indvars.iv.next.loc, align 8
  %.reload = load ptr, ptr %.loc, align 8
  %.reload56 = load i32, ptr %.loc55, align 4
  call void @llvm.lifetime.end.p0(i64 -1, ptr %indvars.iv.next.loc)
  call void @llvm.lifetime.end.p0(i64 -1, ptr %.loc)
  call void @llvm.lifetime.end.p0(i64 -1, ptr %.loc55)
  br label %.thread.preheader

.thread.preheader:                                ; preds = %codeRepl
  %13 = sext i32 %.036 to i64
  br label %codeRepl57

codeRepl57:                                       ; preds = %.thread.preheader
  call void @llvm.lifetime.start.p0(i64 -1, ptr %indvars.iv47.loc)
  call void @llvm.lifetime.start.p0(i64 -1, ptr %.loc58)
  call void @llvm.lifetime.start.p0(i64 -1, ptr %.loc59)
  call void @partition..thread(i64 %13, ptr %0, i32 %6, ptr %indvars.iv47.loc, ptr %.loc58, ptr %.loc59)
  %indvars.iv47.reload = load i64, ptr %indvars.iv47.loc, align 8
  %.reload60 = load ptr, ptr %.loc58, align 8
  %.reload61 = load i32, ptr %.loc59, align 4
  call void @llvm.lifetime.end.p0(i64 -1, ptr %indvars.iv47.loc)
  call void @llvm.lifetime.end.p0(i64 -1, ptr %.loc58)
  call void @llvm.lifetime.end.p0(i64 -1, ptr %.loc59)
  br label %14

14:                                               ; preds = %codeRepl57
  %15 = trunc nsw i64 %indvars.iv47.reload to i32
  %16 = icmp slt i64 %indvars.iv.next.reload, %indvars.iv47.reload
  br i1 %16, label %17, label %Flow62

17:                                               ; preds = %14
  %18 = trunc nsw i64 %indvars.iv.next.reload to i32
  store i32 %.reload61, ptr %.reload, align 4
  store i32 %.reload56, ptr %.reload60, align 4
  %19 = add nsw i32 %15, -1
  br label %Flow62

Flow62:                                           ; preds = %17, %14
  %20 = phi i32 [ %18, %17 ], [ poison, %14 ]
  %21 = phi i32 [ %19, %17 ], [ %15, %14 ]
  %22 = phi i1 [ false, %17 ], [ true, %14 ]
  br label %Flow

23:                                               ; preds = %Flow
  %24 = sext i32 %11 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  %26 = load i32, ptr %25, align 4
  store i32 %26, ptr %5, align 4
  store i32 %6, ptr %25, align 4
  ret i32 %11
}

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
  %5 = tail call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #8
  ret i32 %7
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #4

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #8
  ret i32 %7
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) #5

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) #5

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted(ptr %0, ptr %1) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %Flow, %newFuncRoot
  %indvars.iv9 = phi i64 [ 0, %newFuncRoot ], [ %10, %Flow ]
  %3 = load i32, ptr %0, align 4
  %4 = sext i32 %3 to i64
  %5 = icmp slt i64 %indvars.iv9, %4
  br i1 %5, label %6, label %Flow

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv9
  %8 = load i32, ptr %7, align 4
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %8)
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9, 1
  br label %Flow

Flow:                                             ; preds = %6, %2
  %10 = phi i64 [ %indvars.iv.next10, %6 ], [ poison, %2 ]
  %11 = phi i1 [ false, %6 ], [ true, %2 ]
  br i1 %11, label %.exitStub, label %2

.exitStub:                                        ; preds = %Flow
  ret void
}

; Function Attrs: noinline nounwind uwtable
define internal void @main.extracted.1(ptr %0, ptr %1, ptr %.out) #0 {
newFuncRoot:
  br label %2

2:                                                ; preds = %Flow, %newFuncRoot
  %.sink = phi ptr [ %0, %newFuncRoot ], [ %12, %Flow ]
  %indvars.iv = phi i64 [ 0, %newFuncRoot ], [ %11, %Flow ]
  %3 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %.sink)
  %4 = load i32, ptr %0, align 4
  store i32 %4, ptr %.out, align 4
  %5 = sext i32 %4 to i64
  %6 = icmp slt i64 %indvars.iv, %5
  br i1 %6, label %7, label %Flow

7:                                                ; preds = %2
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %8 = trunc nuw i64 %indvars.iv.next to i32
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %8)
  %10 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %indvars.iv
  br label %Flow

Flow:                                             ; preds = %7, %2
  %11 = phi i64 [ %indvars.iv.next, %7 ], [ poison, %2 ]
  %12 = phi ptr [ %10, %7 ], [ poison, %2 ]
  %13 = phi i1 [ false, %7 ], [ true, %2 ]
  br i1 %13, label %.exitStub, label %2

.exitStub:                                        ; preds = %Flow
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #6

; Function Attrs: nofree noinline norecurse nounwind uwtable
define internal void @partition..preheader(i64 %0, ptr %1, i32 %2, i64 %3, ptr %indvars.iv.next.out, ptr %.out, ptr %.out1) #7 {
newFuncRoot:
  br label %.preheader

.preheader:                                       ; preds = %.preheader, %newFuncRoot
  %indvars.iv = phi i64 [ %0, %newFuncRoot ], [ %indvars.iv.next, %.preheader ]
  %indvars.iv.next = add nsw i64 %indvars.iv, 1
  store i64 %indvars.iv.next, ptr %indvars.iv.next.out, align 8
  %4 = getelementptr inbounds i32, ptr %1, i64 %indvars.iv.next
  store ptr %4, ptr %.out, align 8
  %5 = load i32, ptr %4, align 4
  store i32 %5, ptr %.out1, align 4
  %6 = icmp slt i32 %5, %2
  %7 = icmp slt i64 %indvars.iv.next, %3
  %or.cond = and i1 %6, %7
  %or.cond.inv = xor i1 %or.cond, true
  br i1 %or.cond.inv, label %.thread.preheader.exitStub, label %.preheader

.thread.preheader.exitStub:                       ; preds = %.preheader
  ret void
}

; Function Attrs: nofree noinline norecurse nounwind uwtable
define internal void @partition..thread(i64 %0, ptr %1, i32 %2, ptr %indvars.iv47.out, ptr %.out, ptr %.out1) #7 {
newFuncRoot:
  br label %.thread

.thread:                                          ; preds = %.thread, %newFuncRoot
  %indvars.iv47 = phi i64 [ %0, %newFuncRoot ], [ %indvars.iv.next48, %.thread ]
  store i64 %indvars.iv47, ptr %indvars.iv47.out, align 8
  %3 = getelementptr inbounds i32, ptr %1, i64 %indvars.iv47
  store ptr %3, ptr %.out, align 8
  %4 = load i32, ptr %3, align 4
  store i32 %4, ptr %.out1, align 4
  %5 = icmp sle i32 %4, %2
  %indvars.iv.next48 = add nsw i64 %indvars.iv47, -1
  br i1 %5, label %.exitStub, label %.thread

.exitStub:                                        ; preds = %.thread
  ret void
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree noinline norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nofree noinline norecurse nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\quick-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
