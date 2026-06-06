; ModuleID = 'benchmarks\linear-probing.c'
source_filename = "benchmarks\\linear-probing.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.Record = type { %struct.student, i32 }
%struct.student = type { i32, [20 x i8] }

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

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

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [19 x %struct.Record], align 16
  %2 = alloca %struct.student, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 532, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #11
  br label %7

5:                                                ; preds = %7
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 4
  br label %12

7:                                                ; preds = %0, %7
  %8 = phi i64 [ 0, %0 ], [ %10, %7 ]
  %9 = getelementptr inbounds nuw [19 x %struct.Record], ptr %1, i64 0, i64 %8, i32 1
  store i32 0, ptr %9, align 4
  %10 = add nuw nsw i64 %8, 1
  %11 = icmp eq i64 %10, 19
  br i1 %11, label %5, label %7, !llvm.loop !8

12:                                               ; preds = %5, %133
  %13 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %17 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %18 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %19 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %20 = load i32, ptr %4, align 4
  switch i32 %20, label %133 [
    i32 1, label %21
    i32 2, label %52
    i32 3, label %85
    i32 4, label %114
    i32 5, label %132
  ]

21:                                               ; preds = %12
  %22 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %23 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %24 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %25 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %6)
  %26 = load i32, ptr %2, align 4
  %27 = srem i32 %26, 19
  br label %28

28:                                               ; preds = %45, %21
  %29 = phi i32 [ 1, %21 ], [ %48, %45 ]
  %30 = phi i32 [ %27, %21 ], [ %47, %45 ]
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds %struct.Record, ptr %1, i64 %31
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 24
  %34 = load i32, ptr %33, align 4
  %35 = icmp ult i32 %34, 2
  br i1 %35, label %36, label %40

36:                                               ; preds = %28
  %37 = getelementptr inbounds nuw i8, ptr %32, i64 24
  store i32 %26, ptr %32, align 4
  %38 = getelementptr inbounds nuw i8, ptr %32, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %38, ptr noundef nonnull align 4 dereferenceable(20) %6, i64 20, i1 false)
  store i32 2, ptr %37, align 4
  %39 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %133

40:                                               ; preds = %28
  %41 = load i32, ptr %32, align 4
  %42 = icmp eq i32 %41, %26
  br i1 %42, label %43, label %45

43:                                               ; preds = %40
  %44 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  br label %133

45:                                               ; preds = %40
  %46 = add nsw i32 %29, %27
  %47 = srem i32 %46, 19
  %48 = add nuw nsw i32 %29, 1
  %49 = icmp eq i32 %48, 19
  br i1 %49, label %50, label %28, !llvm.loop !11

50:                                               ; preds = %45
  %51 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %133

52:                                               ; preds = %12
  %53 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %54 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %55 = load i32, ptr %3, align 4
  %56 = srem i32 %55, 19
  br label %57

57:                                               ; preds = %68, %52
  %58 = phi i32 [ %56, %52 ], [ %70, %68 ]
  %59 = phi i32 [ 1, %52 ], [ %71, %68 ]
  %60 = sext i32 %58 to i64
  %61 = getelementptr inbounds %struct.Record, ptr %1, i64 %60
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 24
  %63 = load i32, ptr %62, align 4
  %64 = icmp eq i32 %63, 0
  br i1 %64, label %73, label %65

65:                                               ; preds = %57
  %66 = load i32, ptr %61, align 4
  %67 = icmp eq i32 %66, %55
  br i1 %67, label %73, label %68

68:                                               ; preds = %65
  %69 = add nsw i32 %59, %56
  %70 = srem i32 %69, 19
  %71 = add nuw nsw i32 %59, 1
  %72 = icmp eq i32 %71, 19
  br i1 %72, label %73, label %57, !llvm.loop !12

73:                                               ; preds = %57, %65, %68
  %74 = phi i32 [ -1, %57 ], [ %58, %65 ], [ -1, %68 ]
  %75 = icmp eq i32 %74, -1
  br i1 %75, label %76, label %78

76:                                               ; preds = %73
  %77 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %133

78:                                               ; preds = %73
  %79 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %74)
  %80 = sext i32 %74 to i64
  %81 = getelementptr inbounds [19 x %struct.Record], ptr %1, i64 0, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 4
  %83 = load i32, ptr %81, align 4
  %84 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@", i32 noundef %83, ptr noundef nonnull %82)
  br label %133

85:                                               ; preds = %12
  %86 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %87 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %88 = load i32, ptr %3, align 4
  %89 = srem i32 %88, 19
  br label %90

90:                                               ; preds = %101, %85
  %91 = phi i32 [ %89, %85 ], [ %103, %101 ]
  %92 = phi i32 [ 1, %85 ], [ %104, %101 ]
  %93 = sext i32 %91 to i64
  %94 = getelementptr inbounds %struct.Record, ptr %1, i64 %93
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 24
  %96 = load i32, ptr %95, align 4
  %97 = icmp eq i32 %96, 0
  br i1 %97, label %106, label %98

98:                                               ; preds = %90
  %99 = load i32, ptr %94, align 4
  %100 = icmp eq i32 %99, %88
  br i1 %100, label %106, label %101

101:                                              ; preds = %98
  %102 = add nsw i32 %92, %89
  %103 = srem i32 %102, 19
  %104 = add nuw nsw i32 %92, 1
  %105 = icmp eq i32 %104, 19
  br i1 %105, label %106, label %90, !llvm.loop !12

106:                                              ; preds = %101, %98, %90
  %107 = phi i32 [ -1, %90 ], [ %91, %98 ], [ -1, %101 ]
  %108 = icmp eq i32 %107, -1
  br i1 %108, label %109, label %111

109:                                              ; preds = %106
  %110 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %133

111:                                              ; preds = %106
  %112 = sext i32 %107 to i64
  %113 = getelementptr inbounds %struct.Record, ptr %1, i64 %112, i32 1
  store i32 1, ptr %113, align 4
  br label %133

114:                                              ; preds = %12, %129
  %115 = phi i64 [ %130, %129 ], [ 0, %12 ]
  %116 = trunc nuw nsw i64 %115 to i32
  %117 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@", i32 noundef %116)
  %118 = getelementptr inbounds nuw %struct.Record, ptr %1, i64 %115
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 24
  %120 = load i32, ptr %119, align 4
  switch i32 %120, label %127 [
    i32 2, label %121
    i32 1, label %125
  ]

121:                                              ; preds = %114
  %122 = getelementptr inbounds nuw i8, ptr %118, i64 4
  %123 = load i32, ptr %118, align 4
  %124 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@", i32 noundef %123, ptr noundef nonnull %122)
  br label %129

125:                                              ; preds = %114
  %126 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %129

127:                                              ; preds = %114
  %128 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %129

129:                                              ; preds = %127, %125, %121
  %130 = add nuw nsw i64 %115, 1
  %131 = icmp eq i64 %130, 19
  br i1 %131, label %133, label %114, !llvm.loop !13

132:                                              ; preds = %12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 532, ptr nonnull %1) #11
  ret i32 0

133:                                              ; preds = %129, %50, %43, %36, %111, %109, %76, %78, %12
  br label %12, !llvm.loop !14
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #11
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #11
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #11
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #11
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insert(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 {
  %3 = load i32, ptr %0, align 4
  %4 = srem i32 %3, 19
  br label %5

5:                                                ; preds = %2, %18
  %6 = phi i32 [ 1, %2 ], [ %21, %18 ]
  %7 = phi i32 [ %4, %2 ], [ %20, %18 ]
  %8 = sext i32 %7 to i64
  %9 = getelementptr inbounds %struct.Record, ptr %1, i64 %8
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %11 = load i32, ptr %10, align 4
  %12 = icmp ult i32 %11, 2
  br i1 %12, label %13, label %15

13:                                               ; preds = %5
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %9, ptr noundef nonnull align 4 dereferenceable(24) %0, i64 24, i1 false)
  store i32 2, ptr %14, align 4
  br label %23

15:                                               ; preds = %5
  %16 = load i32, ptr %9, align 4
  %17 = icmp eq i32 %16, %3
  br i1 %17, label %23, label %18

18:                                               ; preds = %15
  %19 = add nsw i32 %6, %4
  %20 = srem i32 %19, 19
  %21 = add nuw nsw i32 %6, 1
  %22 = icmp eq i32 %21, 19
  br i1 %22, label %23, label %5, !llvm.loop !11

23:                                               ; preds = %18, %15, %13
  %24 = phi ptr [ @str.10, %13 ], [ @str.8, %18 ], [ @str.9, %15 ]
  %25 = tail call i32 @puts(ptr nonnull dereferenceable(1) %24)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local range(i32 -18, 19) i32 @search(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #5 {
  %3 = srem i32 %0, 19
  br label %4

4:                                                ; preds = %2, %15
  %5 = phi i32 [ %3, %2 ], [ %17, %15 ]
  %6 = phi i32 [ 1, %2 ], [ %18, %15 ]
  %7 = sext i32 %5 to i64
  %8 = getelementptr inbounds %struct.Record, ptr %1, i64 %7
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %10 = load i32, ptr %9, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %20, label %12

12:                                               ; preds = %4
  %13 = load i32, ptr %8, align 4
  %14 = icmp eq i32 %13, %0
  br i1 %14, label %20, label %15

15:                                               ; preds = %12
  %16 = add nsw i32 %6, %3
  %17 = srem i32 %16, 19
  %18 = add nuw nsw i32 %6, 1
  %19 = icmp eq i32 %18, 19
  br i1 %19, label %20, label %4, !llvm.loop !12

20:                                               ; preds = %15, %12, %4
  %21 = phi i32 [ -1, %4 ], [ %5, %12 ], [ -1, %15 ]
  ret i32 %21
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @del(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #3 {
  %3 = srem i32 %0, 19
  br label %4

4:                                                ; preds = %15, %2
  %5 = phi i32 [ %3, %2 ], [ %17, %15 ]
  %6 = phi i32 [ 1, %2 ], [ %18, %15 ]
  %7 = sext i32 %5 to i64
  %8 = getelementptr inbounds %struct.Record, ptr %1, i64 %7
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %10 = load i32, ptr %9, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %20, label %12

12:                                               ; preds = %4
  %13 = load i32, ptr %8, align 4
  %14 = icmp eq i32 %13, %0
  br i1 %14, label %20, label %15

15:                                               ; preds = %12
  %16 = add nsw i32 %6, %3
  %17 = srem i32 %16, 19
  %18 = add nuw nsw i32 %6, 1
  %19 = icmp eq i32 %18, 19
  br i1 %19, label %20, label %4, !llvm.loop !12

20:                                               ; preds = %4, %12, %15
  %21 = phi i32 [ -1, %4 ], [ %5, %12 ], [ -1, %15 ]
  %22 = icmp eq i32 %21, -1
  br i1 %22, label %23, label %25

23:                                               ; preds = %20
  %24 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %28

25:                                               ; preds = %20
  %26 = sext i32 %21 to i64
  %27 = getelementptr inbounds %struct.Record, ptr %1, i64 %26, i32 1
  store i32 1, ptr %27, align 4
  br label %28

28:                                               ; preds = %25, %23
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @displayTable(ptr noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %1, %17
  %3 = phi i64 [ 0, %1 ], [ %18, %17 ]
  %4 = trunc nuw nsw i64 %3 to i32
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@", i32 noundef %4)
  %6 = getelementptr inbounds nuw %struct.Record, ptr %0, i64 %3
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %8 = load i32, ptr %7, align 4
  switch i32 %8, label %15 [
    i32 2, label %9
    i32 1, label %13
  ]

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %11 = load i32, ptr %6, align 4
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@", i32 noundef %11, ptr noundef nonnull %10)
  br label %17

13:                                               ; preds = %2
  %14 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %17

15:                                               ; preds = %2
  %16 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %17

17:                                               ; preds = %9, %15, %13
  %18 = add nuw nsw i64 %3, 1
  %19 = icmp eq i64 %18, 19
  br i1 %19, label %20, label %2, !llvm.loop !13

20:                                               ; preds = %17
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 -18, 19) i32 @hash(i32 noundef %0) local_unnamed_addr #6 {
  %2 = srem i32 %0, 19
  ret i32 %2
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #8 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nofree norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }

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
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !9, !10}
!12 = distinct !{!12, !9, !10}
!13 = distinct !{!13, !9, !10}
!14 = distinct !{!14, !10}
