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
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 24
  store i32 0, ptr %5, align 8
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 52
  store i32 0, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store i32 0, ptr %7, align 16
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 108
  store i32 0, ptr %8, align 4
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 136
  store i32 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 164
  store i32 0, ptr %10, align 4
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 192
  store i32 0, ptr %11, align 16
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 220
  store i32 0, ptr %12, align 4
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 248
  store i32 0, ptr %13, align 8
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 276
  store i32 0, ptr %14, align 4
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 304
  store i32 0, ptr %15, align 16
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 332
  store i32 0, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 360
  store i32 0, ptr %17, align 8
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 388
  store i32 0, ptr %18, align 4
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 416
  store i32 0, ptr %19, align 16
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 444
  store i32 0, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 472
  store i32 0, ptr %21, align 8
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 500
  store i32 0, ptr %22, align 4
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 528
  store i32 0, ptr %23, align 16
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 4
  br label %25

25:                                               ; preds = %120, %0
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %27 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %28 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %29 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %30 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %31 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %32 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %33 = load i32, ptr %4, align 4
  switch i32 %33, label %120 [
    i32 1, label %34
    i32 2, label %63
    i32 3, label %93
    i32 4, label %121
    i32 5, label %139
  ]

34:                                               ; preds = %25
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %36 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %37 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %38 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %24)
  %39 = load i32, ptr %2, align 4
  %40 = srem i32 %39, 19
  br label %41

41:                                               ; preds = %55, %34
  %42 = phi i32 [ 1, %34 ], [ %58, %55 ]
  %43 = phi i32 [ %40, %34 ], [ %57, %55 ]
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds %struct.Record, ptr %1, i64 %44
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  %47 = load i32, ptr %46, align 4
  %48 = icmp ult i32 %47, 2
  br i1 %48, label %49, label %52

49:                                               ; preds = %41
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 24
  store i32 %39, ptr %45, align 4
  %51 = getelementptr inbounds nuw i8, ptr %45, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %51, ptr noundef nonnull align 4 dereferenceable(20) %24, i64 20, i1 false)
  store i32 2, ptr %50, align 4
  br label %60

52:                                               ; preds = %41
  %53 = load i32, ptr %45, align 4
  %54 = icmp eq i32 %53, %39
  br i1 %54, label %60, label %55

55:                                               ; preds = %52
  %56 = add nsw i32 %42, %40
  %57 = srem i32 %56, 19
  %58 = add nuw nsw i32 %42, 1
  %59 = icmp eq i32 %58, 19
  br i1 %59, label %60, label %41, !llvm.loop !8

60:                                               ; preds = %52, %55, %49
  %61 = phi ptr [ @str.10, %49 ], [ @str.8, %55 ], [ @str.9, %52 ]
  %62 = call i32 @puts(ptr nonnull dereferenceable(1) %61)
  br label %120

63:                                               ; preds = %25
  %64 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %65 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %66 = load i32, ptr %3, align 4
  %67 = srem i32 %66, 19
  br label %68

68:                                               ; preds = %79, %63
  %69 = phi i32 [ %67, %63 ], [ %81, %79 ]
  %70 = phi i32 [ 1, %63 ], [ %82, %79 ]
  %71 = sext i32 %69 to i64
  %72 = getelementptr inbounds %struct.Record, ptr %1, i64 %71
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 24
  %74 = load i32, ptr %73, align 4
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %86, label %76

76:                                               ; preds = %68
  %77 = load i32, ptr %72, align 4
  %78 = icmp eq i32 %77, %66
  br i1 %78, label %84, label %79

79:                                               ; preds = %76
  %80 = add nsw i32 %70, %67
  %81 = srem i32 %80, 19
  %82 = add nuw nsw i32 %70, 1
  %83 = icmp eq i32 %82, 19
  br i1 %83, label %86, label %68, !llvm.loop !10

84:                                               ; preds = %76
  %85 = icmp eq i32 %69, -1
  br i1 %85, label %86, label %88

86:                                               ; preds = %79, %68, %84
  %87 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %120

88:                                               ; preds = %84
  %89 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %69)
  %90 = getelementptr inbounds nuw i8, ptr %72, i64 4
  %91 = load i32, ptr %72, align 4
  %92 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@", i32 noundef %91, ptr noundef nonnull %90)
  br label %120

93:                                               ; preds = %25
  %94 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %95 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %96 = load i32, ptr %3, align 4
  %97 = srem i32 %96, 19
  br label %98

98:                                               ; preds = %109, %93
  %99 = phi i32 [ %97, %93 ], [ %111, %109 ]
  %100 = phi i32 [ 1, %93 ], [ %112, %109 ]
  %101 = sext i32 %99 to i64
  %102 = getelementptr inbounds %struct.Record, ptr %1, i64 %101
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 24
  %104 = load i32, ptr %103, align 4
  %105 = icmp eq i32 %104, 0
  br i1 %105, label %116, label %106

106:                                              ; preds = %98
  %107 = load i32, ptr %102, align 4
  %108 = icmp eq i32 %107, %96
  br i1 %108, label %114, label %109

109:                                              ; preds = %106
  %110 = add nsw i32 %100, %97
  %111 = srem i32 %110, 19
  %112 = add nuw nsw i32 %100, 1
  %113 = icmp eq i32 %112, 19
  br i1 %113, label %116, label %98, !llvm.loop !10

114:                                              ; preds = %106
  %115 = icmp eq i32 %99, -1
  br i1 %115, label %116, label %118

116:                                              ; preds = %109, %98, %114
  %117 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %120

118:                                              ; preds = %114
  %119 = getelementptr inbounds %struct.Record, ptr %1, i64 %101, i32 1
  store i32 1, ptr %119, align 4
  br label %120

120:                                              ; preds = %136, %118, %116, %86, %88, %25, %60
  br label %25

121:                                              ; preds = %25, %136
  %122 = phi i64 [ %137, %136 ], [ 0, %25 ]
  %123 = trunc nuw nsw i64 %122 to i32
  %124 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@", i32 noundef %123)
  %125 = getelementptr inbounds nuw %struct.Record, ptr %1, i64 %122
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 24
  %127 = load i32, ptr %126, align 4
  switch i32 %127, label %134 [
    i32 2, label %128
    i32 1, label %132
  ]

128:                                              ; preds = %121
  %129 = getelementptr inbounds nuw i8, ptr %125, i64 4
  %130 = load i32, ptr %125, align 4
  %131 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@", i32 noundef %130, ptr noundef nonnull %129)
  br label %136

132:                                              ; preds = %121
  %133 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %136

134:                                              ; preds = %121
  %135 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %136

136:                                              ; preds = %134, %132, %128
  %137 = add nuw nsw i64 %122, 1
  %138 = icmp eq i64 %137, 19
  br i1 %138, label %120, label %121, !llvm.loop !11

139:                                              ; preds = %25
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 532, ptr nonnull %1) #11
  ret i32 0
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
  call void @llvm.va_end.p0(ptr nonnull %2)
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
  call void @llvm.va_end.p0(ptr nonnull %2)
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
  br i1 %22, label %23, label %5, !llvm.loop !8

23:                                               ; preds = %18, %15, %13
  %24 = phi ptr [ @str.10, %13 ], [ @str.9, %15 ], [ @str.8, %18 ]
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
  br i1 %19, label %20, label %4, !llvm.loop !10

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
  br i1 %11, label %22, label %12

12:                                               ; preds = %4
  %13 = load i32, ptr %8, align 4
  %14 = icmp eq i32 %13, %0
  br i1 %14, label %20, label %15

15:                                               ; preds = %12
  %16 = add nsw i32 %6, %3
  %17 = srem i32 %16, 19
  %18 = add nuw nsw i32 %6, 1
  %19 = icmp eq i32 %18, 19
  br i1 %19, label %22, label %4, !llvm.loop !10

20:                                               ; preds = %12
  %21 = icmp eq i32 %5, -1
  br i1 %21, label %22, label %24

22:                                               ; preds = %15, %4, %20
  %23 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %26

24:                                               ; preds = %20
  %25 = getelementptr inbounds %struct.Record, ptr %1, i64 %7, i32 1
  store i32 1, ptr %25, align 4
  br label %26

26:                                               ; preds = %24, %22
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
  br i1 %19, label %20, label %2, !llvm.loop !11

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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
