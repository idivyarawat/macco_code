; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_tk6_axwa\input.ll'
source_filename = "benchmarks\\binary-tree.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%struct.node = type { ptr, i8, ptr }

$sprintf = comdat any

$vsprintf = comdat any

$_snprintf = comdat any

$_vsnprintf = comdat any

$printf = comdat any

$_vsprintf_l = comdat any

$_vsnprintf_l = comdat any

$__local_stdio_printf_options = comdat any

$_vfprintf_l = comdat any

$"??_C@_02PHMGELLB@?6?6?$AA@" = comdat any

$"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@" = comdat any

$"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@" = comdat any

$"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@" = comdat any

$"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@" = comdat any

$"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = comdat any

$"??_C@_01EEMJAFIK@?6?$AA@" = comdat any

$"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = comdat any

$"??_C@_02HAOIJKIC@?$CFc?$AA@" = comdat any

$"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@" = comdat any

$"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = comdat any

$"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" = comdat any

$"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = comdat any

@front = dso_local global i32 -1, align 4
@rear = dso_local global i32 -1, align 4
@"??_C@_02PHMGELLB@?6?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"\0A\0A\00", comdat, align 1
@"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [12 x i8] c"Preorder : \00", comdat, align 1
@"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [11 x i8] c"Inorder : \00", comdat, align 1
@"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [13 x i8] c"Postorder : \00", comdat, align 1
@"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Level order : \00", comdat, align 1
@"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [22 x i8] c"Height of tree is %d\0A\00", comdat, align 1
@"??_C@_01EEMJAFIK@?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [2 x i8] c"\0A\00", comdat, align 1
@"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"    \00", comdat, align 1
@"??_C@_02HAOIJKIC@?$CFc?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"%c\00", comdat, align 1
@"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@" = linkonce_odr dso_local unnamed_addr constant [5 x i8] c"%c  \00", comdat, align 1
@"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [15 x i8] c"Tree is empty\0A\00", comdat, align 1
@"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [16 x i8] c"Queue Overflow\0A\00", comdat, align 1
@queue = dso_local global [100 x ptr] zeroinitializer, align 16
@"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [17 x i8] c"Queue Underflow\0A\00", comdat, align 1
@__local_stdio_printf_options._OptionsStorage = internal global i64 0, align 8

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @sprintf(ptr noundef %0, ptr noundef %1, ...) #0 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  store ptr %0, ptr %4, align 8
  call void @llvm.va_start.p0(ptr %6)
  %7 = load ptr, ptr %6, align 8
  %8 = call i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef %7)
  store i32 %8, ptr %5, align 4
  call void @llvm.va_end.p0(ptr %6)
  ret i32 %8
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef null, ptr noundef %2)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_snprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ...) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  call void @llvm.va_start.p0(ptr %8)
  %9 = load ptr, ptr %8, align 8
  %10 = call i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %9)
  store i32 %10, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  ret i32 %10
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef null, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca ptr, align 8
  store ptr null, ptr %1, align 8
  %2 = call ptr @getnode(i8 noundef 80)
  store ptr %2, ptr %1, align 8
  %3 = call ptr @getnode(i8 noundef 81)
  store ptr %3, ptr %2, align 8
  %4 = call ptr @getnode(i8 noundef 82)
  %5 = getelementptr inbounds nuw %struct.node, ptr %2, i32 0, i32 2
  store ptr %4, ptr %5, align 8
  %6 = call ptr @getnode(i8 noundef 65)
  %7 = load ptr, ptr %2, align 8
  store ptr %6, ptr %7, align 8
  %8 = call ptr @getnode(i8 noundef 66)
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds nuw %struct.node, ptr %9, i32 0, i32 2
  store ptr %8, ptr %10, align 8
  %11 = call ptr @getnode(i8 noundef 88)
  %12 = load ptr, ptr %5, align 8
  store ptr %11, ptr %12, align 8
  call void @display(ptr noundef %2, i32 noundef 0)
  %13 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %14 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@")
  call void @preorder(ptr noundef %2)
  %15 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@")
  call void @inorder(ptr noundef %2)
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %18 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@")
  call void @postorder(ptr noundef %2)
  %19 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %20 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@")
  call void @levelOrder(ptr noundef %2)
  %21 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %22 = call i32 @height(ptr noundef %2)
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %22)
  %24 = call i32 @getchar()
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @getnode(i8 noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca ptr, align 8
  store i8 %0, ptr %2, align 1
  %4 = call noalias ptr @malloc(i64 noundef 24) #4
  store ptr %4, ptr %3, align 8
  %5 = getelementptr inbounds nuw %struct.node, ptr %4, i32 0, i32 1
  store i8 %0, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.node, ptr %4, i32 0, i32 2
  store ptr null, ptr %6, align 8
  store ptr null, ptr %4, align 8
  ret ptr %4
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %1, ptr %3, align 4
  store ptr %0, ptr %4, align 8
  %6 = icmp eq ptr %0, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %2
  br label %25

8:                                                ; preds = %2
  %9 = add nsw i32 %1, 1
  %10 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %11 = load ptr, ptr %10, align 8
  call void @display(ptr noundef %11, i32 noundef %9)
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  store i32 0, ptr %5, align 4
  br label %13

13:                                               ; preds = %16, %8
  %14 = load i32, ptr %5, align 4
  %15 = icmp slt i32 %14, %1
  br i1 %15, label %16, label %19

16:                                               ; preds = %13
  %17 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  %18 = add nsw i32 %14, 1
  store i32 %18, ptr %5, align 4
  br label %13, !llvm.loop !8

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %21 = load i8, ptr %20, align 8
  %22 = sext i8 %21 to i32
  %23 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02HAOIJKIC@?$CFc?$AA@", i32 noundef %22)
  %24 = load ptr, ptr %0, align 8
  call void @display(ptr noundef %24, i32 noundef %9)
  br label %25

25:                                               ; preds = %19, %7
  ret void
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @printf(ptr noundef %0, ...) #0 comdat {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.va_start.p0(ptr %4)
  %5 = load ptr, ptr %4, align 8
  %6 = call ptr @__acrt_iob_func(i32 noundef 1)
  %7 = call i32 @_vfprintf_l(ptr noundef %6, ptr noundef %0, ptr noundef null, ptr noundef %5)
  store i32 %7, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  ret i32 %7
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @preorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  br label %13

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %7 = load i8, ptr %6, align 8
  %8 = sext i8 %7 to i32
  %9 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %8)
  %10 = load ptr, ptr %0, align 8
  call void @preorder(ptr noundef %10)
  %11 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  call void @preorder(ptr noundef %12)
  br label %13

13:                                               ; preds = %5, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @inorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  br label %13

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8
  call void @inorder(ptr noundef %6)
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %8 = load i8, ptr %7, align 8
  %9 = sext i8 %8 to i32
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %9)
  %11 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  call void @inorder(ptr noundef %12)
  br label %13

13:                                               ; preds = %5, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @postorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  br label %13

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8
  call void @postorder(ptr noundef %6)
  %7 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %8 = load ptr, ptr %7, align 8
  call void @postorder(ptr noundef %8)
  %9 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 1
  %10 = load i8, ptr %9, align 8
  %11 = sext i8 %10 to i32
  %12 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %11)
  br label %13

13:                                               ; preds = %5, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @levelOrder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %26

6:                                                ; preds = %1
  call void @insertQueue(ptr noundef %0)
  br label %7

7:                                                ; preds = %25, %6
  %8 = call i32 @queueEmpty()
  %9 = icmp ne i32 %8, 0
  %10 = xor i1 %9, true
  br i1 %10, label %11, label %.loopexit

11:                                               ; preds = %7
  %12 = call ptr @deleteQueue()
  store ptr %12, ptr %2, align 8
  %13 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 1
  %14 = load i8, ptr %13, align 8
  %15 = sext i8 %14 to i32
  %16 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %15)
  %17 = load ptr, ptr %12, align 8
  %18 = icmp ne ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %11
  call void @insertQueue(ptr noundef %17)
  br label %20

20:                                               ; preds = %19, %11
  %21 = getelementptr inbounds nuw %struct.node, ptr %12, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  %23 = icmp ne ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %20
  call void @insertQueue(ptr noundef %22)
  br label %25

25:                                               ; preds = %24, %20
  br label %7, !llvm.loop !10

.loopexit:                                        ; preds = %7
  br label %26

26:                                               ; preds = %.loopexit, %4
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @height(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %6 = icmp eq ptr %0, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %19

8:                                                ; preds = %1
  %9 = load ptr, ptr %0, align 8
  %10 = call i32 @height(ptr noundef %9)
  store i32 %10, ptr %4, align 4
  %11 = getelementptr inbounds nuw %struct.node, ptr %0, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  %13 = call i32 @height(ptr noundef %12)
  store i32 %13, ptr %5, align 4
  %14 = icmp sgt i32 %10, %13
  br i1 %14, label %15, label %17

15:                                               ; preds = %8
  %16 = add nsw i32 %10, 1
  store i32 %16, ptr %2, align 4
  br label %19

17:                                               ; preds = %8
  %18 = add nsw i32 %13, 1
  store i32 %18, ptr %2, align 4
  br label %19

19:                                               ; preds = %17, %15, %7
  %20 = load i32, ptr %2, align 4
  ret i32 %20
}

declare dso_local i32 @getchar() #1

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertQueue(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load i32, ptr @rear, align 4
  %4 = icmp eq i32 %3, 99
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@")
  br label %15

7:                                                ; preds = %1
  %8 = load i32, ptr @front, align 4
  %9 = icmp eq i32 %8, -1
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  store i32 0, ptr @front, align 4
  br label %11

11:                                               ; preds = %10, %7
  %12 = add nsw i32 %3, 1
  store i32 %12, ptr @rear, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %13
  store ptr %0, ptr %14, align 8
  br label %15

15:                                               ; preds = %11, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteQueue() #0 {
  %1 = alloca ptr, align 8
  %2 = alloca ptr, align 8
  %3 = load i32, ptr @front, align 4
  %4 = icmp eq i32 %3, -1
  br i1 %4, label %9, label %5

5:                                                ; preds = %0
  %6 = load i32, ptr @rear, align 4
  %7 = add nsw i32 %6, 1
  %8 = icmp eq i32 %3, %7
  br i1 %8, label %9, label %11

9:                                                ; preds = %5, %0
  %10 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  store ptr null, ptr %1, align 8
  br label %16

11:                                               ; preds = %5
  %12 = sext i32 %3 to i64
  %13 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %12
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %2, align 8
  %15 = add nsw i32 %3, 1
  store i32 %15, ptr @front, align 4
  store ptr %14, ptr %1, align 8
  br label %16

16:                                               ; preds = %11, %9
  %17 = load ptr, ptr %1, align 8
  ret ptr %17
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @queueEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @front, align 4
  %3 = icmp eq i32 %2, -1
  br i1 %3, label %8, label %4

4:                                                ; preds = %0
  %5 = load i32, ptr @rear, align 4
  %6 = add nsw i32 %5, 1
  %7 = icmp eq i32 %2, %6
  br i1 %7, label %8, label %9

8:                                                ; preds = %4, %0
  store i32 1, ptr %1, align 4
  br label %10

9:                                                ; preds = %4
  store i32 0, ptr %1, align 4
  br label %10

10:                                               ; preds = %9, %8
  %11 = load i32, ptr %1, align 4
  ret i32 %11
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = call i32 @_vsnprintf_l(ptr noundef %0, i64 noundef -1, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %9
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vsnprintf_l(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 comdat {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  store ptr %4, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store ptr %0, ptr %10, align 8
  %12 = call ptr @__local_stdio_printf_options()
  %13 = load i64, ptr %12, align 8
  %14 = or i64 %13, 1
  %15 = call i32 @__stdio_common_vsprintf(i64 noundef %14, ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4)
  store i32 %15, ptr %11, align 4
  %16 = icmp slt i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %5
  br label %19

18:                                               ; preds = %5
  br label %19

19:                                               ; preds = %18, %17
  %20 = phi i32 [ -1, %17 ], [ %15, %18 ]
  ret i32 %20
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @__local_stdio_printf_options._OptionsStorage
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @_vfprintf_l(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %3, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %0, ptr %8, align 8
  %9 = call ptr @__local_stdio_printf_options()
  %10 = load i64, ptr %9, align 8
  %11 = call i32 @__stdio_common_vfprintf(i64 noundef %10, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3)
  ret i32 %11
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #1

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 21.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "benchmarks\\binary-tree.c", directory: "C:\\Users\\ROG\\Downloads\\CON-108-main\\CON-108-main")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 2}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"uwtable", i32 2}
!6 = !{i32 1, !"MaxTLSAlign", i32 65536}
!7 = !{!"clang version 21.1.8"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
