; ModuleID = 'benchmarks\merge-sort-iterative.c'
source_filename = "benchmarks\\merge-sort-iterative.c"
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
  %1 = alloca [100 x i32], align 16
  %2 = alloca [100 x i32], align 16
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %2) #9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #9
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %6 = load i32, ptr %3, align 4
  %7 = icmp sgt i32 %6, 0
  br i1 %7, label %9, label %8

8:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #9
  br label %25

9:                                                ; preds = %0, %9
  %10 = phi i64 [ %11, %9 ], [ 0, %0 ]
  %11 = add nuw nsw i64 %10, 1
  %12 = trunc nuw nsw i64 %11 to i32
  %13 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %12)
  %14 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %10
  %15 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %14)
  %16 = load i32, ptr %3, align 4
  %17 = sext i32 %16 to i64
  %18 = icmp slt i64 %11, %17
  br i1 %18, label %9, label %19, !llvm.loop !8

19:                                               ; preds = %9
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #9
  %20 = icmp sgt i32 %16, 1
  br i1 %20, label %21, label %25

21:                                               ; preds = %19, %21
  %22 = phi i32 [ %23, %21 ], [ 1, %19 ]
  call void @sortPass(ptr noundef nonnull %2, ptr noundef nonnull %1, i32 noundef %22, i32 noundef %16)
  %23 = shl nsw i32 %22, 1
  %24 = icmp slt i32 %23, %16
  br i1 %24, label %21, label %25, !llvm.loop !10

25:                                               ; preds = %21, %8, %19
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #9
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %27 = load i32, ptr %3, align 4
  %28 = icmp sgt i32 %27, 0
  br i1 %28, label %29, label %38

29:                                               ; preds = %25, %29
  %30 = phi i64 [ %34, %29 ], [ 0, %25 ]
  %31 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %30
  %32 = load i32, ptr %31, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %32)
  %34 = add nuw nsw i64 %30, 1
  %35 = load i32, ptr %3, align 4
  %36 = sext i32 %35 to i64
  %37 = icmp slt i64 %34, %36
  br i1 %37, label %29, label %38, !llvm.loop !11

38:                                               ; preds = %29, %25
  %39 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #9
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %2) #9
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #9
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #9
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #9
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #9
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #9
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #9
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #9
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #9
  ret i32 %7
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @mergeSort(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = alloca [100 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %3) #9
  %4 = icmp sgt i32 %1, 1
  br i1 %4, label %5, label %9

5:                                                ; preds = %2, %5
  %6 = phi i32 [ %7, %5 ], [ 1, %2 ]
  call void @sortPass(ptr noundef %0, ptr noundef nonnull %3, i32 noundef %6, i32 noundef %1)
  %7 = shl nsw i32 %6, 1
  %8 = icmp slt i32 %7, %1
  br i1 %8, label %5, label %9, !llvm.loop !10

9:                                                ; preds = %5, %2
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %3) #9
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @sortPass(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = ptrtoint ptr %1 to i64
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %1 to i64
  %8 = ptrtoint ptr %0 to i64
  %9 = ptrtoint ptr %1 to i64
  %10 = ptrtoint ptr %0 to i64
  %11 = ptrtoint ptr %1 to i64
  %12 = ptrtoint ptr %0 to i64
  %13 = ptrtoint ptr %1 to i64
  %14 = ptrtoint ptr %0 to i64
  %15 = ptrtoint ptr %1 to i64
  %16 = icmp slt i32 %2, %3
  br i1 %16, label %17, label %232

17:                                               ; preds = %4
  %18 = icmp sgt i32 %2, 0
  br i1 %18, label %19, label %32

19:                                               ; preds = %17
  %20 = getelementptr i8, ptr %0, i64 4
  %21 = getelementptr i8, ptr %1, i64 4
  %22 = getelementptr i8, ptr %0, i64 8
  %23 = getelementptr i8, ptr %1, i64 8
  %24 = getelementptr i8, ptr %0, i64 12
  %25 = getelementptr i8, ptr %1, i64 12
  %26 = getelementptr i8, ptr %0, i64 4
  %27 = getelementptr i8, ptr %1, i64 4
  %28 = getelementptr i8, ptr %0, i64 8
  %29 = getelementptr i8, ptr %1, i64 8
  %30 = getelementptr i8, ptr %0, i64 12
  %31 = getelementptr i8, ptr %1, i64 12
  br label %41

32:                                               ; preds = %17
  %33 = sub i64 %13, %12
  %34 = icmp ult i64 %33, 32
  %35 = getelementptr i8, ptr %0, i64 4
  %36 = getelementptr i8, ptr %1, i64 4
  %37 = getelementptr i8, ptr %0, i64 8
  %38 = getelementptr i8, ptr %1, i64 8
  %39 = getelementptr i8, ptr %0, i64 12
  %40 = getelementptr i8, ptr %1, i64 12
  br label %277

41:                                               ; preds = %19, %229
  %42 = phi i32 [ %230, %229 ], [ %2, %19 ]
  %43 = phi i32 [ %45, %229 ], [ 0, %19 ]
  %44 = add i32 %42, %2
  %45 = tail call i32 @llvm.smin.i32(i32 %44, i32 %3)
  %46 = sext i32 %43 to i64
  br label %47

47:                                               ; preds = %47, %41
  %48 = phi i64 [ %46, %41 ], [ %65, %47 ]
  %49 = phi i32 [ %42, %41 ], [ %63, %47 ]
  %50 = phi i32 [ %43, %41 ], [ %60, %47 ]
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i32, ptr %0, i64 %51
  %53 = load i32, ptr %52, align 4
  %54 = sext i32 %49 to i64
  %55 = getelementptr inbounds i32, ptr %0, i64 %54
  %56 = load i32, ptr %55, align 4
  %57 = icmp sle i32 %53, %56
  %58 = tail call i32 @llvm.smin.i32(i32 %53, i32 %56)
  %59 = zext i1 %57 to i32
  %60 = add nsw i32 %50, %59
  %61 = xor i1 %57, true
  %62 = zext i1 %61 to i32
  %63 = add i32 %49, %62
  %64 = getelementptr inbounds i32, ptr %1, i64 %48
  store i32 %58, ptr %64, align 4
  %65 = add i64 %48, 1
  %66 = icmp slt i32 %60, %42
  %67 = icmp slt i32 %63, %45
  %68 = and i1 %66, %67
  br i1 %68, label %47, label %69, !llvm.loop !12

69:                                               ; preds = %47
  br i1 %66, label %70, label %149

70:                                               ; preds = %69
  %71 = shl i64 %65, 32
  %72 = ashr exact i64 %71, 32
  %73 = sext i32 %60 to i64
  %74 = xor i32 %50, -1
  %75 = add i32 %42, %74
  %76 = sext i1 %57 to i32
  %77 = add i32 %75, %76
  %78 = zext i32 %77 to i64
  %79 = add nuw nsw i64 %78, 1
  %80 = icmp ult i32 %77, 7
  br i1 %80, label %106, label %81

81:                                               ; preds = %70
  %82 = ashr exact i64 %71, 30
  %83 = shl nsw i64 %73, 2
  %84 = add i64 %82, %9
  %85 = add i64 %83, %8
  %86 = sub i64 %84, %85
  %87 = icmp ult i64 %86, 32
  br i1 %87, label %106, label %88

88:                                               ; preds = %81
  %89 = and i64 %79, 8589934584
  %90 = add nsw i64 %89, %73
  %91 = add nsw i64 %72, %89
  %92 = getelementptr i32, ptr %0, i64 %73
  %93 = getelementptr i32, ptr %1, i64 %72
  br label %94

94:                                               ; preds = %94, %88
  %95 = phi i64 [ 0, %88 ], [ %102, %94 ]
  %96 = getelementptr i32, ptr %92, i64 %95
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %98 = load <4 x i32>, ptr %96, align 4
  %99 = load <4 x i32>, ptr %97, align 4
  %100 = getelementptr i32, ptr %93, i64 %95
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  store <4 x i32> %98, ptr %100, align 4
  store <4 x i32> %99, ptr %101, align 4
  %102 = add nuw i64 %95, 8
  %103 = icmp eq i64 %102, %89
  br i1 %103, label %104, label %94, !llvm.loop !13

104:                                              ; preds = %94
  %105 = icmp eq i64 %79, %89
  br i1 %105, label %149, label %106

106:                                              ; preds = %81, %70, %104
  %107 = phi i64 [ %73, %81 ], [ %73, %70 ], [ %90, %104 ]
  %108 = phi i64 [ %72, %81 ], [ %72, %70 ], [ %91, %104 ]
  %109 = trunc i64 %107 to i32
  %110 = sub i32 %42, %109
  %111 = and i32 %110, 3
  %112 = icmp eq i32 %111, 0
  br i1 %112, label %124, label %113

113:                                              ; preds = %106, %113
  %114 = phi i64 [ %117, %113 ], [ %107, %106 ]
  %115 = phi i64 [ %120, %113 ], [ %108, %106 ]
  %116 = phi i32 [ %122, %113 ], [ 0, %106 ]
  %117 = add nsw i64 %114, 1
  %118 = getelementptr inbounds i32, ptr %0, i64 %114
  %119 = load i32, ptr %118, align 4
  %120 = add nsw i64 %115, 1
  %121 = getelementptr inbounds i32, ptr %1, i64 %115
  store i32 %119, ptr %121, align 4
  %122 = add i32 %116, 1
  %123 = icmp eq i32 %122, %111
  br i1 %123, label %124, label %113, !llvm.loop !16

124:                                              ; preds = %113, %106
  %125 = phi i64 [ poison, %106 ], [ %120, %113 ]
  %126 = phi i64 [ %107, %106 ], [ %117, %113 ]
  %127 = phi i64 [ %108, %106 ], [ %120, %113 ]
  %128 = sub i32 %109, %42
  %129 = icmp ugt i32 %128, -4
  br i1 %129, label %149, label %130

130:                                              ; preds = %124, %130
  %131 = phi i64 [ %142, %130 ], [ %126, %124 ]
  %132 = phi i64 [ %145, %130 ], [ %127, %124 ]
  %133 = getelementptr inbounds i32, ptr %0, i64 %131
  %134 = load i32, ptr %133, align 4
  %135 = getelementptr inbounds i32, ptr %1, i64 %132
  store i32 %134, ptr %135, align 4
  %136 = getelementptr i32, ptr %20, i64 %131
  %137 = load i32, ptr %136, align 4
  %138 = getelementptr i32, ptr %21, i64 %132
  store i32 %137, ptr %138, align 4
  %139 = getelementptr i32, ptr %22, i64 %131
  %140 = load i32, ptr %139, align 4
  %141 = getelementptr i32, ptr %23, i64 %132
  store i32 %140, ptr %141, align 4
  %142 = add nsw i64 %131, 4
  %143 = getelementptr i32, ptr %24, i64 %131
  %144 = load i32, ptr %143, align 4
  %145 = add nsw i64 %132, 4
  %146 = getelementptr i32, ptr %25, i64 %132
  store i32 %144, ptr %146, align 4
  %147 = trunc i64 %142 to i32
  %148 = icmp eq i32 %42, %147
  br i1 %148, label %149, label %130, !llvm.loop !18

149:                                              ; preds = %124, %130, %104, %69
  %150 = phi i64 [ %65, %69 ], [ %91, %104 ], [ %125, %124 ], [ %145, %130 ]
  br i1 %67, label %151, label %229

151:                                              ; preds = %149
  %152 = shl i64 %150, 32
  %153 = ashr exact i64 %152, 32
  %154 = sext i32 %63 to i64
  %155 = sub i32 %45, %49
  %156 = zext i1 %57 to i32
  %157 = add i32 %155, %156
  %158 = add i32 %157, -2
  %159 = zext i32 %158 to i64
  %160 = add nuw nsw i64 %159, 1
  %161 = icmp ult i32 %158, 7
  br i1 %161, label %187, label %162

162:                                              ; preds = %151
  %163 = ashr exact i64 %152, 30
  %164 = shl nsw i64 %154, 2
  %165 = add i64 %163, %11
  %166 = add i64 %164, %10
  %167 = sub i64 %165, %166
  %168 = icmp ult i64 %167, 32
  br i1 %168, label %187, label %169

169:                                              ; preds = %162
  %170 = and i64 %160, 8589934584
  %171 = add nsw i64 %170, %154
  %172 = add nsw i64 %153, %170
  %173 = getelementptr i32, ptr %0, i64 %154
  %174 = getelementptr i32, ptr %1, i64 %153
  br label %175

175:                                              ; preds = %175, %169
  %176 = phi i64 [ 0, %169 ], [ %183, %175 ]
  %177 = getelementptr i32, ptr %173, i64 %176
  %178 = getelementptr inbounds nuw i8, ptr %177, i64 16
  %179 = load <4 x i32>, ptr %177, align 4
  %180 = load <4 x i32>, ptr %178, align 4
  %181 = getelementptr i32, ptr %174, i64 %176
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 16
  store <4 x i32> %179, ptr %181, align 4
  store <4 x i32> %180, ptr %182, align 4
  %183 = add nuw i64 %176, 8
  %184 = icmp eq i64 %183, %170
  br i1 %184, label %185, label %175, !llvm.loop !19

185:                                              ; preds = %175
  %186 = icmp eq i64 %160, %170
  br i1 %186, label %229, label %187

187:                                              ; preds = %162, %151, %185
  %188 = phi i64 [ %154, %162 ], [ %154, %151 ], [ %171, %185 ]
  %189 = phi i64 [ %153, %162 ], [ %153, %151 ], [ %172, %185 ]
  %190 = trunc i64 %188 to i32
  %191 = sub i32 %45, %190
  %192 = and i32 %191, 3
  %193 = icmp eq i32 %192, 0
  br i1 %193, label %205, label %194

194:                                              ; preds = %187, %194
  %195 = phi i64 [ %198, %194 ], [ %188, %187 ]
  %196 = phi i64 [ %201, %194 ], [ %189, %187 ]
  %197 = phi i32 [ %203, %194 ], [ 0, %187 ]
  %198 = add nsw i64 %195, 1
  %199 = getelementptr inbounds i32, ptr %0, i64 %195
  %200 = load i32, ptr %199, align 4
  %201 = add nsw i64 %196, 1
  %202 = getelementptr inbounds i32, ptr %1, i64 %196
  store i32 %200, ptr %202, align 4
  %203 = add i32 %197, 1
  %204 = icmp eq i32 %203, %192
  br i1 %204, label %205, label %194, !llvm.loop !20

205:                                              ; preds = %194, %187
  %206 = phi i64 [ %188, %187 ], [ %198, %194 ]
  %207 = phi i64 [ %189, %187 ], [ %201, %194 ]
  %208 = sub i32 %190, %45
  %209 = icmp ugt i32 %208, -4
  br i1 %209, label %229, label %210

210:                                              ; preds = %205, %210
  %211 = phi i64 [ %222, %210 ], [ %206, %205 ]
  %212 = phi i64 [ %225, %210 ], [ %207, %205 ]
  %213 = getelementptr inbounds i32, ptr %0, i64 %211
  %214 = load i32, ptr %213, align 4
  %215 = getelementptr inbounds i32, ptr %1, i64 %212
  store i32 %214, ptr %215, align 4
  %216 = getelementptr i32, ptr %26, i64 %211
  %217 = load i32, ptr %216, align 4
  %218 = getelementptr i32, ptr %27, i64 %212
  store i32 %217, ptr %218, align 4
  %219 = getelementptr i32, ptr %28, i64 %211
  %220 = load i32, ptr %219, align 4
  %221 = getelementptr i32, ptr %29, i64 %212
  store i32 %220, ptr %221, align 4
  %222 = add nsw i64 %211, 4
  %223 = getelementptr i32, ptr %30, i64 %211
  %224 = load i32, ptr %223, align 4
  %225 = add nsw i64 %212, 4
  %226 = getelementptr i32, ptr %31, i64 %212
  store i32 %224, ptr %226, align 4
  %227 = trunc i64 %222 to i32
  %228 = icmp eq i32 %45, %227
  br i1 %228, label %229, label %210, !llvm.loop !21

229:                                              ; preds = %205, %210, %185, %149
  %230 = add nsw i32 %45, %2
  %231 = icmp slt i32 %230, %3
  br i1 %231, label %41, label %232, !llvm.loop !22

232:                                              ; preds = %424, %229, %4
  %233 = phi i32 [ 0, %4 ], [ %45, %229 ], [ %281, %424 ]
  %234 = icmp slt i32 %233, %3
  br i1 %234, label %235, label %446

235:                                              ; preds = %232
  %236 = sext i32 %233 to i64
  %237 = sext i32 %3 to i64
  %238 = sub nsw i64 %237, %236
  %239 = icmp ult i64 %238, 8
  %240 = sub i64 %7, %6
  %241 = icmp ult i64 %240, 32
  %242 = or i1 %239, %241
  br i1 %242, label %259, label %243

243:                                              ; preds = %235
  %244 = and i64 %238, -8
  %245 = add nsw i64 %244, %236
  br label %246

246:                                              ; preds = %246, %243
  %247 = phi i64 [ 0, %243 ], [ %255, %246 ]
  %248 = add i64 %247, %236
  %249 = getelementptr inbounds i32, ptr %0, i64 %248
  %250 = getelementptr inbounds nuw i8, ptr %249, i64 16
  %251 = load <4 x i32>, ptr %249, align 4
  %252 = load <4 x i32>, ptr %250, align 4
  %253 = getelementptr inbounds i32, ptr %1, i64 %248
  %254 = getelementptr inbounds nuw i8, ptr %253, i64 16
  store <4 x i32> %251, ptr %253, align 4
  store <4 x i32> %252, ptr %254, align 4
  %255 = add nuw i64 %247, 8
  %256 = icmp eq i64 %255, %244
  br i1 %256, label %257, label %246, !llvm.loop !23

257:                                              ; preds = %246
  %258 = icmp eq i64 %238, %244
  br i1 %258, label %446, label %259

259:                                              ; preds = %235, %257
  %260 = phi i64 [ %236, %235 ], [ %245, %257 ]
  %261 = sub nsw i64 %237, %260
  %262 = and i64 %261, 3
  %263 = icmp eq i64 %262, 0
  br i1 %263, label %273, label %264

264:                                              ; preds = %259, %264
  %265 = phi i64 [ %270, %264 ], [ %260, %259 ]
  %266 = phi i64 [ %271, %264 ], [ 0, %259 ]
  %267 = getelementptr inbounds i32, ptr %0, i64 %265
  %268 = load i32, ptr %267, align 4
  %269 = getelementptr inbounds i32, ptr %1, i64 %265
  store i32 %268, ptr %269, align 4
  %270 = add nsw i64 %265, 1
  %271 = add i64 %266, 1
  %272 = icmp eq i64 %271, %262
  br i1 %272, label %273, label %264, !llvm.loop !24

273:                                              ; preds = %264, %259
  %274 = phi i64 [ %260, %259 ], [ %270, %264 ]
  %275 = sub nsw i64 %260, %237
  %276 = icmp ugt i64 %275, -4
  br i1 %276, label %446, label %427

277:                                              ; preds = %32, %424
  %278 = phi i32 [ %425, %424 ], [ %2, %32 ]
  %279 = phi i32 [ %281, %424 ], [ 0, %32 ]
  %280 = add i32 %278, %2
  %281 = tail call i32 @llvm.smin.i32(i32 %280, i32 %3)
  %282 = icmp slt i32 %279, %278
  br i1 %282, label %283, label %326

283:                                              ; preds = %277
  %284 = sext i32 %279 to i64
  %285 = xor i32 %279, -1
  %286 = add i32 %278, %285
  %287 = zext i32 %286 to i64
  %288 = add nuw nsw i64 %287, 1
  %289 = icmp ult i32 %286, 7
  %290 = or i1 %289, %34
  br i1 %290, label %307, label %291

291:                                              ; preds = %283
  %292 = and i64 %288, 8589934584
  %293 = add nsw i64 %292, %284
  br label %294

294:                                              ; preds = %294, %291
  %295 = phi i64 [ 0, %291 ], [ %303, %294 ]
  %296 = add i64 %295, %284
  %297 = getelementptr inbounds i32, ptr %0, i64 %296
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 16
  %299 = load <4 x i32>, ptr %297, align 4
  %300 = load <4 x i32>, ptr %298, align 4
  %301 = getelementptr inbounds i32, ptr %1, i64 %296
  %302 = getelementptr inbounds nuw i8, ptr %301, i64 16
  store <4 x i32> %299, ptr %301, align 4
  store <4 x i32> %300, ptr %302, align 4
  %303 = add nuw i64 %295, 8
  %304 = icmp eq i64 %303, %292
  br i1 %304, label %305, label %294, !llvm.loop !25

305:                                              ; preds = %294
  %306 = icmp eq i64 %288, %292
  br i1 %306, label %326, label %307

307:                                              ; preds = %283, %305
  %308 = phi i64 [ %284, %283 ], [ %293, %305 ]
  %309 = trunc i64 %308 to i32
  %310 = sub i32 %278, %309
  %311 = and i32 %310, 3
  %312 = icmp eq i32 %311, 0
  br i1 %312, label %322, label %313

313:                                              ; preds = %307, %313
  %314 = phi i64 [ %316, %313 ], [ %308, %307 ]
  %315 = phi i32 [ %320, %313 ], [ 0, %307 ]
  %316 = add nsw i64 %314, 1
  %317 = getelementptr inbounds i32, ptr %0, i64 %314
  %318 = load i32, ptr %317, align 4
  %319 = getelementptr inbounds i32, ptr %1, i64 %314
  store i32 %318, ptr %319, align 4
  %320 = add i32 %315, 1
  %321 = icmp eq i32 %320, %311
  br i1 %321, label %322, label %313, !llvm.loop !26

322:                                              ; preds = %313, %307
  %323 = phi i64 [ %308, %307 ], [ %316, %313 ]
  %324 = sub i32 %309, %278
  %325 = icmp ugt i32 %324, -4
  br i1 %325, label %326, label %385

326:                                              ; preds = %322, %385, %305, %277
  %327 = phi i32 [ %279, %277 ], [ %278, %305 ], [ %278, %385 ], [ %278, %322 ]
  %328 = icmp slt i32 %278, %281
  br i1 %328, label %329, label %424

329:                                              ; preds = %326
  %330 = sext i32 %327 to i64
  %331 = sext i32 %278 to i64
  %332 = xor i32 %278, -1
  %333 = add i32 %281, %332
  %334 = zext i32 %333 to i64
  %335 = add nuw nsw i64 %334, 1
  %336 = icmp ult i32 %333, 7
  br i1 %336, label %362, label %337

337:                                              ; preds = %329
  %338 = shl nsw i64 %330, 2
  %339 = shl nsw i64 %331, 2
  %340 = add i64 %338, %15
  %341 = add i64 %339, %14
  %342 = sub i64 %340, %341
  %343 = icmp ult i64 %342, 32
  br i1 %343, label %362, label %344

344:                                              ; preds = %337
  %345 = and i64 %335, 8589934584
  %346 = add nsw i64 %345, %331
  %347 = add nsw i64 %345, %330
  %348 = getelementptr i32, ptr %0, i64 %331
  %349 = getelementptr i32, ptr %1, i64 %330
  br label %350

350:                                              ; preds = %350, %344
  %351 = phi i64 [ 0, %344 ], [ %358, %350 ]
  %352 = getelementptr i32, ptr %348, i64 %351
  %353 = getelementptr inbounds nuw i8, ptr %352, i64 16
  %354 = load <4 x i32>, ptr %352, align 4
  %355 = load <4 x i32>, ptr %353, align 4
  %356 = getelementptr i32, ptr %349, i64 %351
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 16
  store <4 x i32> %354, ptr %356, align 4
  store <4 x i32> %355, ptr %357, align 4
  %358 = add nuw i64 %351, 8
  %359 = icmp eq i64 %358, %345
  br i1 %359, label %360, label %350, !llvm.loop !27

360:                                              ; preds = %350
  %361 = icmp eq i64 %335, %345
  br i1 %361, label %424, label %362

362:                                              ; preds = %337, %329, %360
  %363 = phi i64 [ %331, %337 ], [ %331, %329 ], [ %346, %360 ]
  %364 = phi i64 [ %330, %337 ], [ %330, %329 ], [ %347, %360 ]
  %365 = trunc i64 %363 to i32
  %366 = sub i32 %281, %365
  %367 = and i32 %366, 3
  %368 = icmp eq i32 %367, 0
  br i1 %368, label %380, label %369

369:                                              ; preds = %362, %369
  %370 = phi i64 [ %373, %369 ], [ %363, %362 ]
  %371 = phi i64 [ %376, %369 ], [ %364, %362 ]
  %372 = phi i32 [ %378, %369 ], [ 0, %362 ]
  %373 = add nsw i64 %370, 1
  %374 = getelementptr inbounds i32, ptr %0, i64 %370
  %375 = load i32, ptr %374, align 4
  %376 = add nsw i64 %371, 1
  %377 = getelementptr inbounds i32, ptr %1, i64 %371
  store i32 %375, ptr %377, align 4
  %378 = add i32 %372, 1
  %379 = icmp eq i32 %378, %367
  br i1 %379, label %380, label %369, !llvm.loop !28

380:                                              ; preds = %369, %362
  %381 = phi i64 [ %363, %362 ], [ %373, %369 ]
  %382 = phi i64 [ %364, %362 ], [ %376, %369 ]
  %383 = sub i32 %365, %281
  %384 = icmp ugt i32 %383, -4
  br i1 %384, label %424, label %405

385:                                              ; preds = %322, %385
  %386 = phi i64 [ %399, %385 ], [ %323, %322 ]
  %387 = add nsw i64 %386, 1
  %388 = getelementptr inbounds i32, ptr %0, i64 %386
  %389 = load i32, ptr %388, align 4
  %390 = getelementptr inbounds i32, ptr %1, i64 %386
  store i32 %389, ptr %390, align 4
  %391 = add nsw i64 %386, 2
  %392 = getelementptr inbounds i32, ptr %0, i64 %387
  %393 = load i32, ptr %392, align 4
  %394 = getelementptr inbounds i32, ptr %1, i64 %387
  store i32 %393, ptr %394, align 4
  %395 = add nsw i64 %386, 3
  %396 = getelementptr inbounds i32, ptr %0, i64 %391
  %397 = load i32, ptr %396, align 4
  %398 = getelementptr inbounds i32, ptr %1, i64 %391
  store i32 %397, ptr %398, align 4
  %399 = add nsw i64 %386, 4
  %400 = getelementptr inbounds i32, ptr %0, i64 %395
  %401 = load i32, ptr %400, align 4
  %402 = getelementptr inbounds i32, ptr %1, i64 %395
  store i32 %401, ptr %402, align 4
  %403 = trunc i64 %399 to i32
  %404 = icmp eq i32 %278, %403
  br i1 %404, label %326, label %385, !llvm.loop !29

405:                                              ; preds = %380, %405
  %406 = phi i64 [ %417, %405 ], [ %381, %380 ]
  %407 = phi i64 [ %420, %405 ], [ %382, %380 ]
  %408 = getelementptr inbounds i32, ptr %0, i64 %406
  %409 = load i32, ptr %408, align 4
  %410 = getelementptr inbounds i32, ptr %1, i64 %407
  store i32 %409, ptr %410, align 4
  %411 = getelementptr i32, ptr %35, i64 %406
  %412 = load i32, ptr %411, align 4
  %413 = getelementptr i32, ptr %36, i64 %407
  store i32 %412, ptr %413, align 4
  %414 = getelementptr i32, ptr %37, i64 %406
  %415 = load i32, ptr %414, align 4
  %416 = getelementptr i32, ptr %38, i64 %407
  store i32 %415, ptr %416, align 4
  %417 = add nsw i64 %406, 4
  %418 = getelementptr i32, ptr %39, i64 %406
  %419 = load i32, ptr %418, align 4
  %420 = add nsw i64 %407, 4
  %421 = getelementptr i32, ptr %40, i64 %407
  store i32 %419, ptr %421, align 4
  %422 = trunc i64 %417 to i32
  %423 = icmp eq i32 %281, %422
  br i1 %423, label %424, label %405, !llvm.loop !30

424:                                              ; preds = %380, %405, %360, %326
  %425 = add nsw i32 %281, %2
  %426 = icmp slt i32 %425, %3
  br i1 %426, label %277, label %232, !llvm.loop !22

427:                                              ; preds = %273, %427
  %428 = phi i64 [ %444, %427 ], [ %274, %273 ]
  %429 = getelementptr inbounds i32, ptr %0, i64 %428
  %430 = load i32, ptr %429, align 4
  %431 = getelementptr inbounds i32, ptr %1, i64 %428
  store i32 %430, ptr %431, align 4
  %432 = add nsw i64 %428, 1
  %433 = getelementptr inbounds i32, ptr %0, i64 %432
  %434 = load i32, ptr %433, align 4
  %435 = getelementptr inbounds i32, ptr %1, i64 %432
  store i32 %434, ptr %435, align 4
  %436 = add nsw i64 %428, 2
  %437 = getelementptr inbounds i32, ptr %0, i64 %436
  %438 = load i32, ptr %437, align 4
  %439 = getelementptr inbounds i32, ptr %1, i64 %436
  store i32 %438, ptr %439, align 4
  %440 = add nsw i64 %428, 3
  %441 = getelementptr inbounds i32, ptr %0, i64 %440
  %442 = load i32, ptr %441, align 4
  %443 = getelementptr inbounds i32, ptr %1, i64 %440
  store i32 %442, ptr %443, align 4
  %444 = add nsw i64 %428, 4
  %445 = icmp eq i64 %444, %237
  br i1 %445, label %446, label %427, !llvm.loop !31

446:                                              ; preds = %273, %427, %257, %232
  %447 = icmp sgt i32 %3, 0
  br i1 %447, label %448, label %504

448:                                              ; preds = %446
  %449 = zext nneg i32 %3 to i64
  %450 = icmp ult i32 %3, 8
  %451 = sub i64 %6, %5
  %452 = icmp ult i64 %451, 32
  %453 = or i1 %450, %452
  br i1 %453, label %468, label %454

454:                                              ; preds = %448
  %455 = and i64 %449, 2147483640
  br label %456

456:                                              ; preds = %456, %454
  %457 = phi i64 [ 0, %454 ], [ %464, %456 ]
  %458 = getelementptr inbounds nuw i32, ptr %1, i64 %457
  %459 = getelementptr inbounds nuw i8, ptr %458, i64 16
  %460 = load <4 x i32>, ptr %458, align 4
  %461 = load <4 x i32>, ptr %459, align 4
  %462 = getelementptr inbounds nuw i32, ptr %0, i64 %457
  %463 = getelementptr inbounds nuw i8, ptr %462, i64 16
  store <4 x i32> %460, ptr %462, align 4
  store <4 x i32> %461, ptr %463, align 4
  %464 = add nuw i64 %457, 8
  %465 = icmp eq i64 %464, %455
  br i1 %465, label %466, label %456, !llvm.loop !32

466:                                              ; preds = %456
  %467 = icmp eq i64 %455, %449
  br i1 %467, label %504, label %468

468:                                              ; preds = %448, %466
  %469 = phi i64 [ 0, %448 ], [ %455, %466 ]
  %470 = and i64 %449, 3
  %471 = icmp eq i64 %470, 0
  br i1 %471, label %481, label %472

472:                                              ; preds = %468, %472
  %473 = phi i64 [ %478, %472 ], [ %469, %468 ]
  %474 = phi i64 [ %479, %472 ], [ 0, %468 ]
  %475 = getelementptr inbounds nuw i32, ptr %1, i64 %473
  %476 = load i32, ptr %475, align 4
  %477 = getelementptr inbounds nuw i32, ptr %0, i64 %473
  store i32 %476, ptr %477, align 4
  %478 = add nuw nsw i64 %473, 1
  %479 = add i64 %474, 1
  %480 = icmp eq i64 %479, %470
  br i1 %480, label %481, label %472, !llvm.loop !33

481:                                              ; preds = %472, %468
  %482 = phi i64 [ %469, %468 ], [ %478, %472 ]
  %483 = sub nsw i64 %469, %449
  %484 = icmp ugt i64 %483, -4
  br i1 %484, label %504, label %485

485:                                              ; preds = %481, %485
  %486 = phi i64 [ %502, %485 ], [ %482, %481 ]
  %487 = getelementptr inbounds nuw i32, ptr %1, i64 %486
  %488 = load i32, ptr %487, align 4
  %489 = getelementptr inbounds nuw i32, ptr %0, i64 %486
  store i32 %488, ptr %489, align 4
  %490 = add nuw nsw i64 %486, 1
  %491 = getelementptr inbounds nuw i32, ptr %1, i64 %490
  %492 = load i32, ptr %491, align 4
  %493 = getelementptr inbounds nuw i32, ptr %0, i64 %490
  store i32 %492, ptr %493, align 4
  %494 = add nuw nsw i64 %486, 2
  %495 = getelementptr inbounds nuw i32, ptr %1, i64 %494
  %496 = load i32, ptr %495, align 4
  %497 = getelementptr inbounds nuw i32, ptr %0, i64 %494
  store i32 %496, ptr %497, align 4
  %498 = add nuw nsw i64 %486, 3
  %499 = getelementptr inbounds nuw i32, ptr %1, i64 %498
  %500 = load i32, ptr %499, align 4
  %501 = getelementptr inbounds nuw i32, ptr %0, i64 %498
  store i32 %500, ptr %501, align 4
  %502 = add nuw nsw i64 %486, 4
  %503 = icmp eq i64 %502, %449
  br i1 %503, label %504, label %485, !llvm.loop !34

504:                                              ; preds = %481, %485, %466, %446
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @merge(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #3 {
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
  br i1 %53, label %54, label %44, !llvm.loop !35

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
  br i1 %75, label %76, label %65, !llvm.loop !36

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
  br i1 %109, label %88, label %16, !llvm.loop !12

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
  br i1 %146, label %147, label %137, !llvm.loop !37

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
  br i1 %168, label %169, label %158, !llvm.loop !38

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
  br i1 %198, label %110, label %180, !llvm.loop !39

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
  br i1 %217, label %218, label %199, !llvm.loop !40

218:                                              ; preds = %169, %199, %147, %113
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @copy(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = icmp sgt i32 %2, 0
  br i1 %4, label %5, label %63

5:                                                ; preds = %3
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %1 to i64
  %8 = zext nneg i32 %2 to i64
  %9 = icmp ult i32 %2, 8
  %10 = sub i64 %6, %7
  %11 = icmp ult i64 %10, 32
  %12 = or i1 %9, %11
  br i1 %12, label %27, label %13

13:                                               ; preds = %5
  %14 = and i64 %8, 2147483640
  br label %15

15:                                               ; preds = %15, %13
  %16 = phi i64 [ 0, %13 ], [ %23, %15 ]
  %17 = getelementptr inbounds nuw i32, ptr %1, i64 %16
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load <4 x i32>, ptr %17, align 4
  %20 = load <4 x i32>, ptr %18, align 4
  %21 = getelementptr inbounds nuw i32, ptr %0, i64 %16
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  store <4 x i32> %19, ptr %21, align 4
  store <4 x i32> %20, ptr %22, align 4
  %23 = add nuw i64 %16, 8
  %24 = icmp eq i64 %23, %14
  br i1 %24, label %25, label %15, !llvm.loop !41

25:                                               ; preds = %15
  %26 = icmp eq i64 %14, %8
  br i1 %26, label %63, label %27

27:                                               ; preds = %5, %25
  %28 = phi i64 [ 0, %5 ], [ %14, %25 ]
  %29 = and i64 %8, 3
  %30 = icmp eq i64 %29, 0
  br i1 %30, label %40, label %31

31:                                               ; preds = %27, %31
  %32 = phi i64 [ %37, %31 ], [ %28, %27 ]
  %33 = phi i64 [ %38, %31 ], [ 0, %27 ]
  %34 = getelementptr inbounds nuw i32, ptr %1, i64 %32
  %35 = load i32, ptr %34, align 4
  %36 = getelementptr inbounds nuw i32, ptr %0, i64 %32
  store i32 %35, ptr %36, align 4
  %37 = add nuw nsw i64 %32, 1
  %38 = add i64 %33, 1
  %39 = icmp eq i64 %38, %29
  br i1 %39, label %40, label %31, !llvm.loop !42

40:                                               ; preds = %31, %27
  %41 = phi i64 [ %28, %27 ], [ %37, %31 ]
  %42 = sub nsw i64 %28, %8
  %43 = icmp ugt i64 %42, -4
  br i1 %43, label %63, label %44

44:                                               ; preds = %40, %44
  %45 = phi i64 [ %61, %44 ], [ %41, %40 ]
  %46 = getelementptr inbounds nuw i32, ptr %1, i64 %45
  %47 = load i32, ptr %46, align 4
  %48 = getelementptr inbounds nuw i32, ptr %0, i64 %45
  store i32 %47, ptr %48, align 4
  %49 = add nuw nsw i64 %45, 1
  %50 = getelementptr inbounds nuw i32, ptr %1, i64 %49
  %51 = load i32, ptr %50, align 4
  %52 = getelementptr inbounds nuw i32, ptr %0, i64 %49
  store i32 %51, ptr %52, align 4
  %53 = add nuw nsw i64 %45, 2
  %54 = getelementptr inbounds nuw i32, ptr %1, i64 %53
  %55 = load i32, ptr %54, align 4
  %56 = getelementptr inbounds nuw i32, ptr %0, i64 %53
  store i32 %55, ptr %56, align 4
  %57 = add nuw nsw i64 %45, 3
  %58 = getelementptr inbounds nuw i32, ptr %1, i64 %57
  %59 = load i32, ptr %58, align 4
  %60 = getelementptr inbounds nuw i32, ptr %0, i64 %57
  store i32 %59, ptr %60, align 4
  %61 = add nuw nsw i64 %45, 4
  %62 = icmp eq i64 %61, %8
  br i1 %62, label %63, label %44, !llvm.loop !43

63:                                               ; preds = %40, %44, %25, %3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #5 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #6

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #5 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #7

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #8

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merge-sort-iterative.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!13 = distinct !{!13, !9, !14, !15}
!14 = !{!"llvm.loop.isvectorized", i32 1}
!15 = !{!"llvm.loop.unroll.runtime.disable"}
!16 = distinct !{!16, !17}
!17 = !{!"llvm.loop.unroll.disable"}
!18 = distinct !{!18, !9, !14}
!19 = distinct !{!19, !9, !14, !15}
!20 = distinct !{!20, !17}
!21 = distinct !{!21, !9, !14}
!22 = distinct !{!22, !9}
!23 = distinct !{!23, !9, !14, !15}
!24 = distinct !{!24, !17}
!25 = distinct !{!25, !9, !14, !15}
!26 = distinct !{!26, !17}
!27 = distinct !{!27, !9, !14, !15}
!28 = distinct !{!28, !17}
!29 = distinct !{!29, !9, !14}
!30 = distinct !{!30, !9, !14}
!31 = distinct !{!31, !9, !14}
!32 = distinct !{!32, !9, !14, !15}
!33 = distinct !{!33, !17}
!34 = distinct !{!34, !9, !14}
!35 = distinct !{!35, !9, !14, !15}
!36 = distinct !{!36, !17}
!37 = distinct !{!37, !9, !14, !15}
!38 = distinct !{!38, !17}
!39 = distinct !{!39, !9, !14}
!40 = distinct !{!40, !9, !14}
!41 = distinct !{!41, !9, !14, !15}
!42 = distinct !{!42, !17}
!43 = distinct !{!43, !9, !14}
