; ModuleID = 'benchmarks\doubly-linked-list.c'
source_filename = "benchmarks\\doubly-linked-list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$scanf = comdat any

$__local_stdio_printf_options = comdat any

$__local_stdio_scanf_options = comdat any

$"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = comdat any

$"??_C@_02DPKJAMEF@?$CFd?$AA@" = comdat any

$"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = comdat any

$"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = comdat any

$"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = comdat any

$"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = comdat any

$"??_C@_03JDANDILB@?$CFd?5?$AA@" = comdat any

$"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = comdat any

$"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = comdat any

$"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = comdat any

$"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = comdat any

$"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = comdat any

@"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [21 x i8] c"Enter your choice : \00", comdat, align 1
@"??_C@_02DPKJAMEF@?$CFd?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%d\00", comdat, align 1
@"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" = linkonce_odr dso_local unnamed_addr constant [36 x i8] c"Enter the element to be inserted : \00", comdat, align 1
@"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" = linkonce_odr dso_local unnamed_addr constant [43 x i8] c"Enter the element after which to insert : \00", comdat, align 1
@"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" = linkonce_odr dso_local unnamed_addr constant [44 x i8] c"Enter the element before which to insert : \00", comdat, align 1
@"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" = linkonce_odr dso_local unnamed_addr constant [35 x i8] c"Enter the element to be deleted : \00", comdat, align 1
@"??_C@_03JDANDILB@?$CFd?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d \00", comdat, align 1
@"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [29 x i8] c"Enter the number of nodes : \00", comdat, align 1
@"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" = linkonce_odr dso_local unnamed_addr constant [42 x i8] c"Enter the first element to be inserted : \00", comdat, align 1
@"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" = linkonce_odr dso_local unnamed_addr constant [41 x i8] c"Enter the next element to be inserted : \00", comdat, align 1
@"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [28 x i8] c"%d not present in the list\0A\00", comdat, align 1
@"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Element %d not found\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@__local_stdio_scanf_options._OptionsStorage = internal global i64 0, align 8
@str = private unnamed_addr constant [15 x i8] c"1.Display List\00", align 1
@str.1 = private unnamed_addr constant [23 x i8] c"2.Insert in empty list\00", align 1
@str.2 = private unnamed_addr constant [41 x i8] c"3.Insert a node in beginning of the list\00", align 1
@str.3 = private unnamed_addr constant [39 x i8] c"4.Insert a node at the end of the list\00", align 1
@str.4 = private unnamed_addr constant [39 x i8] c"5.Insert a node after a specified node\00", align 1
@str.5 = private unnamed_addr constant [40 x i8] c"6.Insert a node before a specified node\00", align 1
@str.6 = private unnamed_addr constant [16 x i8] c"7.Delete a node\00", align 1
@str.7 = private unnamed_addr constant [19 x i8] c"8.Reverse the list\00", align 1
@str.8 = private unnamed_addr constant [7 x i8] c"9.Quit\00", align 1
@str.9 = private unnamed_addr constant [13 x i8] c"Wrong choice\00", align 1
@str.10 = private unnamed_addr constant [10 x i8] c"List is :\00", align 1
@str.13 = private unnamed_addr constant [14 x i8] c"List is empty\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #13
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #13
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #13
  %4 = tail call ptr @createList(ptr poison)
  br label %5

5:                                                ; preds = %138, %0
  %6 = phi ptr [ %4, %0 ], [ %139, %138 ]
  %7 = call i32 @putchar(i32 10)
  %8 = call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %9 = call i32 @puts(ptr nonnull dereferenceable(1) @str.1)
  %10 = call i32 @puts(ptr nonnull dereferenceable(1) @str.2)
  %11 = call i32 @puts(ptr nonnull dereferenceable(1) @str.3)
  %12 = call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %13 = call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  %14 = call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  %15 = call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %16 = call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %17 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@")
  %18 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %1)
  %19 = load i32, ptr %1, align 4
  switch i32 %19, label %146 [
    i32 9, label %148
    i32 1, label %20
    i32 2, label %36
    i32 3, label %43
    i32 4, label %50
    i32 5, label %64
    i32 6, label %92
    i32 7, label %127
    i32 8, label %132
  ]

20:                                               ; preds = %5
  %21 = icmp eq ptr %6, null
  br i1 %21, label %22, label %24

22:                                               ; preds = %20
  %23 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %138

24:                                               ; preds = %20
  %25 = call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %26

26:                                               ; preds = %26, %24
  %27 = phi ptr [ %6, %24 ], [ %32, %26 ]
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %29 = load i32, ptr %28, align 8
  %30 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %29)
  %31 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %32 = load ptr, ptr %31, align 8
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %26, !llvm.loop !8

34:                                               ; preds = %26
  %35 = call i32 @putchar(i32 10)
  br label %138

36:                                               ; preds = %5
  %37 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %38 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %39 = load i32, ptr %2, align 4
  %40 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i32 %39, ptr %41, align 8
  store ptr null, ptr %40, align 8
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store ptr null, ptr %42, align 8
  br label %138

43:                                               ; preds = %5
  %44 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %45 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %46 = load i32, ptr %2, align 4
  %47 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 8
  store i32 %46, ptr %48, align 8
  store ptr null, ptr %47, align 8
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 16
  store ptr %6, ptr %49, align 8
  store ptr %47, ptr %6, align 8
  br label %138

50:                                               ; preds = %5
  %51 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %52 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %53 = load i32, ptr %2, align 4
  %54 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 8
  store i32 %53, ptr %55, align 8
  br label %56

56:                                               ; preds = %56, %50
  %57 = phi ptr [ %6, %50 ], [ %59, %56 ]
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 16
  %59 = load ptr, ptr %58, align 8
  %60 = icmp eq ptr %59, null
  br i1 %60, label %61, label %56, !llvm.loop !10

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %57, i64 16
  store ptr %54, ptr %62, align 8
  %63 = getelementptr inbounds nuw i8, ptr %54, i64 16
  store ptr null, ptr %63, align 8
  store ptr %57, ptr %54, align 8
  br label %138

64:                                               ; preds = %5
  %65 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %66 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %67 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@")
  %68 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %69 = load i32, ptr %3, align 4
  %70 = load i32, ptr %2, align 4
  %71 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 8
  store i32 %70, ptr %72, align 8
  %73 = icmp eq ptr %6, null
  br i1 %73, label %83, label %74

74:                                               ; preds = %64, %79
  %75 = phi ptr [ %81, %79 ], [ %6, %64 ]
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 8
  %77 = load i32, ptr %76, align 8
  %78 = icmp eq i32 %77, %69
  br i1 %78, label %85, label %79

79:                                               ; preds = %74
  %80 = getelementptr inbounds nuw i8, ptr %75, i64 16
  %81 = load ptr, ptr %80, align 8
  %82 = icmp eq ptr %81, null
  br i1 %82, label %83, label %74, !llvm.loop !11

83:                                               ; preds = %79, %64
  %84 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %69)
  br label %138

85:                                               ; preds = %74
  store ptr %75, ptr %71, align 8
  %86 = getelementptr inbounds nuw i8, ptr %75, i64 16
  %87 = load ptr, ptr %86, align 8
  %88 = getelementptr inbounds nuw i8, ptr %71, i64 16
  store ptr %87, ptr %88, align 8
  %89 = icmp eq ptr %87, null
  br i1 %89, label %91, label %90

90:                                               ; preds = %85
  store ptr %71, ptr %87, align 8
  br label %91

91:                                               ; preds = %90, %85
  store ptr %71, ptr %86, align 8
  br label %138

92:                                               ; preds = %5
  %93 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@")
  %94 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %95 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@")
  %96 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %97 = load i32, ptr %3, align 4
  %98 = load i32, ptr %2, align 4
  %99 = icmp eq ptr %6, null
  br i1 %99, label %100, label %102

100:                                              ; preds = %92
  %101 = call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %138

102:                                              ; preds = %92
  %103 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %104 = load i32, ptr %103, align 8
  %105 = icmp eq i32 %104, %97
  br i1 %105, label %106, label %110

106:                                              ; preds = %102
  %107 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 8
  store i32 %98, ptr %108, align 8
  store ptr null, ptr %107, align 8
  %109 = getelementptr inbounds nuw i8, ptr %107, i64 16
  store ptr %6, ptr %109, align 8
  store ptr %107, ptr %6, align 8
  br label %138

110:                                              ; preds = %102, %115
  %111 = phi ptr [ %117, %115 ], [ %6, %102 ]
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 8
  %113 = load i32, ptr %112, align 8
  %114 = icmp eq i32 %113, %97
  br i1 %114, label %121, label %115

115:                                              ; preds = %110
  %116 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %117 = load ptr, ptr %116, align 8
  %118 = icmp eq ptr %117, null
  br i1 %118, label %119, label %110, !llvm.loop !12

119:                                              ; preds = %115
  %120 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %97)
  br label %138

121:                                              ; preds = %110
  %122 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 8
  store i32 %98, ptr %123, align 8
  %124 = load ptr, ptr %111, align 8
  store ptr %124, ptr %122, align 8
  %125 = getelementptr inbounds nuw i8, ptr %122, i64 16
  store ptr %111, ptr %125, align 8
  %126 = getelementptr inbounds nuw i8, ptr %124, i64 16
  store ptr %122, ptr %126, align 8
  store ptr %122, ptr %111, align 8
  br label %138

127:                                              ; preds = %5
  %128 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@")
  %129 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %130 = load i32, ptr %2, align 4
  %131 = call ptr @deleteNode(ptr noundef %6, i32 noundef %130)
  br label %138

132:                                              ; preds = %5
  %133 = icmp eq ptr %6, null
  br i1 %133, label %138, label %134

134:                                              ; preds = %132
  %135 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %136 = load ptr, ptr %135, align 8
  store ptr null, ptr %135, align 8
  store ptr %136, ptr %6, align 8
  %137 = icmp eq ptr %136, null
  br i1 %137, label %138, label %140

138:                                              ; preds = %140, %134, %132, %121, %119, %106, %100, %91, %83, %34, %22, %146, %127, %61, %43, %36
  %139 = phi ptr [ %6, %146 ], [ %40, %36 ], [ %47, %43 ], [ %6, %61 ], [ %131, %127 ], [ null, %22 ], [ %6, %34 ], [ %6, %83 ], [ %6, %91 ], [ null, %100 ], [ %107, %106 ], [ %6, %121 ], [ %6, %119 ], [ null, %132 ], [ %6, %134 ], [ %141, %140 ]
  br label %5

140:                                              ; preds = %134, %140
  %141 = phi ptr [ %144, %140 ], [ %136, %134 ]
  %142 = phi ptr [ %141, %140 ], [ %6, %134 ]
  %143 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %144 = load ptr, ptr %143, align 8
  store ptr %144, ptr %141, align 8
  store ptr %142, ptr %143, align 8
  %145 = icmp eq ptr %144, null
  br i1 %145, label %138, label %140, !llvm.loop !13

146:                                              ; preds = %5
  %147 = call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  br label %138

148:                                              ; preds = %5
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #13
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #13
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #13
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @createList(ptr readnone captures(none) %0) local_unnamed_addr #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #13
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #13
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@")
  %5 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %2)
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %35, label %8

8:                                                ; preds = %1
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@")
  %10 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %11 = load i32, ptr %3, align 4
  %12 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i32 %11, ptr %13, align 8
  store ptr null, ptr %12, align 8
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 16
  store ptr null, ptr %14, align 8
  %15 = load i32, ptr %2, align 4
  %16 = icmp slt i32 %15, 2
  br i1 %16, label %35, label %17

17:                                               ; preds = %8, %29
  %18 = phi i32 [ %32, %29 ], [ 2, %8 ]
  %19 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@")
  %20 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @"??_C@_02DPKJAMEF@?$CFd?$AA@", ptr noundef nonnull %3)
  %21 = load i32, ptr %3, align 4
  %22 = call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i32 %21, ptr %23, align 8
  br label %24

24:                                               ; preds = %24, %17
  %25 = phi ptr [ %12, %17 ], [ %27, %24 ]
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %27 = load ptr, ptr %26, align 8
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %24, !llvm.loop !10

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr %25, i64 16
  store ptr %22, ptr %30, align 8
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 16
  store ptr null, ptr %31, align 8
  store ptr %25, ptr %22, align 8
  %32 = add nuw nsw i32 %18, 1
  %33 = load i32, ptr %2, align 4
  %34 = icmp slt i32 %18, %33
  br i1 %34, label %17, label %35, !llvm.loop !14

35:                                               ; preds = %29, %8, %1
  %36 = phi ptr [ null, %1 ], [ %12, %8 ], [ %12, %29 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #13
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #13
  ret ptr %36
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #13
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #13
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #13
  ret i32 %7
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @scanf(ptr noundef %0, ...) local_unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #13
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 0) #13
  %5 = call ptr @__local_stdio_scanf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfscanf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #13
  call void @llvm.va_end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #13
  ret i32 %7
}

; Function Attrs: nounwind uwtable
define dso_local void @displayList(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %17

5:                                                ; preds = %1
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %7

7:                                                ; preds = %5, %7
  %8 = phi ptr [ %0, %5 ], [ %13, %7 ]
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_03JDANDILB@?$CFd?5?$AA@", i32 noundef %10)
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %13 = load ptr, ptr %12, align 8
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %7, !llvm.loop !8

15:                                               ; preds = %7
  %16 = tail call i32 @putchar(i32 10)
  br label %17

17:                                               ; preds = %15, %3
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @insertInEmptyList(ptr noundef readnone captures(none) %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i32 %1, ptr %4, align 8
  store ptr null, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store ptr null, ptr %5, align 8
  ret ptr %3
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, inaccessiblemem: readwrite) uwtable
define dso_local noundef ptr @insertInBeginning(ptr noundef %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i32 %1, ptr %4, align 8
  store ptr null, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store ptr %0, ptr %5, align 8
  store ptr %3, ptr %0, align 8
  ret ptr %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertAtEnd(ptr noundef %0, i32 noundef %1) local_unnamed_addr #5 {
  %3 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i32 %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %5, %2
  %6 = phi ptr [ %0, %2 ], [ %8, %5 ]
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %5, !llvm.loop !10

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 16
  store ptr %3, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store ptr null, ptr %12, align 8
  store ptr %6, ptr %3, align 8
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @insertAfter(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i32 %1, ptr %5, align 8
  %6 = icmp eq ptr %0, null
  br i1 %6, label %16, label %7

7:                                                ; preds = %3, %12
  %8 = phi ptr [ %14, %12 ], [ %0, %3 ]
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %10 = load i32, ptr %9, align 8
  %11 = icmp eq i32 %10, %2
  br i1 %11, label %18, label %12

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %14 = load ptr, ptr %13, align 8
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %7, !llvm.loop !11

16:                                               ; preds = %12, %3
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  br label %25

18:                                               ; preds = %7
  store ptr %8, ptr %4, align 8
  %19 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %20 = load ptr, ptr %19, align 8
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr %20, ptr %21, align 8
  %22 = icmp eq ptr %20, null
  br i1 %22, label %24, label %23

23:                                               ; preds = %18
  store ptr %4, ptr %20, align 8
  br label %24

24:                                               ; preds = %23, %18
  store ptr %4, ptr %19, align 8
  br label %25

25:                                               ; preds = %24, %16
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @insertBefore(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %3
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %32

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i32, ptr %8, align 8
  %10 = icmp eq i32 %9, %2
  br i1 %10, label %11, label %15

11:                                               ; preds = %7
  %12 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i32 %1, ptr %13, align 8
  store ptr null, ptr %12, align 8
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 16
  store ptr %0, ptr %14, align 8
  store ptr %12, ptr %0, align 8
  br label %32

15:                                               ; preds = %7, %20
  %16 = phi ptr [ %22, %20 ], [ %0, %7 ]
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %18 = load i32, ptr %17, align 8
  %19 = icmp eq i32 %18, %2
  br i1 %19, label %26, label %20

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %22 = load ptr, ptr %21, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %15, !llvm.loop !12

24:                                               ; preds = %20
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@", i32 noundef %2)
  br label %32

26:                                               ; preds = %15
  %27 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #14
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i32 %1, ptr %28, align 8
  %29 = load ptr, ptr %16, align 8
  store ptr %29, ptr %27, align 8
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 16
  store ptr %16, ptr %30, align 8
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 16
  store ptr %27, ptr %31, align 8
  store ptr %27, ptr %16, align 8
  br label %32

32:                                               ; preds = %24, %26, %11, %5
  %33 = phi ptr [ null, %5 ], [ %12, %11 ], [ %0, %26 ], [ %0, %24 ]
  ret ptr %33
}

; Function Attrs: nounwind uwtable
define dso_local ptr @deleteNode(ptr noundef captures(address_is_null, ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.13)
  br label %40

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8
  %9 = icmp eq ptr %8, null
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i32, ptr %10, align 8
  %12 = icmp eq i32 %11, %1
  br i1 %9, label %13, label %17

13:                                               ; preds = %6
  br i1 %12, label %14, label %15

14:                                               ; preds = %13
  tail call void @free(ptr noundef nonnull %0)
  br label %40

15:                                               ; preds = %13
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  br label %40

17:                                               ; preds = %6
  br i1 %12, label %18, label %19

18:                                               ; preds = %17
  store ptr null, ptr %8, align 8
  tail call void @free(ptr noundef nonnull %0)
  br label %40

19:                                               ; preds = %17, %27
  %20 = phi ptr [ %22, %27 ], [ %8, %17 ]
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %22 = load ptr, ptr %21, align 8
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 8
  %25 = load i32, ptr %24, align 8
  %26 = icmp eq i32 %25, %1
  br i1 %23, label %34, label %27

27:                                               ; preds = %19
  br i1 %26, label %28, label %19, !llvm.loop !15

28:                                               ; preds = %27
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %30 = load ptr, ptr %20, align 8
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  store ptr %22, ptr %31, align 8
  %32 = load ptr, ptr %20, align 8
  %33 = load ptr, ptr %29, align 8
  store ptr %32, ptr %33, align 8
  tail call void @free(ptr noundef nonnull %20)
  br label %40

34:                                               ; preds = %19
  br i1 %26, label %35, label %38

35:                                               ; preds = %34
  %36 = load ptr, ptr %20, align 8
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store ptr null, ptr %37, align 8
  tail call void @free(ptr noundef nonnull %20)
  br label %40

38:                                               ; preds = %34
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@", i32 noundef %1)
  br label %40

40:                                               ; preds = %28, %38, %35, %14, %15, %18, %4
  %41 = phi ptr [ null, %4 ], [ %8, %18 ], [ null, %14 ], [ %0, %15 ], [ %0, %35 ], [ %0, %38 ], [ %0, %28 ]
  ret ptr %41
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local noundef ptr @reverseList(ptr noundef %0) local_unnamed_addr #6 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %13, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8
  store ptr null, ptr %4, align 8
  store ptr %5, ptr %0, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %13, label %7

7:                                                ; preds = %3, %7
  %8 = phi ptr [ %11, %7 ], [ %5, %3 ]
  %9 = phi ptr [ %8, %7 ], [ %0, %3 ]
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %11 = load ptr, ptr %10, align 8
  store ptr %11, ptr %8, align 8
  store ptr %9, ptr %10, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %7, !llvm.loop !13

13:                                               ; preds = %7, %3, %1
  %14 = phi ptr [ null, %1 ], [ %0, %3 ], [ %8, %7 ]
  ret ptr %14
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #9

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() local_unnamed_addr #10 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #11

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #11

declare dso_local i32 @__stdio_common_vfscanf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #11

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_scanf_options() local_unnamed_addr #10 comdat {
  ret ptr @__local_stdio_scanf_options._OptionsStorage
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #12

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(write, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #10 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { nofree nounwind }
attributes #13 = { nounwind }
attributes #14 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\doubly-linked-list.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
!15 = distinct !{!15, !9}
