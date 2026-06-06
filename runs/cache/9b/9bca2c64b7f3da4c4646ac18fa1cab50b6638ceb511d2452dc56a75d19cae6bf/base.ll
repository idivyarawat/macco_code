; ModuleID = 'benchmarks\merging.c'
source_filename = "benchmarks\\merging.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = comdat any

$"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@" = comdat any

$"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

@"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@" = linkonce_odr dso_local unnamed_addr constant [47 x i8] c"Enter the number of elements in first array : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [20 x i8] c"Enter element %d : \00", comdat, align 1
@"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@" = linkonce_odr dso_local unnamed_addr constant [48 x i8] c"Enter the number of elements in second array : \00", comdat, align 1
@"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Merged Array is : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str.1 = private unnamed_addr constant [33 x i8] c"Enter elements in sorted order :\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca [100 x i32], align 16
  %3 = alloca [200 x i32], align 16
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %1) #10
  call void @llvm.lifetime.start.p0(i64 400, ptr nonnull %2) #10
  call void @llvm.lifetime.start.p0(i64 800, ptr nonnull %3) #10
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #10
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #10
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@")
  %7 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %9 = load i32, ptr %4, align 4
  %10 = icmp sgt i32 %9, 0
  br i1 %10, label %11, label %21

11:                                               ; preds = %0, %11
  %12 = phi i64 [ %13, %11 ], [ 0, %0 ]
  %13 = add nuw nsw i64 %12, 1
  %14 = trunc nuw nsw i64 %13 to i32
  %15 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %14)
  %16 = getelementptr inbounds nuw [100 x i32], ptr %1, i64 0, i64 %12
  %17 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %16)
  %18 = load i32, ptr %4, align 4
  %19 = sext i32 %18 to i64
  %20 = icmp slt i64 %13, %19
  br i1 %20, label %11, label %21, !llvm.loop !8

21:                                               ; preds = %11, %0
  %22 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@")
  %23 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %5)
  %24 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %25 = load i32, ptr %5, align 4
  %26 = icmp sgt i32 %25, 0
  br i1 %26, label %29, label %27

27:                                               ; preds = %21
  %28 = load i32, ptr %4, align 4
  br label %46

29:                                               ; preds = %21, %29
  %30 = phi i64 [ %31, %29 ], [ 0, %21 ]
  %31 = add nuw nsw i64 %30, 1
  %32 = trunc nuw nsw i64 %31 to i32
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@", i32 noundef %32)
  %34 = getelementptr inbounds nuw [100 x i32], ptr %2, i64 0, i64 %30
  %35 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %34)
  %36 = load i32, ptr %5, align 4
  %37 = sext i32 %36 to i64
  %38 = icmp slt i64 %31, %37
  br i1 %38, label %29, label %39, !llvm.loop !10

39:                                               ; preds = %29
  %40 = load i32, ptr %4, align 4
  %41 = icmp sgt i32 %40, 0
  %42 = icmp sgt i32 %36, 0
  %43 = and i1 %42, %41
  br i1 %43, label %65, label %46

44:                                               ; preds = %65
  %45 = trunc nuw i64 %83 to i32
  br label %46

46:                                               ; preds = %27, %44, %39
  %47 = phi i32 [ %40, %39 ], [ %40, %44 ], [ %28, %27 ]
  %48 = phi i32 [ %36, %39 ], [ %36, %44 ], [ %25, %27 ]
  %49 = phi i32 [ 0, %39 ], [ %78, %44 ], [ 0, %27 ]
  %50 = phi i32 [ 0, %39 ], [ %81, %44 ], [ 0, %27 ]
  %51 = phi i32 [ 0, %39 ], [ %45, %44 ], [ 0, %27 ]
  %52 = icmp slt i32 %49, %47
  br i1 %52, label %53, label %87

53:                                               ; preds = %46
  %54 = zext i32 %51 to i64
  %55 = sext i32 %49 to i64
  %56 = sext i32 %47 to i64
  %57 = shl nuw nsw i64 %54, 2
  %58 = getelementptr i8, ptr %3, i64 %57
  %59 = shl nuw nsw i64 %55, 2
  %60 = getelementptr i8, ptr %1, i64 %59
  %61 = sub nsw i64 %56, %55
  %62 = shl nsw i64 %61, 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %58, ptr align 4 %60, i64 %62, i1 false)
  %63 = add i32 %47, %51
  %64 = sub i32 %63, %49
  br label %87

65:                                               ; preds = %39, %65
  %66 = phi i64 [ %83, %65 ], [ 0, %39 ]
  %67 = phi i32 [ %81, %65 ], [ 0, %39 ]
  %68 = phi i32 [ %78, %65 ], [ 0, %39 ]
  %69 = zext nneg i32 %68 to i64
  %70 = getelementptr inbounds nuw i32, ptr %1, i64 %69
  %71 = load i32, ptr %70, align 4
  %72 = zext nneg i32 %67 to i64
  %73 = getelementptr inbounds nuw i32, ptr %2, i64 %72
  %74 = load i32, ptr %73, align 4
  %75 = icmp slt i32 %71, %74
  %76 = call i32 @llvm.smin.i32(i32 %71, i32 %74)
  %77 = zext i1 %75 to i32
  %78 = add nuw nsw i32 %68, %77
  %79 = xor i1 %75, true
  %80 = zext i1 %79 to i32
  %81 = add nuw nsw i32 %67, %80
  %82 = getelementptr inbounds nuw i32, ptr %3, i64 %66
  store i32 %76, ptr %82, align 4
  %83 = add nuw nsw i64 %66, 1
  %84 = icmp slt i32 %78, %40
  %85 = icmp slt i32 %81, %36
  %86 = select i1 %84, i1 %85, i1 false
  br i1 %86, label %65, label %44, !llvm.loop !11

87:                                               ; preds = %53, %46
  %88 = phi i32 [ %51, %46 ], [ %64, %53 ]
  %89 = icmp slt i32 %50, %48
  br i1 %89, label %90, label %100

90:                                               ; preds = %87
  %91 = zext i32 %88 to i64
  %92 = sext i32 %50 to i64
  %93 = sext i32 %48 to i64
  %94 = shl nuw nsw i64 %91, 2
  %95 = getelementptr i8, ptr %3, i64 %94
  %96 = shl nsw i64 %92, 2
  %97 = getelementptr i8, ptr %2, i64 %96
  %98 = sub nsw i64 %93, %92
  %99 = shl nsw i64 %98, 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %95, ptr align 4 %97, i64 %99, i1 false)
  br label %100

100:                                              ; preds = %90, %87
  %101 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@")
  %102 = load i32, ptr %4, align 4
  %103 = load i32, ptr %5, align 4
  %104 = add nsw i32 %103, %102
  %105 = icmp sgt i32 %104, 0
  br i1 %105, label %106, label %117

106:                                              ; preds = %100, %106
  %107 = phi i64 [ %111, %106 ], [ 0, %100 ]
  %108 = getelementptr inbounds nuw [200 x i32], ptr %3, i64 0, i64 %107
  %109 = load i32, ptr %108, align 4
  %110 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %109)
  %111 = add nuw nsw i64 %107, 1
  %112 = load i32, ptr %4, align 4
  %113 = load i32, ptr %5, align 4
  %114 = add nsw i32 %113, %112
  %115 = sext i32 %114 to i64
  %116 = icmp slt i64 %111, %115
  br i1 %116, label %106, label %117, !llvm.loop !12

117:                                              ; preds = %106, %100
  %118 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #10
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #10
  call void @llvm.lifetime.end.p0(i64 800, ptr nonnull %3) #10
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %2) #10
  call void @llvm.lifetime.end.p0(i64 400, ptr nonnull %1) #10
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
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

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #10
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #10
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #10
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #10
  ret i32 %7
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @merge(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 {
  %6 = ptrtoint ptr %1 to i64
  %7 = ptrtoint ptr %2 to i64
  %8 = ptrtoint ptr %0 to i64
  %9 = ptrtoint ptr %2 to i64
  %10 = icmp sgt i32 %3, 0
  %11 = icmp sgt i32 %4, 0
  %12 = and i1 %10, %11
  br i1 %12, label %81, label %15

13:                                               ; preds = %81
  %14 = trunc nuw i64 %99 to i32
  br label %15

15:                                               ; preds = %13, %5
  %16 = phi i32 [ 0, %5 ], [ %94, %13 ]
  %17 = phi i32 [ 0, %5 ], [ %97, %13 ]
  %18 = phi i32 [ 0, %5 ], [ %14, %13 ]
  %19 = icmp slt i32 %16, %3
  br i1 %19, label %20, label %106

20:                                               ; preds = %15
  %21 = zext i32 %18 to i64
  %22 = sext i32 %16 to i64
  %23 = sext i32 %3 to i64
  %24 = sub nsw i64 %23, %22
  %25 = icmp ult i64 %24, 12
  br i1 %25, label %51, label %26

26:                                               ; preds = %20
  %27 = shl nuw nsw i64 %21, 2
  %28 = add i64 %27, %9
  %29 = shl nuw nsw i64 %22, 2
  %30 = add i64 %29, %8
  %31 = sub i64 %28, %30
  %32 = icmp ult i64 %31, 32
  br i1 %32, label %51, label %33

33:                                               ; preds = %26
  %34 = and i64 %24, -8
  %35 = add nsw i64 %34, %22
  %36 = add nsw i64 %34, %21
  %37 = getelementptr i32, ptr %0, i64 %22
  %38 = getelementptr i32, ptr %2, i64 %21
  br label %39

39:                                               ; preds = %39, %33
  %40 = phi i64 [ 0, %33 ], [ %47, %39 ]
  %41 = getelementptr i32, ptr %37, i64 %40
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 16
  %43 = load <4 x i32>, ptr %41, align 4
  %44 = load <4 x i32>, ptr %42, align 4
  %45 = getelementptr i32, ptr %38, i64 %40
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  store <4 x i32> %43, ptr %45, align 4
  store <4 x i32> %44, ptr %46, align 4
  %47 = add nuw i64 %40, 8
  %48 = icmp eq i64 %47, %34
  br i1 %48, label %49, label %39, !llvm.loop !13

49:                                               ; preds = %39
  %50 = icmp eq i64 %24, %34
  br i1 %50, label %103, label %51

51:                                               ; preds = %26, %20, %49
  %52 = phi i64 [ %22, %26 ], [ %22, %20 ], [ %35, %49 ]
  %53 = phi i64 [ %21, %26 ], [ %21, %20 ], [ %36, %49 ]
  %54 = sub nsw i64 %23, %52
  %55 = and i64 %54, 3
  %56 = icmp eq i64 %55, 0
  br i1 %56, label %68, label %57

57:                                               ; preds = %51, %57
  %58 = phi i64 [ %61, %57 ], [ %52, %51 ]
  %59 = phi i64 [ %64, %57 ], [ %53, %51 ]
  %60 = phi i64 [ %66, %57 ], [ 0, %51 ]
  %61 = add nsw i64 %58, 1
  %62 = getelementptr inbounds i32, ptr %0, i64 %58
  %63 = load i32, ptr %62, align 4
  %64 = add nuw nsw i64 %59, 1
  %65 = getelementptr inbounds nuw i32, ptr %2, i64 %59
  store i32 %63, ptr %65, align 4
  %66 = add i64 %60, 1
  %67 = icmp eq i64 %66, %55
  br i1 %67, label %68, label %57, !llvm.loop !16

68:                                               ; preds = %57, %51
  %69 = phi i64 [ poison, %51 ], [ %64, %57 ]
  %70 = phi i64 [ %52, %51 ], [ %61, %57 ]
  %71 = phi i64 [ %53, %51 ], [ %64, %57 ]
  %72 = sub nsw i64 %52, %23
  %73 = icmp ugt i64 %72, -4
  br i1 %73, label %103, label %74

74:                                               ; preds = %68
  %75 = getelementptr i8, ptr %0, i64 4
  %76 = getelementptr i8, ptr %2, i64 4
  %77 = getelementptr i8, ptr %0, i64 8
  %78 = getelementptr i8, ptr %2, i64 8
  %79 = getelementptr i8, ptr %0, i64 12
  %80 = getelementptr i8, ptr %2, i64 12
  br label %169

81:                                               ; preds = %5, %81
  %82 = phi i64 [ %99, %81 ], [ 0, %5 ]
  %83 = phi i32 [ %97, %81 ], [ 0, %5 ]
  %84 = phi i32 [ %94, %81 ], [ 0, %5 ]
  %85 = zext nneg i32 %84 to i64
  %86 = getelementptr inbounds nuw i32, ptr %0, i64 %85
  %87 = load i32, ptr %86, align 4
  %88 = zext nneg i32 %83 to i64
  %89 = getelementptr inbounds nuw i32, ptr %1, i64 %88
  %90 = load i32, ptr %89, align 4
  %91 = icmp slt i32 %87, %90
  %92 = tail call i32 @llvm.smin.i32(i32 %87, i32 %90)
  %93 = zext i1 %91 to i32
  %94 = add nuw nsw i32 %84, %93
  %95 = xor i1 %91, true
  %96 = zext i1 %95 to i32
  %97 = add nuw nsw i32 %83, %96
  %98 = getelementptr inbounds nuw i32, ptr %2, i64 %82
  store i32 %92, ptr %98, align 4
  %99 = add nuw nsw i64 %82, 1
  %100 = icmp slt i32 %94, %3
  %101 = icmp slt i32 %97, %4
  %102 = select i1 %100, i1 %101, i1 false
  br i1 %102, label %81, label %13, !llvm.loop !11

103:                                              ; preds = %68, %169, %49
  %104 = phi i64 [ %36, %49 ], [ %69, %68 ], [ %184, %169 ]
  %105 = trunc nuw i64 %104 to i32
  br label %106

106:                                              ; preds = %103, %15
  %107 = phi i32 [ %18, %15 ], [ %105, %103 ]
  %108 = icmp slt i32 %17, %4
  br i1 %108, label %109, label %205

109:                                              ; preds = %106
  %110 = zext i32 %107 to i64
  %111 = sext i32 %17 to i64
  %112 = sext i32 %4 to i64
  %113 = sub nsw i64 %112, %111
  %114 = icmp ult i64 %113, 12
  br i1 %114, label %140, label %115

115:                                              ; preds = %109
  %116 = shl nuw nsw i64 %110, 2
  %117 = add i64 %116, %7
  %118 = shl nsw i64 %111, 2
  %119 = add i64 %118, %6
  %120 = sub i64 %117, %119
  %121 = icmp ult i64 %120, 32
  br i1 %121, label %140, label %122

122:                                              ; preds = %115
  %123 = and i64 %113, -8
  %124 = add nsw i64 %123, %111
  %125 = add nsw i64 %123, %110
  %126 = getelementptr i32, ptr %1, i64 %111
  %127 = getelementptr i32, ptr %2, i64 %110
  br label %128

128:                                              ; preds = %128, %122
  %129 = phi i64 [ 0, %122 ], [ %136, %128 ]
  %130 = getelementptr i32, ptr %126, i64 %129
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %132 = load <4 x i32>, ptr %130, align 4
  %133 = load <4 x i32>, ptr %131, align 4
  %134 = getelementptr i32, ptr %127, i64 %129
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 16
  store <4 x i32> %132, ptr %134, align 4
  store <4 x i32> %133, ptr %135, align 4
  %136 = add nuw i64 %129, 8
  %137 = icmp eq i64 %136, %123
  br i1 %137, label %138, label %128, !llvm.loop !18

138:                                              ; preds = %128
  %139 = icmp eq i64 %113, %123
  br i1 %139, label %205, label %140

140:                                              ; preds = %115, %109, %138
  %141 = phi i64 [ %111, %115 ], [ %111, %109 ], [ %124, %138 ]
  %142 = phi i64 [ %110, %115 ], [ %110, %109 ], [ %125, %138 ]
  %143 = sub nsw i64 %112, %141
  %144 = and i64 %143, 3
  %145 = icmp eq i64 %144, 0
  br i1 %145, label %157, label %146

146:                                              ; preds = %140, %146
  %147 = phi i64 [ %150, %146 ], [ %141, %140 ]
  %148 = phi i64 [ %153, %146 ], [ %142, %140 ]
  %149 = phi i64 [ %155, %146 ], [ 0, %140 ]
  %150 = add nsw i64 %147, 1
  %151 = getelementptr inbounds i32, ptr %1, i64 %147
  %152 = load i32, ptr %151, align 4
  %153 = add nuw nsw i64 %148, 1
  %154 = getelementptr inbounds nuw i32, ptr %2, i64 %148
  store i32 %152, ptr %154, align 4
  %155 = add i64 %149, 1
  %156 = icmp eq i64 %155, %144
  br i1 %156, label %157, label %146, !llvm.loop !19

157:                                              ; preds = %146, %140
  %158 = phi i64 [ %141, %140 ], [ %150, %146 ]
  %159 = phi i64 [ %142, %140 ], [ %153, %146 ]
  %160 = sub nsw i64 %141, %112
  %161 = icmp ugt i64 %160, -4
  br i1 %161, label %205, label %162

162:                                              ; preds = %157
  %163 = getelementptr i8, ptr %1, i64 4
  %164 = getelementptr i8, ptr %2, i64 4
  %165 = getelementptr i8, ptr %1, i64 8
  %166 = getelementptr i8, ptr %2, i64 8
  %167 = getelementptr i8, ptr %1, i64 12
  %168 = getelementptr i8, ptr %2, i64 12
  br label %187

169:                                              ; preds = %169, %74
  %170 = phi i64 [ %70, %74 ], [ %181, %169 ]
  %171 = phi i64 [ %71, %74 ], [ %184, %169 ]
  %172 = getelementptr inbounds i32, ptr %0, i64 %170
  %173 = load i32, ptr %172, align 4
  %174 = getelementptr inbounds nuw i32, ptr %2, i64 %171
  store i32 %173, ptr %174, align 4
  %175 = getelementptr i32, ptr %75, i64 %170
  %176 = load i32, ptr %175, align 4
  %177 = getelementptr i32, ptr %76, i64 %171
  store i32 %176, ptr %177, align 4
  %178 = getelementptr i32, ptr %77, i64 %170
  %179 = load i32, ptr %178, align 4
  %180 = getelementptr i32, ptr %78, i64 %171
  store i32 %179, ptr %180, align 4
  %181 = add nsw i64 %170, 4
  %182 = getelementptr i32, ptr %79, i64 %170
  %183 = load i32, ptr %182, align 4
  %184 = add nuw nsw i64 %171, 4
  %185 = getelementptr i32, ptr %80, i64 %171
  store i32 %183, ptr %185, align 4
  %186 = icmp eq i64 %181, %23
  br i1 %186, label %103, label %169, !llvm.loop !20

187:                                              ; preds = %187, %162
  %188 = phi i64 [ %158, %162 ], [ %199, %187 ]
  %189 = phi i64 [ %159, %162 ], [ %202, %187 ]
  %190 = getelementptr inbounds i32, ptr %1, i64 %188
  %191 = load i32, ptr %190, align 4
  %192 = getelementptr inbounds nuw i32, ptr %2, i64 %189
  store i32 %191, ptr %192, align 4
  %193 = getelementptr i32, ptr %163, i64 %188
  %194 = load i32, ptr %193, align 4
  %195 = getelementptr i32, ptr %164, i64 %189
  store i32 %194, ptr %195, align 4
  %196 = getelementptr i32, ptr %165, i64 %188
  %197 = load i32, ptr %196, align 4
  %198 = getelementptr i32, ptr %166, i64 %189
  store i32 %197, ptr %198, align 4
  %199 = add nsw i64 %188, 4
  %200 = getelementptr i32, ptr %167, i64 %188
  %201 = load i32, ptr %200, align 4
  %202 = add nuw nsw i64 %189, 4
  %203 = getelementptr i32, ptr %168, i64 %189
  store i32 %201, ptr %203, align 4
  %204 = icmp eq i64 %199, %112
  br i1 %204, label %205, label %187, !llvm.loop !21

205:                                              ; preds = %157, %187, %138, %106
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\merging.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!18 = distinct !{!18, !9, !14, !15}
!19 = distinct !{!19, !17}
!20 = distinct !{!20, !9, !14}
!21 = distinct !{!21, !9, !14}
