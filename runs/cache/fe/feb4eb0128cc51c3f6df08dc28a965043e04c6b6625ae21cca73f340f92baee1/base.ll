; ModuleID = 'benchmarks\sorting-records.c'
source_filename = "benchmarks\\sorting-records.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.student = type { [20 x i8], %struct.date, i32 }
%struct.date = type { i32, i32, i32 }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" = comdat any

$"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" = comdat any

$"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" = comdat any

@__const.main.stu = private unnamed_addr constant [6 x %struct.student] [%struct.student { [20 x i8] c"Sam\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 12, i32 1, i32 1993 }, i32 2 }, %struct.student { [20 x i8] c"Pam\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 24, i32 1, i32 1993 }, i32 3 }, %struct.student { [20 x i8] c"Adam\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 14, i32 3, i32 1992 }, i32 4 }, %struct.student { [20 x i8] c"Tom\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 23, i32 1, i32 1994 }, i32 4 }, %struct.student { [20 x i8] c"Chris\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 2, i32 1, i32 1992 }, i32 3 }, %struct.student { [20 x i8] c"John\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.date { i32 23, i32 2, i32 1993 }, i32 2 }], align 16
@"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter your choice :\00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%s\09\09\00", comdat, align 1
@"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"%d/%d/%d\09\09\00", comdat, align 1
@"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [30 x i8] c"1.Sort by name alphabetically\00", align 1
@str.1 = private unnamed_addr constant [45 x i8] c"2.Sort by date of birth, in descending order\00", align 1
@str.2 = private unnamed_addr constant [35 x i8] c"3.Sort by grade in ascending order\00", align 1
@str.3 = private unnamed_addr constant [7 x i8] c"4.Exit\00", align 1
@str.4 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1

; Function Attrs: minsize nounwind optsize uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [6 x %struct.student], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 216, ptr nonnull %1) #12
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(216) %1, ptr noundef nonnull align 16 dereferenceable(216) @__const.main.stu, i64 216, i1 false)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  br label %3

3:                                                ; preds = %35, %0
  %4 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %5 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %8 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@") #13
  %9 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2) #13
  %10 = load i32, ptr %2, align 4
  switch i32 %10, label %15 [
    i32 1, label %11
    i32 2, label %12
    i32 3, label %13
    i32 4, label %14
  ]

11:                                               ; preds = %3
  call void @sortName(ptr noundef nonnull %1, i32 noundef 6) #13
  br label %17

12:                                               ; preds = %3
  call void @sortDob(ptr noundef nonnull %1, i32 noundef 6) #13
  br label %17

13:                                               ; preds = %3
  call void @sortGrade(ptr noundef nonnull %1, i32 noundef 6) #13
  br label %17

14:                                               ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 216, ptr nonnull %1) #12
  ret i32 0

15:                                               ; preds = %3
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %17

17:                                               ; preds = %15, %13, %12, %11
  br label %18

18:                                               ; preds = %17, %21
  %19 = phi i64 [ %34, %21 ], [ 0, %17 ]
  %20 = icmp eq i64 %19, 6
  br i1 %20, label %35, label %21

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw [6 x %struct.student], ptr %1, i64 0, i64 %19
  %23 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@", ptr noundef nonnull %22) #13
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 20
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 28
  %26 = load i32, ptr %25, align 4
  %27 = getelementptr inbounds nuw i8, ptr %22, i64 24
  %28 = load i32, ptr %27, align 4
  %29 = load i32, ptr %24, align 4
  %30 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@", i32 noundef %29, i32 noundef %28, i32 noundef %26) #13
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %32 = load i32, ptr %31, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@", i32 noundef %32) #13
  %34 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !8

35:                                               ; preds = %18
  %36 = call i32 @putchar(i32 10)
  br label %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call i32 @_vfprintf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #14
  %5 = call i32 @_vfscanf_l(ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %5
}

; Function Attrs: minsize nofree norecurse nounwind optsize memory(argmem: readwrite) uwtable
define dso_local void @sortName(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  %4 = add nsw i32 %1, -2
  %5 = add i32 %1, -1
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %25, %2
  %8 = phi i64 [ %28, %25 ], [ %6, %2 ]
  %9 = phi i32 [ %27, %25 ], [ %4, %2 ]
  %10 = icmp sgt i32 %9, -1
  br i1 %10, label %11, label %29

11:                                               ; preds = %7, %23
  %12 = phi i64 [ %18, %23 ], [ 0, %7 ]
  %13 = phi i32 [ %24, %23 ], [ 0, %7 ]
  br label %14

14:                                               ; preds = %11, %17
  %15 = phi i64 [ %18, %17 ], [ %12, %11 ]
  %16 = icmp eq i64 %15, %8
  br i1 %16, label %25, label %17

17:                                               ; preds = %14
  %18 = add nuw nsw i64 %15, 1
  %19 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %18
  %20 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %15
  %21 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %20, ptr noundef nonnull dereferenceable(1) %19) #14
  %22 = icmp sgt i32 %21, 0
  br i1 %22, label %23, label %14, !llvm.loop !10

23:                                               ; preds = %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %20, i64 36, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %20, ptr noundef nonnull align 4 dereferenceable(36) %19, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %19, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %24 = add nuw nsw i32 %13, 1
  br label %11, !llvm.loop !10

25:                                               ; preds = %14
  %26 = icmp eq i32 %13, 0
  %27 = add nsw i32 %9, -1
  %28 = add nsw i64 %8, -1
  br i1 %26, label %29, label %7, !llvm.loop !11

29:                                               ; preds = %25, %7
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  ret void
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(argmem: readwrite) uwtable
define dso_local void @sortDob(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  %4 = add nsw i32 %1, -2
  %5 = add i32 %1, -1
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %27, %2
  %8 = phi i64 [ %30, %27 ], [ %6, %2 ]
  %9 = phi i32 [ %29, %27 ], [ %4, %2 ]
  %10 = icmp sgt i32 %9, -1
  br i1 %10, label %11, label %31

11:                                               ; preds = %7, %25
  %12 = phi i64 [ %18, %25 ], [ 0, %7 ]
  %13 = phi i32 [ %26, %25 ], [ 0, %7 ]
  br label %14

14:                                               ; preds = %11, %17
  %15 = phi i64 [ %18, %17 ], [ %12, %11 ]
  %16 = icmp eq i64 %15, %8
  br i1 %16, label %27, label %17

17:                                               ; preds = %14
  %18 = add nuw nsw i64 %15, 1
  %19 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %18
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 20
  %21 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %15
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 20
  %23 = tail call i32 @dateCmp(ptr noundef nonnull %22, ptr noundef nonnull %20) #13
  %24 = icmp sgt i32 %23, 0
  br i1 %24, label %25, label %14, !llvm.loop !12

25:                                               ; preds = %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %21, i64 36, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %21, ptr noundef nonnull align 4 dereferenceable(36) %19, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %19, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %26 = add nuw nsw i32 %13, 1
  br label %11, !llvm.loop !12

27:                                               ; preds = %14
  %28 = icmp eq i32 %13, 0
  %29 = add nsw i32 %9, -1
  %30 = add nsw i64 %8, -1
  br i1 %28, label %31, label %7, !llvm.loop !13

31:                                               ; preds = %27, %7
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  ret void
}

; Function Attrs: minsize nofree norecurse nosync nounwind optsize memory(argmem: readwrite) uwtable
define dso_local void @sortGrade(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  %4 = add nsw i32 %1, -2
  %5 = add i32 %1, -1
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %28, %2
  %8 = phi i64 [ %31, %28 ], [ %6, %2 ]
  %9 = phi i32 [ %30, %28 ], [ %4, %2 ]
  %10 = icmp sgt i32 %9, -1
  br i1 %10, label %11, label %32

11:                                               ; preds = %7, %26
  %12 = phi i64 [ %21, %26 ], [ 0, %7 ]
  %13 = phi i32 [ %27, %26 ], [ 0, %7 ]
  br label %14

14:                                               ; preds = %11, %17
  %15 = phi i64 [ %21, %17 ], [ %12, %11 ]
  %16 = icmp eq i64 %15, %8
  br i1 %16, label %28, label %17

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %15
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = load i32, ptr %19, align 4
  %21 = add nuw nsw i64 %15, 1
  %22 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %21
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %24 = load i32, ptr %23, align 4
  %25 = icmp sgt i32 %20, %24
  br i1 %25, label %26, label %14, !llvm.loop !14

26:                                               ; preds = %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %18, i64 36, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %18, ptr noundef nonnull align 4 dereferenceable(36) %22, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %22, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %27 = add nuw nsw i32 %13, 1
  br label %11, !llvm.loop !14

28:                                               ; preds = %14
  %29 = icmp eq i32 %13, 0
  %30 = add nsw i32 %9, -1
  %31 = add nsw i64 %8, -1
  br i1 %29, label %32, label %7, !llvm.loop !15

32:                                               ; preds = %28, %7
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(argmem: read) uwtable
define dso_local range(i32 -1, 2) i32 @dateCmp(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #7 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 4
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i32, ptr %5, align 4
  %7 = icmp slt i32 %4, %6
  br i1 %7, label %25, label %8

8:                                                ; preds = %2
  %9 = icmp sgt i32 %4, %6
  br i1 %9, label %25, label %10

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %12 = load i32, ptr %11, align 4
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %14 = load i32, ptr %13, align 4
  %15 = icmp slt i32 %12, %14
  br i1 %15, label %25, label %16

16:                                               ; preds = %10
  %17 = icmp sgt i32 %12, %14
  br i1 %17, label %25, label %18

18:                                               ; preds = %16
  %19 = load i32, ptr %0, align 4
  %20 = load i32, ptr %1, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = icmp sgt i32 %19, %20
  %24 = sext i1 %23 to i32
  br label %25

25:                                               ; preds = %22, %18, %16, %10, %8, %2
  %26 = phi i32 [ 1, %2 ], [ -1, %8 ], [ 1, %10 ], [ -1, %16 ], [ 1, %18 ], [ %24, %22 ]
  ret i32 %26
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #3 comdat {
  %5 = tail call ptr @__local_stdio_printf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #10

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: inlinehint minsize nounwind optsize uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #3 comdat {
  %5 = tail call ptr @__local_stdio_scanf_options() #13
  %6 = load i64, ptr %5, align 8
  %7 = tail call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14
  ret i32 %7
}

; Function Attrs: minsize optsize
declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: minsize noinline nounwind optsize uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #11

attributes #0 = { minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { inlinehint minsize nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { minsize nofree norecurse nounwind optsize memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { minsize nofree norecurse nosync nounwind optsize memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { minsize mustprogress nocallback nofree nounwind optsize willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { minsize mustprogress nofree norecurse nosync nounwind optsize willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { minsize noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { minsize optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nofree nounwind }
attributes #12 = { nounwind }
attributes #13 = { minsize optsize }
attributes #14 = { minsize nounwind optsize }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\sorting-records.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
