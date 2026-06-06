; ModuleID = 'benchmarks\binary-tree.c'
source_filename = "benchmarks\\binary-tree.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

$printf = comdat any

$__local_stdio_printf_options = comdat any

$"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@" = comdat any

$"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@" = comdat any

$"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@" = comdat any

$"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@" = comdat any

$"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

$"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@" = comdat any

@front = dso_local local_unnamed_addr global i32 -1, align 4
@rear = dso_local local_unnamed_addr global i32 -1, align 4
@"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [12 x i8] c"Preorder : \00", comdat, align 1
@"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"Inorder : \00", comdat, align 1
@"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"Postorder : \00", comdat, align 1
@"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Level order : \00", comdat, align 1
@"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Height of tree is %d\0A\00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%c  \00", comdat, align 1
@queue = dso_local local_unnamed_addr global [100 x ptr] zeroinitializer, align 16
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8
@str.4 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@str.5 = private unnamed_addr constant [14 x i8] c"Tree is empty\00", align 1
@str.6 = private unnamed_addr constant [15 x i8] c"Queue Overflow\00", align 1
@str.7 = private unnamed_addr constant [16 x i8] c"Queue Underflow\00", align 1

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i8 80, ptr %2, align 8
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store ptr null, ptr %3, align 8
  store ptr null, ptr %1, align 8
  %4 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i8 81, ptr %5, align 8
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store ptr null, ptr %6, align 8
  store ptr null, ptr %4, align 8
  store ptr %4, ptr %1, align 8
  %7 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i8 82, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store ptr null, ptr %9, align 8
  store ptr null, ptr %7, align 8
  store ptr %7, ptr %3, align 8
  %10 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i8 65, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr null, ptr %12, align 8
  store ptr null, ptr %10, align 8
  store ptr %10, ptr %4, align 8
  %13 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store i8 66, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 16
  store ptr null, ptr %15, align 8
  store ptr null, ptr %13, align 8
  store ptr %13, ptr %6, align 8
  %16 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i8 88, ptr %17, align 8
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 16
  store ptr null, ptr %18, align 8
  store ptr null, ptr %16, align 8
  store ptr %16, ptr %7, align 8
  tail call void @display(ptr noundef nonnull %1, i32 noundef 0)
  %19 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@")
  tail call void @preorder(ptr noundef nonnull %1)
  %21 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@")
  tail call void @inorder(ptr noundef nonnull %1)
  %23 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@")
  tail call void @postorder(ptr noundef nonnull %1)
  %25 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@")
  tail call void @levelOrder(ptr noundef nonnull %1)
  %27 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.4)
  %28 = tail call i32 @height(ptr noundef nonnull %1)
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %28)
  %30 = tail call i32 @getchar()
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @getnode(i8 noundef %0) local_unnamed_addr #2 {
  %2 = tail call noalias dereferenceable_or_null(24) ptr @malloc(i64 noundef 24) #13
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i8 %0, ptr %3, align 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store ptr null, ptr %4, align 8
  store ptr null, ptr %2, align 8
  ret ptr %2
}

; Function Attrs: nounwind uwtable
define dso_local void @display(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %18, %2
  %4 = phi ptr [ %0, %2 ], [ %23, %18 ]
  %5 = phi i32 [ %1, %2 ], [ %8, %18 ]
  %6 = icmp eq ptr %4, null
  br i1 %6, label %24, label %7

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
  br i1 %17, label %18, label %13, !llvm.loop !8

18:                                               ; preds = %13, %7
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %20 = load i8, ptr %19, align 8
  %21 = sext i8 %20 to i32
  %22 = tail call i32 @putchar(i32 %21)
  %23 = load ptr, ptr %4, align 8
  br label %3

24:                                               ; preds = %3
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) local_unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14
  call void @llvm.va_start.p0(ptr nonnull %2)
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @__acrt_iob_func(i32 noundef 1) #14
  %5 = call ptr @__local_stdio_printf_options()
  %6 = load i64, ptr %5, align 8
  %7 = call i32 @__stdio_common_vfprintf(i64 noundef %6, ptr noundef %4, ptr noundef %0, ptr noundef null, ptr noundef %3) #14
  call void @llvm.va_end.p0(ptr %2)
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14
  ret i32 %7
}

; Function Attrs: nounwind uwtable
define dso_local void @preorder(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %12, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %13, label %5

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %7 = load i8, ptr %6, align 8
  %8 = sext i8 %7 to i32
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %8)
  %10 = load ptr, ptr %3, align 8
  tail call void @preorder(ptr noundef %10)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %12 = load ptr, ptr %11, align 8
  br label %2

13:                                               ; preds = %2
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @inorder(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %5, %1
  %3 = phi ptr [ %0, %1 ], [ %12, %5 ]
  %4 = icmp eq ptr %3, null
  br i1 %4, label %13, label %5

5:                                                ; preds = %2
  %6 = load ptr, ptr %3, align 8
  tail call void @inorder(ptr noundef %6)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %8 = load i8, ptr %7, align 8
  %9 = sext i8 %8 to i32
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %12 = load ptr, ptr %11, align 8
  br label %2

13:                                               ; preds = %2
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @postorder(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %4

3:                                                ; preds = %1, %4
  ret void

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8
  tail call void @postorder(ptr noundef %5)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load ptr, ptr %6, align 8
  tail call void @postorder(ptr noundef %7)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i8, ptr %8, align 8
  %10 = sext i8 %9 to i32
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %10)
  br label %3
}

; Function Attrs: nounwind uwtable
define dso_local void @levelOrder(ptr noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.5)
  br label %74

5:                                                ; preds = %1
  %6 = load i32, ptr @rear, align 4
  %7 = icmp eq i32 %6, 99
  br i1 %7, label %8, label %10

8:                                                ; preds = %5
  %9 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %18

10:                                               ; preds = %5
  %11 = load i32, ptr @front, align 4
  %12 = icmp eq i32 %11, -1
  br i1 %12, label %13, label %14

13:                                               ; preds = %10
  store i32 0, ptr @front, align 4
  br label %14

14:                                               ; preds = %13, %10
  %15 = add nsw i32 %6, 1
  store i32 %15, ptr @rear, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %16
  store ptr %0, ptr %17, align 8
  br label %18

18:                                               ; preds = %8, %14
  %19 = load i32, ptr @front, align 4
  %20 = icmp eq i32 %19, -1
  %21 = load i32, ptr @rear, align 4
  %22 = add nsw i32 %21, 1
  %23 = icmp eq i32 %19, %22
  %24 = select i1 %20, i1 true, i1 %23
  br i1 %24, label %74, label %25

25:                                               ; preds = %18, %67
  %26 = phi i32 [ %68, %67 ], [ %19, %18 ]
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %27
  %29 = load ptr, ptr %28, align 8
  %30 = add nuw nsw i32 %26, 1
  store i32 %30, ptr @front, align 4
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %32 = load i8, ptr %31, align 8
  %33 = sext i8 %32 to i32
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %33)
  %35 = load ptr, ptr %29, align 8
  %36 = icmp eq ptr %35, null
  br i1 %36, label %50, label %37

37:                                               ; preds = %25
  %38 = load i32, ptr @rear, align 4
  %39 = icmp eq i32 %38, 99
  br i1 %39, label %40, label %42

40:                                               ; preds = %37
  %41 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %50

42:                                               ; preds = %37
  %43 = load i32, ptr @front, align 4
  %44 = icmp eq i32 %43, -1
  br i1 %44, label %45, label %46

45:                                               ; preds = %42
  store i32 0, ptr @front, align 4
  br label %46

46:                                               ; preds = %45, %42
  %47 = add nsw i32 %38, 1
  store i32 %47, ptr @rear, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %48
  store ptr %35, ptr %49, align 8
  br label %50

50:                                               ; preds = %46, %40, %25
  %51 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %52 = load ptr, ptr %51, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %67, label %54

54:                                               ; preds = %50
  %55 = load i32, ptr @rear, align 4
  %56 = icmp eq i32 %55, 99
  br i1 %56, label %57, label %59

57:                                               ; preds = %54
  %58 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %67

59:                                               ; preds = %54
  %60 = load i32, ptr @front, align 4
  %61 = icmp eq i32 %60, -1
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  store i32 0, ptr @front, align 4
  br label %63

63:                                               ; preds = %62, %59
  %64 = add nsw i32 %55, 1
  store i32 %64, ptr @rear, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %65
  store ptr %52, ptr %66, align 8
  br label %67

67:                                               ; preds = %63, %57, %50
  %68 = load i32, ptr @front, align 4
  %69 = icmp eq i32 %68, -1
  %70 = load i32, ptr @rear, align 4
  %71 = add nsw i32 %70, 1
  %72 = icmp eq i32 %68, %71
  %73 = select i1 %69, i1 true, i1 %72
  br i1 %73, label %74, label %25, !llvm.loop !11

74:                                               ; preds = %67, %18, %3
  ret void
}

; Function Attrs: nofree nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local range(i32 0, -2147483648) i32 @height(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #4 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %14, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8
  %5 = tail call i32 @height(ptr noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load ptr, ptr %6, align 8
  %8 = tail call i32 @height(ptr noundef %7)
  %9 = icmp samesign ugt i32 %5, %8
  br i1 %9, label %10, label %12

10:                                               ; preds = %3
  %11 = add nuw nsw i32 %5, 1
  br label %14

12:                                               ; preds = %3
  %13 = add nuw nsw i32 %8, 1
  br label %14

14:                                               ; preds = %1, %12, %10
  %15 = phi i32 [ %11, %10 ], [ %13, %12 ], [ 0, %1 ]
  ret i32 %15
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @getchar() local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @insertQueue(ptr noundef %0) local_unnamed_addr #7 {
  %2 = load i32, ptr @rear, align 4
  %3 = icmp eq i32 %2, 99
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.6)
  br label %14

6:                                                ; preds = %1
  %7 = load i32, ptr @front, align 4
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  store i32 0, ptr @front, align 4
  br label %10

10:                                               ; preds = %9, %6
  %11 = add nsw i32 %2, 1
  store i32 %11, ptr @rear, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %12
  store ptr %0, ptr %13, align 8
  br label %14

14:                                               ; preds = %10, %4
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @deleteQueue() local_unnamed_addr #7 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %7, label %3

3:                                                ; preds = %0
  %4 = load i32, ptr @rear, align 4
  %5 = add nsw i32 %4, 1
  %6 = icmp eq i32 %1, %5
  br i1 %6, label %7, label %9

7:                                                ; preds = %3, %0
  %8 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  br label %14

9:                                                ; preds = %3
  %10 = sext i32 %1 to i64
  %11 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %10
  %12 = load ptr, ptr %11, align 8
  %13 = add nuw nsw i32 %1, 1
  store i32 %13, ptr @front, align 4
  br label %14

14:                                               ; preds = %9, %7
  %15 = phi ptr [ null, %7 ], [ %12, %9 ]
  ret ptr %15
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable
define dso_local range(i32 0, 2) i32 @queueEmpty() local_unnamed_addr #8 {
  %1 = load i32, ptr @front, align 4
  %2 = icmp eq i32 %1, -1
  %3 = load i32, ptr @rear, align 4
  %4 = add nsw i32 %3, 1
  %5 = icmp eq i32 %1, %4
  %6 = select i1 %2, i1 true, i1 %5
  %7 = zext i1 %6 to i32
  ret i32 %7
}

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

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #12

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #12

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #10 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { nofree nounwind }
attributes #13 = { allocsize(0) }
attributes #14 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-tree.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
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
