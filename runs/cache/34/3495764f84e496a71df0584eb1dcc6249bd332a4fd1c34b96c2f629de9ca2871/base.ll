; ModuleID = 'benchmarks\build-heap.c'
source_filename = "benchmarks\\build-heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

$"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@__const.main.a2 = private unnamed_addr constant [13 x i32] [i32 99999, i32 20, i32 33, i32 15, i32 6, i32 40, i32 60, i32 45, i32 16, i32 75, i32 10, i32 80, i32 12], align 16
@"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Heap size = %d\0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [14 x i8] c"Heap is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [13 x i32], align 16
  %2 = alloca [13 x i32], align 16
  call void @llvm.lifetime.start.p0(i64 52, ptr nonnull %1) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(52) %1, ptr noundef nonnull align 16 dereferenceable(52) @__const.main.a2, i64 52, i1 false)
  call void @llvm.lifetime.start.p0(i64 52, ptr nonnull %2) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(52) %2, ptr noundef nonnull align 16 dereferenceable(52) @__const.main.a2, i64 52, i1 false)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i32 20, ptr %9, align 8
  %10 = load i32, ptr %1, align 16
  %11 = icmp slt i32 %10, 33
  br i1 %11, label %12, label %18

12:                                               ; preds = %0
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4
  store i32 %10, ptr %13, align 4
  %14 = load i32, ptr %1, align 16
  %15 = icmp slt i32 %14, 33
  br i1 %15, label %16, label %18

16:                                               ; preds = %12
  store i32 %14, ptr %1, align 16
  br label %17

17:                                               ; preds = %17, %16
  br label %17, !llvm.loop !8

18:                                               ; preds = %12, %0
  %19 = phi i64 [ 1, %0 ], [ 0, %12 ]
  %20 = getelementptr inbounds nuw i32, ptr %1, i64 %19
  store i32 33, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %22 = load i32, ptr %21, align 4
  %23 = load i32, ptr %4, align 4
  %24 = icmp slt i32 %23, %22
  br i1 %24, label %25, label %36

25:                                               ; preds = %18
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 12
  store i32 %23, ptr %26, align 4
  %27 = load i32, ptr %1, align 16
  %28 = icmp slt i32 %27, %22
  br i1 %28, label %29, label %36

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 4
  store i32 %27, ptr %30, align 4
  %31 = load i32, ptr %1, align 16
  %32 = icmp slt i32 %31, %22
  br i1 %32, label %33, label %36

33:                                               ; preds = %29
  store i32 %31, ptr %1, align 16
  %34 = icmp slt i32 %31, %22
  br label %35

35:                                               ; preds = %33, %35
  br i1 %34, label %35, label %36, !llvm.loop !11

36:                                               ; preds = %25, %29, %35, %18
  %37 = phi i64 [ 3, %18 ], [ 1, %25 ], [ 0, %29 ], [ 0, %35 ]
  %38 = getelementptr inbounds nuw i32, ptr %1, i64 %37
  store i32 %22, ptr %38, align 4
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %40 = load i32, ptr %39, align 16
  %41 = load i32, ptr %3, align 8
  %42 = icmp slt i32 %41, %40
  br i1 %42, label %43, label %56

43:                                               ; preds = %36, %43
  %44 = phi i32 [ %52, %43 ], [ %41, %36 ]
  %45 = phi i32 [ %49, %43 ], [ 2, %36 ]
  %46 = phi i32 [ %45, %43 ], [ 4, %36 ]
  %47 = zext nneg i32 %46 to i64
  %48 = getelementptr inbounds nuw i32, ptr %1, i64 %47
  store i32 %44, ptr %48, align 4
  %49 = lshr i32 %45, 1
  %50 = zext nneg i32 %49 to i64
  %51 = getelementptr inbounds nuw i32, ptr %1, i64 %50
  %52 = load i32, ptr %51, align 4
  %53 = icmp slt i32 %52, %40
  br i1 %53, label %43, label %54, !llvm.loop !12

54:                                               ; preds = %43
  %55 = zext nneg i32 %45 to i64
  br label %56

56:                                               ; preds = %54, %36
  %57 = phi i64 [ %55, %54 ], [ 4, %36 ]
  %58 = getelementptr inbounds nuw i32, ptr %1, i64 %57
  store i32 %40, ptr %58, align 4
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %60 = load i32, ptr %59, align 4
  %61 = load i32, ptr %3, align 8
  %62 = icmp slt i32 %61, %60
  br i1 %62, label %63, label %76

63:                                               ; preds = %56, %63
  %64 = phi i32 [ %72, %63 ], [ %61, %56 ]
  %65 = phi i32 [ %69, %63 ], [ 2, %56 ]
  %66 = phi i32 [ %65, %63 ], [ 5, %56 ]
  %67 = zext nneg i32 %66 to i64
  %68 = getelementptr inbounds nuw i32, ptr %1, i64 %67
  store i32 %64, ptr %68, align 4
  %69 = lshr i32 %65, 1
  %70 = zext nneg i32 %69 to i64
  %71 = getelementptr inbounds nuw i32, ptr %1, i64 %70
  %72 = load i32, ptr %71, align 4
  %73 = icmp slt i32 %72, %60
  br i1 %73, label %63, label %74, !llvm.loop !12

74:                                               ; preds = %63
  %75 = zext nneg i32 %65 to i64
  br label %76

76:                                               ; preds = %74, %56
  %77 = phi i64 [ %75, %74 ], [ 5, %56 ]
  %78 = getelementptr inbounds nuw i32, ptr %1, i64 %77
  store i32 %60, ptr %78, align 4
  %79 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %80 = load i32, ptr %79, align 8
  %81 = load i32, ptr %21, align 4
  %82 = icmp slt i32 %81, %80
  br i1 %82, label %83, label %96

83:                                               ; preds = %76, %83
  %84 = phi i32 [ %92, %83 ], [ %81, %76 ]
  %85 = phi i32 [ %89, %83 ], [ 3, %76 ]
  %86 = phi i32 [ %85, %83 ], [ 6, %76 ]
  %87 = zext nneg i32 %86 to i64
  %88 = getelementptr inbounds nuw i32, ptr %1, i64 %87
  store i32 %84, ptr %88, align 4
  %89 = lshr i32 %85, 1
  %90 = zext nneg i32 %89 to i64
  %91 = getelementptr inbounds nuw i32, ptr %1, i64 %90
  %92 = load i32, ptr %91, align 4
  %93 = icmp slt i32 %92, %80
  br i1 %93, label %83, label %94, !llvm.loop !12

94:                                               ; preds = %83
  %95 = zext nneg i32 %85 to i64
  br label %96

96:                                               ; preds = %94, %76
  %97 = phi i64 [ %95, %94 ], [ 6, %76 ]
  %98 = getelementptr inbounds nuw i32, ptr %1, i64 %97
  store i32 %80, ptr %98, align 4
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %100 = load i32, ptr %99, align 4
  %101 = load i32, ptr %21, align 4
  %102 = icmp slt i32 %101, %100
  br i1 %102, label %103, label %116

103:                                              ; preds = %96, %103
  %104 = phi i32 [ %112, %103 ], [ %101, %96 ]
  %105 = phi i32 [ %109, %103 ], [ 3, %96 ]
  %106 = phi i32 [ %105, %103 ], [ 7, %96 ]
  %107 = zext nneg i32 %106 to i64
  %108 = getelementptr inbounds nuw i32, ptr %1, i64 %107
  store i32 %104, ptr %108, align 4
  %109 = lshr i32 %105, 1
  %110 = zext nneg i32 %109 to i64
  %111 = getelementptr inbounds nuw i32, ptr %1, i64 %110
  %112 = load i32, ptr %111, align 4
  %113 = icmp slt i32 %112, %100
  br i1 %113, label %103, label %114, !llvm.loop !12

114:                                              ; preds = %103
  %115 = zext nneg i32 %105 to i64
  br label %116

116:                                              ; preds = %114, %96
  %117 = phi i64 [ %115, %114 ], [ 7, %96 ]
  %118 = getelementptr inbounds nuw i32, ptr %1, i64 %117
  store i32 %100, ptr %118, align 4
  %119 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %120 = load i32, ptr %119, align 16
  %121 = load i32, ptr %39, align 16
  %122 = icmp slt i32 %121, %120
  br i1 %122, label %123, label %136

123:                                              ; preds = %116, %123
  %124 = phi i32 [ %132, %123 ], [ %121, %116 ]
  %125 = phi i32 [ %129, %123 ], [ 4, %116 ]
  %126 = phi i32 [ %125, %123 ], [ 8, %116 ]
  %127 = zext nneg i32 %126 to i64
  %128 = getelementptr inbounds nuw i32, ptr %1, i64 %127
  store i32 %124, ptr %128, align 4
  %129 = lshr i32 %125, 1
  %130 = zext nneg i32 %129 to i64
  %131 = getelementptr inbounds nuw i32, ptr %1, i64 %130
  %132 = load i32, ptr %131, align 4
  %133 = icmp slt i32 %132, %120
  br i1 %133, label %123, label %134, !llvm.loop !12

134:                                              ; preds = %123
  %135 = zext nneg i32 %125 to i64
  br label %136

136:                                              ; preds = %134, %116
  %137 = phi i64 [ %135, %134 ], [ 8, %116 ]
  %138 = getelementptr inbounds nuw i32, ptr %1, i64 %137
  store i32 %120, ptr %138, align 4
  %139 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %140 = load i32, ptr %139, align 4
  %141 = load i32, ptr %39, align 16
  %142 = icmp slt i32 %141, %140
  br i1 %142, label %143, label %156

143:                                              ; preds = %136, %143
  %144 = phi i32 [ %152, %143 ], [ %141, %136 ]
  %145 = phi i32 [ %149, %143 ], [ 4, %136 ]
  %146 = phi i32 [ %145, %143 ], [ 9, %136 ]
  %147 = zext nneg i32 %146 to i64
  %148 = getelementptr inbounds nuw i32, ptr %1, i64 %147
  store i32 %144, ptr %148, align 4
  %149 = lshr i32 %145, 1
  %150 = zext nneg i32 %149 to i64
  %151 = getelementptr inbounds nuw i32, ptr %1, i64 %150
  %152 = load i32, ptr %151, align 4
  %153 = icmp slt i32 %152, %140
  br i1 %153, label %143, label %154, !llvm.loop !12

154:                                              ; preds = %143
  %155 = zext nneg i32 %145 to i64
  br label %156

156:                                              ; preds = %154, %136
  %157 = phi i64 [ %155, %154 ], [ 9, %136 ]
  %158 = getelementptr inbounds nuw i32, ptr %1, i64 %157
  store i32 %140, ptr %158, align 4
  %159 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %160 = load i32, ptr %159, align 8
  %161 = load i32, ptr %59, align 4
  %162 = icmp slt i32 %161, %160
  br i1 %162, label %163, label %176

163:                                              ; preds = %156, %163
  %164 = phi i32 [ %172, %163 ], [ %161, %156 ]
  %165 = phi i32 [ %169, %163 ], [ 5, %156 ]
  %166 = phi i32 [ %165, %163 ], [ 10, %156 ]
  %167 = zext nneg i32 %166 to i64
  %168 = getelementptr inbounds nuw i32, ptr %1, i64 %167
  store i32 %164, ptr %168, align 4
  %169 = lshr i32 %165, 1
  %170 = zext nneg i32 %169 to i64
  %171 = getelementptr inbounds nuw i32, ptr %1, i64 %170
  %172 = load i32, ptr %171, align 4
  %173 = icmp slt i32 %172, %160
  br i1 %173, label %163, label %174, !llvm.loop !12

174:                                              ; preds = %163
  %175 = zext nneg i32 %165 to i64
  br label %176

176:                                              ; preds = %174, %156
  %177 = phi i64 [ %175, %174 ], [ 10, %156 ]
  %178 = getelementptr inbounds nuw i32, ptr %1, i64 %177
  store i32 %160, ptr %178, align 4
  %179 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %180 = load i32, ptr %179, align 4
  %181 = load i32, ptr %59, align 4
  %182 = icmp slt i32 %181, %180
  br i1 %182, label %183, label %196

183:                                              ; preds = %176, %183
  %184 = phi i32 [ %192, %183 ], [ %181, %176 ]
  %185 = phi i32 [ %189, %183 ], [ 5, %176 ]
  %186 = phi i32 [ %185, %183 ], [ 11, %176 ]
  %187 = zext nneg i32 %186 to i64
  %188 = getelementptr inbounds nuw i32, ptr %1, i64 %187
  store i32 %184, ptr %188, align 4
  %189 = lshr i32 %185, 1
  %190 = zext nneg i32 %189 to i64
  %191 = getelementptr inbounds nuw i32, ptr %1, i64 %190
  %192 = load i32, ptr %191, align 4
  %193 = icmp slt i32 %192, %180
  br i1 %193, label %183, label %194, !llvm.loop !12

194:                                              ; preds = %183
  %195 = zext nneg i32 %185 to i64
  br label %196

196:                                              ; preds = %194, %176
  %197 = phi i64 [ %195, %194 ], [ 11, %176 ]
  %198 = getelementptr inbounds nuw i32, ptr %1, i64 %197
  store i32 %180, ptr %198, align 4
  %199 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %200 = load i32, ptr %199, align 16
  %201 = load i32, ptr %79, align 8
  %202 = icmp slt i32 %201, %200
  br i1 %202, label %203, label %216

203:                                              ; preds = %196, %203
  %204 = phi i32 [ %212, %203 ], [ %201, %196 ]
  %205 = phi i32 [ %209, %203 ], [ 6, %196 ]
  %206 = phi i32 [ %205, %203 ], [ 12, %196 ]
  %207 = zext nneg i32 %206 to i64
  %208 = getelementptr inbounds nuw i32, ptr %1, i64 %207
  store i32 %204, ptr %208, align 4
  %209 = lshr i32 %205, 1
  %210 = zext nneg i32 %209 to i64
  %211 = getelementptr inbounds nuw i32, ptr %1, i64 %210
  %212 = load i32, ptr %211, align 4
  %213 = icmp slt i32 %212, %200
  br i1 %213, label %203, label %214, !llvm.loop !12

214:                                              ; preds = %203
  %215 = zext nneg i32 %205 to i64
  br label %216

216:                                              ; preds = %196, %214
  %217 = phi i64 [ %215, %214 ], [ 12, %196 ]
  %218 = getelementptr inbounds nuw i32, ptr %1, i64 %217
  store i32 %200, ptr %218, align 4
  %219 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %220 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i32 60, ptr %220, align 8
  %221 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %222 = load i32, ptr %221, align 8
  %223 = icmp sgt i32 %222, 40
  %224 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %225 = load i32, ptr %224, align 4
  %226 = icmp sgt i32 %225, 40
  %227 = select i1 %223, i1 true, i1 %226
  br i1 %227, label %228, label %233

228:                                              ; preds = %216
  %229 = icmp sgt i32 %222, %225
  %230 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %231 = tail call i32 @llvm.smax.i32(i32 %222, i32 %225)
  %232 = select i1 %229, i64 10, i64 11
  store i32 %231, ptr %230, align 4
  br label %233

233:                                              ; preds = %216, %228
  %234 = phi i64 [ %232, %228 ], [ 5, %216 ]
  %235 = getelementptr inbounds nuw i32, ptr %2, i64 %234
  store i32 40, ptr %235, align 4
  %236 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %237 = load i32, ptr %236, align 16
  %238 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %239 = load i32, ptr %238, align 16
  %240 = icmp slt i32 %237, %239
  %241 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %242 = load i32, ptr %241, align 4
  %243 = icmp slt i32 %237, %242
  %244 = select i1 %240, i1 true, i1 %243
  br i1 %244, label %245, label %250

245:                                              ; preds = %233
  %246 = icmp sgt i32 %239, %242
  %247 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %248 = tail call i32 @llvm.smax.i32(i32 %239, i32 %242)
  %249 = select i1 %246, i64 8, i64 9
  store i32 %248, ptr %247, align 16
  br label %250

250:                                              ; preds = %233, %245
  %251 = phi i64 [ %249, %245 ], [ 4, %233 ]
  %252 = getelementptr inbounds nuw i32, ptr %2, i64 %251
  store i32 %237, ptr %252, align 4
  %253 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %254 = load i32, ptr %253, align 4
  %255 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %256 = load i32, ptr %255, align 8
  %257 = icmp slt i32 %254, %256
  %258 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %259 = load i32, ptr %258, align 4
  %260 = icmp slt i32 %254, %259
  %261 = select i1 %257, i1 true, i1 %260
  br i1 %261, label %262, label %271

262:                                              ; preds = %250
  %263 = icmp sgt i32 %256, %259
  %264 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %265 = tail call i32 @llvm.smax.i32(i32 %256, i32 %259)
  store i32 %265, ptr %264, align 4
  br i1 %263, label %266, label %271

266:                                              ; preds = %262
  %267 = load i32, ptr %219, align 16
  %268 = icmp slt i32 %254, %267
  br i1 %268, label %269, label %271

269:                                              ; preds = %266
  %270 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i32 %267, ptr %270, align 8
  br label %271

271:                                              ; preds = %262, %266, %269, %250
  %272 = phi ptr [ %5, %269 ], [ %6, %266 ], [ %7, %262 ], [ %8, %250 ]
  store i32 %254, ptr %272, align 4
  %273 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %274 = load i32, ptr %273, align 8
  br label %275

275:                                              ; preds = %288, %271
  %276 = phi i32 [ %294, %288 ], [ 4, %271 ]
  %277 = phi i32 [ %293, %288 ], [ 2, %271 ]
  %278 = or disjoint i32 %276, 1
  %279 = sext i32 %276 to i64
  %280 = getelementptr inbounds i32, ptr %2, i64 %279
  %281 = load i32, ptr %280, align 8
  %282 = icmp slt i32 %274, %281
  %283 = sext i32 %278 to i64
  %284 = getelementptr inbounds i32, ptr %2, i64 %283
  %285 = load i32, ptr %284, align 4
  %286 = icmp slt i32 %274, %285
  %287 = select i1 %282, i1 true, i1 %286
  br i1 %287, label %288, label %304

288:                                              ; preds = %275
  %289 = icmp sgt i32 %281, %285
  %290 = sext i32 %277 to i64
  %291 = getelementptr inbounds i32, ptr %2, i64 %290
  %292 = tail call i32 @llvm.smax.i32(i32 %281, i32 %285)
  %293 = select i1 %289, i32 %276, i32 %278
  store i32 %292, ptr %291, align 4
  %294 = shl nsw i32 %293, 1
  %295 = icmp slt i32 %293, 6
  br i1 %295, label %275, label %296, !llvm.loop !13

296:                                              ; preds = %288
  %297 = icmp eq i32 %293, 6
  br i1 %297, label %298, label %304

298:                                              ; preds = %296
  %299 = load i32, ptr %219, align 16
  %300 = icmp slt i32 %274, %299
  br i1 %300, label %301, label %304

301:                                              ; preds = %298
  %302 = zext nneg i32 %293 to i64
  %303 = getelementptr inbounds nuw i32, ptr %2, i64 %302
  store i32 %299, ptr %303, align 4
  br label %304

304:                                              ; preds = %275, %296, %298, %301
  %305 = phi i32 [ 12, %301 ], [ 6, %298 ], [ %293, %296 ], [ %277, %275 ]
  %306 = sext i32 %305 to i64
  %307 = getelementptr inbounds i32, ptr %2, i64 %306
  store i32 %274, ptr %307, align 4
  %308 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %309 = load i32, ptr %308, align 4
  br label %310

310:                                              ; preds = %323, %304
  %311 = phi i32 [ %329, %323 ], [ 2, %304 ]
  %312 = phi i32 [ %328, %323 ], [ 1, %304 ]
  %313 = or disjoint i32 %311, 1
  %314 = sext i32 %311 to i64
  %315 = getelementptr inbounds i32, ptr %2, i64 %314
  %316 = load i32, ptr %315, align 8
  %317 = icmp slt i32 %309, %316
  %318 = sext i32 %313 to i64
  %319 = getelementptr inbounds i32, ptr %2, i64 %318
  %320 = load i32, ptr %319, align 4
  %321 = icmp slt i32 %309, %320
  %322 = select i1 %317, i1 true, i1 %321
  br i1 %322, label %323, label %339

323:                                              ; preds = %310
  %324 = icmp sgt i32 %316, %320
  %325 = sext i32 %312 to i64
  %326 = getelementptr inbounds i32, ptr %2, i64 %325
  %327 = tail call i32 @llvm.smax.i32(i32 %316, i32 %320)
  %328 = select i1 %324, i32 %311, i32 %313
  store i32 %327, ptr %326, align 4
  %329 = shl nsw i32 %328, 1
  %330 = icmp slt i32 %328, 6
  br i1 %330, label %310, label %331, !llvm.loop !13

331:                                              ; preds = %323
  %332 = icmp eq i32 %328, 6
  br i1 %332, label %333, label %339

333:                                              ; preds = %331
  %334 = load i32, ptr %219, align 16
  %335 = icmp slt i32 %309, %334
  br i1 %335, label %336, label %339

336:                                              ; preds = %333
  %337 = zext nneg i32 %328 to i64
  %338 = getelementptr inbounds nuw i32, ptr %2, i64 %337
  store i32 %334, ptr %338, align 4
  br label %339

339:                                              ; preds = %310, %336, %333, %331
  %340 = phi i32 [ 12, %336 ], [ 6, %333 ], [ %328, %331 ], [ %312, %310 ]
  %341 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %342 = sext i32 %340 to i64
  %343 = getelementptr inbounds i32, ptr %2, i64 %342
  store i32 %309, ptr %343, align 4
  %344 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef 12)
  %345 = load i32, ptr %4, align 4
  %346 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %345)
  %347 = load i32, ptr %3, align 8
  %348 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %347)
  %349 = load i32, ptr %21, align 4
  %350 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %349)
  %351 = load i32, ptr %39, align 16
  %352 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %351)
  %353 = load i32, ptr %59, align 4
  %354 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %353)
  %355 = load i32, ptr %79, align 8
  %356 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %355)
  %357 = load i32, ptr %99, align 4
  %358 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %357)
  %359 = load i32, ptr %119, align 16
  %360 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %359)
  %361 = load i32, ptr %139, align 4
  %362 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %361)
  %363 = load i32, ptr %159, align 8
  %364 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %363)
  %365 = load i32, ptr %179, align 4
  %366 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %365)
  %367 = load i32, ptr %199, align 16
  %368 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %367)
  %369 = tail call i32 @putchar(i32 10)
  %370 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef 12)
  %371 = load i32, ptr %308, align 4
  %372 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %371)
  %373 = load i32, ptr %273, align 8
  %374 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %373)
  %375 = load i32, ptr %253, align 4
  %376 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %375)
  %377 = load i32, ptr %236, align 16
  %378 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %377)
  %379 = load i32, ptr %341, align 4
  %380 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %379)
  %381 = load i32, ptr %220, align 8
  %382 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %381)
  %383 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %384 = load i32, ptr %383, align 4
  %385 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %384)
  %386 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %387 = load i32, ptr %386, align 16
  %388 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %387)
  %389 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %390 = load i32, ptr %389, align 4
  %391 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %390)
  %392 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %393 = load i32, ptr %392, align 8
  %394 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %393)
  %395 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %396 = load i32, ptr %395, align 4
  %397 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %396)
  %398 = load i32, ptr %219, align 16
  %399 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %398)
  %400 = tail call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 52, ptr nonnull %2) #10
  call void @llvm.lifetime.end.p0(i64 52, ptr nonnull %1) #10
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buildHeap_TopDown(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp slt i32 %1, 2
  br i1 %3, label %35, label %4

4:                                                ; preds = %2
  %5 = add nuw i32 %1, 1
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %4, %30
  %8 = phi i64 [ 2, %4 ], [ %33, %30 ]
  %9 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = trunc nuw nsw i64 %8 to i32
  %12 = lshr i32 %11, 1
  %13 = zext nneg i32 %12 to i64
  %14 = getelementptr inbounds nuw i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %15, %10
  br i1 %16, label %17, label %30

17:                                               ; preds = %7, %17
  %18 = phi i32 [ %26, %17 ], [ %15, %7 ]
  %19 = phi i32 [ %23, %17 ], [ %12, %7 ]
  %20 = phi i32 [ %19, %17 ], [ %11, %7 ]
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds i32, ptr %0, i64 %21
  store i32 %18, ptr %22, align 4
  %23 = lshr i32 %19, 1
  %24 = zext nneg i32 %23 to i64
  %25 = getelementptr inbounds nuw i32, ptr %0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = icmp slt i32 %26, %10
  br i1 %27, label %17, label %28, !llvm.loop !12

28:                                               ; preds = %17
  %29 = zext nneg i32 %19 to i64
  br label %30

30:                                               ; preds = %7, %28
  %31 = phi i64 [ %29, %28 ], [ %8, %7 ]
  %32 = getelementptr inbounds nuw i32, ptr %0, i64 %31
  store i32 %10, ptr %32, align 4
  %33 = add nuw nsw i64 %8, 1
  %34 = icmp eq i64 %33, %6
  br i1 %34, label %35, label %7, !llvm.loop !14

35:                                               ; preds = %30, %2
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @buildHeap_BottomUp(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp sgt i32 %1, 1
  br i1 %3, label %4, label %54

4:                                                ; preds = %2
  %5 = lshr i32 %1, 1
  %6 = zext nneg i32 %1 to i64
  %7 = getelementptr inbounds nuw i32, ptr %0, i64 %6
  %8 = zext nneg i32 %5 to i64
  br label %9

9:                                                ; preds = %4, %48
  %10 = phi i64 [ %8, %4 ], [ %52, %48 ]
  %11 = getelementptr inbounds nuw i32, ptr %0, i64 %10
  %12 = load i32, ptr %11, align 4
  %13 = trunc i64 %10 to i32
  %14 = shl i32 %13, 1
  %15 = icmp slt i32 %14, %1
  %16 = trunc nuw nsw i64 %10 to i32
  br i1 %15, label %17, label %38

17:                                               ; preds = %9, %30
  %18 = phi i32 [ %36, %30 ], [ %14, %9 ]
  %19 = phi i32 [ %35, %30 ], [ %16, %9 ]
  %20 = or disjoint i32 %18, 1
  %21 = sext i32 %18 to i64
  %22 = getelementptr inbounds i32, ptr %0, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = icmp slt i32 %12, %23
  %25 = sext i32 %20 to i64
  %26 = getelementptr inbounds i32, ptr %0, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = icmp slt i32 %12, %27
  %29 = select i1 %24, i1 true, i1 %28
  br i1 %29, label %30, label %48

30:                                               ; preds = %17
  %31 = icmp sgt i32 %23, %27
  %32 = sext i32 %19 to i64
  %33 = getelementptr inbounds i32, ptr %0, i64 %32
  %34 = tail call i32 @llvm.smax.i32(i32 %23, i32 %27)
  %35 = select i1 %31, i32 %18, i32 %20
  store i32 %34, ptr %33, align 4
  %36 = shl nsw i32 %35, 1
  %37 = icmp slt i32 %36, %1
  br i1 %37, label %17, label %38, !llvm.loop !13

38:                                               ; preds = %30, %9
  %39 = phi i32 [ %16, %9 ], [ %35, %30 ]
  %40 = phi i32 [ %14, %9 ], [ %36, %30 ]
  %41 = icmp eq i32 %40, %1
  br i1 %41, label %42, label %48

42:                                               ; preds = %38
  %43 = load i32, ptr %7, align 4
  %44 = icmp slt i32 %12, %43
  br i1 %44, label %45, label %48

45:                                               ; preds = %42
  %46 = sext i32 %39 to i64
  %47 = getelementptr inbounds i32, ptr %0, i64 %46
  store i32 %43, ptr %47, align 4
  br label %48

48:                                               ; preds = %17, %38, %42, %45
  %49 = phi i32 [ %1, %45 ], [ %39, %42 ], [ %39, %38 ], [ %19, %17 ]
  %50 = sext i32 %49 to i64
  %51 = getelementptr inbounds i32, ptr %0, i64 %50
  store i32 %12, ptr %51, align 4
  %52 = add nsw i64 %10, -1
  %53 = icmp sgt i64 %10, 1
  br i1 %53, label %9, label %54, !llvm.loop !15

54:                                               ; preds = %48, %2
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @display(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i32 %1, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %21

6:                                                ; preds = %2
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@", i32 noundef %1)
  %8 = icmp slt i32 %1, 1
  br i1 %8, label %19, label %9

9:                                                ; preds = %6
  %10 = add nuw i32 %1, 1
  %11 = zext i32 %10 to i64
  br label %12

12:                                               ; preds = %9, %12
  %13 = phi i64 [ 1, %9 ], [ %17, %12 ]
  %14 = getelementptr inbounds nuw i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %15)
  %17 = add nuw nsw i64 %13, 1
  %18 = icmp eq i64 %17, %11
  br i1 %18, label %19, label %12, !llvm.loop !16

19:                                               ; preds = %12, %6
  %20 = tail call i32 @putchar(i32 10)
  br label %21

21:                                               ; preds = %19, %4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @restoreUp(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = sext i32 %1 to i64
  %4 = getelementptr inbounds i32, ptr %0, i64 %3
  %5 = load i32, ptr %4, align 4
  %6 = sdiv i32 %1, 2
  %7 = sext i32 %6 to i64
  %8 = getelementptr inbounds i32, ptr %0, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = icmp slt i32 %9, %5
  br i1 %10, label %11, label %24

11:                                               ; preds = %2, %11
  %12 = phi i32 [ %20, %11 ], [ %9, %2 ]
  %13 = phi i32 [ %17, %11 ], [ %6, %2 ]
  %14 = phi i32 [ %13, %11 ], [ %1, %2 ]
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds i32, ptr %0, i64 %15
  store i32 %12, ptr %16, align 4
  %17 = sdiv i32 %13, 2
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds i32, ptr %0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = icmp slt i32 %20, %5
  br i1 %21, label %11, label %22, !llvm.loop !12

22:                                               ; preds = %11
  %23 = sext i32 %13 to i64
  br label %24

24:                                               ; preds = %22, %2
  %25 = phi i64 [ %23, %22 ], [ %3, %2 ]
  %26 = getelementptr inbounds i32, ptr %0, i64 %25
  store i32 %5, ptr %26, align 4
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @restoreDown(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds i32, ptr %0, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = shl nsw i32 %1, 1
  %8 = icmp slt i32 %7, %2
  br i1 %8, label %9, label %30

9:                                                ; preds = %3, %22
  %10 = phi i32 [ %28, %22 ], [ %7, %3 ]
  %11 = phi i32 [ %27, %22 ], [ %1, %3 ]
  %12 = or disjoint i32 %10, 1
  %13 = sext i32 %10 to i64
  %14 = getelementptr inbounds i32, ptr %0, i64 %13
  %15 = load i32, ptr %14, align 4
  %16 = icmp slt i32 %6, %15
  %17 = sext i32 %12 to i64
  %18 = getelementptr inbounds i32, ptr %0, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = icmp slt i32 %6, %19
  %21 = select i1 %16, i1 true, i1 %20
  br i1 %21, label %22, label %42

22:                                               ; preds = %9
  %23 = icmp sgt i32 %15, %19
  %24 = sext i32 %11 to i64
  %25 = getelementptr inbounds i32, ptr %0, i64 %24
  %26 = tail call i32 @llvm.smax.i32(i32 %15, i32 %19)
  %27 = select i1 %23, i32 %10, i32 %12
  store i32 %26, ptr %25, align 4
  %28 = shl nsw i32 %27, 1
  %29 = icmp slt i32 %28, %2
  br i1 %29, label %9, label %30, !llvm.loop !13

30:                                               ; preds = %22, %3
  %31 = phi i32 [ %1, %3 ], [ %27, %22 ]
  %32 = phi i32 [ %7, %3 ], [ %28, %22 ]
  %33 = icmp eq i32 %32, %2
  br i1 %33, label %34, label %42

34:                                               ; preds = %30
  %35 = sext i32 %2 to i64
  %36 = getelementptr inbounds i32, ptr %0, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = icmp slt i32 %6, %37
  br i1 %38, label %39, label %42

39:                                               ; preds = %34
  %40 = sext i32 %31 to i64
  %41 = getelementptr inbounds i32, ptr %0, i64 %40
  store i32 %37, ptr %41, align 4
  br label %42

42:                                               ; preds = %9, %30, %34, %39
  %43 = phi i32 [ %2, %39 ], [ %31, %34 ], [ %31, %30 ], [ %11, %9 ]
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds i32, ptr %0, i64 %44
  store i32 %6, ptr %45, align 4
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #4 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #10
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #10
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10
  ret i32 %7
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

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree nounwind }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\build-heap.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.peeled.count", i32 2}
!11 = distinct !{!11, !9, !10}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
!15 = distinct !{!15, !9}
!16 = distinct !{!16, !9}
