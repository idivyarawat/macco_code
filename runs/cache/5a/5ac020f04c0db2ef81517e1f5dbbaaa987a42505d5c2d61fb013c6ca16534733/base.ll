; ModuleID = 'benchmarks\address-calculation-sort.c'
source_filename = "benchmarks\\address-calculation-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

@"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the number of elements in the list : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@start = dso_local local_unnamed_addr global [6 x ptr] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [17 x i8] c"Sorted list is :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@")
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %5 = load i32, ptr %2, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %17

7:                                                ; preds = %0, %7
  %8 = phi i64 [ %9, %7 ], [ 0, %0 ]
  %9 = add nuw nsw i64 %8, 1
  %10 = trunc nuw nsw i64 %9 to i32
  %11 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %8
  %13 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %12)
  %14 = load i32, ptr %2, align 4
  %15 = sext i32 %14 to i64
  %16 = icmp slt i64 %9, %15
  br i1 %16, label %7, label %17, !llvm.loop !8

17:                                               ; preds = %7, %0
  %18 = phi i32 [ %5, %0 ], [ %14, %7 ]
  call void @addrCalSort(ptr noundef nonnull %1, i32 noundef %18)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %20 = load i32, ptr %2, align 4
  %21 = icmp sgt i32 %20, 0
  br i1 %21, label %22, label %31

22:                                               ; preds = %17, %22
  %23 = phi i64 [ %27, %22 ], [ 0, %17 ]
  %24 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %23
  %25 = load i32, ptr %24, align 4
  %26 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %25)
  %27 = add nuw nsw i64 %23, 1
  %28 = load i32, ptr %2, align 4
  %29 = sext i32 %28 to i64
  %30 = icmp slt i64 %27, %29
  br i1 %30, label %22, label %31, !llvm.loop !10

31:                                               ; preds = %22, %17
  %32 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #12
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #12
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #12
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #12
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @addrCalSort(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) @start, i8 0, i64 48, i1 false)
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %86

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64
  %6 = icmp ult i32 %1, 8
  br i1 %6, label %25, label %7

7:                                                ; preds = %4
  %8 = and i64 %5, 2147483640
  br label %9

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %19, %9 ]
  %11 = phi <4 x i32> [ zeroinitializer, %7 ], [ %17, %9 ]
  %12 = phi <4 x i32> [ zeroinitializer, %7 ], [ %18, %9 ]
  %13 = getelementptr inbounds nuw i32, ptr %0, i64 %10
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %15 = load <4 x i32>, ptr %13, align 4
  %16 = load <4 x i32>, ptr %14, align 4
  %17 = tail call <4 x i32> @llvm.smax.v4i32(<4 x i32> %15, <4 x i32> %11)
  %18 = tail call <4 x i32> @llvm.smax.v4i32(<4 x i32> %16, <4 x i32> %12)
  %19 = add nuw i64 %10, 8
  %20 = icmp eq i64 %19, %8
  br i1 %20, label %21, label %9, !llvm.loop !11

21:                                               ; preds = %9
  %22 = tail call <4 x i32> @llvm.smax.v4i32(<4 x i32> %17, <4 x i32> %18)
  %23 = tail call i32 @llvm.vector.reduce.smax.v4i32(<4 x i32> %22)
  %24 = icmp eq i64 %8, %5
  br i1 %24, label %28, label %25

25:                                               ; preds = %4, %21
  %26 = phi i64 [ 0, %4 ], [ %8, %21 ]
  %27 = phi i32 [ 0, %4 ], [ %23, %21 ]
  br label %32

28:                                               ; preds = %32, %21
  %29 = phi i32 [ %23, %21 ], [ %37, %32 ]
  %30 = uitofp nneg i32 %29 to float
  %31 = zext nneg i32 %1 to i64
  br label %43

32:                                               ; preds = %25, %32
  %33 = phi i64 [ %38, %32 ], [ %26, %25 ]
  %34 = phi i32 [ %37, %32 ], [ %27, %25 ]
  %35 = getelementptr inbounds nuw i32, ptr %0, i64 %33
  %36 = load i32, ptr %35, align 4
  %37 = tail call i32 @llvm.smax.i32(i32 %36, i32 %34)
  %38 = add nuw nsw i64 %33, 1
  %39 = icmp eq i64 %38, %5
  br i1 %39, label %28, label %32, !llvm.loop !14

40:                                               ; preds = %72
  %41 = load ptr, ptr @start, align 16
  %42 = icmp eq ptr %41, null
  br i1 %42, label %86, label %75

43:                                               ; preds = %28, %72
  %44 = phi i64 [ 0, %28 ], [ %73, %72 ]
  %45 = getelementptr inbounds nuw i32, ptr %0, i64 %44
  %46 = load i32, ptr %45, align 4
  %47 = sitofp i32 %46 to float
  %48 = fdiv float %47, %30
  %49 = fmul float %48, 5.000000e+00
  %50 = fptosi float %49 to i32
  %51 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %46, ptr %51, align 8
  %52 = sext i32 %50 to i64
  %53 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %52
  %54 = load ptr, ptr %53, align 8
  %55 = icmp eq ptr %54, null
  br i1 %55, label %59, label %56

56:                                               ; preds = %43
  %57 = load i32, ptr %54, align 8
  %58 = icmp slt i32 %46, %57
  br i1 %58, label %59, label %61

59:                                               ; preds = %56, %43
  %60 = getelementptr inbounds nuw i8, ptr %51, i64 8
  store ptr %54, ptr %60, align 8
  store ptr %51, ptr %53, align 8
  br label %72

61:                                               ; preds = %56, %66
  %62 = phi ptr [ %64, %66 ], [ %54, %56 ]
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 8
  %64 = load ptr, ptr %63, align 8
  %65 = icmp eq ptr %64, null
  br i1 %65, label %69, label %66

66:                                               ; preds = %61
  %67 = load i32, ptr %64, align 8
  %68 = icmp slt i32 %67, %46
  br i1 %68, label %61, label %69, !llvm.loop !15

69:                                               ; preds = %66, %61
  %70 = getelementptr inbounds nuw i8, ptr %62, i64 8
  %71 = getelementptr inbounds nuw i8, ptr %51, i64 8
  store ptr %64, ptr %71, align 8
  store ptr %51, ptr %70, align 8
  br label %72

72:                                               ; preds = %59, %69
  %73 = add nuw nsw i64 %44, 1
  %74 = icmp eq i64 %73, %31
  br i1 %74, label %40, label %43, !llvm.loop !16

75:                                               ; preds = %40, %75
  %76 = phi i64 [ %79, %75 ], [ 0, %40 ]
  %77 = phi ptr [ %82, %75 ], [ %41, %40 ]
  %78 = load i32, ptr %77, align 8
  %79 = add nuw nsw i64 %76, 1
  %80 = getelementptr inbounds nuw i32, ptr %0, i64 %76
  store i32 %78, ptr %80, align 4
  %81 = getelementptr inbounds nuw i8, ptr %77, i64 8
  %82 = load ptr, ptr %81, align 8
  %83 = icmp eq ptr %82, null
  br i1 %83, label %84, label %75, !llvm.loop !17

84:                                               ; preds = %75
  %85 = trunc nsw i64 %79 to i32
  br label %86

86:                                               ; preds = %2, %84, %40
  %87 = phi i32 [ 0, %40 ], [ %85, %84 ], [ 0, %2 ]
  %88 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @start, i64 8), align 8
  %89 = icmp eq ptr %88, null
  br i1 %89, label %103, label %90

90:                                               ; preds = %86
  %91 = sext i32 %87 to i64
  br label %92

92:                                               ; preds = %92, %90
  %93 = phi i64 [ %91, %90 ], [ %96, %92 ]
  %94 = phi ptr [ %88, %90 ], [ %99, %92 ]
  %95 = load i32, ptr %94, align 8
  %96 = add nsw i64 %93, 1
  %97 = getelementptr inbounds i32, ptr %0, i64 %93
  store i32 %95, ptr %97, align 4
  %98 = getelementptr inbounds nuw i8, ptr %94, i64 8
  %99 = load ptr, ptr %98, align 8
  %100 = icmp eq ptr %99, null
  br i1 %100, label %101, label %92, !llvm.loop !17

101:                                              ; preds = %92
  %102 = trunc nsw i64 %96 to i32
  br label %103

103:                                              ; preds = %101, %86
  %104 = phi i32 [ %87, %86 ], [ %102, %101 ]
  %105 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @start, i64 16), align 16
  %106 = icmp eq ptr %105, null
  br i1 %106, label %120, label %107

107:                                              ; preds = %103
  %108 = sext i32 %104 to i64
  br label %109

109:                                              ; preds = %109, %107
  %110 = phi i64 [ %108, %107 ], [ %113, %109 ]
  %111 = phi ptr [ %105, %107 ], [ %116, %109 ]
  %112 = load i32, ptr %111, align 8
  %113 = add nsw i64 %110, 1
  %114 = getelementptr inbounds i32, ptr %0, i64 %110
  store i32 %112, ptr %114, align 4
  %115 = getelementptr inbounds nuw i8, ptr %111, i64 8
  %116 = load ptr, ptr %115, align 8
  %117 = icmp eq ptr %116, null
  br i1 %117, label %118, label %109, !llvm.loop !17

118:                                              ; preds = %109
  %119 = trunc nsw i64 %113 to i32
  br label %120

120:                                              ; preds = %118, %103
  %121 = phi i32 [ %104, %103 ], [ %119, %118 ]
  %122 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @start, i64 24), align 8
  %123 = icmp eq ptr %122, null
  br i1 %123, label %137, label %124

124:                                              ; preds = %120
  %125 = sext i32 %121 to i64
  br label %126

126:                                              ; preds = %126, %124
  %127 = phi i64 [ %125, %124 ], [ %130, %126 ]
  %128 = phi ptr [ %122, %124 ], [ %133, %126 ]
  %129 = load i32, ptr %128, align 8
  %130 = add nsw i64 %127, 1
  %131 = getelementptr inbounds i32, ptr %0, i64 %127
  store i32 %129, ptr %131, align 4
  %132 = getelementptr inbounds nuw i8, ptr %128, i64 8
  %133 = load ptr, ptr %132, align 8
  %134 = icmp eq ptr %133, null
  br i1 %134, label %135, label %126, !llvm.loop !17

135:                                              ; preds = %126
  %136 = trunc nsw i64 %130 to i32
  br label %137

137:                                              ; preds = %135, %120
  %138 = phi i32 [ %121, %120 ], [ %136, %135 ]
  %139 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @start, i64 32), align 16
  %140 = icmp eq ptr %139, null
  br i1 %140, label %154, label %141

141:                                              ; preds = %137
  %142 = sext i32 %138 to i64
  br label %143

143:                                              ; preds = %143, %141
  %144 = phi i64 [ %142, %141 ], [ %147, %143 ]
  %145 = phi ptr [ %139, %141 ], [ %150, %143 ]
  %146 = load i32, ptr %145, align 8
  %147 = add nsw i64 %144, 1
  %148 = getelementptr inbounds i32, ptr %0, i64 %144
  store i32 %146, ptr %148, align 4
  %149 = getelementptr inbounds nuw i8, ptr %145, i64 8
  %150 = load ptr, ptr %149, align 8
  %151 = icmp eq ptr %150, null
  br i1 %151, label %152, label %143, !llvm.loop !17

152:                                              ; preds = %143
  %153 = trunc nsw i64 %147 to i32
  br label %154

154:                                              ; preds = %152, %137
  %155 = phi i32 [ %138, %137 ], [ %153, %152 ]
  %156 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @start, i64 40), align 8
  %157 = icmp eq ptr %156, null
  br i1 %157, label %169, label %158

158:                                              ; preds = %154
  %159 = sext i32 %155 to i64
  br label %160

160:                                              ; preds = %160, %158
  %161 = phi i64 [ %159, %158 ], [ %164, %160 ]
  %162 = phi ptr [ %156, %158 ], [ %167, %160 ]
  %163 = load i32, ptr %162, align 8
  %164 = add nsw i64 %161, 1
  %165 = getelementptr inbounds i32, ptr %0, i64 %161
  store i32 %163, ptr %165, align 4
  %166 = getelementptr inbounds nuw i8, ptr %162, i64 8
  %167 = load ptr, ptr %166, align 8
  %168 = icmp eq ptr %167, null
  br i1 %168, label %169, label %160, !llvm.loop !17

169:                                              ; preds = %160, %154
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @hashFn(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = sitofp i32 %0 to float
  %4 = sitofp i32 %1 to float
  %5 = fdiv float %3, %4
  %6 = fmul float %5, 5.000000e+00
  %7 = fptosi float %6 to i32
  ret i32 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertInList(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %0, ptr %3, align 8
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds [6 x ptr], ptr @start, i64 0, i64 %4
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %11, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %6, align 8
  %10 = icmp slt i32 %0, %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %8, %2
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %6, ptr %12, align 8
  store ptr %3, ptr %5, align 8
  br label %24

13:                                               ; preds = %8, %18
  %14 = phi ptr [ %16, %18 ], [ %6, %8 ]
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %16 = load ptr, ptr %15, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %21, label %18

18:                                               ; preds = %13
  %19 = load i32, ptr %16, align 8
  %20 = icmp slt i32 %19, %0
  br i1 %20, label %13, label %21, !llvm.loop !15

21:                                               ; preds = %13, %18
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %16, ptr %23, align 8
  store ptr %3, ptr %22, align 8
  br label %24

24:                                               ; preds = %21, %11
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #6

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #7 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #8

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #8

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #7 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #9

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.smax.v4i32(<4 x i32>, <4 x i32>) #10

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.smax.v4i32(<4 x i32>) #10

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #7 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nofree nounwind }
attributes #10 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { nounwind }
attributes #13 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\address-calculation-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9, !12, !13}
!12 = !{!"llvm.loop.isvectorized", i32 1}
!13 = !{!"llvm.loop.unroll.runtime.disable"}
!14 = distinct !{!14, !9, !13, !12}
!15 = distinct !{!15, !9}
!16 = distinct !{!16, !9}
!17 = distinct !{!17, !9}
