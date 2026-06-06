; ModuleID = 'benchmarks\linear-probing.c'
source_filename = "benchmarks\\linear-probing.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.Record = type { %struct.student, i32 }
%struct.student = type { i32, [20 x i8] }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" = comdat any

$"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" = comdat any

$"??_C@_02DKCKIIND@?$CFs?$AA@" = comdat any

$"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" = comdat any

$"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" = comdat any

$"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" = comdat any

$"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" = comdat any

@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter studentId  : \00", comdat, align 1
@"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Enter student name : \00", comdat, align 1
@"??_C@_02DKCKIIND@?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%s\00", comdat, align 1
@"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Enter a key to be searched : \00", comdat, align 1
@"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"Key found at index %d\0A\00", comdat, align 1
@"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" = linkonce_odr dso_local unnamed_addr constant [6 x i8] c"%d %s\00", comdat, align 1
@"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [9 x i8] c"[%d]  : \00", comdat, align 1
@"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Occupied : %d   %s\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [19 x i8] c"1. Insert a record\00", align 1
@str.1 = private unnamed_addr constant [19 x i8] c"2. Search a record\00", align 1
@str.2 = private unnamed_addr constant [19 x i8] c"3. Delete a record\00", align 1
@str.3 = private unnamed_addr constant [17 x i8] c"4. Display table\00", align 1
@str.4 = private unnamed_addr constant [8 x i8] c"5. Exit\00", align 1
@str.5 = private unnamed_addr constant [18 x i8] c"Enter your choice\00", align 1
@str.6 = private unnamed_addr constant [26 x i8] c"Enter a key to be deleted\00", align 1
@str.8 = private unnamed_addr constant [43 x i8] c"Record can't be inserted : Table overFlow\0A\00", align 1
@str.9 = private unnamed_addr constant [15 x i8] c"Duplicate key\0A\00", align 1
@str.10 = private unnamed_addr constant [17 x i8] c"Record inserted\0A\00", align 1
@str.11 = private unnamed_addr constant [14 x i8] c"Key not found\00", align 1
@str.12 = private unnamed_addr constant [6 x i8] c"Empty\00", align 1
@str.13 = private unnamed_addr constant [8 x i8] c"Deleted\00", align 1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [19 x %struct.Record], align 16
  %2 = alloca %struct.student, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 532, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #11
  br label %6

6:                                                ; preds = %11, %0
  %7 = phi i64 [ %13, %11 ], [ 0, %0 ]
  %8 = icmp eq i64 %7, 19
  br i1 %8, label %9, label %11

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4
  br label %14

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw [19 x %struct.Record], ptr %1, i64 0, i64 %7, i32 1
  store i32 0, ptr %12, align 4
  %13 = add nuw nsw i64 %7, 1
  br label %6, !llvm.loop !8

14:                                               ; preds = %36, %9
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %17 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %18 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %21 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4) #12
  %22 = load i32, ptr %4, align 4
  switch i32 %22, label %36 [
    i32 1, label %23
    i32 2, label %28
    i32 3, label %44
    i32 4, label %48
    i32 5, label %49
  ]

23:                                               ; preds = %14
  %24 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@") #12
  %25 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #12
  %26 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@") #12
  %27 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %10) #12
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #11
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %5, ptr noundef nonnull align 4 dereferenceable(24) %2, i64 24, i1 false)
  call void @insert(ptr noundef nonnull %5, ptr noundef nonnull %1) #12
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #11
  br label %36

28:                                               ; preds = %14
  %29 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@") #12
  %30 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3) #12
  %31 = load i32, ptr %3, align 4
  %32 = call i32 @search(i32 noundef %31, ptr noundef nonnull %1) #12
  %33 = icmp eq i32 %32, -1
  br i1 %33, label %34, label %37

34:                                               ; preds = %28
  %35 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %36

36:                                               ; preds = %34, %37, %14, %48, %44, %23
  br label %14

37:                                               ; preds = %28
  %38 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %32) #12
  %39 = sext i32 %32 to i64
  %40 = getelementptr inbounds [19 x %struct.Record], ptr %1, i64 0, i64 %39
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 4
  %42 = load i32, ptr %40, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@", i32 noundef %42, ptr noundef nonnull %41) #12
  br label %36

44:                                               ; preds = %14
  %45 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %46 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3) #12
  %47 = load i32, ptr %3, align 4
  call void @del(i32 noundef %47, ptr noundef nonnull %1) #12
  br label %36

48:                                               ; preds = %14
  call void @displayTable(ptr noundef nonnull %1) #12
  br label %36

49:                                               ; preds = %14
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 532, ptr nonnull %1) #11
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #13
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #13
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %5
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @insert(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 {
  %3 = load i32, ptr %0, align 4
  %4 = srem i32 %3, 19
  br label %5

5:                                                ; preds = %20, %2
  %6 = phi i32 [ %4, %2 ], [ %22, %20 ]
  %7 = phi i32 [ 1, %2 ], [ %23, %20 ]
  %8 = icmp eq i32 %7, 19
  br i1 %8, label %24, label %9

9:                                                ; preds = %5
  %10 = sext i32 %6 to i64
  %11 = getelementptr inbounds %struct.Record, ptr %1, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %13 = load i32, ptr %12, align 4
  %14 = icmp ult i32 %13, 2
  br i1 %14, label %15, label %17

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %11, ptr noundef nonnull align 4 dereferenceable(24) %0, i64 24, i1 false)
  store i32 2, ptr %16, align 4
  br label %24

17:                                               ; preds = %9
  %18 = load i32, ptr %11, align 4
  %19 = icmp eq i32 %18, %3
  br i1 %19, label %24, label %20

20:                                               ; preds = %17
  %21 = add nsw i32 %7, %4
  %22 = srem i32 %21, 19
  %23 = add nuw nsw i32 %7, 1
  br label %5, !llvm.loop !10

24:                                               ; preds = %5, %17, %15
  %25 = phi ptr [ @str.10, %15 ], [ @str.9, %17 ], [ @str.8, %5 ]
  %26 = tail call i32 @puts(ptr nonnull dereferenceable(1) %25)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(argmem: read) uwtable
define dso_local range(i32 -18, 19) i32 @search(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #5 {
  %3 = srem i32 %0, 19
  br label %4

4:                                                ; preds = %17, %2
  %5 = phi i32 [ 1, %2 ], [ %20, %17 ]
  %6 = phi i32 [ %3, %2 ], [ %19, %17 ]
  %7 = icmp eq i32 %5, 19
  br i1 %7, label %21, label %8

8:                                                ; preds = %4
  %9 = sext i32 %6 to i64
  %10 = getelementptr inbounds %struct.Record, ptr %1, i64 %9
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %12 = load i32, ptr %11, align 4
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %21, label %14

14:                                               ; preds = %8
  %15 = load i32, ptr %10, align 4
  %16 = icmp eq i32 %15, %0
  br i1 %16, label %21, label %17

17:                                               ; preds = %14
  %18 = add nsw i32 %5, %3
  %19 = srem i32 %18, 19
  %20 = add nuw nsw i32 %5, 1
  br label %4, !llvm.loop !11

21:                                               ; preds = %4, %14, %8
  %22 = phi i32 [ -1, %8 ], [ %6, %14 ], [ -1, %4 ]
  ret i32 %22
}

; Function Attrs: minsize nofree nounwind optsize uwtable
define dso_local void @del(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #3 {
  %3 = tail call i32 @search(i32 noundef %0, ptr noundef %1) #12
  %4 = icmp eq i32 %3, -1
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %10

7:                                                ; preds = %2
  %8 = sext i32 %3 to i64
  %9 = getelementptr inbounds %struct.Record, ptr %1, i64 %8, i32 1
  store i32 1, ptr %9, align 4
  br label %10

10:                                               ; preds = %7, %5
  ret void
}

; Function Attrs: minsize nounwind optsize uwtable
define dso_local void @displayTable(ptr noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %19, %1
  %3 = phi i64 [ %20, %19 ], [ 0, %1 ]
  %4 = icmp eq i64 %3, 19
  br i1 %4, label %21, label %5

5:                                                ; preds = %2
  %6 = trunc nuw nsw i64 %3 to i32
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@", i32 noundef %6) #12
  %8 = getelementptr inbounds nuw %struct.Record, ptr %0, i64 %3
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %10 = load i32, ptr %9, align 4
  switch i32 %10, label %17 [
    i32 2, label %11
    i32 1, label %15
  ]

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %13 = load i32, ptr %8, align 4
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@", i32 noundef %13, ptr noundef nonnull %12) #12
  br label %19

15:                                               ; preds = %5
  %16 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %19

17:                                               ; preds = %5
  %18 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %19

19:                                               ; preds = %11, %17, %15
  %20 = add nuw nsw i64 %3, 1
  br label %2, !llvm.loop !12

21:                                               ; preds = %2
  ret void
}

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(none) uwtable
define dso_local noundef range(i32 -18, 19) i32 @hash(i32 noundef %0) local_unnamed_addr #6 {
  %2 = srem i32 %0, 19
  ret i32 %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #12
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #13
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #12
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #13
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { minsize nofree nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { minsize nofree norecurse nosync nounwind optsize memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }
attributes #12 = { minsize optsize }
attributes #13 = { minsize nounwind optsize }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\linear-probing.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
