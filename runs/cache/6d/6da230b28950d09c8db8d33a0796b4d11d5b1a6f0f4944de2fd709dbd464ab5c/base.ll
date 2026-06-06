; ModuleID = 'benchmarks\binary-search-tree-non-recursive-op.c'
source_filename = "benchmarks\\binary-search-tree-non-recursive-op.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = comdat any

$"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = comdat any

$"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = comdat any

$"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = comdat any

$"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be searched : \00", comdat, align 1
@"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"Enter the key to be inserted : \00", comdat, align 1
@"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [31 x i8] c"Enter the key to be deleted : \00", comdat, align 1
@"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Minimum key is %d\0A\00", comdat, align 1
@"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [19 x i8] c"Maximum key is %d\0A\00", comdat, align 1
@"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [32 x i8] c"%d already present in the tree\0A\00", comdat, align 1
@"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [14 x i8] c"%d not found\0A\00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display Tree\00", align 1
@str.1 = private unnamed_addr constant [9 x i8] c"2.Search\00", align 1
@str.2 = private unnamed_addr constant [20 x i8] c"3.Insert a new node\00", align 1
@str.3 = private unnamed_addr constant [16 x i8] c"4.Delete a node\00", align 1
@str.4 = private unnamed_addr constant [15 x i8] c"5.Find minimum\00", align 1
@str.5 = private unnamed_addr constant [15 x i8] c"6.Find maximum\00", align 1
@str.6 = private unnamed_addr constant [7 x i8] c"7.Quit\00", align 1
@str.8 = private unnamed_addr constant [14 x i8] c"Tree is empty\00", align 1
@str.9 = private unnamed_addr constant [10 x i8] c"Key found\00", align 1
@str.10 = private unnamed_addr constant [14 x i8] c"Key not found\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #11
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #11
  br label %3

3:                                                ; preds = %132, %0
  %4 = phi ptr [ null, %0 ], [ %133, %132 ]
  %5 = call i32 @putchar(i32 10)
  %6 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %7 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %11 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %12 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %13 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %14 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %15 = load i32, ptr %1, align 4
  switch i32 %15, label %132 [
    i32 7, label %165
    i32 1, label %16
    i32 2, label %17
    i32 3, label %39
    i32 4, label %72
    i32 5, label %134
    i32 6, label %149
  ]

16:                                               ; preds = %3
  call void @display(ptr noundef %4, i32 noundef 0)
  br label %132

17:                                               ; preds = %3
  %18 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %20 = load i32, ptr %2, align 4
  %21 = icmp eq ptr %4, null
  br i1 %21, label %35, label %22

22:                                               ; preds = %17, %31
  %23 = phi ptr [ %33, %31 ], [ %4, %17 ]
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load i32, ptr %24, align 8
  %26 = icmp slt i32 %20, %25
  br i1 %26, label %31, label %27

27:                                               ; preds = %22
  %28 = icmp sgt i32 %20, %25
  br i1 %28, label %29, label %37

29:                                               ; preds = %27
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 16
  br label %31

31:                                               ; preds = %29, %22
  %32 = phi ptr [ %30, %29 ], [ %23, %22 ]
  %33 = load ptr, ptr %32, align 8
  %34 = icmp eq ptr %33, null
  br i1 %34, label %35, label %22, !llvm.loop !8

35:                                               ; preds = %31, %17
  %36 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %132

37:                                               ; preds = %27
  %38 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  br label %132

39:                                               ; preds = %3
  %40 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@")
  %41 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %42 = load i32, ptr %2, align 4
  %43 = icmp eq ptr %4, null
  br i1 %43, label %59, label %44

44:                                               ; preds = %39, %55
  %45 = phi ptr [ %57, %55 ], [ %4, %39 ]
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = load i32, ptr %46, align 8
  %48 = icmp slt i32 %42, %47
  br i1 %48, label %55, label %49

49:                                               ; preds = %44
  %50 = icmp sgt i32 %42, %47
  br i1 %50, label %51, label %53

51:                                               ; preds = %49
  %52 = getelementptr inbounds nuw i8, ptr %45, i64 16
  br label %55

53:                                               ; preds = %49
  %54 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@", i32 noundef %42)
  br label %132

55:                                               ; preds = %51, %44
  %56 = phi ptr [ %52, %51 ], [ %45, %44 ]
  %57 = load ptr, ptr %56, align 8
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %44, !llvm.loop !11

59:                                               ; preds = %55, %39
  %60 = phi ptr [ null, %39 ], [ %45, %55 ]
  %61 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #12
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 8
  store i32 %42, ptr %62, align 8
  store ptr null, ptr %61, align 8
  %63 = getelementptr inbounds nuw i8, ptr %61, i64 16
  store ptr null, ptr %63, align 8
  %64 = icmp eq ptr %60, null
  br i1 %64, label %132, label %65

65:                                               ; preds = %59
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 8
  %67 = load i32, ptr %66, align 8
  %68 = icmp slt i32 %42, %67
  br i1 %68, label %69, label %70

69:                                               ; preds = %65
  store ptr %61, ptr %60, align 8
  br label %132

70:                                               ; preds = %65
  %71 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store ptr %61, ptr %71, align 8
  br label %132

72:                                               ; preds = %3
  %73 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@")
  %74 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %75 = load i32, ptr %2, align 4
  %76 = icmp eq ptr %4, null
  br i1 %76, label %93, label %77

77:                                               ; preds = %72
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %79 = load i32, ptr %78, align 8
  %80 = icmp eq i32 %75, %79
  br i1 %80, label %95, label %85

81:                                               ; preds = %85
  %82 = getelementptr inbounds nuw i8, ptr %91, i64 8
  %83 = load i32, ptr %82, align 8
  %84 = icmp eq i32 %75, %83
  br i1 %84, label %95, label %85, !llvm.loop !12

85:                                               ; preds = %77, %81
  %86 = phi i32 [ %83, %81 ], [ %79, %77 ]
  %87 = phi ptr [ %91, %81 ], [ %4, %77 ]
  %88 = icmp slt i32 %75, %86
  %89 = select i1 %88, i64 0, i64 16
  %90 = getelementptr inbounds nuw i8, ptr %87, i64 %89
  %91 = load ptr, ptr %90, align 8
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %81, !llvm.loop !12

93:                                               ; preds = %85, %72
  %94 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %75)
  br label %132

95:                                               ; preds = %81, %77
  %96 = phi ptr [ %4, %77 ], [ %91, %81 ]
  %97 = phi ptr [ null, %77 ], [ %87, %81 ]
  %98 = getelementptr inbounds nuw i8, ptr %96, i64 8
  %99 = load ptr, ptr %96, align 8
  %100 = icmp eq ptr %99, null
  br i1 %100, label %113, label %101

101:                                              ; preds = %95
  %102 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %103 = load ptr, ptr %102, align 8
  %104 = icmp eq ptr %103, null
  br i1 %104, label %113, label %105

105:                                              ; preds = %101, %105
  %106 = phi ptr [ %108, %105 ], [ %103, %101 ]
  %107 = phi ptr [ %106, %105 ], [ %96, %101 ]
  %108 = load ptr, ptr %106, align 8
  %109 = icmp eq ptr %108, null
  br i1 %109, label %110, label %105, !llvm.loop !13

110:                                              ; preds = %105
  %111 = getelementptr inbounds nuw i8, ptr %106, i64 8
  %112 = load i32, ptr %111, align 8
  store i32 %112, ptr %98, align 8
  br label %113

113:                                              ; preds = %110, %101, %95
  %114 = phi ptr [ %107, %110 ], [ %97, %101 ], [ %97, %95 ]
  %115 = phi ptr [ %106, %110 ], [ %96, %101 ], [ %96, %95 ]
  %116 = load ptr, ptr %115, align 8
  %117 = icmp eq ptr %116, null
  br i1 %117, label %118, label %121

118:                                              ; preds = %113
  %119 = getelementptr inbounds nuw i8, ptr %115, i64 16
  %120 = load ptr, ptr %119, align 8
  br label %121

121:                                              ; preds = %118, %113
  %122 = phi ptr [ %120, %118 ], [ %116, %113 ]
  %123 = icmp eq ptr %114, null
  br i1 %123, label %130, label %124

124:                                              ; preds = %121
  %125 = load ptr, ptr %114, align 8
  %126 = icmp eq ptr %115, %125
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  store ptr %122, ptr %114, align 8
  br label %130

128:                                              ; preds = %124
  %129 = getelementptr inbounds nuw i8, ptr %114, i64 16
  store ptr %122, ptr %129, align 8
  br label %130

130:                                              ; preds = %128, %127, %121
  %131 = phi ptr [ %4, %127 ], [ %4, %128 ], [ %122, %121 ]
  call void @free(ptr noundef %115)
  br label %132

132:                                              ; preds = %130, %93, %70, %69, %59, %53, %3, %159, %161, %143, %145, %35, %37, %16
  %133 = phi ptr [ %4, %16 ], [ %4, %35 ], [ %4, %37 ], [ %4, %143 ], [ %4, %145 ], [ %4, %159 ], [ %4, %161 ], [ %4, %3 ], [ %4, %53 ], [ %4, %69 ], [ %4, %70 ], [ %61, %59 ], [ %4, %93 ], [ %131, %130 ]
  br label %3, !llvm.loop !14

134:                                              ; preds = %3
  %135 = icmp eq ptr %4, null
  br i1 %135, label %140, label %136

136:                                              ; preds = %134, %136
  %137 = phi ptr [ %138, %136 ], [ %4, %134 ]
  %138 = load ptr, ptr %137, align 8
  %139 = icmp eq ptr %138, null
  br i1 %139, label %140, label %136, !llvm.loop !15

140:                                              ; preds = %136, %134
  %141 = phi ptr [ null, %134 ], [ %137, %136 ]
  %142 = icmp eq ptr %141, null
  br i1 %142, label %143, label %145

143:                                              ; preds = %140
  %144 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %132

145:                                              ; preds = %140
  %146 = getelementptr inbounds nuw i8, ptr %141, i64 8
  %147 = load i32, ptr %146, align 8
  %148 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@", i32 noundef %147)
  br label %132

149:                                              ; preds = %3
  %150 = icmp eq ptr %4, null
  br i1 %150, label %156, label %151

151:                                              ; preds = %149, %151
  %152 = phi ptr [ %154, %151 ], [ %4, %149 ]
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %154 = load ptr, ptr %153, align 8
  %155 = icmp eq ptr %154, null
  br i1 %155, label %156, label %151, !llvm.loop !16

156:                                              ; preds = %151, %149
  %157 = phi ptr [ null, %149 ], [ %152, %151 ]
  %158 = icmp eq ptr %157, null
  br i1 %158, label %159, label %161

159:                                              ; preds = %156
  %160 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  br label %132

161:                                              ; preds = %156
  %162 = getelementptr inbounds nuw i8, ptr %157, i64 8
  %163 = load i32, ptr %162, align 8
  %164 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@", i32 noundef %163)
  br label %132

165:                                              ; preds = %3
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #11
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
  call void @llvm.va_end.p0(ptr %2)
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
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #11
  ret i32 %7
}

; Function Attrs: nounwind uwtable
define dso_local void @display(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %18, %2
  %4 = phi ptr [ %0, %2 ], [ %22, %18 ]
  %5 = phi i32 [ %1, %2 ], [ %8, %18 ]
  %6 = icmp eq ptr %4, null
  br i1 %6, label %23, label %7

7:                                                ; preds = %3
  %8 = add nsw i32 %5, 1
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %10 = load ptr, ptr %9, align 8
  tail call void @display(ptr noundef %10, i32 noundef %8)
  %11 = tail call i32 @putchar(i32 10)
  %12 = icmp sgt i32 %5, 0
  br i1 %12, label %13, label %18

13:                                               ; preds = %7, %13
  %14 = phi i32 [ %16, %13 ], [ 0, %7 ]
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  %16 = add nuw nsw i32 %14, 1
  %17 = icmp eq i32 %16, %5
  br i1 %17, label %18, label %13, !llvm.loop !17

18:                                               ; preds = %13, %7
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %20 = load i32, ptr %19, align 8
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_02DPKJAMEF@?$CFd?$AA@", i32 noundef %20)
  %22 = load ptr, ptr %4, align 8
  br label %3

23:                                               ; preds = %3
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @search(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %17, label %4

4:                                                ; preds = %2, %13
  %5 = phi ptr [ %15, %13 ], [ %0, %2 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i32, ptr %6, align 8
  %8 = icmp slt i32 %1, %7
  br i1 %8, label %13, label %9

9:                                                ; preds = %4
  %10 = icmp sgt i32 %1, %7
  br i1 %10, label %11, label %17

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %13

13:                                               ; preds = %4, %11
  %14 = phi ptr [ %12, %11 ], [ %5, %4 ]
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %4, !llvm.loop !8

17:                                               ; preds = %9, %13, %2
  %18 = phi ptr [ null, %2 ], [ %5, %9 ], [ null, %13 ]
  ret ptr %18
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @insertNode(ptr noundef captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %19, label %4

4:                                                ; preds = %2, %15
  %5 = phi ptr [ %17, %15 ], [ %0, %2 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i32, ptr %6, align 8
  %8 = icmp slt i32 %1, %7
  br i1 %8, label %15, label %9

9:                                                ; preds = %4
  %10 = icmp sgt i32 %1, %7
  br i1 %10, label %11, label %13

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %15

13:                                               ; preds = %9
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@", i32 noundef %1)
  br label %32

15:                                               ; preds = %4, %11
  %16 = phi ptr [ %12, %11 ], [ %5, %4 ]
  %17 = load ptr, ptr %16, align 8
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %4, !llvm.loop !11

19:                                               ; preds = %15, %2
  %20 = phi ptr [ null, %2 ], [ %5, %15 ]
  %21 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #12
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store i32 %1, ptr %22, align 8
  store ptr null, ptr %21, align 8
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 16
  store ptr null, ptr %23, align 8
  %24 = icmp eq ptr %20, null
  br i1 %24, label %32, label %25

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 8
  %27 = load i32, ptr %26, align 8
  %28 = icmp slt i32 %1, %27
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  store ptr %21, ptr %20, align 8
  br label %32

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr %21, ptr %31, align 8
  br label %32

32:                                               ; preds = %30, %29, %19, %13
  %33 = phi ptr [ %0, %13 ], [ %0, %29 ], [ %0, %30 ], [ %21, %19 ]
  ret ptr %33
}

; Function Attrs: nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef captures(address, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %20, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i32, ptr %5, align 8
  %7 = icmp eq i32 %1, %6
  br i1 %7, label %22, label %12

8:                                                ; preds = %12
  %9 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = icmp eq i32 %1, %10
  br i1 %11, label %22, label %12, !llvm.loop !12

12:                                               ; preds = %4, %8
  %13 = phi i32 [ %10, %8 ], [ %6, %4 ]
  %14 = phi ptr [ %18, %8 ], [ %0, %4 ]
  %15 = icmp slt i32 %1, %13
  %16 = select i1 %15, i64 0, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 %16
  %18 = load ptr, ptr %17, align 8
  %19 = icmp eq ptr %18, null
  br i1 %19, label %20, label %8, !llvm.loop !12

20:                                               ; preds = %12, %2
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  br label %59

22:                                               ; preds = %8, %4
  %23 = phi ptr [ %0, %4 ], [ %18, %8 ]
  %24 = phi ptr [ null, %4 ], [ %14, %8 ]
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %26 = load ptr, ptr %23, align 8
  %27 = icmp eq ptr %26, null
  br i1 %27, label %40, label %28

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 16
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %40, label %32

32:                                               ; preds = %28, %32
  %33 = phi ptr [ %35, %32 ], [ %30, %28 ]
  %34 = phi ptr [ %33, %32 ], [ %23, %28 ]
  %35 = load ptr, ptr %33, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %32, !llvm.loop !13

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %39 = load i32, ptr %38, align 8
  store i32 %39, ptr %25, align 8
  br label %40

40:                                               ; preds = %37, %28, %22
  %41 = phi ptr [ %34, %37 ], [ %24, %28 ], [ %24, %22 ]
  %42 = phi ptr [ %33, %37 ], [ %23, %28 ], [ %23, %22 ]
  %43 = load ptr, ptr %42, align 8
  %44 = icmp eq ptr %43, null
  br i1 %44, label %45, label %48

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %47 = load ptr, ptr %46, align 8
  br label %48

48:                                               ; preds = %40, %45
  %49 = phi ptr [ %47, %45 ], [ %43, %40 ]
  %50 = icmp eq ptr %41, null
  br i1 %50, label %57, label %51

51:                                               ; preds = %48
  %52 = load ptr, ptr %41, align 8
  %53 = icmp eq ptr %42, %52
  br i1 %53, label %54, label %55

54:                                               ; preds = %51
  store ptr %49, ptr %41, align 8
  br label %57

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw i8, ptr %41, i64 16
  store ptr %49, ptr %56, align 8
  br label %57

57:                                               ; preds = %48, %54, %55
  %58 = phi ptr [ %0, %54 ], [ %0, %55 ], [ %49, %48 ]
  tail call void @free(ptr noundef %42)
  br label %59

59:                                               ; preds = %57, %20
  %60 = phi ptr [ %0, %20 ], [ %58, %57 ]
  ret ptr %60
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @Min(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %7, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %5, %3 ], [ %0, %1 ]
  %5 = load ptr, ptr %4, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %3, !llvm.loop !15

7:                                                ; preds = %3, %1
  %8 = phi ptr [ null, %1 ], [ %4, %3 ]
  ret ptr %8
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local ptr @Max(ptr noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %8, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %6, %3 ], [ %0, %1 ]
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %6 = load ptr, ptr %5, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %3, !llvm.loop !16

8:                                                ; preds = %3, %1
  %9 = phi ptr [ null, %1 ], [ %4, %3 ]
  ret ptr %9
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @getnode(i32 noundef %0) local_unnamed_addr #4 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #12
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %3, align 8
  store ptr null, ptr %2, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #10

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind }
attributes #11 = { nounwind }
attributes #12 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-search-tree-non-recursive-op.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !9, !10}
!12 = distinct !{!12, !9, !10}
!13 = distinct !{!13, !9, !10}
!14 = distinct !{!14, !10}
!15 = distinct !{!15, !9, !10}
!16 = distinct !{!16, !9, !10}
!17 = distinct !{!17, !9, !10}
