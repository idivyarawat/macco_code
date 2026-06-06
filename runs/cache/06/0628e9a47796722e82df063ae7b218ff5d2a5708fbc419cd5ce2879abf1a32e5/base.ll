; ModuleID = 'benchmarks\merge-sort-recursive.c'
source_filename = "benchmarks\\merge-sort-recursive.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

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

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %2) #11
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %5 = load i32, ptr %1, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %17

7:                                                ; preds = %0, %7
  %8 = phi i64 [ %9, %7 ], [ 0, %0 ]
  %9 = add nuw nsw i64 %8, 1
  %10 = trunc nuw nsw i64 %9 to i32
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %8
  %13 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %12)
  %14 = load i32, ptr %1, align 4
  %15 = sext i32 %14 to i64
  %16 = icmp slt i64 %9, %15
  br i1 %16, label %7, label %17, !llvm.loop !8

17:                                               ; preds = %7, %0
  %18 = phi i32 [ %5, %0 ], [ %14, %7 ]
  %19 = add nsw i32 %18, -1
  call void @mergeSort(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %19)
  %20 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %21 = load i32, ptr %1, align 4
  %22 = icmp sgt i32 %21, 0
  br i1 %22, label %23, label %32

23:                                               ; preds = %17, %23
  %24 = phi i64 [ %28, %23 ], [ 0, %17 ]
  %25 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %26)
  %28 = add nuw nsw i64 %24, 1
  %29 = load i32, ptr %1, align 4
  %30 = sext i32 %29 to i64
  %31 = icmp slt i64 %28, %30
  br i1 %31, label %23, label %32, !llvm.loop !10

32:                                               ; preds = %23, %17
  %33 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %2) #11
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #11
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

; Function Attrs: nofree nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @mergeSort(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = alloca [100 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %4) #11
  %5 = icmp eq i32 %1, %2
  br i1 %5, label %82, label %6

6:                                                ; preds = %3
  %7 = add nsw i32 %2, %1
  %8 = sdiv i32 %7, 2
  tail call void @mergeSort(ptr noundef %0, i32 noundef %1, i32 noundef %8)
  %9 = add nsw i32 %8, 1
  tail call void @mergeSort(ptr noundef %0, i32 noundef %9, i32 noundef %2)
  %10 = icmp sle i32 %1, %8
  %11 = icmp slt i32 %8, %2
  %12 = and i1 %10, %11
  br i1 %12, label %13, label %17

13:                                               ; preds = %6
  %14 = sext i32 %1 to i64
  br label %35

15:                                               ; preds = %35
  %16 = trunc nsw i64 %53 to i32
  br label %17

17:                                               ; preds = %15, %6
  %18 = phi i32 [ %1, %6 ], [ %48, %15 ]
  %19 = phi i32 [ %9, %6 ], [ %51, %15 ]
  %20 = phi i32 [ %1, %6 ], [ %16, %15 ]
  %21 = icmp sgt i32 %18, %8
  br i1 %21, label %57, label %22

22:                                               ; preds = %17
  %23 = sext i32 %20 to i64
  %24 = sext i32 %18 to i64
  %25 = shl nsw i64 %23, 2
  %26 = getelementptr i8, ptr %4, i64 %25
  %27 = shl nsw i64 %24, 2
  %28 = getelementptr i8, ptr %0, i64 %27
  %29 = sub i32 %8, %18
  %30 = zext i32 %29 to i64
  %31 = shl nuw nsw i64 %30, 2
  %32 = add nuw nsw i64 %31, 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %26, ptr noundef nonnull align 4 dereferenceable(1) %28, i64 %32, i1 false)
  %33 = add i32 %20, %29
  %34 = add i32 %33, 1
  br label %57

35:                                               ; preds = %35, %13
  %36 = phi i64 [ %14, %13 ], [ %53, %35 ]
  %37 = phi i32 [ %9, %13 ], [ %51, %35 ]
  %38 = phi i32 [ %1, %13 ], [ %48, %35 ]
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i32, ptr %0, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = sext i32 %37 to i64
  %43 = getelementptr inbounds i32, ptr %0, i64 %42
  %44 = load i32, ptr %43, align 4
  %45 = icmp sle i32 %41, %44
  %46 = tail call i32 @llvm.smin.i32(i32 %41, i32 %44)
  %47 = zext i1 %45 to i32
  %48 = add nsw i32 %38, %47
  %49 = xor i1 %45, true
  %50 = zext i1 %49 to i32
  %51 = add nsw i32 %37, %50
  %52 = getelementptr inbounds i32, ptr %4, i64 %36
  store i32 %46, ptr %52, align 4
  %53 = add nsw i64 %36, 1
  %54 = icmp sle i32 %48, %8
  %55 = icmp sle i32 %51, %2
  %56 = select i1 %54, i1 %55, i1 false
  br i1 %56, label %35, label %15, !llvm.loop !11

57:                                               ; preds = %22, %17
  %58 = phi i32 [ %20, %17 ], [ %34, %22 ]
  %59 = icmp sgt i32 %19, %2
  br i1 %59, label %71, label %60

60:                                               ; preds = %57
  %61 = sext i32 %58 to i64
  %62 = sext i32 %19 to i64
  %63 = shl nsw i64 %61, 2
  %64 = getelementptr i8, ptr %4, i64 %63
  %65 = shl nsw i64 %62, 2
  %66 = getelementptr i8, ptr %0, i64 %65
  %67 = sub i32 %2, %19
  %68 = zext i32 %67 to i64
  %69 = shl nuw nsw i64 %68, 2
  %70 = add nuw nsw i64 %69, 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %64, ptr noundef nonnull align 4 dereferenceable(1) %66, i64 %70, i1 false)
  br label %71

71:                                               ; preds = %60, %57
  %72 = icmp sgt i32 %1, %2
  br i1 %72, label %82, label %73

73:                                               ; preds = %71
  %74 = sext i32 %1 to i64
  %75 = shl nsw i64 %74, 2
  %76 = getelementptr i8, ptr %0, i64 %75
  %77 = getelementptr i8, ptr %4, i64 %75
  %78 = sub i32 %2, %1
  %79 = zext i32 %78 to i64
  %80 = shl nuw nsw i64 %79, 2
  %81 = add nuw nsw i64 %80, 4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1) %76, ptr noundef nonnull align 4 dereferenceable(1) %77, i64 %81, i1 false)
  br label %82

82:                                               ; preds = %73, %71, %3
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %4) #11
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @merge(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #4 {
  %7 = ptrtoint ptr %0 to i64
  %8 = ptrtoint ptr %1 to i64
  %9 = ptrtoint ptr %0 to i64
  %10 = ptrtoint ptr %1 to i64
  %11 = icmp sle i32 %2, %3
  %12 = icmp sle i32 %4, %5
  %13 = and i1 %11, %12
  br i1 %13, label %14, label %18

14:                                               ; preds = %6
  %15 = sext i32 %2 to i64
  br label %88

16:                                               ; preds = %88
  %17 = trunc nsw i64 %106 to i32
  br label %18

18:                                               ; preds = %16, %6
  %19 = phi i32 [ %2, %6 ], [ %101, %16 ]
  %20 = phi i32 [ %4, %6 ], [ %104, %16 ]
  %21 = phi i32 [ %2, %6 ], [ %17, %16 ]
  %22 = icmp sgt i32 %19, %3
  br i1 %22, label %113, label %23

23:                                               ; preds = %18
  %24 = sext i32 %21 to i64
  %25 = sext i32 %19 to i64
  %26 = add i32 %3, 1
  %27 = sub i32 %3, %19
  %28 = zext i32 %27 to i64
  %29 = add nuw nsw i64 %28, 1
  %30 = icmp ult i32 %27, 11
  br i1 %30, label %56, label %31

31:                                               ; preds = %23
  %32 = shl nsw i64 %24, 2
  %33 = add i64 %32, %10
  %34 = shl nsw i64 %25, 2
  %35 = add i64 %34, %9
  %36 = sub i64 %33, %35
  %37 = icmp ult i64 %36, 32
  br i1 %37, label %56, label %38

38:                                               ; preds = %31
  %39 = and i64 %29, 8589934584
  %40 = add nsw i64 %39, %25
  %41 = add nsw i64 %39, %24
  %42 = getelementptr i32, ptr %0, i64 %25
  %43 = getelementptr i32, ptr %1, i64 %24
  br label %44

44:                                               ; preds = %44, %38
  %45 = phi i64 [ 0, %38 ], [ %52, %44 ]
  %46 = getelementptr i32, ptr %42, i64 %45
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 16
  %48 = load <4 x i32>, ptr %46, align 4
  %49 = load <4 x i32>, ptr %47, align 4
  %50 = getelementptr i32, ptr %43, i64 %45
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  store <4 x i32> %48, ptr %50, align 4
  store <4 x i32> %49, ptr %51, align 4
  %52 = add nuw i64 %45, 8
  %53 = icmp eq i64 %52, %39
  br i1 %53, label %54, label %44, !llvm.loop !12

54:                                               ; preds = %44
  %55 = icmp eq i64 %29, %39
  br i1 %55, label %110, label %56

56:                                               ; preds = %31, %23, %54
  %57 = phi i64 [ %25, %31 ], [ %25, %23 ], [ %40, %54 ]
  %58 = phi i64 [ %24, %31 ], [ %24, %23 ], [ %41, %54 ]
  %59 = add i32 %3, 1
  %60 = trunc i64 %57 to i32
  %61 = sub i32 %59, %60
  %62 = sub i32 %3, %60
  %63 = and i32 %61, 3
  %64 = icmp eq i32 %63, 0
  br i1 %64, label %76, label %65

65:                                               ; preds = %56, %65
  %66 = phi i64 [ %69, %65 ], [ %57, %56 ]
  %67 = phi i64 [ %72, %65 ], [ %58, %56 ]
  %68 = phi i32 [ %74, %65 ], [ 0, %56 ]
  %69 = add nsw i64 %66, 1
  %70 = getelementptr inbounds i32, ptr %0, i64 %66
  %71 = load i32, ptr %70, align 4
  %72 = add nsw i64 %67, 1
  %73 = getelementptr inbounds i32, ptr %1, i64 %67
  store i32 %71, ptr %73, align 4
  %74 = add i32 %68, 1
  %75 = icmp eq i32 %74, %63
  br i1 %75, label %76, label %65, !llvm.loop !15

76:                                               ; preds = %65, %56
  %77 = phi i64 [ poison, %56 ], [ %72, %65 ]
  %78 = phi i64 [ %57, %56 ], [ %69, %65 ]
  %79 = phi i64 [ %58, %56 ], [ %72, %65 ]
  %80 = icmp ult i32 %62, 3
  br i1 %80, label %110, label %81

81:                                               ; preds = %76
  %82 = getelementptr i8, ptr %0, i64 4
  %83 = getelementptr i8, ptr %1, i64 4
  %84 = getelementptr i8, ptr %0, i64 8
  %85 = getelementptr i8, ptr %1, i64 8
  %86 = getelementptr i8, ptr %0, i64 12
  %87 = getelementptr i8, ptr %1, i64 12
  br label %180

88:                                               ; preds = %14, %88
  %89 = phi i64 [ %15, %14 ], [ %106, %88 ]
  %90 = phi i32 [ %4, %14 ], [ %104, %88 ]
  %91 = phi i32 [ %2, %14 ], [ %101, %88 ]
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds i32, ptr %0, i64 %92
  %94 = load i32, ptr %93, align 4
  %95 = sext i32 %90 to i64
  %96 = getelementptr inbounds i32, ptr %0, i64 %95
  %97 = load i32, ptr %96, align 4
  %98 = icmp sle i32 %94, %97
  %99 = tail call i32 @llvm.smin.i32(i32 %94, i32 %97)
  %100 = zext i1 %98 to i32
  %101 = add nsw i32 %91, %100
  %102 = xor i1 %98, true
  %103 = zext i1 %102 to i32
  %104 = add nsw i32 %90, %103
  %105 = getelementptr inbounds i32, ptr %1, i64 %89
  store i32 %99, ptr %105, align 4
  %106 = add nsw i64 %89, 1
  %107 = icmp sle i32 %101, %3
  %108 = icmp sle i32 %104, %5
  %109 = select i1 %107, i1 %108, i1 false
  br i1 %109, label %88, label %16, !llvm.loop !11

110:                                              ; preds = %76, %180, %54
  %111 = phi i64 [ %41, %54 ], [ %77, %76 ], [ %195, %180 ]
  %112 = trunc nsw i64 %111 to i32
  br label %113

113:                                              ; preds = %110, %18
  %114 = phi i32 [ %21, %18 ], [ %112, %110 ]
  %115 = icmp sgt i32 %20, %5
  br i1 %115, label %218, label %116

116:                                              ; preds = %113
  %117 = sext i32 %114 to i64
  %118 = sext i32 %20 to i64
  %119 = add i32 %5, 1
  %120 = sub i32 %5, %20
  %121 = zext i32 %120 to i64
  %122 = add nuw nsw i64 %121, 1
  %123 = icmp ult i32 %120, 11
  br i1 %123, label %149, label %124

124:                                              ; preds = %116
  %125 = shl nsw i64 %117, 2
  %126 = add i64 %125, %8
  %127 = shl nsw i64 %118, 2
  %128 = add i64 %127, %7
  %129 = sub i64 %126, %128
  %130 = icmp ult i64 %129, 32
  br i1 %130, label %149, label %131

131:                                              ; preds = %124
  %132 = and i64 %122, 8589934584
  %133 = add nsw i64 %132, %118
  %134 = add nsw i64 %132, %117
  %135 = getelementptr i32, ptr %0, i64 %118
  %136 = getelementptr i32, ptr %1, i64 %117
  br label %137

137:                                              ; preds = %137, %131
  %138 = phi i64 [ 0, %131 ], [ %145, %137 ]
  %139 = getelementptr i32, ptr %135, i64 %138
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 16
  %141 = load <4 x i32>, ptr %139, align 4
  %142 = load <4 x i32>, ptr %140, align 4
  %143 = getelementptr i32, ptr %136, i64 %138
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 16
  store <4 x i32> %141, ptr %143, align 4
  store <4 x i32> %142, ptr %144, align 4
  %145 = add nuw i64 %138, 8
  %146 = icmp eq i64 %145, %132
  br i1 %146, label %147, label %137, !llvm.loop !17

147:                                              ; preds = %137
  %148 = icmp eq i64 %122, %132
  br i1 %148, label %218, label %149

149:                                              ; preds = %124, %116, %147
  %150 = phi i64 [ %118, %124 ], [ %118, %116 ], [ %133, %147 ]
  %151 = phi i64 [ %117, %124 ], [ %117, %116 ], [ %134, %147 ]
  %152 = add i32 %5, 1
  %153 = trunc i64 %150 to i32
  %154 = sub i32 %152, %153
  %155 = sub i32 %5, %153
  %156 = and i32 %154, 3
  %157 = icmp eq i32 %156, 0
  br i1 %157, label %169, label %158

158:                                              ; preds = %149, %158
  %159 = phi i64 [ %162, %158 ], [ %150, %149 ]
  %160 = phi i64 [ %165, %158 ], [ %151, %149 ]
  %161 = phi i32 [ %167, %158 ], [ 0, %149 ]
  %162 = add nsw i64 %159, 1
  %163 = getelementptr inbounds i32, ptr %0, i64 %159
  %164 = load i32, ptr %163, align 4
  %165 = add nsw i64 %160, 1
  %166 = getelementptr inbounds i32, ptr %1, i64 %160
  store i32 %164, ptr %166, align 4
  %167 = add i32 %161, 1
  %168 = icmp eq i32 %167, %156
  br i1 %168, label %169, label %158, !llvm.loop !18

169:                                              ; preds = %158, %149
  %170 = phi i64 [ %150, %149 ], [ %162, %158 ]
  %171 = phi i64 [ %151, %149 ], [ %165, %158 ]
  %172 = icmp ult i32 %155, 3
  br i1 %172, label %218, label %173

173:                                              ; preds = %169
  %174 = getelementptr i8, ptr %0, i64 4
  %175 = getelementptr i8, ptr %1, i64 4
  %176 = getelementptr i8, ptr %0, i64 8
  %177 = getelementptr i8, ptr %1, i64 8
  %178 = getelementptr i8, ptr %0, i64 12
  %179 = getelementptr i8, ptr %1, i64 12
  br label %199

180:                                              ; preds = %180, %81
  %181 = phi i64 [ %78, %81 ], [ %192, %180 ]
  %182 = phi i64 [ %79, %81 ], [ %195, %180 ]
  %183 = getelementptr inbounds i32, ptr %0, i64 %181
  %184 = load i32, ptr %183, align 4
  %185 = getelementptr inbounds i32, ptr %1, i64 %182
  store i32 %184, ptr %185, align 4
  %186 = getelementptr i32, ptr %82, i64 %181
  %187 = load i32, ptr %186, align 4
  %188 = getelementptr i32, ptr %83, i64 %182
  store i32 %187, ptr %188, align 4
  %189 = getelementptr i32, ptr %84, i64 %181
  %190 = load i32, ptr %189, align 4
  %191 = getelementptr i32, ptr %85, i64 %182
  store i32 %190, ptr %191, align 4
  %192 = add nsw i64 %181, 4
  %193 = getelementptr i32, ptr %86, i64 %181
  %194 = load i32, ptr %193, align 4
  %195 = add nsw i64 %182, 4
  %196 = getelementptr i32, ptr %87, i64 %182
  store i32 %194, ptr %196, align 4
  %197 = trunc i64 %192 to i32
  %198 = icmp eq i32 %26, %197
  br i1 %198, label %110, label %180, !llvm.loop !19

199:                                              ; preds = %199, %173
  %200 = phi i64 [ %170, %173 ], [ %211, %199 ]
  %201 = phi i64 [ %171, %173 ], [ %214, %199 ]
  %202 = getelementptr inbounds i32, ptr %0, i64 %200
  %203 = load i32, ptr %202, align 4
  %204 = getelementptr inbounds i32, ptr %1, i64 %201
  store i32 %203, ptr %204, align 4
  %205 = getelementptr i32, ptr %174, i64 %200
  %206 = load i32, ptr %205, align 4
  %207 = getelementptr i32, ptr %175, i64 %201
  store i32 %206, ptr %207, align 4
  %208 = getelementptr i32, ptr %176, i64 %200
  %209 = load i32, ptr %208, align 4
  %210 = getelementptr i32, ptr %177, i64 %201
  store i32 %209, ptr %210, align 4
  %211 = add nsw i64 %200, 4
  %212 = getelementptr i32, ptr %178, i64 %200
  %213 = load i32, ptr %212, align 4
  %214 = add nsw i64 %201, 4
  %215 = getelementptr i32, ptr %179, i64 %201
  store i32 %213, ptr %215, align 4
  %216 = trunc i64 %211 to i32
  %217 = icmp eq i32 %119, %216
  br i1 %217, label %218, label %199, !llvm.loop !20

218:                                              ; preds = %169, %199, %147, %113
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @copy(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 {
  %5 = icmp sgt i32 %2, %3
  br i1 %5, label %74, label %6

6:                                                ; preds = %4
  %7 = ptrtoint ptr %0 to i64
  %8 = ptrtoint ptr %1 to i64
  %9 = sext i32 %2 to i64
  %10 = add i32 %3, 1
  %11 = sub i32 %3, %2
  %12 = zext i32 %11 to i64
  %13 = add nuw nsw i64 %12, 1
  %14 = icmp ult i32 %11, 7
  %15 = sub i64 %7, %8
  %16 = icmp ult i64 %15, 32
  %17 = or i1 %14, %16
  br i1 %17, label %34, label %18

18:                                               ; preds = %6
  %19 = and i64 %13, 8589934584
  %20 = add nsw i64 %19, %9
  br label %21

21:                                               ; preds = %21, %18
  %22 = phi i64 [ 0, %18 ], [ %30, %21 ]
  %23 = add i64 %22, %9
  %24 = getelementptr inbounds i32, ptr %1, i64 %23
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 16
  %26 = load <4 x i32>, ptr %24, align 4
  %27 = load <4 x i32>, ptr %25, align 4
  %28 = getelementptr inbounds i32, ptr %0, i64 %23
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 16
  store <4 x i32> %26, ptr %28, align 4
  store <4 x i32> %27, ptr %29, align 4
  %30 = add nuw i64 %22, 8
  %31 = icmp eq i64 %30, %19
  br i1 %31, label %32, label %21, !llvm.loop !21

32:                                               ; preds = %21
  %33 = icmp eq i64 %13, %19
  br i1 %33, label %74, label %34

34:                                               ; preds = %6, %32
  %35 = phi i64 [ %9, %6 ], [ %20, %32 ]
  %36 = add i32 %3, 1
  %37 = trunc i64 %35 to i32
  %38 = sub i32 %36, %37
  %39 = sub i32 %3, %37
  %40 = and i32 %38, 3
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %51, label %42

42:                                               ; preds = %34, %42
  %43 = phi i64 [ %48, %42 ], [ %35, %34 ]
  %44 = phi i32 [ %49, %42 ], [ 0, %34 ]
  %45 = getelementptr inbounds i32, ptr %1, i64 %43
  %46 = load i32, ptr %45, align 4
  %47 = getelementptr inbounds i32, ptr %0, i64 %43
  store i32 %46, ptr %47, align 4
  %48 = add nsw i64 %43, 1
  %49 = add i32 %44, 1
  %50 = icmp eq i32 %49, %40
  br i1 %50, label %51, label %42, !llvm.loop !22

51:                                               ; preds = %42, %34
  %52 = phi i64 [ %35, %34 ], [ %48, %42 ]
  %53 = icmp ult i32 %39, 3
  br i1 %53, label %74, label %54

54:                                               ; preds = %51, %54
  %55 = phi i64 [ %71, %54 ], [ %52, %51 ]
  %56 = getelementptr inbounds i32, ptr %1, i64 %55
  %57 = load i32, ptr %56, align 4
  %58 = getelementptr inbounds i32, ptr %0, i64 %55
  store i32 %57, ptr %58, align 4
  %59 = add nsw i64 %55, 1
  %60 = getelementptr inbounds i32, ptr %1, i64 %59
  %61 = load i32, ptr %60, align 4
  %62 = getelementptr inbounds i32, ptr %0, i64 %59
  store i32 %61, ptr %62, align 4
  %63 = add nsw i64 %55, 2
  %64 = getelementptr inbounds i32, ptr %1, i64 %63
  %65 = load i32, ptr %64, align 4
  %66 = getelementptr inbounds i32, ptr %0, i64 %63
  store i32 %65, ptr %66, align 4
  %67 = add nsw i64 %55, 3
  %68 = getelementptr inbounds i32, ptr %1, i64 %67
  %69 = load i32, ptr %68, align 4
  %70 = getelementptr inbounds i32, ptr %0, i64 %67
  store i32 %69, ptr %70, align 4
  %71 = add nsw i64 %55, 4
  %72 = trunc i64 %71 to i32
  %73 = icmp eq i32 %10, %72
  br i1 %73, label %74, label %54, !llvm.loop !23

74:                                               ; preds = %51, %54, %32, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #5

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #6 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #7

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #6 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #10

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree nounwind }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merge-sort-recursive.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!12 = distinct !{!12, !9, !13, !14}
!13 = !{!"llvm.loop.isvectorized", i32 1}
!14 = !{!"llvm.loop.unroll.runtime.disable"}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !9, !13, !14}
!18 = distinct !{!18, !16}
!19 = distinct !{!19, !9, !13}
!20 = distinct !{!20, !9, !13}
!21 = distinct !{!21, !9, !13, !14}
!22 = distinct !{!22, !16}
!23 = distinct !{!23, !9, !13}
