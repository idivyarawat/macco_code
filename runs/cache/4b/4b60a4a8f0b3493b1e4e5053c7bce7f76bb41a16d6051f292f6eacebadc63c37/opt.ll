; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_r8525cnn\input.ll'
source_filename = "benchmarks\\selection-sort.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0BE@BGPEFACB@Sorted?5array?5is?5?3?5?6?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0BE@BGPEFACB@Sorted?5array?5is?5?3?5?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Sorted array is : \0A\00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() local_unnamed_addr #0 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca [100 x i32], align 16
  %i2 = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  %i5 = alloca i32, align 4
  %i6 = alloca i32, align 4
  store i32 0, ptr %i, align 4
  %i7 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %i8 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i4)
  store i32 0, ptr %i2, align 4
  br label %bb9

bb9:                                              ; preds = %bb21, %bb
  %i10 = load i32, ptr %i2, align 4
  %i11 = load i32, ptr %i4, align 4
  %i12 = icmp slt i32 %i10, %i11
  br i1 %i12, label %bb13, label %bb24, !structurizecfg.uniform !8

bb13:                                             ; preds = %bb9
  %i15 = add nsw i32 %i10, 1
  %i16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %i15)
  %i17 = load i32, ptr %i2, align 4
  %i18 = sext i32 %i17 to i64
  %i19 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i18
  %i20 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i19)
  br label %bb21, !structurizecfg.uniform !8

bb21:                                             ; preds = %bb13
  %i22 = load i32, ptr %i2, align 4
  %i23 = add nsw i32 %i22, 1
  store i32 %i23, ptr %i2, align 4
  br label %bb9, !llvm.loop !9, !structurizecfg.uniform !8

bb24:                                             ; preds = %bb9
  store i32 0, ptr %i2, align 4
  br label %bb25

bb25:                                             ; preds = %bb75, %bb24
  %i26 = load i32, ptr %i2, align 4
  %i27 = load i32, ptr %i4, align 4
  %i28 = sub nsw i32 %i27, 1
  %i29 = icmp slt i32 %i26, %i28
  br i1 %i29, label %bb30, label %bb78, !structurizecfg.uniform !8

bb30:                                             ; preds = %bb25
  store i32 %i26, ptr %i6, align 4
  %i32 = load i32, ptr %i2, align 4
  %i33 = add nsw i32 %i32, 1
  store i32 %i33, ptr %i3, align 4
  br label %bb34, !structurizecfg.uniform !8

bb34:                                             ; preds = %bb51, %bb30
  %i35 = load i32, ptr %i3, align 4
  %i36 = load i32, ptr %i4, align 4
  %i37 = icmp slt i32 %i35, %i36
  br i1 %i37, label %bb38, label %bb54, !structurizecfg.uniform !8

bb38:                                             ; preds = %bb34
  %i40 = sext i32 %i35 to i64
  %i41 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i40
  %i42 = load i32, ptr %i41, align 4
  %i43 = load i32, ptr %i6, align 4
  %i44 = sext i32 %i43 to i64
  %i45 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i44
  %i46 = load i32, ptr %i45, align 4
  %i47 = icmp slt i32 %i42, %i46
  br i1 %i47, label %bb48, label %bb50, !structurizecfg.uniform !8

bb48:                                             ; preds = %bb38
  store i32 %i35, ptr %i6, align 4
  br label %bb50, !structurizecfg.uniform !8

bb50:                                             ; preds = %bb48, %bb38
  br label %bb51, !structurizecfg.uniform !8

bb51:                                             ; preds = %bb50
  %i52 = load i32, ptr %i3, align 4
  %i53 = add nsw i32 %i52, 1
  store i32 %i53, ptr %i3, align 4
  br label %bb34, !llvm.loop !11, !structurizecfg.uniform !8

bb54:                                             ; preds = %bb34
  %i55 = load i32, ptr %i2, align 4
  %i56 = load i32, ptr %i6, align 4
  %i57 = icmp ne i32 %i55, %i56
  br i1 %i57, label %bb58, label %bb74, !structurizecfg.uniform !8

bb58:                                             ; preds = %bb54
  %i60 = sext i32 %i55 to i64
  %i61 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i60
  %i62 = load i32, ptr %i61, align 4
  store i32 %i62, ptr %i5, align 4
  %i63 = load i32, ptr %i6, align 4
  %i64 = sext i32 %i63 to i64
  %i65 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i64
  %i66 = load i32, ptr %i65, align 4
  %i67 = load i32, ptr %i2, align 4
  %i68 = sext i32 %i67 to i64
  %i69 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i68
  store i32 %i66, ptr %i69, align 4
  %i70 = load i32, ptr %i5, align 4
  %i71 = load i32, ptr %i6, align 4
  %i72 = sext i32 %i71 to i64
  %i73 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i72
  store i32 %i70, ptr %i73, align 4
  br label %bb74, !structurizecfg.uniform !8

bb74:                                             ; preds = %bb58, %bb54
  br label %bb75, !structurizecfg.uniform !8

bb75:                                             ; preds = %bb74
  %i76 = load i32, ptr %i2, align 4
  %i77 = add nsw i32 %i76, 1
  store i32 %i77, ptr %i2, align 4
  br label %bb25, !llvm.loop !12, !structurizecfg.uniform !8

bb78:                                             ; preds = %bb25
  %i79 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BE@BGPEFACB@Sorted?5array?5is?5?3?5?6?$AA@")
  store i32 0, ptr %i2, align 4
  br label %bb80

bb80:                                             ; preds = %bb90, %bb78
  %i81 = load i32, ptr %i2, align 4
  %i82 = load i32, ptr %i4, align 4
  %i83 = icmp slt i32 %i81, %i82
  br i1 %i83, label %bb84, label %bb93, !structurizecfg.uniform !8

bb84:                                             ; preds = %bb80
  %i86 = sext i32 %i81 to i64
  %i87 = getelementptr inbounds [100 x i32], ptr %i1, i64 0, i64 %i86
  %i88 = load i32, ptr %i87, align 4
  %i89 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %i88)
  br label %bb90, !structurizecfg.uniform !8

bb90:                                             ; preds = %bb84
  %i91 = load i32, ptr %i2, align 4
  %i92 = add nsw i32 %i91, 1
  store i32 %i92, ptr %i2, align 4
  br label %bb80, !llvm.loop !13, !structurizecfg.uniform !8

bb93:                                             ; preds = %bb80
  %i94 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  %i95 = load i32, ptr %i, align 4
  ret i32 %i95
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %arg, ...) local_unnamed_addr #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca i32, align 4
  %i2 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  call void @llvm.va_start.p0(ptr %i2)
  %i3 = load ptr, ptr %i2, align 8
  %i4 = load ptr, ptr %i, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 1)
  %i6 = call i32 @_vfprintf_l(ptr noundef %i5, ptr noundef %i4, ptr noundef null, ptr noundef %i3)
  store i32 %i6, ptr %i1, align 4
  call void @llvm.va_end.p0(ptr %i2)
  %i7 = load i32, ptr %i1, align 4
  ret i32 %i7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %arg, ...) local_unnamed_addr #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i1 = alloca i32, align 4
  %i2 = alloca ptr, align 8
  store ptr %arg, ptr %i, align 8
  call void @llvm.va_start.p0(ptr %i2)
  %i3 = load ptr, ptr %i2, align 8
  %i4 = load ptr, ptr %i, align 8
  %i5 = call ptr @__acrt_iob_func(i32 noundef 0)
  %i6 = call i32 @_vfscanf_l(ptr noundef %i5, ptr noundef %i4, ptr noundef null, ptr noundef %i3)
  store i32 %i6, ptr %i1, align 4
  call void @llvm.va_end.p0(ptr %i2)
  %i7 = load i32, ptr %i1, align 4
  ret i32 %i7
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #0 comdat {
bb:
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) local_unnamed_addr #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store ptr %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load ptr, ptr %i5, align 8
  %i11 = call ptr @__local_stdio_printf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 @__stdio_common_vfprintf(i64 noundef %i12, ptr noundef %arg, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i13
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) local_unnamed_addr #0 comdat {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store ptr %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load ptr, ptr %i5, align 8
  %i11 = call ptr @__local_stdio_scanf_options()
  %i12 = load i64, ptr %i11, align 8
  %i13 = call i32 @__stdio_common_vfscanf(i64 noundef %i12, ptr noundef %arg, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i13
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #0 comdat {
bb:
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: noreturn
declare void @llvm.wasm.throw(i32 immarg, ptr) #3

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\selection-sort.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
!13 = distinct !{!13, !10}
