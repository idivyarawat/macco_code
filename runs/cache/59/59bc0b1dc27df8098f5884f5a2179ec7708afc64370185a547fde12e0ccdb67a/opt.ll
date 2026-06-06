; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco__zvevydq\input.ll'
source_filename = "benchmarks\\binary-search.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$scanf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$_vfscanf_l = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CJ@GBFKLAMF@Enter?5the?5elements?5?$CIin?5sorted?5or@" = comdat any

$"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@" = comdat any

$"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@" = comdat any

$"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@" = comdat any

@"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the number of elements : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CJ@GBFKLAMF@Enter?5the?5elements?5?$CIin?5sorted?5or@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the elements (in sorted order) : \0A\00", comdat, align 1
@"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@" = linkonce_odr dso_local unnamed_addr constant [34 x i8] c"Enter the value to be searched : \00", comdat, align 1
@"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [23 x i8] c"%d not found in array\0A\00", comdat, align 1
@"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d found at index %d\0A\00", comdat, align 1
@0 = internal global i64 0, align 8
@1 = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %arg, ptr noundef %arg1, ...) #0 comdat !guid !8 {
bb:
  %i = alloca ptr, align 8
  %i2 = alloca ptr, align 8
  %i3 = alloca i32, align 4
  %i4 = alloca ptr, align 8
  store ptr %arg1, ptr %i, align 8
  store ptr %arg, ptr %i2, align 8
  call void @llvm.va_start.p0(ptr %i4)
  %i5 = load ptr, ptr %i4, align 8
  %i6 = load ptr, ptr %i, align 8
  %i7 = load ptr, ptr %i2, align 8
  %i8 = call i32 @_vsprintf_l(ptr noundef %i7, ptr noundef %i6, ptr noundef null, ptr noundef %i5)
  store i32 %i8, ptr %i3, align 4
  call void @llvm.va_end.p0(ptr %i4)
  %i9 = load i32, ptr %i3, align 4
  ret i32 %i9
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2) #0 comdat !guid !9 {
bb:
  %i = alloca ptr, align 8
  %i3 = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  store ptr %arg2, ptr %i, align 8
  store ptr %arg1, ptr %i3, align 8
  store ptr %arg, ptr %i4, align 8
  %i5 = load ptr, ptr %i, align 8
  %i6 = load ptr, ptr %i3, align 8
  %i7 = call i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef -1, ptr noundef %i6, ptr noundef null, ptr noundef %i5)
  ret i32 %i7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ...) #0 comdat !guid !10 {
bb:
  %i = alloca ptr, align 8
  %i3 = alloca i64, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca i32, align 4
  %i6 = alloca ptr, align 8
  store ptr %arg2, ptr %i, align 8
  store i64 %arg1, ptr %i3, align 8
  store ptr %arg, ptr %i4, align 8
  call void @llvm.va_start.p0(ptr %i6)
  %i7 = load ptr, ptr %i6, align 8
  %i8 = load ptr, ptr %i, align 8
  %i9 = load i64, ptr %i3, align 8
  %i10 = load ptr, ptr %i4, align 8
  %i11 = call i32 @_vsnprintf(ptr noundef %i10, i64 noundef %i9, ptr noundef %i8, ptr noundef %i7)
  store i32 %i11, ptr %i5, align 4
  call void @llvm.va_end.p0(ptr %i6)
  %i12 = load i32, ptr %i5, align 4
  ret i32 %i12
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat !guid !11 {
bb:
  %i = alloca ptr, align 8
  %i4 = alloca ptr, align 8
  %i5 = alloca i64, align 8
  %i6 = alloca ptr, align 8
  store ptr %arg3, ptr %i, align 8
  store ptr %arg2, ptr %i4, align 8
  store i64 %arg1, ptr %i5, align 8
  store ptr %arg, ptr %i6, align 8
  %i7 = load ptr, ptr %i, align 8
  %i8 = load ptr, ptr %i4, align 8
  %i9 = load i64, ptr %i5, align 8
  %i10 = call i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef %i9, ptr noundef %i8, ptr noundef null, ptr noundef %i7)
  ret i32 %i10
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !guid !12 {
bb:
  %i = alloca i32, align 4
  %i1 = alloca i32, align 4
  %i2 = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca [100 x i32], align 16
  %i5 = alloca i32, align 4
  store i32 0, ptr %i, align 4
  %i6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@")
  %i7 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i2)
  %i8 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CJ@GBFKLAMF@Enter?5the?5elements?5?$CIin?5sorted?5or@")
  store i32 0, ptr %i1, align 4
  br label %bb9

bb9:                                              ; preds = %bb17, %bb
  %i10 = load i32, ptr %i1, align 4
  %i11 = load i32, ptr %i2, align 4
  %i12 = icmp slt i32 %i10, %i11
  br i1 %i12, label %bb13, label %bb20, !structurizecfg.uniform !13

bb13:                                             ; preds = %bb9
  %i14 = sext i32 %i10 to i64
  %i15 = getelementptr inbounds [100 x i32], ptr %i4, i64 0, i64 %i14
  %i16 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i15)
  br label %bb17, !structurizecfg.uniform !13

bb17:                                             ; preds = %bb13
  %i18 = load i32, ptr %i1, align 4
  %i19 = add nsw i32 %i18, 1
  store i32 %i19, ptr %i1, align 4
  br label %bb9, !llvm.loop !14, !structurizecfg.uniform !13

bb20:                                             ; preds = %bb9
  %i21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@")
  %i22 = call i32 (ptr, ...) @scanf(ptr noundef @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef %i3)
  %i23 = load i32, ptr %i3, align 4
  %i24 = load i32, ptr %i2, align 4
  %i25 = call i32 @Search(ptr noundef %i4, i32 noundef %i24, i32 noundef %i23)
  store i32 %i25, ptr %i5, align 4
  %i26 = icmp eq i32 %i25, -1
  br i1 %i26, label %bb27, label %bb30, !structurizecfg.uniform !13

bb27:                                             ; preds = %bb20
  %i28 = load i32, ptr %i3, align 4
  %i29 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@", i32 noundef %i28)
  br label %bb33, !structurizecfg.uniform !13

bb30:                                             ; preds = %bb20
  %i31 = load i32, ptr %i3, align 4
  %i32 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@", i32 noundef %i31, i32 noundef %i25)
  br label %bb33, !structurizecfg.uniform !13

bb33:                                             ; preds = %bb30, %bb27
  %i34 = load i32, ptr %i, align 4
  ret i32 %i34
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %arg, ...) #0 comdat !guid !16 {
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
define linkonce_odr dso_local i32 @scanf(ptr noundef %arg, ...) #0 comdat !guid !17 {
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

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @Search(ptr noundef %arg, i32 noundef %arg1, i32 noundef %arg2) #0 !guid !18 {
bb:
  %i = alloca i32, align 4
  %i3 = alloca i32, align 4
  %i4 = alloca i32, align 4
  %i5 = alloca ptr, align 8
  %i6 = alloca i32, align 4
  %i7 = alloca i32, align 4
  %i8 = alloca i32, align 4
  store i32 %arg2, ptr %i3, align 4
  store i32 %arg1, ptr %i4, align 4
  store ptr %arg, ptr %i5, align 8
  store i32 0, ptr %i6, align 4
  %i9 = load i32, ptr %i4, align 4
  %i10 = sub nsw i32 %i9, 1
  store i32 %i10, ptr %i7, align 4
  br label %bb11

bb11:                                             ; preds = %bb32, %bb
  %i12 = load i32, ptr %i6, align 4
  %i13 = load i32, ptr %i7, align 4
  %i14 = icmp sle i32 %i12, %i13
  br i1 %i14, label %bb15, label %bb33, !structurizecfg.uniform !13

bb15:                                             ; preds = %bb11
  %i16 = add nsw i32 %i12, %i13
  %i17 = sdiv i32 %i16, 2
  store i32 %i17, ptr %i8, align 4
  %i18 = load i32, ptr %i3, align 4
  %i19 = load ptr, ptr %i5, align 8
  %i20 = sext i32 %i17 to i64
  %i21 = getelementptr inbounds i32, ptr %i19, i64 %i20
  %i22 = load i32, ptr %i21, align 4
  %i23 = icmp sgt i32 %i18, %i22
  br i1 %i23, label %bb24, label %bb26, !structurizecfg.uniform !13

bb24:                                             ; preds = %bb15
  %i25 = add nsw i32 %i17, 1
  store i32 %i25, ptr %i6, align 4
  br label %bb32, !structurizecfg.uniform !13

bb26:                                             ; preds = %bb15
  %i27 = icmp slt i32 %i18, %i22
  br i1 %i27, label %bb28, label %bb30, !structurizecfg.uniform !13

bb28:                                             ; preds = %bb26
  %i29 = sub nsw i32 %i17, 1
  store i32 %i29, ptr %i7, align 4
  br label %bb31, !structurizecfg.uniform !13

bb30:                                             ; preds = %bb26
  %.lcssa = phi i32 [ %i17, %bb26 ]
  store i32 %.lcssa, ptr %i, align 4
  br label %bb34, !structurizecfg.uniform !13

bb31:                                             ; preds = %bb28
  br label %bb32, !structurizecfg.uniform !13

bb32:                                             ; preds = %bb31, %bb24
  br label %bb11, !llvm.loop !19, !structurizecfg.uniform !13

bb33:                                             ; preds = %bb11
  store i32 -1, ptr %i, align 4
  br label %bb34, !structurizecfg.uniform !13

bb34:                                             ; preds = %bb33, %bb30
  %i35 = load i32, ptr %i, align 4
  ret i32 %i35
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat !guid !20 {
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
  %i10 = call i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef -1, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i10
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %arg, i64 noundef %arg1, ptr noundef %arg2, ptr noundef %arg3, ptr noundef %arg4) #0 comdat !guid !21 {
bb:
  %i = alloca ptr, align 8
  %i5 = alloca ptr, align 8
  %i6 = alloca ptr, align 8
  %i7 = alloca i64, align 8
  %i8 = alloca ptr, align 8
  %i9 = alloca i32, align 4
  store ptr %arg4, ptr %i, align 8
  store ptr %arg3, ptr %i5, align 8
  store ptr %arg2, ptr %i6, align 8
  store i64 %arg1, ptr %i7, align 8
  store ptr %arg, ptr %i8, align 8
  %i10 = load ptr, ptr %i, align 8
  %i11 = load ptr, ptr %i5, align 8
  %i12 = load ptr, ptr %i6, align 8
  %i13 = load i64, ptr %i7, align 8
  %i14 = call ptr @__local_stdio_printf_options()
  %i15 = load i64, ptr %i14, align 8
  %i16 = or i64 %i15, 1
  %i17 = call i32 @__stdio_common_vsprintf(i64 noundef %i16, ptr noundef %arg, i64 noundef %i13, ptr noundef %i12, ptr noundef %i11, ptr noundef %i10)
  store i32 %i17, ptr %i9, align 4
  %i18 = icmp slt i32 %i17, 0
  br i1 %i18, label %bb19, label %bb20, !structurizecfg.uniform !13

bb19:                                             ; preds = %bb
  br label %bb21, !structurizecfg.uniform !13

bb20:                                             ; preds = %bb
  br label %bb21, !structurizecfg.uniform !13

bb21:                                             ; preds = %bb20, %bb19
  %i22 = phi i32 [ -1, %bb19 ], [ %i17, %bb20 ]
  ret i32 %i22
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat !guid !22 {
bb:
  ret ptr @0
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat !guid !23 {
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
  %i10 = call ptr @__local_stdio_printf_options()
  %i11 = load i64, ptr %i10, align 8
  %i12 = call i32 @__stdio_common_vfprintf(i64 noundef %i11, ptr noundef %arg, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i12
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfscanf_l(ptr noundef %arg, ptr noundef %arg1, ptr noundef %arg2, ptr noundef %arg3) #0 comdat !guid !24 {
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
  %i10 = call ptr @__local_stdio_scanf_options()
  %i11 = load i64, ptr %i10, align 8
  %i12 = call i32 @__stdio_common_vfscanf(i64 noundef %i11, ptr noundef %arg, ptr noundef %i9, ptr noundef %i8, ptr noundef %i7)
  ret i32 %i12
}

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() #0 comdat !guid !25 {
bb:
  ret ptr @1
}

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-search.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = !{i64 -2178657047614540164}
!9 = !{i64 -6033521565664902890}
!10 = !{i64 1240600777177905098}
!11 = !{i64 5230459023540845933}
!12 = !{i64 -2624081020897602054}
!13 = !{}
!14 = distinct !{!14, !15}
!15 = !{!"llvm.loop.mustprogress"}
!16 = !{i64 7383291119112528047}
!17 = !{i64 4001416940554001468}
!18 = !{i64 227267731727332371}
!19 = distinct !{!19, !15}
!20 = !{i64 4600520502581911801}
!21 = !{i64 1897431810639763529}
!22 = !{i64 -2737992687029287256}
!23 = !{i64 3267398248104778570}
!24 = !{i64 4531308752831133499}
!25 = !{i64 -2414486288874940241}
