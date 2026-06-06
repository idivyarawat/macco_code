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
  %5 = alloca %struct.student, align 4
  call void @llvm.lifetime.start.p0(i64 532, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #11
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 24
  store i32 0, ptr %6, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 52
  store i32 0, ptr %7, align 4
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 80
  store i32 0, ptr %8, align 16
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 108
  store i32 0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 136
  store i32 0, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 164
  store i32 0, ptr %11, align 4
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 192
  store i32 0, ptr %12, align 16
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 220
  store i32 0, ptr %13, align 4
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 248
  store i32 0, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 276
  store i32 0, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 304
  store i32 0, ptr %16, align 16
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 332
  store i32 0, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 360
  store i32 0, ptr %18, align 8
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 388
  store i32 0, ptr %19, align 4
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 416
  store i32 0, ptr %20, align 16
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 444
  store i32 0, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 472
  store i32 0, ptr %22, align 8
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 500
  store i32 0, ptr %23, align 4
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 528
  store i32 0, ptr %24, align 16
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 4
  br label %26

26:                                               ; preds = %66, %0
  %27 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %28 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %29 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %30 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %31 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %32 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %33 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %34 = load i32, ptr %4, align 4
  switch i32 %34, label %66 [
    i32 1, label %35
    i32 2, label %40
    i32 3, label %55
    i32 4, label %67
    i32 5, label %85
  ]

35:                                               ; preds = %26
  %36 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@")
  %37 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %38 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@")
  %39 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DKCKIIND@?$CFs?$AA@", ptr noundef nonnull %25)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #11
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %5, ptr noundef nonnull align 4 dereferenceable(24) %2, i64 24, i1 false)
  call void @insert(ptr noundef nonnull %5, ptr noundef nonnull %1)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #11
  br label %66

40:                                               ; preds = %26
  %41 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@")
  %42 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %43 = load i32, ptr %3, align 4
  %44 = call i32 @search(i32 noundef %43, ptr noundef nonnull %1)
  %45 = icmp eq i32 %44, -1
  br i1 %45, label %46, label %48

46:                                               ; preds = %40
  %47 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %66

48:                                               ; preds = %40
  %49 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %44)
  %50 = sext i32 %44 to i64
  %51 = getelementptr inbounds [19 x %struct.Record], ptr %1, i64 0, i64 %50
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 4
  %53 = load i32, ptr %51, align 4
  %54 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@", i32 noundef %53, ptr noundef nonnull %52)
  br label %66

55:                                               ; preds = %26
  %56 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %57 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %58 = load i32, ptr %3, align 4
  %59 = call i32 @search(i32 noundef %58, ptr noundef nonnull %1)
  %60 = icmp eq i32 %59, -1
  br i1 %60, label %61, label %63

61:                                               ; preds = %55
  %62 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %66

63:                                               ; preds = %55
  %64 = sext i32 %59 to i64
  %65 = getelementptr inbounds %struct.Record, ptr %1, i64 %64, i32 1
  store i32 1, ptr %65, align 4
  br label %66

66:                                               ; preds = %82, %63, %61, %46, %48, %26, %35
  br label %26

67:                                               ; preds = %26, %82
  %68 = phi i64 [ %83, %82 ], [ 0, %26 ]
  %69 = trunc nuw nsw i64 %68 to i32
  %70 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@", i32 noundef %69)
  %71 = getelementptr inbounds nuw %struct.Record, ptr %1, i64 %68
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 24
  %73 = load i32, ptr %72, align 4
  switch i32 %73, label %80 [
    i32 2, label %74
    i32 1, label %78
  ]

74:                                               ; preds = %67
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 4
  %76 = load i32, ptr %71, align 4
  %77 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@", i32 noundef %76, ptr noundef nonnull %75)
  br label %82

78:                                               ; preds = %67
  %79 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %82

80:                                               ; preds = %67
  %81 = call i32 @puts(ptr nonnull dereferenceable(1) @str.12)
  br label %82

82:                                               ; preds = %80, %78, %74
  %83 = add nuw nsw i64 %68, 1
  %84 = icmp eq i64 %83, 19
  br i1 %84, label %66, label %67, !llvm.loop !8

85:                                               ; preds = %26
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
  %5 = sext i32 %4 to i64
  %6 = getelementptr inbounds %struct.Record, ptr %1, i64 %5
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %8 = load i32, ptr %7, align 4
  %9 = icmp ult i32 %8, 2
  br i1 %9, label %10, label %13

10:                                               ; preds = %208, %196, %184, %172, %160, %148, %136, %124, %112, %100, %88, %76, %64, %52, %40, %28, %16, %2
  %11 = phi ptr [ %6, %2 ], [ %21, %16 ], [ %33, %28 ], [ %45, %40 ], [ %57, %52 ], [ %69, %64 ], [ %81, %76 ], [ %93, %88 ], [ %105, %100 ], [ %117, %112 ], [ %129, %124 ], [ %141, %136 ], [ %153, %148 ], [ %165, %160 ], [ %177, %172 ], [ %189, %184 ], [ %201, %196 ], [ %213, %208 ]
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 24
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %11, ptr noundef nonnull align 4 dereferenceable(24) %0, i64 24, i1 false)
  store i32 2, ptr %12, align 4
  br label %221

13:                                               ; preds = %2
  %14 = load i32, ptr %6, align 4
  %15 = icmp eq i32 %14, %3
  br i1 %15, label %221, label %16

16:                                               ; preds = %13
  %17 = trunc nsw i32 %4 to i8
  %18 = add nsw i8 %17, 1
  %19 = srem i8 %18, 19
  %20 = sext i8 %19 to i64
  %21 = getelementptr inbounds %struct.Record, ptr %1, i64 %20
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 24
  %23 = load i32, ptr %22, align 4
  %24 = icmp ult i32 %23, 2
  br i1 %24, label %10, label %25

25:                                               ; preds = %16
  %26 = load i32, ptr %21, align 4
  %27 = icmp eq i32 %26, %3
  br i1 %27, label %221, label %28

28:                                               ; preds = %25
  %29 = trunc nsw i32 %4 to i8
  %30 = add nsw i8 %29, 2
  %31 = srem i8 %30, 19
  %32 = sext i8 %31 to i64
  %33 = getelementptr inbounds %struct.Record, ptr %1, i64 %32
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 24
  %35 = load i32, ptr %34, align 4
  %36 = icmp ult i32 %35, 2
  br i1 %36, label %10, label %37

37:                                               ; preds = %28
  %38 = load i32, ptr %33, align 4
  %39 = icmp eq i32 %38, %3
  br i1 %39, label %221, label %40

40:                                               ; preds = %37
  %41 = trunc nsw i32 %4 to i8
  %42 = add nsw i8 %41, 3
  %43 = srem i8 %42, 19
  %44 = sext i8 %43 to i64
  %45 = getelementptr inbounds %struct.Record, ptr %1, i64 %44
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  %47 = load i32, ptr %46, align 4
  %48 = icmp ult i32 %47, 2
  br i1 %48, label %10, label %49

49:                                               ; preds = %40
  %50 = load i32, ptr %45, align 4
  %51 = icmp eq i32 %50, %3
  br i1 %51, label %221, label %52

52:                                               ; preds = %49
  %53 = trunc nsw i32 %4 to i8
  %54 = add nsw i8 %53, 4
  %55 = srem i8 %54, 19
  %56 = sext i8 %55 to i64
  %57 = getelementptr inbounds %struct.Record, ptr %1, i64 %56
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 24
  %59 = load i32, ptr %58, align 4
  %60 = icmp ult i32 %59, 2
  br i1 %60, label %10, label %61

61:                                               ; preds = %52
  %62 = load i32, ptr %57, align 4
  %63 = icmp eq i32 %62, %3
  br i1 %63, label %221, label %64

64:                                               ; preds = %61
  %65 = trunc nsw i32 %4 to i8
  %66 = add nsw i8 %65, 5
  %67 = srem i8 %66, 19
  %68 = sext i8 %67 to i64
  %69 = getelementptr inbounds %struct.Record, ptr %1, i64 %68
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 24
  %71 = load i32, ptr %70, align 4
  %72 = icmp ult i32 %71, 2
  br i1 %72, label %10, label %73

73:                                               ; preds = %64
  %74 = load i32, ptr %69, align 4
  %75 = icmp eq i32 %74, %3
  br i1 %75, label %221, label %76

76:                                               ; preds = %73
  %77 = trunc nsw i32 %4 to i8
  %78 = add nsw i8 %77, 6
  %79 = srem i8 %78, 19
  %80 = sext i8 %79 to i64
  %81 = getelementptr inbounds %struct.Record, ptr %1, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 24
  %83 = load i32, ptr %82, align 4
  %84 = icmp ult i32 %83, 2
  br i1 %84, label %10, label %85

85:                                               ; preds = %76
  %86 = load i32, ptr %81, align 4
  %87 = icmp eq i32 %86, %3
  br i1 %87, label %221, label %88

88:                                               ; preds = %85
  %89 = trunc nsw i32 %4 to i8
  %90 = add nsw i8 %89, 7
  %91 = srem i8 %90, 19
  %92 = sext i8 %91 to i64
  %93 = getelementptr inbounds %struct.Record, ptr %1, i64 %92
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 24
  %95 = load i32, ptr %94, align 4
  %96 = icmp ult i32 %95, 2
  br i1 %96, label %10, label %97

97:                                               ; preds = %88
  %98 = load i32, ptr %93, align 4
  %99 = icmp eq i32 %98, %3
  br i1 %99, label %221, label %100

100:                                              ; preds = %97
  %101 = trunc nsw i32 %4 to i8
  %102 = add nsw i8 %101, 8
  %103 = srem i8 %102, 19
  %104 = sext i8 %103 to i64
  %105 = getelementptr inbounds %struct.Record, ptr %1, i64 %104
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 24
  %107 = load i32, ptr %106, align 4
  %108 = icmp ult i32 %107, 2
  br i1 %108, label %10, label %109

109:                                              ; preds = %100
  %110 = load i32, ptr %105, align 4
  %111 = icmp eq i32 %110, %3
  br i1 %111, label %221, label %112

112:                                              ; preds = %109
  %113 = trunc nsw i32 %4 to i8
  %114 = add nsw i8 %113, 9
  %115 = srem i8 %114, 19
  %116 = sext i8 %115 to i64
  %117 = getelementptr inbounds %struct.Record, ptr %1, i64 %116
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 24
  %119 = load i32, ptr %118, align 4
  %120 = icmp ult i32 %119, 2
  br i1 %120, label %10, label %121

121:                                              ; preds = %112
  %122 = load i32, ptr %117, align 4
  %123 = icmp eq i32 %122, %3
  br i1 %123, label %221, label %124

124:                                              ; preds = %121
  %125 = trunc nsw i32 %4 to i8
  %126 = add nsw i8 %125, 10
  %127 = srem i8 %126, 19
  %128 = sext i8 %127 to i64
  %129 = getelementptr inbounds %struct.Record, ptr %1, i64 %128
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 24
  %131 = load i32, ptr %130, align 4
  %132 = icmp ult i32 %131, 2
  br i1 %132, label %10, label %133

133:                                              ; preds = %124
  %134 = load i32, ptr %129, align 4
  %135 = icmp eq i32 %134, %3
  br i1 %135, label %221, label %136

136:                                              ; preds = %133
  %137 = trunc nsw i32 %4 to i8
  %138 = add nsw i8 %137, 11
  %139 = srem i8 %138, 19
  %140 = sext i8 %139 to i64
  %141 = getelementptr inbounds %struct.Record, ptr %1, i64 %140
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 24
  %143 = load i32, ptr %142, align 4
  %144 = icmp ult i32 %143, 2
  br i1 %144, label %10, label %145

145:                                              ; preds = %136
  %146 = load i32, ptr %141, align 4
  %147 = icmp eq i32 %146, %3
  br i1 %147, label %221, label %148

148:                                              ; preds = %145
  %149 = trunc nsw i32 %4 to i8
  %150 = add nsw i8 %149, 12
  %151 = srem i8 %150, 19
  %152 = sext i8 %151 to i64
  %153 = getelementptr inbounds %struct.Record, ptr %1, i64 %152
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 24
  %155 = load i32, ptr %154, align 4
  %156 = icmp ult i32 %155, 2
  br i1 %156, label %10, label %157

157:                                              ; preds = %148
  %158 = load i32, ptr %153, align 4
  %159 = icmp eq i32 %158, %3
  br i1 %159, label %221, label %160

160:                                              ; preds = %157
  %161 = trunc nsw i32 %4 to i8
  %162 = add nsw i8 %161, 13
  %163 = srem i8 %162, 19
  %164 = sext i8 %163 to i64
  %165 = getelementptr inbounds %struct.Record, ptr %1, i64 %164
  %166 = getelementptr inbounds nuw i8, ptr %165, i64 24
  %167 = load i32, ptr %166, align 4
  %168 = icmp ult i32 %167, 2
  br i1 %168, label %10, label %169

169:                                              ; preds = %160
  %170 = load i32, ptr %165, align 4
  %171 = icmp eq i32 %170, %3
  br i1 %171, label %221, label %172

172:                                              ; preds = %169
  %173 = trunc nsw i32 %4 to i8
  %174 = add nsw i8 %173, 14
  %175 = srem i8 %174, 19
  %176 = sext i8 %175 to i64
  %177 = getelementptr inbounds %struct.Record, ptr %1, i64 %176
  %178 = getelementptr inbounds nuw i8, ptr %177, i64 24
  %179 = load i32, ptr %178, align 4
  %180 = icmp ult i32 %179, 2
  br i1 %180, label %10, label %181

181:                                              ; preds = %172
  %182 = load i32, ptr %177, align 4
  %183 = icmp eq i32 %182, %3
  br i1 %183, label %221, label %184

184:                                              ; preds = %181
  %185 = trunc nsw i32 %4 to i8
  %186 = add nsw i8 %185, 15
  %187 = srem i8 %186, 19
  %188 = sext i8 %187 to i64
  %189 = getelementptr inbounds %struct.Record, ptr %1, i64 %188
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 24
  %191 = load i32, ptr %190, align 4
  %192 = icmp ult i32 %191, 2
  br i1 %192, label %10, label %193

193:                                              ; preds = %184
  %194 = load i32, ptr %189, align 4
  %195 = icmp eq i32 %194, %3
  br i1 %195, label %221, label %196

196:                                              ; preds = %193
  %197 = trunc nsw i32 %4 to i8
  %198 = add nsw i8 %197, 16
  %199 = srem i8 %198, 19
  %200 = sext i8 %199 to i64
  %201 = getelementptr inbounds %struct.Record, ptr %1, i64 %200
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 24
  %203 = load i32, ptr %202, align 4
  %204 = icmp ult i32 %203, 2
  br i1 %204, label %10, label %205

205:                                              ; preds = %196
  %206 = load i32, ptr %201, align 4
  %207 = icmp eq i32 %206, %3
  br i1 %207, label %221, label %208

208:                                              ; preds = %205
  %209 = trunc nsw i32 %4 to i8
  %210 = add nsw i8 %209, 17
  %211 = srem i8 %210, 19
  %212 = sext i8 %211 to i64
  %213 = getelementptr inbounds %struct.Record, ptr %1, i64 %212
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 24
  %215 = load i32, ptr %214, align 4
  %216 = icmp ult i32 %215, 2
  br i1 %216, label %10, label %217

217:                                              ; preds = %208
  %218 = load i32, ptr %213, align 4
  %219 = icmp eq i32 %218, %3
  %220 = select i1 %219, ptr @str.9, ptr @str.8
  br label %221

221:                                              ; preds = %217, %13, %25, %37, %49, %61, %73, %85, %97, %109, %121, %133, %145, %157, %169, %181, %193, %205, %10
  %222 = phi ptr [ @str.10, %10 ], [ @str.9, %205 ], [ @str.9, %193 ], [ @str.9, %181 ], [ @str.9, %169 ], [ @str.9, %157 ], [ @str.9, %145 ], [ @str.9, %133 ], [ @str.9, %121 ], [ @str.9, %109 ], [ @str.9, %97 ], [ @str.9, %85 ], [ @str.9, %73 ], [ @str.9, %61 ], [ @str.9, %49 ], [ @str.9, %37 ], [ @str.9, %25 ], [ @str.9, %13 ], [ %220, %217 ]
  %223 = tail call i32 @puts(ptr nonnull dereferenceable(1) %222)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -18, 19) i32 @search(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #5 {
  %3 = srem i32 %0, 19
  %4 = sext i32 %3 to i64
  %5 = getelementptr inbounds %struct.Record, ptr %1, i64 %4
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %7 = load i32, ptr %6, align 4
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %234, label %9

9:                                                ; preds = %2
  %10 = load i32, ptr %5, align 4
  %11 = icmp eq i32 %10, %0
  br i1 %11, label %234, label %12

12:                                               ; preds = %9
  %13 = trunc nsw i32 %3 to i8
  %14 = add nsw i8 %13, 1
  %15 = srem i8 %14, 19
  %16 = sext i8 %15 to i64
  %17 = getelementptr inbounds %struct.Record, ptr %1, i64 %16
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %19 = load i32, ptr %18, align 4
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %234, label %21

21:                                               ; preds = %12
  %22 = sext i8 %15 to i32
  %23 = load i32, ptr %17, align 4
  %24 = icmp eq i32 %23, %0
  br i1 %24, label %234, label %25

25:                                               ; preds = %21
  %26 = trunc nsw i32 %3 to i8
  %27 = add nsw i8 %26, 2
  %28 = srem i8 %27, 19
  %29 = sext i8 %28 to i64
  %30 = getelementptr inbounds %struct.Record, ptr %1, i64 %29
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 24
  %32 = load i32, ptr %31, align 4
  %33 = icmp eq i32 %32, 0
  br i1 %33, label %234, label %34

34:                                               ; preds = %25
  %35 = sext i8 %28 to i32
  %36 = load i32, ptr %30, align 4
  %37 = icmp eq i32 %36, %0
  br i1 %37, label %234, label %38

38:                                               ; preds = %34
  %39 = trunc nsw i32 %3 to i8
  %40 = add nsw i8 %39, 3
  %41 = srem i8 %40, 19
  %42 = sext i8 %41 to i64
  %43 = getelementptr inbounds %struct.Record, ptr %1, i64 %42
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 24
  %45 = load i32, ptr %44, align 4
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %234, label %47

47:                                               ; preds = %38
  %48 = sext i8 %41 to i32
  %49 = load i32, ptr %43, align 4
  %50 = icmp eq i32 %49, %0
  br i1 %50, label %234, label %51

51:                                               ; preds = %47
  %52 = trunc nsw i32 %3 to i8
  %53 = add nsw i8 %52, 4
  %54 = srem i8 %53, 19
  %55 = sext i8 %54 to i64
  %56 = getelementptr inbounds %struct.Record, ptr %1, i64 %55
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 24
  %58 = load i32, ptr %57, align 4
  %59 = icmp eq i32 %58, 0
  br i1 %59, label %234, label %60

60:                                               ; preds = %51
  %61 = sext i8 %54 to i32
  %62 = load i32, ptr %56, align 4
  %63 = icmp eq i32 %62, %0
  br i1 %63, label %234, label %64

64:                                               ; preds = %60
  %65 = trunc nsw i32 %3 to i8
  %66 = add nsw i8 %65, 5
  %67 = srem i8 %66, 19
  %68 = sext i8 %67 to i64
  %69 = getelementptr inbounds %struct.Record, ptr %1, i64 %68
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 24
  %71 = load i32, ptr %70, align 4
  %72 = icmp eq i32 %71, 0
  br i1 %72, label %234, label %73

73:                                               ; preds = %64
  %74 = sext i8 %67 to i32
  %75 = load i32, ptr %69, align 4
  %76 = icmp eq i32 %75, %0
  br i1 %76, label %234, label %77

77:                                               ; preds = %73
  %78 = trunc nsw i32 %3 to i8
  %79 = add nsw i8 %78, 6
  %80 = srem i8 %79, 19
  %81 = sext i8 %80 to i64
  %82 = getelementptr inbounds %struct.Record, ptr %1, i64 %81
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 24
  %84 = load i32, ptr %83, align 4
  %85 = icmp eq i32 %84, 0
  br i1 %85, label %234, label %86

86:                                               ; preds = %77
  %87 = sext i8 %80 to i32
  %88 = load i32, ptr %82, align 4
  %89 = icmp eq i32 %88, %0
  br i1 %89, label %234, label %90

90:                                               ; preds = %86
  %91 = trunc nsw i32 %3 to i8
  %92 = add nsw i8 %91, 7
  %93 = srem i8 %92, 19
  %94 = sext i8 %93 to i64
  %95 = getelementptr inbounds %struct.Record, ptr %1, i64 %94
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 24
  %97 = load i32, ptr %96, align 4
  %98 = icmp eq i32 %97, 0
  br i1 %98, label %234, label %99

99:                                               ; preds = %90
  %100 = sext i8 %93 to i32
  %101 = load i32, ptr %95, align 4
  %102 = icmp eq i32 %101, %0
  br i1 %102, label %234, label %103

103:                                              ; preds = %99
  %104 = trunc nsw i32 %3 to i8
  %105 = add nsw i8 %104, 8
  %106 = srem i8 %105, 19
  %107 = sext i8 %106 to i64
  %108 = getelementptr inbounds %struct.Record, ptr %1, i64 %107
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 24
  %110 = load i32, ptr %109, align 4
  %111 = icmp eq i32 %110, 0
  br i1 %111, label %234, label %112

112:                                              ; preds = %103
  %113 = sext i8 %106 to i32
  %114 = load i32, ptr %108, align 4
  %115 = icmp eq i32 %114, %0
  br i1 %115, label %234, label %116

116:                                              ; preds = %112
  %117 = trunc nsw i32 %3 to i8
  %118 = add nsw i8 %117, 9
  %119 = srem i8 %118, 19
  %120 = sext i8 %119 to i64
  %121 = getelementptr inbounds %struct.Record, ptr %1, i64 %120
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 24
  %123 = load i32, ptr %122, align 4
  %124 = icmp eq i32 %123, 0
  br i1 %124, label %234, label %125

125:                                              ; preds = %116
  %126 = sext i8 %119 to i32
  %127 = load i32, ptr %121, align 4
  %128 = icmp eq i32 %127, %0
  br i1 %128, label %234, label %129

129:                                              ; preds = %125
  %130 = trunc nsw i32 %3 to i8
  %131 = add nsw i8 %130, 10
  %132 = srem i8 %131, 19
  %133 = sext i8 %132 to i64
  %134 = getelementptr inbounds %struct.Record, ptr %1, i64 %133
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 24
  %136 = load i32, ptr %135, align 4
  %137 = icmp eq i32 %136, 0
  br i1 %137, label %234, label %138

138:                                              ; preds = %129
  %139 = sext i8 %132 to i32
  %140 = load i32, ptr %134, align 4
  %141 = icmp eq i32 %140, %0
  br i1 %141, label %234, label %142

142:                                              ; preds = %138
  %143 = trunc nsw i32 %3 to i8
  %144 = add nsw i8 %143, 11
  %145 = srem i8 %144, 19
  %146 = sext i8 %145 to i64
  %147 = getelementptr inbounds %struct.Record, ptr %1, i64 %146
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 24
  %149 = load i32, ptr %148, align 4
  %150 = icmp eq i32 %149, 0
  br i1 %150, label %234, label %151

151:                                              ; preds = %142
  %152 = sext i8 %145 to i32
  %153 = load i32, ptr %147, align 4
  %154 = icmp eq i32 %153, %0
  br i1 %154, label %234, label %155

155:                                              ; preds = %151
  %156 = trunc nsw i32 %3 to i8
  %157 = add nsw i8 %156, 12
  %158 = srem i8 %157, 19
  %159 = sext i8 %158 to i64
  %160 = getelementptr inbounds %struct.Record, ptr %1, i64 %159
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 24
  %162 = load i32, ptr %161, align 4
  %163 = icmp eq i32 %162, 0
  br i1 %163, label %234, label %164

164:                                              ; preds = %155
  %165 = sext i8 %158 to i32
  %166 = load i32, ptr %160, align 4
  %167 = icmp eq i32 %166, %0
  br i1 %167, label %234, label %168

168:                                              ; preds = %164
  %169 = trunc nsw i32 %3 to i8
  %170 = add nsw i8 %169, 13
  %171 = srem i8 %170, 19
  %172 = sext i8 %171 to i64
  %173 = getelementptr inbounds %struct.Record, ptr %1, i64 %172
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 24
  %175 = load i32, ptr %174, align 4
  %176 = icmp eq i32 %175, 0
  br i1 %176, label %234, label %177

177:                                              ; preds = %168
  %178 = sext i8 %171 to i32
  %179 = load i32, ptr %173, align 4
  %180 = icmp eq i32 %179, %0
  br i1 %180, label %234, label %181

181:                                              ; preds = %177
  %182 = trunc nsw i32 %3 to i8
  %183 = add nsw i8 %182, 14
  %184 = srem i8 %183, 19
  %185 = sext i8 %184 to i64
  %186 = getelementptr inbounds %struct.Record, ptr %1, i64 %185
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 24
  %188 = load i32, ptr %187, align 4
  %189 = icmp eq i32 %188, 0
  br i1 %189, label %234, label %190

190:                                              ; preds = %181
  %191 = sext i8 %184 to i32
  %192 = load i32, ptr %186, align 4
  %193 = icmp eq i32 %192, %0
  br i1 %193, label %234, label %194

194:                                              ; preds = %190
  %195 = trunc nsw i32 %3 to i8
  %196 = add nsw i8 %195, 15
  %197 = srem i8 %196, 19
  %198 = sext i8 %197 to i64
  %199 = getelementptr inbounds %struct.Record, ptr %1, i64 %198
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 24
  %201 = load i32, ptr %200, align 4
  %202 = icmp eq i32 %201, 0
  br i1 %202, label %234, label %203

203:                                              ; preds = %194
  %204 = sext i8 %197 to i32
  %205 = load i32, ptr %199, align 4
  %206 = icmp eq i32 %205, %0
  br i1 %206, label %234, label %207

207:                                              ; preds = %203
  %208 = trunc nsw i32 %3 to i8
  %209 = add nsw i8 %208, 16
  %210 = srem i8 %209, 19
  %211 = sext i8 %210 to i64
  %212 = getelementptr inbounds %struct.Record, ptr %1, i64 %211
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 24
  %214 = load i32, ptr %213, align 4
  %215 = icmp eq i32 %214, 0
  br i1 %215, label %234, label %216

216:                                              ; preds = %207
  %217 = sext i8 %210 to i32
  %218 = load i32, ptr %212, align 4
  %219 = icmp eq i32 %218, %0
  br i1 %219, label %234, label %220

220:                                              ; preds = %216
  %221 = trunc nsw i32 %3 to i8
  %222 = add nsw i8 %221, 17
  %223 = srem i8 %222, 19
  %224 = sext i8 %223 to i64
  %225 = getelementptr inbounds %struct.Record, ptr %1, i64 %224
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 24
  %227 = load i32, ptr %226, align 4
  %228 = icmp eq i32 %227, 0
  br i1 %228, label %234, label %229

229:                                              ; preds = %220
  %230 = sext i8 %223 to i32
  %231 = load i32, ptr %225, align 4
  %232 = icmp eq i32 %231, %0
  %233 = select i1 %232, i32 %230, i32 -1
  br label %234

234:                                              ; preds = %229, %220, %216, %207, %203, %194, %190, %181, %177, %168, %164, %155, %151, %142, %138, %129, %125, %116, %112, %103, %99, %90, %86, %77, %73, %64, %60, %51, %47, %38, %34, %25, %21, %12, %9, %2
  %235 = phi i32 [ -1, %2 ], [ %3, %9 ], [ -1, %12 ], [ %22, %21 ], [ -1, %25 ], [ %35, %34 ], [ -1, %38 ], [ %48, %47 ], [ -1, %51 ], [ %61, %60 ], [ -1, %64 ], [ %74, %73 ], [ -1, %77 ], [ %87, %86 ], [ -1, %90 ], [ %100, %99 ], [ -1, %103 ], [ %113, %112 ], [ -1, %116 ], [ %126, %125 ], [ -1, %129 ], [ %139, %138 ], [ -1, %142 ], [ %152, %151 ], [ -1, %155 ], [ %165, %164 ], [ -1, %168 ], [ %178, %177 ], [ -1, %181 ], [ %191, %190 ], [ -1, %194 ], [ %204, %203 ], [ -1, %207 ], [ %217, %216 ], [ -1, %220 ], [ %233, %229 ]
  ret i32 %235
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @del(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #3 {
  %3 = tail call i32 @search(i32 noundef %0, ptr noundef %1)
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
  br i1 %19, label %20, label %2, !llvm.loop !8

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
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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
