; ModuleID = 'benchmarks\balanced-parentheses.c'
source_filename = "benchmarks\\balanced-parentheses.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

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

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i8], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 100, ptr nonnull %1) #14
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #14
  store i32 121, ptr %2, align 4
  br label %3

3:                                                ; preds = %0, %8
  %4 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@") #15
  %5 = call ptr @__acrt_iob_func(i32 noundef 0) #16
  %6 = call ptr @fgets(ptr noundef nonnull %1, i32 noundef 100, ptr noundef %5) #15
  %7 = icmp eq ptr %6, null
  br i1 %7, label %21, label %8

8:                                                ; preds = %3
  %9 = call i64 @strcspn(ptr noundef nonnull %1, ptr noundef nonnull @"??_C@_02PCIJFNDE@?$AN?6?$AA@") #15
  %10 = getelementptr inbounds nuw [100 x i8], ptr %1, i64 0, i64 %9
  store i8 0, ptr %10, align 1
  store i32 -1, ptr @top, align 4
  %11 = call i32 @isValid(ptr noundef nonnull %1) #15
  %12 = icmp eq i32 %11, 0
  %13 = select i1 %12, ptr @str, ptr @str.1
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) %13)
  %15 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@") #15
  %16 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_03ONPDDLC@?5?$CFc?$AA@", ptr noundef nonnull %2) #15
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

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #16
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #15
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %5
}

; Function Attrs: minsize nofree nounwind optsize
declare dso_local noundef ptr @fgets(ptr noundef writeonly, i32 noundef, ptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #4

; Function Attrs: minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read)
declare dso_local i64 @strcspn(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: minsize nounwind optsize uwtable
define dso_local range(i32 0, 2) i32 @isValid(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %29, %1
  %3 = phi i64 [ %30, %29 ], [ 0, %1 ]
  %4 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #16
  %5 = icmp ugt i64 %4, %3
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %8 = load i8, ptr %7, align 1
  switch i8 %8, label %11 [
    i8 40, label %9
    i8 123, label %9
    i8 91, label %9
  ]

9:                                                ; preds = %6, %6, %6
  tail call void @push(i8 noundef %8) #15
  %10 = load i8, ptr %7, align 1
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i8 [ %8, %6 ], [ %10, %9 ]
  switch i8 %12, label %29 [
    i8 41, label %13
    i8 125, label %13
    i8 93, label %13
  ]

13:                                               ; preds = %11, %11, %11
  %14 = load i32, ptr @top, align 4
  %15 = icmp eq i32 %14, -1
  br i1 %15, label %16, label %18

16:                                               ; preds = %13
  %17 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %38

18:                                               ; preds = %13
  %19 = tail call i8 @pop() #15
  %20 = load i8, ptr %7, align 1
  %21 = tail call i32 @matchParentheses(i8 noundef %19, i8 noundef %20) #15
  %22 = icmp eq i32 %21, 0
  br i1 %22, label %23, label %29

23:                                               ; preds = %18
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@") #15
  %25 = load i8, ptr %7, align 1
  %26 = sext i8 %25 to i32
  %27 = sext i8 %19 to i32
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@", i32 noundef %27, i32 noundef %26) #15
  br label %38

29:                                               ; preds = %11, %18
  %30 = add nuw nsw i64 %3, 1
  br label %2, !llvm.loop !10

31:                                               ; preds = %2
  %32 = load i32, ptr @top, align 4
  %33 = icmp eq i32 %32, -1
  br i1 %33, label %34, label %36

34:                                               ; preds = %31
  %35 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  br label %38

36:                                               ; preds = %31
  %37 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  br label %38

38:                                               ; preds = %36, %34, %23, %16
  %39 = phi i32 [ 0, %16 ], [ 0, %23 ], [ 1, %34 ], [ 0, %36 ]
  ret i32 %39
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #16
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #15
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: minsize nofree nounwind optsize uwtable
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

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(none) uwtable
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

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local i8 @pop() local_unnamed_addr #6 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  tail call void @exit(i32 noundef 1) #17
  unreachable

5:                                                ; preds = %0
  %6 = add nsw i32 %1, -1
  store i32 %6, ptr @top, align 4
  %7 = sext i32 %1 to i64
  %8 = getelementptr inbounds [100 x i8], ptr @stack, i64 0, i64 %7
  %9 = load i8, ptr %8, align 1
  ret i8 %9
}

; Function Attrs: minsize nofree noreturn optsize
declare dso_local void @exit(i32 noundef) local_unnamed_addr #8

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @isEmpty() local_unnamed_addr #9 {
  %1 = load i32, ptr @top, align 4
  %2 = icmp eq i32 %1, -1
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @initializeStack() local_unnamed_addr #10 {
  store i32 -1, ptr @top, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #12 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #15
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #16
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #15
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #16
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #12 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #13

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize nofree nounwind optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize nofree nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { minsize nofree noreturn optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind }
attributes #14 = { nounwind }
attributes #15 = { minsize optsize }
attributes #16 = { minsize nounwind optsize }
attributes #17 = { cold minsize noreturn nounwind optsize }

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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
