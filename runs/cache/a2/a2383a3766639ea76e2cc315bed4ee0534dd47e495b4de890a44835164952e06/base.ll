; ModuleID = 'benchmarks\balanced-parentheses.c'
source_filename = "benchmarks\\balanced-parentheses.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@" = comdat any

$"??_C@_02PCIJFNDE@?$AN?6?$AA@" = comdat any

$"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@" = comdat any

$"??_C@_03ONPDDLC@?5?$CFc?$AA@" = comdat any

$"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@" = comdat any

$"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@" = comdat any

@"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Enter an expression with parentheses : \00", comdat, align 1
@"??_C@_02PCIJFNDE@?$AN?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0D\0A\00", comdat, align 1
@"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@" = linkonce_odr dso_local unnamed_addr constant [56 x i8] c"Want to check another expression (Enter 'y' for yes) : \00", comdat, align 1
@"??_C@_03ONPDDLC@?5?$CFc?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c" %c\00", comdat, align 1
@"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Mismatched parentheses are : \00", comdat, align 1
@"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"%c and %c\0A\00", comdat, align 1
@top = dso_local local_unnamed_addr global i32 0, align 4
@stack = dso_local local_unnamed_addr global [100 x i8] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [19 x i8] c"Invalid expression\00", align 1
@str.1 = private unnamed_addr constant [17 x i8] c"Valid expression\00", align 1
@str.2 = private unnamed_addr constant [49 x i8] c"Left parentheses are more than right parentheses\00", align 1
@str.3 = private unnamed_addr constant [21 x i8] c"Balanced Parentheses\00", align 1
@str.4 = private unnamed_addr constant [49 x i8] c"Right parentheses are more than left parentheses\00", align 1
@str.5 = private unnamed_addr constant [15 x i8] c"Stack Overflow\00", align 1
@str.6 = private unnamed_addr constant [16 x i8] c"Stack Underflow\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i8], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 100, ptr nonnull %1) #14
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #14
  store i32 121, ptr %2, align 4
  br label %3

3:                                                ; preds = %0, %8
  %4 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@")
  %5 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %6 = call ptr @fgets(ptr noundef nonnull %1, i32 noundef 100, ptr noundef %5)
  %7 = icmp eq ptr %6, null
  br i1 %7, label %21, label %8

8:                                                ; preds = %3
  %9 = call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @"??_C@_02PCIJFNDE@?$AN?6?$AA@")
  %10 = getelementptr inbounds nuw [100 x i8], ptr %1, i64 0, i64 %9
  store i8 0, ptr %10, align 1
  store i32 -1, ptr @top, align 4
  %11 = call i32 @isValid(ptr noundef nonnull %1)
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @str, ptr @str.1
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) %13)
  %15 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@")
  %16 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_03ONPDDLC@?5?$CFc?$AA@", ptr noundef nonnull %2)
  %17 = icmp eq i32 %16, 1
  %18 = load i32, ptr %2, align 4
  %19 = icmp eq i32 %18, 121
  %20 = select i1 %17, i1 %19, i1 false
  br i1 %20, label %3, label %21, !llvm.loop !8

21:                                               ; preds = %8, %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #14
  call void @llvm.lifetime.end.p0(i64 100, ptr nonnull %1) #14
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: nofree nounwind
declare dso_local noundef ptr @fgets(ptr noundef writeonly, i32 noundef, ptr noundef captures(none)) local_unnamed_addr #3

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 2) i32 @isValid(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = load i8, ptr %0, align 1
  %3 = icmp eq i8 %2, 0
  br i1 %3, label %51, label %4

4:                                                ; preds = %1, %47
  %5 = phi i64 [ %48, %47 ], [ 0, %1 ]
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1
  switch i8 %7, label %17 [
    i8 40, label %8
    i8 123, label %8
    i8 91, label %8
  ]

8:                                                ; preds = %4, %4, %4
  %9 = load i32, ptr @top, align 4
  %10 = icmp eq i32 %9, 99
  br i1 %10, label %11, label %13

11:                                               ; preds = %8
  %12 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  br label %17

13:                                               ; preds = %8
  %14 = add nsw i32 %9, 1
  store i32 %14, ptr @top, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %15
  store i8 %7, ptr %16, align 1
  br label %17

17:                                               ; preds = %13, %11, %4
  %18 = load i8, ptr %6, align 1
  switch i8 %18, label %47 [
    i8 41, label %19
    i8 125, label %19
    i8 93, label %19
  ]

19:                                               ; preds = %17, %17, %17
  %20 = load i32, ptr @top, align 4
  %21 = icmp eq i32 %20, -1
  br i1 %21, label %22, label %24

22:                                               ; preds = %19
  %23 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %58

24:                                               ; preds = %19
  %25 = add nsw i32 %20, -1
  store i32 %25, ptr @top, align 4
  %26 = sext i32 %20 to i64
  %27 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %26
  %28 = load i8, ptr %27, align 1
  %29 = load i8, ptr %6, align 1
  %30 = icmp eq i8 %28, 91
  %31 = icmp eq i8 %29, 93
  %32 = and i1 %30, %31
  br i1 %32, label %47, label %33

33:                                               ; preds = %24
  %34 = icmp eq i8 %28, 123
  %35 = icmp eq i8 %29, 125
  %36 = and i1 %34, %35
  br i1 %36, label %47, label %37

37:                                               ; preds = %33
  %38 = icmp ne i8 %28, 40
  %39 = icmp ne i8 %29, 41
  %40 = or i1 %38, %39
  br i1 %40, label %41, label %47

41:                                               ; preds = %37
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@")
  %43 = load i8, ptr %6, align 1
  %44 = sext i8 %43 to i32
  %45 = sext i8 %28 to i32
  %46 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@", i32 noundef %45, i32 noundef %44)
  br label %58

47:                                               ; preds = %24, %33, %17, %37
  %48 = add nuw nsw i64 %5, 1
  %49 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #14
  %50 = icmp ugt i64 %49, %48
  br i1 %50, label %4, label %51, !llvm.loop !11

51:                                               ; preds = %47, %1
  %52 = load i32, ptr @top, align 4
  %53 = icmp eq i32 %52, -1
  br i1 %53, label %54, label %56

54:                                               ; preds = %51
  %55 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  br label %58

56:                                               ; preds = %51
  %57 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %58

58:                                               ; preds = %56, %54, %41, %22
  %59 = phi i32 [ 0, %22 ], [ 0, %41 ], [ 1, %54 ], [ 0, %56 ]
  ret i32 %59
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @push(i8 noundef %0) local_unnamed_addr #6 {
  %2 = load i32, ptr @top, align 4
  %3 = icmp eq i32 %2, 99
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  br label %10

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1
  store i32 %7, ptr @top, align 4
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %8
  store i8 %0, ptr %9, align 1
  br label %10

10:                                               ; preds = %6, %4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @matchParentheses(i8 noundef %0, i8 noundef %1) local_unnamed_addr #7 {
  %3 = icmp eq i8 %0, 91
  %4 = icmp eq i8 %1, 93
  %5 = and i1 %3, %4
  br i1 %5, label %15, label %6

6:                                                ; preds = %2
  %7 = icmp eq i8 %0, 123
  %8 = icmp eq i8 %1, 125
  %9 = and i1 %7, %8
  br i1 %9, label %15, label %10

10:                                               ; preds = %6
  %11 = icmp eq i8 %0, 40
  %12 = icmp eq i8 %1, 41
  %13 = and i1 %11, %12
  %14 = zext i1 %13 to i32
  br label %15

15:                                               ; preds = %10, %6, %2
  %16 = phi i32 [ 1, %2 ], [ 1, %6 ], [ %14, %10 ]
  ret i32 %16
}

; Function Attrs: nofree nounwind uwtable
define dso_local i8 @pop() local_unnamed_addr #6 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  tail call void @exit(i32 noundef 1) #15
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %7
  %9 = load i8, ptr %8, align 1
  ret i8 %9
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #9 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() local_unnamed_addr #10 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #12 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #12 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind }
attributes #14 = { nounwind }
attributes #15 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\balanced-parentheses.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !9, !10}
