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
  %8 = icmp slt i32 %2, %3
  br i1 %8, label %9, label %27

9:                                                ; preds = %4
  %10 = ptrtoint ptr %1 to i64
  %11 = ptrtoint ptr %0 to i64
  %12 = ptrtoint ptr %1 to i64
  %13 = ptrtoint ptr %0 to i64
  %14 = icmp sgt i32 %2, 0
  %15 = getelementptr i8, ptr %0, i64 4
  %16 = getelementptr i8, ptr %1, i64 4
  %17 = getelementptr i8, ptr %0, i64 8
  %18 = getelementptr i8, ptr %1, i64 8
  %19 = getelementptr i8, ptr %0, i64 12
  %20 = getelementptr i8, ptr %1, i64 12
  %21 = getelementptr i8, ptr %0, i64 4
  %22 = getelementptr i8, ptr %1, i64 4
  %23 = getelementptr i8, ptr %0, i64 8
  %24 = getelementptr i8, ptr %1, i64 8
  %25 = getelementptr i8, ptr %0, i64 12
  %26 = getelementptr i8, ptr %1, i64 12
  br label %72

27:                                               ; preds = %265, %4
  %28 = phi i32 [ 0, %4 ], [ %76, %265 ]
  %29 = icmp slt i32 %28, %3
  br i1 %29, label %30, label %287

30:                                               ; preds = %27
  %31 = sext i32 %28 to i64
  %32 = sext i32 %3 to i64
  %33 = sub nsw i64 %32, %31
  %34 = icmp ult i64 %33, 8
  %35 = sub i64 %7, %6
  %36 = icmp ult i64 %35, 32
  %37 = or i1 %34, %36
  br i1 %37, label %54, label %38

38:                                               ; preds = %30
  %39 = and i64 %33, -8
  %40 = add nsw i64 %39, %31
  br label %41

41:                                               ; preds = %41, %38
  %42 = phi i64 [ 0, %38 ], [ %50, %41 ]
  %43 = add i64 %42, %31
  %44 = getelementptr inbounds i32, ptr %0, i64 %43
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %46 = load <4 x i32>, ptr %44, align 4
  %47 = load <4 x i32>, ptr %45, align 4
  %48 = getelementptr inbounds i32, ptr %1, i64 %43
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 16
  store <4 x i32> %46, ptr %48, align 4
  store <4 x i32> %47, ptr %49, align 4
  %50 = add nuw i64 %42, 8
  %51 = icmp eq i64 %50, %39
  br i1 %51, label %52, label %41, !llvm.loop !12

52:                                               ; preds = %41
  %53 = icmp eq i64 %33, %39
  br i1 %53, label %287, label %54

54:                                               ; preds = %30, %52
  %55 = phi i64 [ %31, %30 ], [ %40, %52 ]
  %56 = sub nsw i64 %32, %55
  %57 = and i64 %56, 3
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %68, label %59

59:                                               ; preds = %54, %59
  %60 = phi i64 [ %65, %59 ], [ %55, %54 ]
  %61 = phi i64 [ %66, %59 ], [ 0, %54 ]
  %62 = getelementptr inbounds i32, ptr %0, i64 %60
  %63 = load i32, ptr %62, align 4
  %64 = getelementptr inbounds i32, ptr %1, i64 %60
  store i32 %63, ptr %64, align 4
  %65 = add nsw i64 %60, 1
  %66 = add i64 %61, 1
  %67 = icmp eq i64 %66, %57
  br i1 %67, label %68, label %59, !llvm.loop !15

68:                                               ; preds = %59, %54
  %69 = phi i64 [ %55, %54 ], [ %65, %59 ]
  %70 = sub nsw i64 %55, %32
  %71 = icmp ugt i64 %70, -4
  br i1 %71, label %287, label %268

72:                                               ; preds = %9, %265
  %73 = phi i32 [ %2, %9 ], [ %266, %265 ]
  %74 = phi i32 [ 0, %9 ], [ %76, %265 ]
  %75 = add i32 %73, %2
  %76 = tail call i32 @llvm.smin.i32(i32 %75, i32 %3)
  br i1 %14, label %77, label %81

77:                                               ; preds = %72
  %78 = sext i32 %74 to i64
  br label %143

79:                                               ; preds = %143
  %80 = trunc nsw i64 %161 to i32
  br label %81

81:                                               ; preds = %79, %72
  %82 = phi i32 [ %74, %72 ], [ %156, %79 ]
  %83 = phi i32 [ %73, %72 ], [ %159, %79 ]
  %84 = phi i32 [ %74, %72 ], [ %80, %79 ]
  %85 = icmp slt i32 %82, %73
  br i1 %85, label %86, label %168

86:                                               ; preds = %81
  %87 = sext i32 %84 to i64
  %88 = sext i32 %82 to i64
  %89 = xor i32 %82, -1
  %90 = add i32 %73, %89
  %91 = zext i32 %90 to i64
  %92 = add nuw nsw i64 %91, 1
  %93 = icmp ult i32 %90, 7
  br i1 %93, label %119, label %94

94:                                               ; preds = %86
  %95 = shl nsw i64 %87, 2
  %96 = shl nsw i64 %88, 2
  %97 = add i64 %95, %12
  %98 = add i64 %96, %13
  %99 = sub i64 %97, %98
  %100 = icmp ult i64 %99, 32
  br i1 %100, label %119, label %101

101:                                              ; preds = %94
  %102 = and i64 %92, 8589934584
  %103 = add nsw i64 %102, %88
  %104 = add nsw i64 %102, %87
  %105 = getelementptr i32, ptr %0, i64 %88
  %106 = getelementptr i32, ptr %1, i64 %87
  br label %107

107:                                              ; preds = %107, %101
  %108 = phi i64 [ 0, %101 ], [ %115, %107 ]
  %109 = getelementptr i32, ptr %105, i64 %108
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %111 = load <4 x i32>, ptr %109, align 4
  %112 = load <4 x i32>, ptr %110, align 4
  %113 = getelementptr i32, ptr %106, i64 %108
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 16
  store <4 x i32> %111, ptr %113, align 4
  store <4 x i32> %112, ptr %114, align 4
  %115 = add nuw i64 %108, 8
  %116 = icmp eq i64 %115, %102
  br i1 %116, label %117, label %107, !llvm.loop !17

117:                                              ; preds = %107
  %118 = icmp eq i64 %92, %102
  br i1 %118, label %165, label %119

119:                                              ; preds = %94, %86, %117
  %120 = phi i64 [ %88, %94 ], [ %88, %86 ], [ %103, %117 ]
  %121 = phi i64 [ %87, %94 ], [ %87, %86 ], [ %104, %117 ]
  %122 = trunc i64 %120 to i32
  %123 = sub i32 %73, %122
  %124 = and i32 %123, 3
  %125 = icmp eq i32 %124, 0
  br i1 %125, label %137, label %126

126:                                              ; preds = %119, %126
  %127 = phi i64 [ %130, %126 ], [ %120, %119 ]
  %128 = phi i64 [ %133, %126 ], [ %121, %119 ]
  %129 = phi i32 [ %135, %126 ], [ 0, %119 ]
  %130 = add nsw i64 %127, 1
  %131 = getelementptr inbounds i32, ptr %0, i64 %127
  %132 = load i32, ptr %131, align 4
  %133 = add nsw i64 %128, 1
  %134 = getelementptr inbounds i32, ptr %1, i64 %128
  store i32 %132, ptr %134, align 4
  %135 = add i32 %129, 1
  %136 = icmp eq i32 %135, %124
  br i1 %136, label %137, label %126, !llvm.loop !18

137:                                              ; preds = %126, %119
  %138 = phi i64 [ poison, %119 ], [ %133, %126 ]
  %139 = phi i64 [ %120, %119 ], [ %130, %126 ]
  %140 = phi i64 [ %121, %119 ], [ %133, %126 ]
  %141 = sub i32 %122, %73
  %142 = icmp ugt i32 %141, -4
  br i1 %142, label %165, label %227

143:                                              ; preds = %143, %77
  %144 = phi i64 [ %78, %77 ], [ %161, %143 ]
  %145 = phi i32 [ %73, %77 ], [ %159, %143 ]
  %146 = phi i32 [ %74, %77 ], [ %156, %143 ]
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds i32, ptr %0, i64 %147
  %149 = load i32, ptr %148, align 4
  %150 = sext i32 %145 to i64
  %151 = getelementptr inbounds i32, ptr %0, i64 %150
  %152 = load i32, ptr %151, align 4
  %153 = icmp sle i32 %149, %152
  %154 = tail call i32 @llvm.smin.i32(i32 %149, i32 %152)
  %155 = zext i1 %153 to i32
  %156 = add nsw i32 %146, %155
  %157 = xor i1 %153, true
  %158 = zext i1 %157 to i32
  %159 = add nsw i32 %145, %158
  %160 = getelementptr inbounds i32, ptr %1, i64 %144
  store i32 %154, ptr %160, align 4
  %161 = add nsw i64 %144, 1
  %162 = icmp slt i32 %156, %73
  %163 = icmp slt i32 %159, %76
  %164 = select i1 %162, i1 %163, i1 false
  br i1 %164, label %143, label %79, !llvm.loop !19

165:                                              ; preds = %137, %227, %117
  %166 = phi i64 [ %104, %117 ], [ %138, %137 ], [ %242, %227 ]
  %167 = trunc nsw i64 %166 to i32
  br label %168

168:                                              ; preds = %165, %81
  %169 = phi i32 [ %84, %81 ], [ %167, %165 ]
  %170 = icmp slt i32 %83, %76
  br i1 %170, label %171, label %265

171:                                              ; preds = %168
  %172 = sext i32 %169 to i64
  %173 = sext i32 %83 to i64
  %174 = xor i32 %83, -1
  %175 = add i32 %76, %174
  %176 = zext i32 %175 to i64
  %177 = add nuw nsw i64 %176, 1
  %178 = icmp ult i32 %175, 7
  br i1 %178, label %204, label %179

179:                                              ; preds = %171
  %180 = shl nsw i64 %172, 2
  %181 = shl nsw i64 %173, 2
  %182 = add i64 %180, %10
  %183 = add i64 %181, %11
  %184 = sub i64 %182, %183
  %185 = icmp ult i64 %184, 32
  br i1 %185, label %204, label %186

186:                                              ; preds = %179
  %187 = and i64 %177, 8589934584
  %188 = add nsw i64 %187, %173
  %189 = add nsw i64 %187, %172
  %190 = getelementptr i32, ptr %0, i64 %173
  %191 = getelementptr i32, ptr %1, i64 %172
  br label %192

192:                                              ; preds = %192, %186
  %193 = phi i64 [ 0, %186 ], [ %200, %192 ]
  %194 = getelementptr i32, ptr %190, i64 %193
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 16
  %196 = load <4 x i32>, ptr %194, align 4
  %197 = load <4 x i32>, ptr %195, align 4
  %198 = getelementptr i32, ptr %191, i64 %193
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 16
  store <4 x i32> %196, ptr %198, align 4
  store <4 x i32> %197, ptr %199, align 4
  %200 = add nuw i64 %193, 8
  %201 = icmp eq i64 %200, %187
  br i1 %201, label %202, label %192, !llvm.loop !20

202:                                              ; preds = %192
  %203 = icmp eq i64 %177, %187
  br i1 %203, label %265, label %204

204:                                              ; preds = %179, %171, %202
  %205 = phi i64 [ %173, %179 ], [ %173, %171 ], [ %188, %202 ]
  %206 = phi i64 [ %172, %179 ], [ %172, %171 ], [ %189, %202 ]
  %207 = trunc i64 %205 to i32
  %208 = sub i32 %76, %207
  %209 = and i32 %208, 3
  %210 = icmp eq i32 %209, 0
  br i1 %210, label %222, label %211

211:                                              ; preds = %204, %211
  %212 = phi i64 [ %215, %211 ], [ %205, %204 ]
  %213 = phi i64 [ %218, %211 ], [ %206, %204 ]
  %214 = phi i32 [ %220, %211 ], [ 0, %204 ]
  %215 = add nsw i64 %212, 1
  %216 = getelementptr inbounds i32, ptr %0, i64 %212
  %217 = load i32, ptr %216, align 4
  %218 = add nsw i64 %213, 1
  %219 = getelementptr inbounds i32, ptr %1, i64 %213
  store i32 %217, ptr %219, align 4
  %220 = add i32 %214, 1
  %221 = icmp eq i32 %220, %209
  br i1 %221, label %222, label %211, !llvm.loop !21

222:                                              ; preds = %211, %204
  %223 = phi i64 [ %205, %204 ], [ %215, %211 ]
  %224 = phi i64 [ %206, %204 ], [ %218, %211 ]
  %225 = sub i32 %207, %76
  %226 = icmp ugt i32 %225, -4
  br i1 %226, label %265, label %246

227:                                              ; preds = %137, %227
  %228 = phi i64 [ %239, %227 ], [ %139, %137 ]
  %229 = phi i64 [ %242, %227 ], [ %140, %137 ]
  %230 = getelementptr inbounds i32, ptr %0, i64 %228
  %231 = load i32, ptr %230, align 4
  %232 = getelementptr inbounds i32, ptr %1, i64 %229
  store i32 %231, ptr %232, align 4
  %233 = getelementptr i32, ptr %15, i64 %228
  %234 = load i32, ptr %233, align 4
  %235 = getelementptr i32, ptr %16, i64 %229
  store i32 %234, ptr %235, align 4
  %236 = getelementptr i32, ptr %17, i64 %228
  %237 = load i32, ptr %236, align 4
  %238 = getelementptr i32, ptr %18, i64 %229
  store i32 %237, ptr %238, align 4
  %239 = add nsw i64 %228, 4
  %240 = getelementptr i32, ptr %19, i64 %228
  %241 = load i32, ptr %240, align 4
  %242 = add nsw i64 %229, 4
  %243 = getelementptr i32, ptr %20, i64 %229
  store i32 %241, ptr %243, align 4
  %244 = trunc i64 %239 to i32
  %245 = icmp eq i32 %73, %244
  br i1 %245, label %165, label %227, !llvm.loop !22

246:                                              ; preds = %222, %246
  %247 = phi i64 [ %258, %246 ], [ %223, %222 ]
  %248 = phi i64 [ %261, %246 ], [ %224, %222 ]
  %249 = getelementptr inbounds i32, ptr %0, i64 %247
  %250 = load i32, ptr %249, align 4
  %251 = getelementptr inbounds i32, ptr %1, i64 %248
  store i32 %250, ptr %251, align 4
  %252 = getelementptr i32, ptr %21, i64 %247
  %253 = load i32, ptr %252, align 4
  %254 = getelementptr i32, ptr %22, i64 %248
  store i32 %253, ptr %254, align 4
  %255 = getelementptr i32, ptr %23, i64 %247
  %256 = load i32, ptr %255, align 4
  %257 = getelementptr i32, ptr %24, i64 %248
  store i32 %256, ptr %257, align 4
  %258 = add nsw i64 %247, 4
  %259 = getelementptr i32, ptr %25, i64 %247
  %260 = load i32, ptr %259, align 4
  %261 = add nsw i64 %248, 4
  %262 = getelementptr i32, ptr %26, i64 %248
  store i32 %260, ptr %262, align 4
  %263 = trunc i64 %258 to i32
  %264 = icmp eq i32 %76, %263
  br i1 %264, label %265, label %246, !llvm.loop !23

265:                                              ; preds = %222, %246, %202, %168
  %266 = add nsw i32 %76, %2
  %267 = icmp slt i32 %266, %3
  br i1 %267, label %72, label %27, !llvm.loop !24

268:                                              ; preds = %68, %268
  %269 = phi i64 [ %285, %268 ], [ %69, %68 ]
  %270 = getelementptr inbounds i32, ptr %0, i64 %269
  %271 = load i32, ptr %270, align 4
  %272 = getelementptr inbounds i32, ptr %1, i64 %269
  store i32 %271, ptr %272, align 4
  %273 = add nsw i64 %269, 1
  %274 = getelementptr inbounds i32, ptr %0, i64 %273
  %275 = load i32, ptr %274, align 4
  %276 = getelementptr inbounds i32, ptr %1, i64 %273
  store i32 %275, ptr %276, align 4
  %277 = add nsw i64 %269, 2
  %278 = getelementptr inbounds i32, ptr %0, i64 %277
  %279 = load i32, ptr %278, align 4
  %280 = getelementptr inbounds i32, ptr %1, i64 %277
  store i32 %279, ptr %280, align 4
  %281 = add nsw i64 %269, 3
  %282 = getelementptr inbounds i32, ptr %0, i64 %281
  %283 = load i32, ptr %282, align 4
  %284 = getelementptr inbounds i32, ptr %1, i64 %281
  store i32 %283, ptr %284, align 4
  %285 = add nsw i64 %269, 4
  %286 = icmp eq i64 %285, %32
  br i1 %286, label %287, label %268, !llvm.loop !25

287:                                              ; preds = %68, %268, %52, %27
  %288 = icmp sgt i32 %3, 0
  br i1 %288, label %289, label %345

289:                                              ; preds = %287
  %290 = zext nneg i32 %3 to i64
  %291 = icmp ult i32 %3, 8
  %292 = sub i64 %6, %5
  %293 = icmp ult i64 %292, 32
  %294 = or i1 %291, %293
  br i1 %294, label %309, label %295

295:                                              ; preds = %289
  %296 = and i64 %290, 2147483640
  br label %297

297:                                              ; preds = %297, %295
  %298 = phi i64 [ 0, %295 ], [ %305, %297 ]
  %299 = getelementptr inbounds nuw i32, ptr %1, i64 %298
  %300 = getelementptr inbounds nuw i8, ptr %299, i64 16
  %301 = load <4 x i32>, ptr %299, align 4
  %302 = load <4 x i32>, ptr %300, align 4
  %303 = getelementptr inbounds nuw i32, ptr %0, i64 %298
  %304 = getelementptr inbounds nuw i8, ptr %303, i64 16
  store <4 x i32> %301, ptr %303, align 4
  store <4 x i32> %302, ptr %304, align 4
  %305 = add nuw i64 %298, 8
  %306 = icmp eq i64 %305, %296
  br i1 %306, label %307, label %297, !llvm.loop !26

307:                                              ; preds = %297
  %308 = icmp eq i64 %296, %290
  br i1 %308, label %345, label %309

309:                                              ; preds = %289, %307
  %310 = phi i64 [ 0, %289 ], [ %296, %307 ]
  %311 = and i64 %290, 3
  %312 = icmp eq i64 %311, 0
  br i1 %312, label %322, label %313

313:                                              ; preds = %309, %313
  %314 = phi i64 [ %319, %313 ], [ %310, %309 ]
  %315 = phi i64 [ %320, %313 ], [ 0, %309 ]
  %316 = getelementptr inbounds nuw i32, ptr %1, i64 %314
  %317 = load i32, ptr %316, align 4
  %318 = getelementptr inbounds nuw i32, ptr %0, i64 %314
  store i32 %317, ptr %318, align 4
  %319 = add nuw nsw i64 %314, 1
  %320 = add i64 %315, 1
  %321 = icmp eq i64 %320, %311
  br i1 %321, label %322, label %313, !llvm.loop !27

322:                                              ; preds = %313, %309
  %323 = phi i64 [ %310, %309 ], [ %319, %313 ]
  %324 = sub nsw i64 %310, %290
  %325 = icmp ugt i64 %324, -4
  br i1 %325, label %345, label %326

326:                                              ; preds = %322, %326
  %327 = phi i64 [ %343, %326 ], [ %323, %322 ]
  %328 = getelementptr inbounds nuw i32, ptr %1, i64 %327
  %329 = load i32, ptr %328, align 4
  %330 = getelementptr inbounds nuw i32, ptr %0, i64 %327
  store i32 %329, ptr %330, align 4
  %331 = add nuw nsw i64 %327, 1
  %332 = getelementptr inbounds nuw i32, ptr %1, i64 %331
  %333 = load i32, ptr %332, align 4
  %334 = getelementptr inbounds nuw i32, ptr %0, i64 %331
  store i32 %333, ptr %334, align 4
  %335 = add nuw nsw i64 %327, 2
  %336 = getelementptr inbounds nuw i32, ptr %1, i64 %335
  %337 = load i32, ptr %336, align 4
  %338 = getelementptr inbounds nuw i32, ptr %0, i64 %335
  store i32 %337, ptr %338, align 4
  %339 = add nuw nsw i64 %327, 3
  %340 = getelementptr inbounds nuw i32, ptr %1, i64 %339
  %341 = load i32, ptr %340, align 4
  %342 = getelementptr inbounds nuw i32, ptr %0, i64 %339
  store i32 %341, ptr %342, align 4
  %343 = add nuw nsw i64 %327, 4
  %344 = icmp eq i64 %343, %290
  br i1 %344, label %345, label %326, !llvm.loop !28

345:                                              ; preds = %322, %326, %307, %287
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
  br i1 %53, label %54, label %44, !llvm.loop !29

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
  br i1 %75, label %76, label %65, !llvm.loop !30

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
  br i1 %109, label %88, label %16, !llvm.loop !19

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
  br i1 %146, label %147, label %137, !llvm.loop !31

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
  br i1 %168, label %169, label %158, !llvm.loop !32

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
  br i1 %198, label %110, label %180, !llvm.loop !33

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
  br i1 %217, label %218, label %199, !llvm.loop !34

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
  br i1 %24, label %25, label %15, !llvm.loop !35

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
  br i1 %39, label %40, label %31, !llvm.loop !36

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
  br i1 %62, label %63, label %44, !llvm.loop !37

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
!12 = distinct !{!12, !9, !13, !14}
!13 = !{!"llvm.loop.isvectorized", i32 1}
!14 = !{!"llvm.loop.unroll.runtime.disable"}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !9, !13, !14}
!18 = distinct !{!18, !16}
!19 = distinct !{!19, !9}
!20 = distinct !{!20, !9, !13, !14}
!21 = distinct !{!21, !16}
!22 = distinct !{!22, !9, !13}
!23 = distinct !{!23, !9, !13}
!24 = distinct !{!24, !9}
!25 = distinct !{!25, !9, !13}
!26 = distinct !{!26, !9, !13, !14}
!27 = distinct !{!27, !16}
!28 = distinct !{!28, !9, !13}
!29 = distinct !{!29, !9, !13, !14}
!30 = distinct !{!30, !16}
!31 = distinct !{!31, !9, !13, !14}
!32 = distinct !{!32, !16}
!33 = distinct !{!33, !9, !13}
!34 = distinct !{!34, !9, !13}
!35 = distinct !{!35, !9, !13, !14}
!36 = distinct !{!36, !16}
!37 = distinct !{!37, !9, !13}
