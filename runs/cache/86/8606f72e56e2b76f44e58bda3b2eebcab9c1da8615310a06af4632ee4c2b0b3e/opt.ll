; ModuleID = 'C:\Users\ROG\AppData\Local\Temp\macco_z60iz1kn\input.ll'
source_filename = "benchmarks\\binary-tree.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.34823"

%0 = type { ptr, i8, ptr }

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
@0 = internal global i64 0, align 8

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
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = call i32 @_vsprintf_l(ptr noundef %9, ptr noundef %8, ptr noundef null, ptr noundef %7)
  store i32 %10, ptr %5, align 4
  call void @llvm.va_end.p0(ptr %6)
  %11 = load i32, ptr %5, align 4
  ret i32 %11
}

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local i32 @vsprintf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %2, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %0, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = tail call i32 @_vsnprintf_l(ptr noundef %9, i64 noundef -1, ptr noundef %8, ptr noundef null, ptr noundef %7)
  ret i32 %10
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
  %10 = load ptr, ptr %4, align 8
  %11 = load i64, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call i32 @_vsnprintf(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef %9)
  store i32 %13, ptr %7, align 4
  call void @llvm.va_end.p0(ptr %8)
  %14 = load i32, ptr %7, align 4
  ret i32 %14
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
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load i64, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = tail call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef %11, ptr noundef %10, ptr noundef null, ptr noundef %9)
  ret i32 %13
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca ptr, align 8
  store ptr null, ptr %1, align 8
  %2 = tail call ptr @getnode(i8 noundef 80)
  store ptr %2, ptr %1, align 8
  %3 = tail call ptr @getnode(i8 noundef 81)
  %4 = load ptr, ptr %1, align 8
  %5 = getelementptr inbounds nuw %0, ptr %4, i32 0, i32 0
  store ptr %3, ptr %5, align 8
  %6 = tail call ptr @getnode(i8 noundef 82)
  %7 = load ptr, ptr %1, align 8
  %8 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 2
  store ptr %6, ptr %8, align 8
  %9 = tail call ptr @getnode(i8 noundef 65)
  %10 = load ptr, ptr %1, align 8
  %11 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 0
  store ptr %9, ptr %13, align 8
  %14 = tail call ptr @getnode(i8 noundef 66)
  %15 = load ptr, ptr %1, align 8
  %16 = getelementptr inbounds nuw %0, ptr %15, i32 0, i32 0
  %17 = load ptr, ptr %16, align 8
  %18 = getelementptr inbounds nuw %0, ptr %17, i32 0, i32 2
  store ptr %14, ptr %18, align 8
  %19 = tail call ptr @getnode(i8 noundef 88)
  %20 = load ptr, ptr %1, align 8
  %21 = getelementptr inbounds nuw %0, ptr %20, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  %23 = getelementptr inbounds nuw %0, ptr %22, i32 0, i32 0
  store ptr %19, ptr %23, align 8
  %24 = load ptr, ptr %1, align 8
  tail call void @display(ptr noundef %24, i32 noundef 0)
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@")
  %27 = load ptr, ptr %1, align 8
  tail call void @preorder(ptr noundef %27)
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@")
  %30 = load ptr, ptr %1, align 8
  tail call void @inorder(ptr noundef %30)
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@")
  %33 = load ptr, ptr %1, align 8
  tail call void @postorder(ptr noundef %33)
  %34 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@")
  %36 = load ptr, ptr %1, align 8
  tail call void @levelOrder(ptr noundef %36)
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02PHMGELLB@?6?6?$AA@")
  %38 = load ptr, ptr %1, align 8
  %39 = tail call i32 @height(ptr noundef %38)
  %40 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@", i32 noundef %39)
  %41 = tail call i32 @getchar()
  ret i32 0
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @getnode(i8 noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca ptr, align 8
  store i8 %0, ptr %2, align 1
  %4 = tail call noalias ptr @malloc(i64 noundef 24) #5
  store ptr %4, ptr %3, align 8
  %5 = load i8, ptr %2, align 1
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw %0, ptr %6, i32 0, i32 1
  store i8 %5, ptr %7, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %0, ptr %8, i32 0, i32 2
  store ptr null, ptr %9, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 0
  store ptr null, ptr %11, align 8
  %12 = load ptr, ptr %3, align 8
  ret ptr %12
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @display(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  br label %tailrecurse

tailrecurse:                                      ; preds = %25, %2
  %.tr = phi ptr [ %0, %2 ], [ %35, %25 ]
  %.tr1 = phi i32 [ %1, %2 ], [ %32, %25 ]
  store i32 %.tr1, ptr %3, align 4
  store ptr %.tr, ptr %4, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %tailrecurse
  br label %36

9:                                                ; preds = %tailrecurse
  %10 = load i32, ptr %3, align 4
  %11 = add nsw i32 %10, 1
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  tail call void @display(ptr noundef %14, i32 noundef %11)
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_01EEMJAFIK@?6?$AA@")
  store i32 0, ptr %5, align 4
  br label %16

16:                                               ; preds = %22, %9
  %17 = load i32, ptr %5, align 4
  %18 = load i32, ptr %3, align 4
  %19 = icmp slt i32 %17, %18
  br i1 %19, label %20, label %25

20:                                               ; preds = %16
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@")
  br label %22

22:                                               ; preds = %20
  %23 = load i32, ptr %5, align 4
  %24 = add nsw i32 %23, 1
  store i32 %24, ptr %5, align 4
  br label %16, !llvm.loop !8

25:                                               ; preds = %16
  %26 = load ptr, ptr %4, align 8
  %27 = getelementptr inbounds nuw %0, ptr %26, i32 0, i32 1
  %28 = load i8, ptr %27, align 8
  %29 = sext i8 %28 to i32
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_02HAOIJKIC@?$CFc?$AA@", i32 noundef %29)
  %31 = load i32, ptr %3, align 4
  %32 = add nsw i32 %31, 1
  %33 = load ptr, ptr %4, align 8
  %34 = getelementptr inbounds nuw %0, ptr %33, i32 0, i32 0
  %35 = load ptr, ptr %34, align 8
  br label %tailrecurse

36:                                               ; preds = %8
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
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @__acrt_iob_func(i32 noundef 1)
  %8 = call i32 @_vfprintf_l(ptr noundef %7, ptr noundef %6, ptr noundef null, ptr noundef %5)
  store i32 %8, ptr %3, align 4
  call void @llvm.va_end.p0(ptr %4)
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @preorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  br label %tailrecurse

tailrecurse:                                      ; preds = %6, %1
  %.tr = phi ptr [ %0, %1 ], [ %17, %6 ]
  store ptr %.tr, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %tailrecurse
  br label %18

6:                                                ; preds = %tailrecurse
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 1
  %9 = load i8, ptr %8, align 8
  %10 = sext i8 %9 to i32
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %10)
  %12 = load ptr, ptr %2, align 8
  %13 = getelementptr inbounds nuw %0, ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %13, align 8
  tail call void @preorder(ptr noundef %14)
  %15 = load ptr, ptr %2, align 8
  %16 = getelementptr inbounds nuw %0, ptr %15, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  br label %tailrecurse

18:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @inorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  br label %tailrecurse

tailrecurse:                                      ; preds = %6, %1
  %.tr = phi ptr [ %0, %1 ], [ %17, %6 ]
  store ptr %.tr, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %tailrecurse
  br label %18

6:                                                ; preds = %tailrecurse
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  tail call void @inorder(ptr noundef %9)
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 1
  %12 = load i8, ptr %11, align 8
  %13 = sext i8 %12 to i32
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %13)
  %15 = load ptr, ptr %2, align 8
  %16 = getelementptr inbounds nuw %0, ptr %15, i32 0, i32 2
  %17 = load ptr, ptr %16, align 8
  br label %tailrecurse

18:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @postorder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %18

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds nuw %0, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  tail call void @postorder(ptr noundef %9)
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  tail call void @postorder(ptr noundef %12)
  %13 = load ptr, ptr %2, align 8
  %14 = getelementptr inbounds nuw %0, ptr %13, i32 0, i32 1
  %15 = load i8, ptr %14, align 8
  %16 = sext i8 %15 to i32
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %16)
  ret void

18:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @levelOrder(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@")
  br label %38

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 8
  tail call void @insertQueue(ptr noundef %8)
  br label %9

9:                                                ; preds = %37, %7
  %10 = tail call i32 @queueEmpty()
  %11 = icmp ne i32 %10, 0
  %12 = xor i1 %11, true
  br i1 %12, label %13, label %.loopexit

13:                                               ; preds = %9
  %14 = tail call ptr @deleteQueue()
  store ptr %14, ptr %2, align 8
  %15 = load ptr, ptr %2, align 8
  %16 = getelementptr inbounds nuw %0, ptr %15, i32 0, i32 1
  %17 = load i8, ptr %16, align 8
  %18 = sext i8 %17 to i32
  %19 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@", i32 noundef %18)
  %20 = load ptr, ptr %2, align 8
  %21 = getelementptr inbounds nuw %0, ptr %20, i32 0, i32 0
  %22 = load ptr, ptr %21, align 8
  %23 = icmp ne ptr %22, null
  br i1 %23, label %24, label %28

24:                                               ; preds = %13
  %25 = load ptr, ptr %2, align 8
  %26 = getelementptr inbounds nuw %0, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26, align 8
  tail call void @insertQueue(ptr noundef %27)
  br label %28

28:                                               ; preds = %24, %13
  %29 = load ptr, ptr %2, align 8
  %30 = getelementptr inbounds nuw %0, ptr %29, i32 0, i32 2
  %31 = load ptr, ptr %30, align 8
  %32 = icmp ne ptr %31, null
  br i1 %32, label %33, label %37

33:                                               ; preds = %28
  %34 = load ptr, ptr %2, align 8
  %35 = getelementptr inbounds nuw %0, ptr %34, i32 0, i32 2
  %36 = load ptr, ptr %35, align 8
  tail call void @insertQueue(ptr noundef %36)
  br label %37

37:                                               ; preds = %33, %28
  br label %9, !llvm.loop !10

.loopexit:                                        ; preds = %9
  br label %38

38:                                               ; preds = %.loopexit, %5
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @height(ptr noundef %0) #1 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %27

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds nuw %0, ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = tail call i32 @height(ptr noundef %12)
  store i32 %13, ptr %4, align 4
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds nuw %0, ptr %14, i32 0, i32 2
  %16 = load ptr, ptr %15, align 8
  %17 = tail call i32 @height(ptr noundef %16)
  store i32 %17, ptr %5, align 4
  %18 = load i32, ptr %4, align 4
  %19 = load i32, ptr %5, align 4
  %20 = icmp sgt i32 %18, %19
  br i1 %20, label %21, label %24

21:                                               ; preds = %9
  %22 = load i32, ptr %4, align 4
  %23 = add nsw i32 1, %22
  store i32 %23, ptr %2, align 4
  br label %27

24:                                               ; preds = %9
  %25 = load i32, ptr %5, align 4
  %26 = add nsw i32 1, %25
  store i32 %26, ptr %2, align 4
  br label %27

27:                                               ; preds = %24, %21, %8
  %28 = load i32, ptr %2, align 4
  ret i32 %28
}

declare dso_local i32 @getchar() #2

; Function Attrs: allocsize(0)
declare dso_local noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local void @insertQueue(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load i32, ptr @rear, align 4
  %4 = icmp eq i32 %3, 99
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@")
  br label %18

7:                                                ; preds = %1
  %8 = load i32, ptr @front, align 4
  %9 = icmp eq i32 %8, -1
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  store i32 0, ptr @front, align 4
  br label %11

11:                                               ; preds = %10, %7
  %12 = load i32, ptr @rear, align 4
  %13 = add nsw i32 %12, 1
  store i32 %13, ptr @rear, align 4
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr @rear, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %16
  store ptr %14, ptr %17, align 8
  br label %18

18:                                               ; preds = %11, %5
  ret void
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @deleteQueue() #0 {
  %1 = alloca ptr, align 8
  %2 = alloca ptr, align 8
  %3 = load i32, ptr @front, align 4
  %4 = icmp eq i32 %3, -1
  br i1 %4, label %10, label %5

5:                                                ; preds = %0
  %6 = load i32, ptr @front, align 4
  %7 = load i32, ptr @rear, align 4
  %8 = add nsw i32 %7, 1
  %9 = icmp eq i32 %6, %8
  br i1 %9, label %10, label %12

10:                                               ; preds = %5, %0
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@")
  store ptr null, ptr %1, align 8
  br label %20

12:                                               ; preds = %5
  %13 = load i32, ptr @front, align 4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds [100 x ptr], ptr @queue, i64 0, i64 %14
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %2, align 8
  %17 = load i32, ptr @front, align 4
  %18 = add nsw i32 %17, 1
  store i32 %18, ptr @front, align 4
  %19 = load ptr, ptr %2, align 8
  store ptr %19, ptr %1, align 8
  br label %20

20:                                               ; preds = %12, %10
  %21 = load ptr, ptr %1, align 8
  ret ptr %21
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @queueEmpty() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @front, align 4
  %3 = icmp eq i32 %2, -1
  br i1 %3, label %9, label %4

4:                                                ; preds = %0
  %5 = load i32, ptr @front, align 4
  %6 = load i32, ptr @rear, align 4
  %7 = add nsw i32 %6, 1
  %8 = icmp eq i32 %5, %7
  br i1 %8, label %9, label %10

9:                                                ; preds = %4, %0
  store i32 1, ptr %1, align 4
  br label %11

10:                                               ; preds = %4
  store i32 0, ptr %1, align 4
  br label %11

11:                                               ; preds = %10, %9
  %12 = load i32, ptr %1, align 4
  ret i32 %12
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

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
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = tail call i32 @_vsnprintf_l(ptr noundef %12, i64 noundef -1, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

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
  %12 = load ptr, ptr %6, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i64, ptr %9, align 8
  %16 = load ptr, ptr %10, align 8
  %17 = tail call ptr @__local_stdio_printf_options()
  %18 = load i64, ptr %17, align 8
  %19 = or i64 %18, 1
  %20 = tail call i32 @__stdio_common_vsprintf(i64 noundef %19, ptr noundef %16, i64 noundef %15, ptr noundef %14, ptr noundef %13, ptr noundef %12)
  store i32 %20, ptr %11, align 4
  %21 = load i32, ptr %11, align 4
  %22 = icmp slt i32 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %5
  br label %26

24:                                               ; preds = %5
  %25 = load i32, ptr %11, align 4
  br label %26

26:                                               ; preds = %24, %23
  %27 = phi i32 [ -1, %23 ], [ %25, %24 ]
  ret i32 %27
}

declare dso_local i32 @__stdio_common_vsprintf(i64 noundef, ptr noundef, i64 noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define linkonce_odr dso_local ptr @__local_stdio_printf_options() #0 comdat {
  ret ptr @0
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
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = load ptr, ptr %8, align 8
  %13 = tail call ptr @__local_stdio_printf_options()
  %14 = load i64, ptr %13, align 8
  %15 = tail call i32 @__stdio_common_vfprintf(i64 noundef %14, ptr noundef %12, ptr noundef %11, ptr noundef %10, ptr noundef %9)
  ret i32 %15
}

declare dso_local ptr @__acrt_iob_func(i32 noundef) #2

declare dso_local i32 @__stdio_common_vfprintf(i64 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

attributes #0 = { noinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline nosync nounwind memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn }
attributes #5 = { allocsize(0) }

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
