; ModuleID = 'benchmarks\sorting-records.c'
source_filename = "benchmarks\\sorting-records.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.student = type { [20 x i8], %struct.date, i32 }
%struct.date = type { i32, i32, i32 }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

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

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca %struct.student, align 4
  %2 = alloca %struct.student, align 4
  %3 = alloca %struct.student, align 4
  %4 = alloca [6 x %struct.student], align 16
  %5 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 216, ptr nonnull %4) #12
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(216) %4, ptr noundef nonnull align 16 dereferenceable(216) @__const.main.stu, i64 216, i1 false)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #12
  br label %6

6:                                                ; preds = %128, %0
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@")
  %12 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %5)
  %13 = load i32, ptr %5, align 4
  switch i32 %13, label %109 [
    i32 1, label %14
    i32 2, label %38
    i32 3, label %81
    i32 4, label %108
  ]

14:                                               ; preds = %6
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  br label %19

15:                                               ; preds = %35
  %16 = add nsw i32 %21, -1
  %17 = icmp eq i32 %21, 0
  %18 = add nsw i64 %20, -1
  br i1 %17, label %37, label %19, !llvm.loop !8

19:                                               ; preds = %15, %14
  %20 = phi i64 [ 5, %14 ], [ %18, %15 ]
  %21 = phi i32 [ 4, %14 ], [ %16, %15 ]
  br label %22

22:                                               ; preds = %32, %19
  %23 = phi i64 [ 0, %19 ], [ %25, %32 ]
  %24 = phi i32 [ 0, %19 ], [ %33, %32 ]
  %25 = add nuw nsw i64 %23, 1
  %26 = getelementptr inbounds nuw %struct.student, ptr %4, i64 %25
  %27 = getelementptr inbounds nuw %struct.student, ptr %4, i64 %23
  %28 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %27, ptr noundef nonnull dereferenceable(1) %26) #12
  %29 = icmp sgt i32 %28, 0
  br i1 %29, label %30, label %32

30:                                               ; preds = %22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %27, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %27, ptr noundef nonnull align 4 dereferenceable(36) %26, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %26, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %31 = add nsw i32 %24, 1
  br label %32

32:                                               ; preds = %30, %22
  %33 = phi i32 [ %31, %30 ], [ %24, %22 ]
  %34 = icmp eq i64 %25, %20
  br i1 %34, label %35, label %22, !llvm.loop !11

35:                                               ; preds = %32
  %36 = icmp eq i32 %33, 0
  br i1 %36, label %37, label %15

37:                                               ; preds = %15, %35
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  br label %111

38:                                               ; preds = %6
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %2)
  br label %43

39:                                               ; preds = %78
  %40 = add nsw i32 %45, -1
  %41 = icmp eq i32 %45, 0
  %42 = add nsw i64 %44, -1
  br i1 %41, label %80, label %43, !llvm.loop !12

43:                                               ; preds = %39, %38
  %44 = phi i64 [ 5, %38 ], [ %42, %39 ]
  %45 = phi i32 [ 4, %38 ], [ %40, %39 ]
  br label %46

46:                                               ; preds = %75, %43
  %47 = phi i64 [ 0, %43 ], [ %49, %75 ]
  %48 = phi i32 [ 0, %43 ], [ %76, %75 ]
  %49 = add nuw nsw i64 %47, 1
  %50 = getelementptr inbounds nuw %struct.student, ptr %4, i64 %49
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 20
  %52 = getelementptr inbounds nuw %struct.student, ptr %4, i64 %47
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 20
  %54 = load i32, ptr %53, align 4
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 24
  %56 = load i32, ptr %55, align 4
  %57 = getelementptr inbounds nuw i8, ptr %52, i64 28
  %58 = load i32, ptr %57, align 4
  %59 = load i32, ptr %51, align 4
  %60 = getelementptr inbounds nuw i8, ptr %50, i64 24
  %61 = load i32, ptr %60, align 4
  %62 = getelementptr inbounds nuw i8, ptr %50, i64 28
  %63 = load i32, ptr %62, align 4
  %64 = icmp slt i32 %58, %63
  br i1 %64, label %73, label %65

65:                                               ; preds = %46
  %66 = icmp sgt i32 %58, %63
  br i1 %66, label %75, label %67

67:                                               ; preds = %65
  %68 = icmp slt i32 %56, %61
  br i1 %68, label %73, label %69

69:                                               ; preds = %67
  %70 = icmp sle i32 %56, %61
  %71 = icmp slt i32 %54, %59
  %72 = select i1 %70, i1 %71, i1 false
  br i1 %72, label %73, label %75

73:                                               ; preds = %69, %67, %46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %2, ptr noundef nonnull align 4 dereferenceable(36) %52, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %52, ptr noundef nonnull align 4 dereferenceable(36) %50, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %50, ptr noundef nonnull align 4 dereferenceable(36) %2, i64 36, i1 false)
  %74 = add nsw i32 %48, 1
  br label %75

75:                                               ; preds = %73, %69, %65
  %76 = phi i32 [ %74, %73 ], [ %48, %69 ], [ %48, %65 ]
  %77 = icmp eq i64 %49, %44
  br i1 %77, label %78, label %46, !llvm.loop !13

78:                                               ; preds = %75
  %79 = icmp eq i32 %76, 0
  br i1 %79, label %80, label %39

80:                                               ; preds = %39, %78
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %2)
  br label %111

81:                                               ; preds = %6
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %1)
  br label %86

82:                                               ; preds = %105
  %83 = add nsw i32 %88, -1
  %84 = icmp eq i32 %88, 0
  %85 = add nsw i64 %87, -1
  br i1 %84, label %107, label %86, !llvm.loop !14

86:                                               ; preds = %82, %81
  %87 = phi i64 [ 5, %81 ], [ %85, %82 ]
  %88 = phi i32 [ 4, %81 ], [ %83, %82 ]
  br label %89

89:                                               ; preds = %102, %86
  %90 = phi i64 [ 0, %86 ], [ %95, %102 ]
  %91 = phi i32 [ 0, %86 ], [ %103, %102 ]
  %92 = getelementptr inbounds nuw %struct.student, ptr %4, i64 %90
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 32
  %94 = load i32, ptr %93, align 4
  %95 = add nuw nsw i64 %90, 1
  %96 = getelementptr inbounds nuw %struct.student, ptr %4, i64 %95
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 32
  %98 = load i32, ptr %97, align 4
  %99 = icmp sgt i32 %94, %98
  br i1 %99, label %100, label %102

100:                                              ; preds = %89
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %1, ptr noundef nonnull align 4 dereferenceable(36) %92, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %92, ptr noundef nonnull align 4 dereferenceable(36) %96, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %96, ptr noundef nonnull align 4 dereferenceable(36) %1, i64 36, i1 false)
  %101 = add nsw i32 %91, 1
  br label %102

102:                                              ; preds = %100, %89
  %103 = phi i32 [ %101, %100 ], [ %91, %89 ]
  %104 = icmp eq i64 %95, %87
  br i1 %104, label %105, label %89, !llvm.loop !15

105:                                              ; preds = %102
  %106 = icmp eq i32 %103, 0
  br i1 %106, label %107, label %82

107:                                              ; preds = %82, %105
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %1)
  br label %111

108:                                              ; preds = %6
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #12
  call void @llvm.lifetime.end.p0(i64 216, ptr nonnull %4) #12
  ret i32 0

109:                                              ; preds = %6
  %110 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  br label %111

111:                                              ; preds = %109, %107, %80, %37
  br label %112

112:                                              ; preds = %111, %112
  %113 = phi i64 [ %126, %112 ], [ 0, %111 ]
  %114 = getelementptr inbounds nuw [6 x %struct.student], ptr %4, i64 0, i64 %113
  %115 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@", ptr noundef nonnull %114)
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 20
  %117 = getelementptr inbounds nuw i8, ptr %114, i64 28
  %118 = load i32, ptr %117, align 4
  %119 = getelementptr inbounds nuw i8, ptr %114, i64 24
  %120 = load i32, ptr %119, align 4
  %121 = load i32, ptr %116, align 4
  %122 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@", i32 noundef %121, i32 noundef %120, i32 noundef %118)
  %123 = getelementptr inbounds nuw i8, ptr %114, i64 32
  %124 = load i32, ptr %123, align 4
  %125 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@", i32 noundef %124)
  %126 = add nuw nsw i64 %113, 1
  %127 = icmp eq i64 %126, 6
  br i1 %127, label %128, label %112, !llvm.loop !16

128:                                              ; preds = %112
  %129 = call i32 @putchar(i32 10)
  br label %6, !llvm.loop !17
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #12
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #12
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: nofree norecurse nounwind memory(argmem: readwrite) uwtable
define dso_local void @sortName(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  %4 = icmp sgt i32 %1, 1
  br i1 %4, label %5, label %31

5:                                                ; preds = %2
  %6 = add nsw i32 %1, -2
  %7 = add nsw i32 %1, -1
  %8 = zext i32 %7 to i64
  br label %13

9:                                                ; preds = %29
  %10 = add nsw i32 %15, -1
  %11 = icmp sgt i32 %15, 0
  %12 = add nsw i64 %14, -1
  br i1 %11, label %13, label %31, !llvm.loop !8

13:                                               ; preds = %5, %9
  %14 = phi i64 [ %8, %5 ], [ %12, %9 ]
  %15 = phi i32 [ %6, %5 ], [ %10, %9 ]
  br label %16

16:                                               ; preds = %13, %26
  %17 = phi i64 [ 0, %13 ], [ %19, %26 ]
  %18 = phi i32 [ 0, %13 ], [ %27, %26 ]
  %19 = add nuw nsw i64 %17, 1
  %20 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %19
  %21 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %17
  %22 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %21, ptr noundef nonnull dereferenceable(1) %20) #12
  %23 = icmp sgt i32 %22, 0
  br i1 %23, label %24, label %26

24:                                               ; preds = %16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %21, i64 36, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %21, ptr noundef nonnull align 4 dereferenceable(36) %20, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %20, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %25 = add nsw i32 %18, 1
  br label %26

26:                                               ; preds = %16, %24
  %27 = phi i32 [ %25, %24 ], [ %18, %16 ]
  %28 = icmp eq i64 %19, %14
  br i1 %28, label %29, label %16, !llvm.loop !11

29:                                               ; preds = %26
  %30 = icmp eq i32 %27, 0
  br i1 %30, label %31, label %9

31:                                               ; preds = %9, %29, %2
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @sortDob(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  %4 = icmp sgt i32 %1, 1
  br i1 %4, label %5, label %50

5:                                                ; preds = %2
  %6 = add nsw i32 %1, -2
  %7 = add nsw i32 %1, -1
  %8 = zext i32 %7 to i64
  br label %13

9:                                                ; preds = %48
  %10 = add nsw i32 %15, -1
  %11 = icmp sgt i32 %15, 0
  %12 = add nsw i64 %14, -1
  br i1 %11, label %13, label %50, !llvm.loop !12

13:                                               ; preds = %5, %9
  %14 = phi i64 [ %8, %5 ], [ %12, %9 ]
  %15 = phi i32 [ %6, %5 ], [ %10, %9 ]
  br label %16

16:                                               ; preds = %13, %45
  %17 = phi i64 [ 0, %13 ], [ %19, %45 ]
  %18 = phi i32 [ 0, %13 ], [ %46, %45 ]
  %19 = add nuw nsw i64 %17, 1
  %20 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %19
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 20
  %22 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %17
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 20
  %24 = load i32, ptr %23, align 4
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 24
  %26 = load i32, ptr %25, align 4
  %27 = getelementptr inbounds nuw i8, ptr %22, i64 28
  %28 = load i32, ptr %27, align 4
  %29 = load i32, ptr %21, align 4
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 24
  %31 = load i32, ptr %30, align 4
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 28
  %33 = load i32, ptr %32, align 4
  %34 = icmp slt i32 %28, %33
  br i1 %34, label %43, label %35

35:                                               ; preds = %16
  %36 = icmp sgt i32 %28, %33
  br i1 %36, label %45, label %37

37:                                               ; preds = %35
  %38 = icmp slt i32 %26, %31
  br i1 %38, label %43, label %39

39:                                               ; preds = %37
  %40 = icmp sle i32 %26, %31
  %41 = icmp slt i32 %24, %29
  %42 = select i1 %40, i1 %41, i1 false
  br i1 %42, label %43, label %45

43:                                               ; preds = %16, %37, %39
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %22, i64 36, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %22, ptr noundef nonnull align 4 dereferenceable(36) %20, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %20, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %44 = add nsw i32 %18, 1
  br label %45

45:                                               ; preds = %35, %39, %43
  %46 = phi i32 [ %44, %43 ], [ %18, %39 ], [ %18, %35 ]
  %47 = icmp eq i64 %19, %14
  br i1 %47, label %48, label %16, !llvm.loop !13

48:                                               ; preds = %45
  %49 = icmp eq i32 %46, 0
  br i1 %49, label %50, label %9

50:                                               ; preds = %9, %48, %2
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @sortGrade(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 36, ptr nonnull %3)
  %4 = icmp sgt i32 %1, 1
  br i1 %4, label %5, label %34

5:                                                ; preds = %2
  %6 = add nsw i32 %1, -2
  %7 = add nsw i32 %1, -1
  %8 = zext i32 %7 to i64
  br label %13

9:                                                ; preds = %32
  %10 = add nsw i32 %15, -1
  %11 = icmp sgt i32 %15, 0
  %12 = add nsw i64 %14, -1
  br i1 %11, label %13, label %34, !llvm.loop !14

13:                                               ; preds = %5, %9
  %14 = phi i64 [ %8, %5 ], [ %12, %9 ]
  %15 = phi i32 [ %6, %5 ], [ %10, %9 ]
  br label %16

16:                                               ; preds = %13, %29
  %17 = phi i64 [ 0, %13 ], [ %22, %29 ]
  %18 = phi i32 [ 0, %13 ], [ %30, %29 ]
  %19 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %17
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 32
  %21 = load i32, ptr %20, align 4
  %22 = add nuw nsw i64 %17, 1
  %23 = getelementptr inbounds nuw %struct.student, ptr %0, i64 %22
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 32
  %25 = load i32, ptr %24, align 4
  %26 = icmp sgt i32 %21, %25
  br i1 %26, label %27, label %29

27:                                               ; preds = %16
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %3, ptr noundef nonnull align 4 dereferenceable(36) %19, i64 36, i1 false)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %19, ptr noundef nonnull align 4 dereferenceable(36) %23, i64 36, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %23, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false)
  %28 = add nsw i32 %18, 1
  br label %29

29:                                               ; preds = %16, %27
  %30 = phi i32 [ %28, %27 ], [ %18, %16 ]
  %31 = icmp eq i64 %22, %14
  br i1 %31, label %32, label %16, !llvm.loop !15

32:                                               ; preds = %29
  %33 = icmp eq i32 %30, 0
  br i1 %33, label %34, label %9

34:                                               ; preds = %9, %32, %2
  call void @llvm.lifetime.end.p0(i64 36, ptr nonnull %3)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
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

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #10

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #11

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree norecurse nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nofree nounwind }
attributes #12 = { nounwind }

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
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !9, !10}
!12 = distinct !{!12, !9, !10}
!13 = distinct !{!13, !9, !10}
!14 = distinct !{!14, !9, !10}
!15 = distinct !{!15, !9, !10}
!16 = distinct !{!16, !9, !10}
!17 = distinct !{!17, !10}
