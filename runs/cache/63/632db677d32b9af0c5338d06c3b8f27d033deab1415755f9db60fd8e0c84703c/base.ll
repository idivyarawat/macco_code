; ModuleID = 'benchmarks\radix-sort.c'
source_filename = "benchmarks\\radix-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@start = dso_local local_unnamed_addr global ptr null, align 8
@"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" = linkonce_odr dso_local unnamed_addr constant [40 x i8] c"Enter number of elements in the list : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #13
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #13
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %5 = load i32, ptr %1, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %28

7:                                                ; preds = %0, %25
  %8 = phi i32 [ %9, %25 ], [ 0, %0 ]
  %9 = add nuw nsw i32 %8, 1
  %10 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %9)
  %11 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %12 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #14
  %13 = load i32, ptr %2, align 4
  store i32 %13, ptr %12, align 8
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr null, ptr %14, align 8
  %15 = load ptr, ptr @start, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %18

17:                                               ; preds = %7
  store ptr %12, ptr @start, align 8
  br label %25

18:                                               ; preds = %7, %18
  %19 = phi ptr [ %21, %18 ], [ %15, %7 ]
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load ptr, ptr %20, align 8
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %18, !llvm.loop !8

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store ptr %12, ptr %24, align 8
  br label %25

25:                                               ; preds = %17, %23
  %26 = load i32, ptr %1, align 4
  %27 = icmp slt i32 %9, %26
  br i1 %27, label %7, label %28, !llvm.loop !10

28:                                               ; preds = %25, %0
  call void @radixSort()
  %29 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %30 = load ptr, ptr @start, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %39, label %32

32:                                               ; preds = %28, %32
  %33 = phi ptr [ %37, %32 ], [ %30, %28 ]
  %34 = load i32, ptr %33, align 8
  %35 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %34)
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %37 = load ptr, ptr %36, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %32, !llvm.loop !11

39:                                               ; preds = %32, %28
  %40 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #13
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #13
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #13
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #13
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #13
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #13
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #13
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #13
  ret i32 %7
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @radixSort() local_unnamed_addr #4 {
  %1 = alloca [10 x ptr], align 16
  %2 = alloca [10 x ptr], align 16
  call void @llvm.lifetime.start.p0(i64 80, ptr nonnull %1) #13
  call void @llvm.lifetime.start.p0(i64 80, ptr nonnull %2) #13
  %3 = load ptr, ptr @start, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %133, label %7

5:                                                ; preds = %7
  %6 = icmp eq i32 %11, 0
  br i1 %6, label %133, label %15

7:                                                ; preds = %0, %7
  %8 = phi ptr [ %13, %7 ], [ %3, %0 ]
  %9 = phi i32 [ %11, %7 ], [ 0, %0 ]
  %10 = load i32, ptr %8, align 8
  %11 = tail call i32 @llvm.smax.i32(i32 %10, i32 %9)
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %13 = load ptr, ptr %12, align 8
  %14 = icmp eq ptr %13, null
  br i1 %14, label %5, label %7, !llvm.loop !12

15:                                               ; preds = %5, %15
  %16 = phi i32 [ %18, %15 ], [ 0, %5 ]
  %17 = phi i32 [ %19, %15 ], [ %11, %5 ]
  %18 = add nuw nsw i32 %16, 1
  %19 = udiv i32 %17, 10
  %20 = icmp ult i32 %17, 10
  br i1 %20, label %21, label %15, !llvm.loop !13

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 72
  br label %23

23:                                               ; preds = %21, %127
  %24 = phi i32 [ 0, %21 ], [ %132, %127 ]
  %25 = phi i32 [ 1, %21 ], [ %130, %127 ]
  %26 = phi ptr [ %3, %21 ], [ %71, %127 ]
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %1, i8 0, i64 80, i1 false)
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %2, i8 0, i64 80, i1 false)
  %27 = and i32 %25, 3
  %28 = icmp ult i32 %24, 3
  %29 = and i32 %25, -4
  %30 = icmp eq i32 %27, 0
  br label %31

31:                                               ; preds = %23, %63
  %32 = phi ptr [ %66, %63 ], [ %26, %23 ]
  %33 = load i32, ptr %32, align 8
  br i1 %28, label %42, label %34

34:                                               ; preds = %31, %34
  %35 = phi i32 [ %37, %34 ], [ %33, %31 ]
  %36 = phi i32 [ %38, %34 ], [ 0, %31 ]
  %37 = sdiv i32 %35, 10000
  %38 = add i32 %36, 4
  %39 = icmp eq i32 %38, %29
  br i1 %39, label %40, label %34, !llvm.loop !14

40:                                               ; preds = %34
  %41 = sdiv i32 %35, 1000
  br label %42

42:                                               ; preds = %40, %31
  %43 = phi i32 [ poison, %31 ], [ %41, %40 ]
  %44 = phi i32 [ %33, %31 ], [ %37, %40 ]
  br i1 %30, label %51, label %45

45:                                               ; preds = %42, %45
  %46 = phi i32 [ %48, %45 ], [ %44, %42 ]
  %47 = phi i32 [ %49, %45 ], [ 0, %42 ]
  %48 = sdiv i32 %46, 10
  %49 = add i32 %47, 1
  %50 = icmp eq i32 %49, %27
  br i1 %50, label %51, label %45, !llvm.loop !15

51:                                               ; preds = %45, %42
  %52 = phi i32 [ %43, %42 ], [ %46, %45 ]
  %53 = srem i32 %52, 10
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds [10 x ptr], ptr %2, i64 0, i64 %54
  %56 = load ptr, ptr %55, align 8
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %59

58:                                               ; preds = %51
  store ptr %32, ptr %55, align 8
  br label %63

59:                                               ; preds = %51
  %60 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %54
  %61 = load ptr, ptr %60, align 8
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  store ptr %32, ptr %62, align 8
  br label %63

63:                                               ; preds = %59, %58
  %64 = getelementptr inbounds [10 x ptr], ptr %1, i64 0, i64 %54
  store ptr %32, ptr %64, align 8
  %65 = getelementptr inbounds nuw i8, ptr %32, i64 8
  %66 = load ptr, ptr %65, align 8
  %67 = icmp eq ptr %66, null
  br i1 %67, label %68, label %31, !llvm.loop !17

68:                                               ; preds = %63, %68
  %69 = phi i64 [ %73, %68 ], [ 0, %63 ]
  %70 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %69
  %71 = load ptr, ptr %70, align 8
  %72 = icmp eq ptr %71, null
  %73 = add nuw nsw i64 %69, 1
  br i1 %72, label %68, label %74, !llvm.loop !18

74:                                               ; preds = %68
  store ptr %71, ptr @start, align 8
  %75 = icmp samesign ult i64 %69, 9
  br i1 %75, label %76, label %127

76:                                               ; preds = %74
  %77 = and i64 %69, 1
  %78 = icmp eq i64 %77, 0
  br i1 %78, label %79, label %93

79:                                               ; preds = %76
  %80 = or disjoint i64 %69, 1
  %81 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %80
  %82 = load ptr, ptr %81, align 8
  %83 = icmp eq ptr %82, null
  br i1 %83, label %90, label %84

84:                                               ; preds = %79
  %85 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %80
  %86 = load ptr, ptr %85, align 8
  %87 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %69
  %88 = load ptr, ptr %87, align 8
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 8
  store ptr %86, ptr %89, align 8
  br label %93

90:                                               ; preds = %79
  %91 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %69
  %92 = load ptr, ptr %91, align 8
  store ptr %92, ptr %81, align 8
  br label %93

93:                                               ; preds = %84, %90, %76
  %94 = phi i64 [ %69, %76 ], [ %80, %90 ], [ %80, %84 ]
  %95 = icmp eq i64 %69, 8
  br i1 %95, label %127, label %96

96:                                               ; preds = %93, %125
  %97 = phi i64 [ %112, %125 ], [ %94, %93 ]
  %98 = add nuw nsw i64 %97, 1
  %99 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %98
  %100 = load ptr, ptr %99, align 8
  %101 = icmp eq ptr %100, null
  br i1 %101, label %108, label %102

102:                                              ; preds = %96
  %103 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %98
  %104 = load ptr, ptr %103, align 8
  %105 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %97
  %106 = load ptr, ptr %105, align 8
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 8
  store ptr %104, ptr %107, align 8
  br label %111

108:                                              ; preds = %96
  %109 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %97
  %110 = load ptr, ptr %109, align 8
  store ptr %110, ptr %99, align 8
  br label %111

111:                                              ; preds = %108, %102
  %112 = add nuw nsw i64 %97, 2
  %113 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %112
  %114 = load ptr, ptr %113, align 8
  %115 = icmp eq ptr %114, null
  br i1 %115, label %122, label %116

116:                                              ; preds = %111
  %117 = getelementptr inbounds nuw [10 x ptr], ptr %2, i64 0, i64 %112
  %118 = load ptr, ptr %117, align 8
  %119 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %98
  %120 = load ptr, ptr %119, align 8
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 8
  store ptr %118, ptr %121, align 8
  br label %125

122:                                              ; preds = %111
  %123 = getelementptr inbounds nuw [10 x ptr], ptr %1, i64 0, i64 %98
  %124 = load ptr, ptr %123, align 8
  store ptr %124, ptr %113, align 8
  br label %125

125:                                              ; preds = %122, %116
  %126 = icmp eq i64 %112, 9
  br i1 %126, label %127, label %96, !llvm.loop !19

127:                                              ; preds = %93, %125, %74
  %128 = load ptr, ptr %22, align 8
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 8
  store ptr null, ptr %129, align 8
  %130 = add nuw i32 %25, 1
  %131 = icmp eq i32 %25, %18
  %132 = add i32 %24, 1
  br i1 %131, label %133, label %23, !llvm.loop !20

133:                                              ; preds = %127, %0, %5
  call void @llvm.lifetime.end.p0(i64 80, ptr nonnull %2) #13
  call void @llvm.lifetime.end.p0(i64 80, ptr nonnull %1) #13
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local i32 @digit(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = icmp slt i32 %1, 1
  br i1 %3, label %30, label %4

4:                                                ; preds = %2
  %5 = and i32 %1, 3
  %6 = icmp ult i32 %1, 4
  br i1 %6, label %17, label %7

7:                                                ; preds = %4
  %8 = and i32 %1, 2147483644
  br label %9

9:                                                ; preds = %9, %7
  %10 = phi i32 [ %0, %7 ], [ %12, %9 ]
  %11 = phi i32 [ 0, %7 ], [ %13, %9 ]
  %12 = sdiv i32 %10, 10000
  %13 = add i32 %11, 4
  %14 = icmp eq i32 %13, %8
  br i1 %14, label %15, label %9, !llvm.loop !14

15:                                               ; preds = %9
  %16 = sdiv i32 %10, 1000
  br label %17

17:                                               ; preds = %15, %4
  %18 = phi i32 [ poison, %4 ], [ %16, %15 ]
  %19 = phi i32 [ %0, %4 ], [ %12, %15 ]
  %20 = icmp eq i32 %5, 0
  br i1 %20, label %27, label %21

21:                                               ; preds = %17, %21
  %22 = phi i32 [ %24, %21 ], [ %19, %17 ]
  %23 = phi i32 [ %25, %21 ], [ 0, %17 ]
  %24 = sdiv i32 %22, 10
  %25 = add i32 %23, 1
  %26 = icmp eq i32 %25, %5
  br i1 %26, label %27, label %21, !llvm.loop !21

27:                                               ; preds = %21, %17
  %28 = phi i32 [ %18, %17 ], [ %22, %21 ]
  %29 = srem i32 %28, 10
  br label %30

30:                                               ; preds = %27, %2
  %31 = phi i32 [ %29, %27 ], [ undef, %2 ]
  ret i32 %31
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @digitsInLargest() local_unnamed_addr #6 {
  %1 = load ptr, ptr @start, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %19, label %5

3:                                                ; preds = %5
  %4 = icmp eq i32 %9, 0
  br i1 %4, label %19, label %13

5:                                                ; preds = %0, %5
  %6 = phi ptr [ %11, %5 ], [ %1, %0 ]
  %7 = phi i32 [ %9, %5 ], [ 0, %0 ]
  %8 = load i32, ptr %6, align 8
  %9 = tail call i32 @llvm.smax.i32(i32 %8, i32 %7)
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %11 = load ptr, ptr %10, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %3, label %5, !llvm.loop !12

13:                                               ; preds = %3, %13
  %14 = phi i32 [ %16, %13 ], [ 0, %3 ]
  %15 = phi i32 [ %17, %13 ], [ %9, %3 ]
  %16 = add nuw nsw i32 %14, 1
  %17 = udiv i32 %15, 10
  %18 = icmp ult i32 %15, 10
  br i1 %18, label %19, label %13, !llvm.loop !13

19:                                               ; preds = %13, %0, %3
  %20 = phi i32 [ 0, %3 ], [ 0, %0 ], [ %16, %13 ]
  ret i32 %20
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

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #12

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #13 = { nounwind }
attributes #14 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\radix-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !9}
!18 = distinct !{!18, !9}
!19 = distinct !{!19, !9}
!20 = distinct !{!20, !9}
!21 = distinct !{!21, !16}
