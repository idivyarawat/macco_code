; ModuleID = 'benchmarks\single-linked-list.c'
source_filename = "benchmarks\\single-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = comdat any

$"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = comdat any

$"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = comdat any

$"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = comdat any

$"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be searched : \00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the position at which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"You can insert only upto %dth position\0A\0A\00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"List is :   \00", comdat, align 1
@"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%d  \00", comdat, align 1
@"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [30 x i8] c"Number of nodes in list = %d\0A\00", comdat, align 1
@"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d not found in list\0A\00", comdat, align 1
@"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"%d is at position %d\0A\00", comdat, align 1
@"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [25 x i8] c"Element %d not in list\0A\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display list\00", align 1
@str.1 = private unnamed_addr constant [28 x i8] c"2.Count the number of nodes\00", align 1
@str.2 = private unnamed_addr constant [24 x i8] c"3.Search for an element\00", align 1
@str.3 = private unnamed_addr constant [57 x i8] c"4.Insert in empty list / Insert in beginning of the list\00", align 1
@str.4 = private unnamed_addr constant [39 x i8] c"5.Insert a node at the end of the list\00", align 1
@str.5 = private unnamed_addr constant [39 x i8] c"6.Insert a node after a specified node\00", align 1
@str.6 = private unnamed_addr constant [40 x i8] c"7.Insert a node before a specified node\00", align 1
@str.7 = private unnamed_addr constant [36 x i8] c"8.Insert a node at a given position\00", align 1
@str.8 = private unnamed_addr constant [16 x i8] c"9.Delete a node\00", align 1
@str.9 = private unnamed_addr constant [20 x i8] c"10.Reverse the list\00", align 1
@str.10 = private unnamed_addr constant [9 x i8] c"11.Quit\0A\00", align 1
@str.11 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.14 = private unnamed_addr constant [14 x i8] c"List is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #12
  %5 = tail call ptr @createList(ptr noundef null)
  br label %6

6:                                                ; preds = %215, %0
  %7 = phi ptr [ %5, %0 ], [ %216, %215 ]
  %8 = call i32 @putchar(i32 10)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %11 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %12 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %13 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %17 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %18 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %19 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %20 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %21 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %22 = load i32, ptr %1, align 4
  switch i32 %22, label %213 [
    i32 11, label %217
    i32 1, label %23
    i32 2, label %38
    i32 3, label %50
    i32 4, label %69
    i32 5, label %75
    i32 6, label %88
    i32 7, label %111
    i32 8, label %142
    i32 9, label %178
    i32 10, label %205
  ]

23:                                               ; preds = %6
  %24 = icmp eq ptr %7, null
  br i1 %24, label %25, label %27

25:                                               ; preds = %23
  %26 = call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %215

27:                                               ; preds = %23
  %28 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %29

29:                                               ; preds = %29, %27
  %30 = phi ptr [ %7, %27 ], [ %34, %29 ]
  %31 = load i32, ptr %30, align 8
  %32 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %31)
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 8
  %34 = load ptr, ptr %33, align 8
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %29, !llvm.loop !8

36:                                               ; preds = %29
  %37 = call i32 @putchar(i32 10)
  br label %215

38:                                               ; preds = %6
  %39 = icmp eq ptr %7, null
  br i1 %39, label %47, label %40

40:                                               ; preds = %38, %40
  %41 = phi ptr [ %45, %40 ], [ %7, %38 ]
  %42 = phi i32 [ %43, %40 ], [ 0, %38 ]
  %43 = add nuw nsw i32 %42, 1
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 8
  %45 = load ptr, ptr %44, align 8
  %46 = icmp eq ptr %45, null
  br i1 %46, label %47, label %40, !llvm.loop !11

47:                                               ; preds = %40, %38
  %48 = phi i32 [ 0, %38 ], [ %43, %40 ]
  %49 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@", i32 noundef %48)
  br label %215

50:                                               ; preds = %6
  %51 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@")
  %52 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %53 = load i32, ptr %2, align 4
  %54 = icmp eq ptr %7, null
  br i1 %54, label %65, label %55

55:                                               ; preds = %50, %60
  %56 = phi i32 [ %61, %60 ], [ 1, %50 ]
  %57 = phi ptr [ %63, %60 ], [ %7, %50 ]
  %58 = load i32, ptr %57, align 8
  %59 = icmp eq i32 %58, %53
  br i1 %59, label %67, label %60

60:                                               ; preds = %55
  %61 = add nuw nsw i32 %56, 1
  %62 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %63 = load ptr, ptr %62, align 8
  %64 = icmp eq ptr %63, null
  br i1 %64, label %65, label %55, !llvm.loop !12

65:                                               ; preds = %60, %50
  %66 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %53)
  br label %215

67:                                               ; preds = %55
  %68 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %53, i32 noundef %56)
  br label %215

69:                                               ; preds = %6
  %70 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %71 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %72 = load i32, ptr %2, align 4
  %73 = call noalias noundef dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %72, ptr %73, align 8
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 8
  store ptr %7, ptr %74, align 8
  br label %215

75:                                               ; preds = %6
  %76 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %77 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %78 = load i32, ptr %2, align 4
  %79 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %78, ptr %79, align 8
  br label %80

80:                                               ; preds = %80, %75
  %81 = phi ptr [ %7, %75 ], [ %83, %80 ]
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load ptr, ptr %82, align 8
  %84 = icmp eq ptr %83, null
  br i1 %84, label %85, label %80, !llvm.loop !13

85:                                               ; preds = %80
  %86 = getelementptr inbounds nuw i8, ptr %81, i64 8
  store ptr %79, ptr %86, align 8
  %87 = getelementptr inbounds nuw i8, ptr %79, i64 8
  store ptr null, ptr %87, align 8
  br label %215

88:                                               ; preds = %6
  %89 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %90 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %91 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %92 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %93 = load i32, ptr %3, align 4
  %94 = load i32, ptr %2, align 4
  %95 = icmp eq ptr %7, null
  br i1 %95, label %104, label %96

96:                                               ; preds = %88, %100
  %97 = phi ptr [ %102, %100 ], [ %7, %88 ]
  %98 = load i32, ptr %97, align 8
  %99 = icmp eq i32 %98, %93
  br i1 %99, label %106, label %100

100:                                              ; preds = %96
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 8
  %102 = load ptr, ptr %101, align 8
  %103 = icmp eq ptr %102, null
  br i1 %103, label %104, label %96, !llvm.loop !14

104:                                              ; preds = %100, %88
  %105 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %93)
  br label %215

106:                                              ; preds = %96
  %107 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %94, ptr %107, align 8
  %108 = getelementptr inbounds nuw i8, ptr %97, i64 8
  %109 = load ptr, ptr %108, align 8
  %110 = getelementptr inbounds nuw i8, ptr %107, i64 8
  store ptr %109, ptr %110, align 8
  store ptr %107, ptr %108, align 8
  br label %215

111:                                              ; preds = %6
  %112 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %113 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %114 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %115 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %116 = load i32, ptr %3, align 4
  %117 = load i32, ptr %2, align 4
  %118 = icmp eq ptr %7, null
  br i1 %118, label %119, label %121

119:                                              ; preds = %111
  %120 = call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %215

121:                                              ; preds = %111
  %122 = load i32, ptr %7, align 8
  %123 = icmp eq i32 %116, %122
  br i1 %123, label %124, label %127

124:                                              ; preds = %121
  %125 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %117, ptr %125, align 8
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 8
  store ptr %7, ptr %126, align 8
  br label %215

127:                                              ; preds = %121, %132
  %128 = phi ptr [ %130, %132 ], [ %7, %121 ]
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 8
  %130 = load ptr, ptr %129, align 8
  %131 = icmp eq ptr %130, null
  br i1 %131, label %135, label %132

132:                                              ; preds = %127
  %133 = load i32, ptr %130, align 8
  %134 = icmp eq i32 %133, %116
  br i1 %134, label %137, label %127, !llvm.loop !15

135:                                              ; preds = %127
  %136 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %116)
  br label %215

137:                                              ; preds = %132
  %138 = getelementptr inbounds nuw i8, ptr %128, i64 8
  %139 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %117, ptr %139, align 8
  %140 = load ptr, ptr %138, align 8
  %141 = getelementptr inbounds nuw i8, ptr %139, i64 8
  store ptr %140, ptr %141, align 8
  store ptr %139, ptr %138, align 8
  br label %215

142:                                              ; preds = %6
  %143 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %144 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %145 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@")
  %146 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %4)
  %147 = load i32, ptr %4, align 4
  %148 = load i32, ptr %2, align 4
  %149 = icmp eq i32 %147, 1
  br i1 %149, label %155, label %150

150:                                              ; preds = %142
  %151 = add nsw i32 %147, -1
  %152 = icmp sgt i32 %147, 2
  %153 = icmp ne ptr %7, null
  %154 = and i1 %153, %152
  br i1 %154, label %158, label %167

155:                                              ; preds = %142
  %156 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %148, ptr %156, align 8
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 8
  store ptr %7, ptr %157, align 8
  br label %215

158:                                              ; preds = %150, %158
  %159 = phi i32 [ %163, %158 ], [ 1, %150 ]
  %160 = phi ptr [ %162, %158 ], [ %7, %150 ]
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8
  %162 = load ptr, ptr %161, align 8
  %163 = add nuw nsw i32 %159, 1
  %164 = icmp slt i32 %163, %151
  %165 = icmp ne ptr %162, null
  %166 = select i1 %164, i1 %165, i1 false
  br i1 %166, label %158, label %167, !llvm.loop !16

167:                                              ; preds = %158, %150
  %168 = phi ptr [ %7, %150 ], [ %162, %158 ]
  %169 = phi i32 [ 1, %150 ], [ %163, %158 ]
  %170 = icmp eq ptr %168, null
  br i1 %170, label %171, label %173

171:                                              ; preds = %167
  %172 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@", i32 noundef %169)
  br label %215

173:                                              ; preds = %167
  %174 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %148, ptr %174, align 8
  %175 = getelementptr inbounds nuw i8, ptr %168, i64 8
  %176 = load ptr, ptr %175, align 8
  %177 = getelementptr inbounds nuw i8, ptr %174, i64 8
  store ptr %176, ptr %177, align 8
  store ptr %174, ptr %175, align 8
  br label %215

178:                                              ; preds = %6
  %179 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %180 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %181 = load i32, ptr %2, align 4
  %182 = icmp eq ptr %7, null
  br i1 %182, label %183, label %185

183:                                              ; preds = %178
  %184 = call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %215

185:                                              ; preds = %178
  %186 = load i32, ptr %7, align 8
  %187 = icmp eq i32 %186, %181
  br i1 %187, label %188, label %191

188:                                              ; preds = %185
  %189 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %190 = load ptr, ptr %189, align 8
  call void @free(ptr noundef %7)
  br label %215

191:                                              ; preds = %185, %196
  %192 = phi ptr [ %194, %196 ], [ %7, %185 ]
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 8
  %194 = load ptr, ptr %193, align 8
  %195 = icmp eq ptr %194, null
  br i1 %195, label %199, label %196

196:                                              ; preds = %191
  %197 = load i32, ptr %194, align 8
  %198 = icmp eq i32 %197, %181
  br i1 %198, label %201, label %191, !llvm.loop !17

199:                                              ; preds = %191
  %200 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@", i32 noundef %181)
  br label %215

201:                                              ; preds = %196
  %202 = getelementptr inbounds nuw i8, ptr %192, i64 8
  %203 = getelementptr inbounds nuw i8, ptr %194, i64 8
  %204 = load ptr, ptr %203, align 8
  store ptr %204, ptr %202, align 8
  call void @free(ptr noundef %194)
  br label %215

205:                                              ; preds = %6
  %206 = icmp eq ptr %7, null
  br i1 %206, label %215, label %207

207:                                              ; preds = %205, %207
  %208 = phi ptr [ %211, %207 ], [ %7, %205 ]
  %209 = phi ptr [ %208, %207 ], [ null, %205 ]
  %210 = getelementptr inbounds nuw i8, ptr %208, i64 8
  %211 = load ptr, ptr %210, align 8
  store ptr %209, ptr %210, align 8
  %212 = icmp eq ptr %211, null
  br i1 %212, label %215, label %207, !llvm.loop !18

213:                                              ; preds = %6
  %214 = call i32 @puts(ptr nonnull dereferenceable(1) @str.11)
  br label %215

215:                                              ; preds = %207, %205, %201, %199, %188, %183, %173, %171, %155, %137, %135, %124, %119, %106, %104, %67, %65, %36, %25, %213, %85, %69, %47
  %216 = phi ptr [ %7, %213 ], [ %7, %47 ], [ %73, %69 ], [ %7, %85 ], [ %7, %25 ], [ %7, %36 ], [ %7, %65 ], [ %7, %67 ], [ %7, %104 ], [ %7, %106 ], [ null, %119 ], [ %125, %124 ], [ %7, %137 ], [ %7, %135 ], [ %156, %155 ], [ %7, %173 ], [ %7, %171 ], [ null, %183 ], [ %190, %188 ], [ %7, %201 ], [ %7, %199 ], [ null, %205 ], [ %208, %207 ]
  br label %6, !llvm.loop !19

217:                                              ; preds = %6
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #12
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @createList(ptr noundef %0) local_unnamed_addr #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #12
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %33, label %8

8:                                                ; preds = %1
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %11 = load i32, ptr %3, align 4
  %12 = call noalias noundef dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %11, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %0, ptr %13, align 8
  %14 = load i32, ptr %2, align 4
  %15 = icmp slt i32 %14, 2
  br i1 %15, label %33, label %16

16:                                               ; preds = %8, %27
  %17 = phi i32 [ %30, %27 ], [ 2, %8 ]
  %18 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %19 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %20 = load i32, ptr %3, align 4
  %21 = call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %20, ptr %21, align 8
  br label %22

22:                                               ; preds = %22, %16
  %23 = phi ptr [ %12, %16 ], [ %25, %22 ]
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %25 = load ptr, ptr %24, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %22, !llvm.loop !13

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr %23, i64 8
  store ptr %21, ptr %28, align 8
  %29 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store ptr null, ptr %29, align 8
  %30 = add nuw nsw i32 %17, 1
  %31 = load i32, ptr %2, align 4
  %32 = icmp slt i32 %17, %31
  br i1 %32, label %16, label %33, !llvm.loop !20

33:                                               ; preds = %27, %8, %1
  %34 = phi ptr [ %0, %1 ], [ %12, %8 ], [ %12, %27 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #12
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #12
  ret ptr %34
}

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
  call void @llvm.va_end.p0(ptr %2)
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
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #12
  ret i32 %7
}

; Function Attrs: nounwind uwtable
define dso_local void @displayList(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %16

5:                                                ; preds = %1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@")
  br label %7

7:                                                ; preds = %5, %7
  %8 = phi ptr [ %0, %5 ], [ %12, %7 ]
  %9 = load i32, ptr %8, align 8
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %7, !llvm.loop !8

14:                                               ; preds = %7
  %15 = tail call i32 @putchar(i32 10)
  br label %16

16:                                               ; preds = %14, %3
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @countNodes(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %10, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %8, %3 ], [ %0, %1 ]
  %5 = phi i32 [ %6, %3 ], [ 0, %1 ]
  %6 = add nuw nsw i32 %5, 1
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = load ptr, ptr %7, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %3, !llvm.loop !11

10:                                               ; preds = %3, %1
  %11 = phi i32 [ 0, %1 ], [ %6, %3 ]
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@", i32 noundef %11)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @search(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %14, label %4

4:                                                ; preds = %2, %9
  %5 = phi i32 [ %10, %9 ], [ 1, %2 ]
  %6 = phi ptr [ %12, %9 ], [ %0, %2 ]
  %7 = load i32, ptr %6, align 8
  %8 = icmp eq i32 %7, %1
  br i1 %8, label %16, label %9

9:                                                ; preds = %4
  %10 = add nuw nsw i32 %5, 1
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %4, !llvm.loop !12

14:                                               ; preds = %9, %2
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@", i32 noundef %1)
  br label %18

16:                                               ; preds = %4
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@", i32 noundef %1, i32 noundef %5)
  br label %18

18:                                               ; preds = %16, %14
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %3, align 8
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %0, ptr %4, align 8
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %3, align 8
  br label %4

4:                                                ; preds = %4, %2
  %5 = phi ptr [ %0, %2 ], [ %7, %4 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load ptr, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %4, !llvm.loop !13

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %3, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr null, ptr %11, align 8
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @insertAfter(ptr noundef captures(address_is_null) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %13, label %5

5:                                                ; preds = %3, %9
  %6 = phi ptr [ %11, %9 ], [ %0, %3 ]
  %7 = load i32, ptr %6, align 8
  %8 = icmp eq i32 %7, %2
  br i1 %8, label %15, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %11 = load ptr, ptr %10, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %5, !llvm.loop !14

13:                                               ; preds = %9, %3
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  br label %20

15:                                               ; preds = %5
  %16 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %16, align 8
  %17 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %18 = load ptr, ptr %17, align 8
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store ptr %18, ptr %19, align 8
  store ptr %16, ptr %17, align 8
  br label %20

20:                                               ; preds = %15, %13
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @insertBefore(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %3
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %28

7:                                                ; preds = %3
  %8 = load i32, ptr %0, align 8
  %9 = icmp eq i32 %2, %8
  br i1 %9, label %10, label %13

10:                                               ; preds = %7
  %11 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store ptr %0, ptr %12, align 8
  br label %28

13:                                               ; preds = %7, %18
  %14 = phi ptr [ %16, %18 ], [ %0, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %16 = load ptr, ptr %15, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %21, label %18

18:                                               ; preds = %13
  %19 = load i32, ptr %16, align 8
  %20 = icmp eq i32 %19, %2
  br i1 %20, label %23, label %13, !llvm.loop !15

21:                                               ; preds = %13
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  br label %28

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %25 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %25, align 8
  %26 = load ptr, ptr %24, align 8
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 8
  store ptr %26, ptr %27, align 8
  store ptr %25, ptr %24, align 8
  br label %28

28:                                               ; preds = %21, %23, %10, %5
  %29 = phi ptr [ null, %5 ], [ %11, %10 ], [ %0, %23 ], [ %0, %21 ]
  ret ptr %29
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @insertAtPosition(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq i32 %2, 1
  br i1 %4, label %10, label %5

5:                                                ; preds = %3
  %6 = add nsw i32 %2, -1
  %7 = icmp sgt i32 %2, 2
  %8 = icmp ne ptr %0, null
  %9 = and i1 %7, %8
  br i1 %9, label %13, label %22

10:                                               ; preds = %3
  %11 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store ptr %0, ptr %12, align 8
  br label %33

13:                                               ; preds = %5, %13
  %14 = phi i32 [ %18, %13 ], [ 1, %5 ]
  %15 = phi ptr [ %17, %13 ], [ %0, %5 ]
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %17 = load ptr, ptr %16, align 8
  %18 = add nuw nsw i32 %14, 1
  %19 = icmp slt i32 %18, %6
  %20 = icmp ne ptr %17, null
  %21 = select i1 %19, i1 %20, i1 false
  br i1 %21, label %13, label %22, !llvm.loop !16

22:                                               ; preds = %13, %5
  %23 = phi ptr [ %0, %5 ], [ %17, %13 ]
  %24 = phi i32 [ 1, %5 ], [ %18, %13 ]
  %25 = icmp eq ptr %23, null
  br i1 %25, label %26, label %28

26:                                               ; preds = %22
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@", i32 noundef %24)
  br label %33

28:                                               ; preds = %22
  %29 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #13
  store i32 %1, ptr %29, align 8
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %31 = load ptr, ptr %30, align 8
  %32 = getelementptr inbounds nuw i8, ptr %29, i64 8
  store ptr %31, ptr %32, align 8
  store ptr %29, ptr %30, align 8
  br label %33

33:                                               ; preds = %26, %28, %10
  %34 = phi ptr [ %11, %10 ], [ %0, %28 ], [ %0, %26 ]
  ret ptr %34
}

; Function Attrs: nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  br label %26

6:                                                ; preds = %2
  %7 = load i32, ptr %0, align 8
  %8 = icmp eq i32 %7, %1
  br i1 %8, label %9, label %12

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load ptr, ptr %10, align 8
  tail call void @free(ptr noundef %0)
  br label %26

12:                                               ; preds = %6, %17
  %13 = phi ptr [ %15, %17 ], [ %0, %6 ]
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %15 = load ptr, ptr %14, align 8
  %16 = icmp eq ptr %15, null
  br i1 %16, label %20, label %17

17:                                               ; preds = %12
  %18 = load i32, ptr %15, align 8
  %19 = icmp eq i32 %18, %1
  br i1 %19, label %22, label %12, !llvm.loop !17

20:                                               ; preds = %12
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@", i32 noundef %1)
  br label %26

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %25 = load ptr, ptr %24, align 8
  store ptr %25, ptr %23, align 8
  tail call void @free(ptr noundef %15)
  br label %26

26:                                               ; preds = %20, %22, %9, %4
  %27 = phi ptr [ null, %4 ], [ %11, %9 ], [ %0, %22 ], [ %0, %20 ]
  ret ptr %27
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local ptr @reverseList(ptr noundef %0) local_unnamed_addr #5 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %9, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %7, %3 ], [ %0, %1 ]
  %5 = phi ptr [ %4, %3 ], [ null, %1 ]
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %7 = load ptr, ptr %6, align 8
  store ptr %5, ptr %6, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %3, !llvm.loop !18

9:                                                ; preds = %3, %1
  %10 = phi ptr [ null, %1 ], [ %4, %3 ]
  ret ptr %10
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #10

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #10

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #9 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #11

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nofree nounwind }
attributes #12 = { nounwind }
attributes #13 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\single-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!14 = distinct !{!14, !9, !10}
!15 = distinct !{!15, !9, !10}
!16 = distinct !{!16, !9, !10}
!17 = distinct !{!17, !9, !10}
!18 = distinct !{!18, !9, !10}
!19 = distinct !{!19, !10}
!20 = distinct !{!20, !9, !10}
