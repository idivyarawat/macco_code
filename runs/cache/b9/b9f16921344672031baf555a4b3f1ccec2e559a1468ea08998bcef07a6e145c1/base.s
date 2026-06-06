	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-search-tree-recursive-op.C"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	$24, %ecx
	callq	malloc
	movl	$70, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	movq	%rax, %rcx
	movl	$80, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movl	$75, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movl	$89, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movl	$82, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movl	$93, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movl	$83, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rsi
	movq	%rax, %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	movq	%rsi, %rcx
	movl	$80, %edx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rdi
	movq	%rax, %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	leaq	.Lstr.8(%rip), %rbx
	leaq	.Lstr.9(%rip), %r14
	leaq	.Lstr.10(%rip), %r15
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r12
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r13
	leaq	36(%rsp), %rbp
	leaq	.LJTI0_0(%rip), %rsi
	jmp	.LBB0_1
.LBB0_27:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.12(%rip), %rcx
	callq	puts
	.p2align	4
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_23 Depth 2
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_6 Depth 2
	movl	$10, %ecx
	callq	putchar
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	printf
	movq	%r13, %rcx
	movq	%rbp, %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$10, %eax
	ja	.LBB0_1
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%rsi,%rax,4), %rax
	addq	%rsi, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	jmp	.LBB0_1
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
	jmp	.LBB0_1
.LBB0_22:                               # %.preheader2
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	.p2align	4
.LBB0_23:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	testq	%rcx, %rcx
	je	.LBB0_27
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=2
	movq	%rcx, %rax
	movq	16(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB0_23
# %bb.25:                               #   in Loop: Header=BB0_1 Depth=1
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%r13, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edx
	movq	%rdi, %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rdi
	jmp	.LBB0_1
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%r13, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edx
	movq	%rdi, %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rdi
	jmp	.LBB0_1
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	leaq	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
	jmp	.LBB0_1
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%r13, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	testq	%rdi, %rdi
	je	.LBB0_8
# %bb.5:                                # %.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %eax
	movq	%rdi, %rcx
	jmp	.LBB0_6
	.p2align	4
.LBB0_10:                               #   in Loop: Header=BB0_6 Depth=2
	addq	$16, %rcx
.LBB0_7:                                #   in Loop: Header=BB0_6 Depth=2
	movq	(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_8
.LBB0_6:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	8(%rcx), %eax
	jl	.LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	jg	.LBB0_10
# %bb.11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.13(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
	jmp	.LBB0_1
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	jmp	.LBB0_1
.LBB0_18:                               # %.preheader1
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	.p2align	4
.LBB0_19:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	testq	%rcx, %rcx
	je	.LBB0_27
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=2
	movq	%rcx, %rax
	movq	(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_1 Depth=1
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.14(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_26:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_12-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
	.long	.LBB0_14-.LJTI0_0
	.long	.LBB0_15-.LJTI0_0
	.long	.LBB0_16-.LJTI0_0
	.long	.LBB0_17-.LJTI0_0
	.long	.LBB0_18-.LJTI0_0
	.long	.LBB0_22-.LJTI0_0
	.long	.LBB0_26-.LJTI0_0
	.text
	.seh_endproc
                                        # -- End function
	.def	"?insertNode@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?insertNode@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?insertNode@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?insertNode@@YAPEAUnode@@PEAU1@H@Z":   # @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
.seh_proc "?insertNode@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB1_1
# %bb.4:
	movq	%rcx, %rsi
	cmpl	8(%rcx), %edx
	jge	.LBB1_5
# %bb.3:
	movq	(%rsi), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, (%rsi)
	jmp	.LBB1_2
.LBB1_1:
	movl	$24, %ecx
	movl	%edx, %edi
	callq	malloc
	movq	%rax, %rsi
	movl	%edi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	jmp	.LBB1_2
.LBB1_5:
	jle	.LBB1_7
# %bb.6:
	movq	16(%rsi), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 16(%rsi)
	jmp	.LBB1_2
.LBB1_7:
	leaq	"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"(%rip), %rcx
	callq	printf
.LBB1_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?display@@YAXPEAUnode@@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?display@@YAXPEAUnode@@H@Z"    # -- Begin function ?display@@YAXPEAUnode@@H@Z
	.p2align	4
"?display@@YAXPEAUnode@@H@Z":           # @"?display@@YAXPEAUnode@@H@Z"
.seh_proc "?display@@YAXPEAUnode@@H@Z"
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB2_5
# %bb.1:                                # %.preheader1
	movl	%edx, %r14d
	movq	%rcx, %rsi
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	jmp	.LBB2_2
	.p2align	4
.LBB2_4:                                #   in Loop: Header=BB2_2 Depth=1
	movl	8(%rsi), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	(%rsi), %rsi
	movl	%ebp, %r14d
	testq	%rsi, %rsi
	je	.LBB2_5
.LBB2_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_3 Depth 2
	leal	1(%r14), %ebp
	movq	16(%rsi), %rcx
	movl	%ebp, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	movl	$10, %ecx
	callq	putchar
	testl	%r14d, %r14d
	jle	.LBB2_4
	.p2align	4
.LBB2_3:                                #   Parent Loop BB2_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdi, %rcx
	callq	printf
	decl	%r14d
	jne	.LBB2_3
	jmp	.LBB2_4
.LBB2_5:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?deleteNode@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?deleteNode@@YAPEAUnode@@PEAU1@H@Z":   # @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
.seh_proc "?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB3_1
# %bb.4:
	movq	%rcx, %rsi
	cmpl	8(%rcx), %edx
	jge	.LBB3_5
# %bb.3:
	movq	(%rsi), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, (%rsi)
	jmp	.LBB3_2
.LBB3_1:
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%esi, %esi
	jmp	.LBB3_2
.LBB3_5:
	jle	.LBB3_8
# %bb.6:
	movq	16(%rsi), %rcx
	jmp	.LBB3_7
.LBB3_8:
	movq	(%rsi), %rdi
	movq	16(%rsi), %rcx
	testq	%rdi, %rdi
	je	.LBB3_9
# %bb.11:
	testq	%rcx, %rcx
	je	.LBB3_10
# %bb.12:                               # %.preheader
	movq	%rcx, %rdx
	.p2align	4
.LBB3_13:                               # =>This Inner Loop Header: Depth=1
	movq	%rdx, %rax
	movq	(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB3_13
# %bb.14:
	movl	8(%rax), %edx
	movl	%edx, 8(%rsi)
.LBB3_7:
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 16(%rsi)
	jmp	.LBB3_2
.LBB3_9:
	movq	%rcx, %rdi
.LBB3_10:
	movq	%rsi, %rcx
	callq	free
	movq	%rdi, %rsi
.LBB3_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	printf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,printf
	.globl	printf                          # -- Begin function printf
	.p2align	4
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	scanf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,scanf
	.globl	scanf                           # -- Begin function scanf
	.p2align	4
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?search@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	"?search@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?search@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?search@@YAPEAUnode@@PEAU1@H@Z":       # @"?search@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB6_1
# %bb.3:                                # %.preheader
	movq	%rcx, %rax
	jmp	.LBB6_4
	.p2align	4
.LBB6_5:                                #   in Loop: Header=BB6_4 Depth=1
	movq	(%rax), %rax
	testq	%rax, %rax
	je	.LBB6_1
.LBB6_4:                                # =>This Inner Loop Header: Depth=1
	cmpl	8(%rax), %edx
	jl	.LBB6_5
# %bb.6:                                #   in Loop: Header=BB6_4 Depth=1
	jle	.LBB6_2
# %bb.7:                                #   in Loop: Header=BB6_4 Depth=1
	addq	$16, %rax
	jmp	.LBB6_5
.LBB6_1:
	xorl	%eax, %eax
.LBB6_2:
	retq
                                        # -- End function
	.def	"?preorder@@YAXPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?preorder@@YAXPEAUnode@@@Z"    # -- Begin function ?preorder@@YAXPEAUnode@@@Z
	.p2align	4
"?preorder@@YAXPEAUnode@@@Z":           # @"?preorder@@YAXPEAUnode@@@Z"
.seh_proc "?preorder@@YAXPEAUnode@@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB7_3
# %bb.1:                                # %.preheader
	movq	%rcx, %rsi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB7_2:                                # =>This Inner Loop Header: Depth=1
	movl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	(%rsi), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB7_2
.LBB7_3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?inorder@@YAXPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?inorder@@YAXPEAUnode@@@Z"     # -- Begin function ?inorder@@YAXPEAUnode@@@Z
	.p2align	4
"?inorder@@YAXPEAUnode@@@Z":            # @"?inorder@@YAXPEAUnode@@@Z"
.seh_proc "?inorder@@YAXPEAUnode@@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB8_3
# %bb.1:                                # %.preheader
	movq	%rcx, %rsi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB8_2:                                # =>This Inner Loop Header: Depth=1
	movq	(%rsi), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
	movl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB8_2
.LBB8_3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?postorder@@YAXPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?postorder@@YAXPEAUnode@@@Z"   # -- Begin function ?postorder@@YAXPEAUnode@@@Z
	.p2align	4
"?postorder@@YAXPEAUnode@@@Z":          # @"?postorder@@YAXPEAUnode@@@Z"
.seh_proc "?postorder@@YAXPEAUnode@@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB9_2
# %bb.1:
	movq	(%rcx), %rax
	movq	%rcx, %rsi
	movq	%rax, %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	movq	16(%rsi), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	movl	8(%rsi), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
.LBB9_2:
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?height@@YAHPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?height@@YAHPEAUnode@@@Z"      # -- Begin function ?height@@YAHPEAUnode@@@Z
	.p2align	4
"?height@@YAHPEAUnode@@@Z":             # @"?height@@YAHPEAUnode@@@Z"
.seh_proc "?height@@YAHPEAUnode@@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB10_3
# %bb.1:
	movq	(%rcx), %rax
	movq	%rcx, %rdi
	movq	%rax, %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, %esi
	movq	16(%rdi), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, %ecx
	cmpl	%eax, %esi
	jbe	.LBB10_5
# %bb.2:
	movl	%esi, %eax
	incl	%eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB10_3:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB10_5:
	incl	%ecx
	movl	%ecx, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?Min@@YAPEAUnode@@PEAU1@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?Min@@YAPEAUnode@@PEAU1@@Z"    # -- Begin function ?Min@@YAPEAUnode@@PEAU1@@Z
	.p2align	4
"?Min@@YAPEAUnode@@PEAU1@@Z":           # @"?Min@@YAPEAUnode@@PEAU1@@Z"
# %bb.0:
	.p2align	4
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	testq	%rcx, %rcx
	je	.LBB11_3
# %bb.2:                                #   in Loop: Header=BB11_1 Depth=1
	movq	(%rax), %rcx
	testq	%rcx, %rcx
	jne	.LBB11_1
.LBB11_3:
	retq
                                        # -- End function
	.def	"?Max@@YAPEAUnode@@PEAU1@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?Max@@YAPEAUnode@@PEAU1@@Z"    # -- Begin function ?Max@@YAPEAUnode@@PEAU1@@Z
	.p2align	4
"?Max@@YAPEAUnode@@PEAU1@@Z":           # @"?Max@@YAPEAUnode@@PEAU1@@Z"
# %bb.0:
	.p2align	4
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	testq	%rcx, %rcx
	je	.LBB12_3
# %bb.2:                                #   in Loop: Header=BB12_1 Depth=1
	movq	16(%rax), %rcx
	testq	%rcx, %rcx
	jne	.LBB12_1
.LBB12_3:
	retq
                                        # -- End function
	.def	"?getnode@@YAPEAUnode@@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?getnode@@YAPEAUnode@@H@Z"     # -- Begin function ?getnode@@YAPEAUnode@@H@Z
	.p2align	4
"?getnode@@YAPEAUnode@@H@Z":            # @"?getnode@@YAPEAUnode@@H@Z"
.seh_proc "?getnode@@YAPEAUnode@@H@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%ecx, %esi
	movl	$24, %ecx
	callq	malloc
	movl	%esi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
	.p2align	4
__local_stdio_printf_options:           # @__local_stdio_printf_options
# %bb.0:
	leaq	"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"(%rip), %rax
	retq
                                        # -- End function
	.def	__local_stdio_scanf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_scanf_options
	.globl	__local_stdio_scanf_options     # -- Begin function __local_stdio_scanf_options
	.p2align	4
__local_stdio_scanf_options:            # @__local_stdio_scanf_options
# %bb.0:
	leaq	"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"(%rip), %rax
	retq
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"
	.globl	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" # @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"
"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@":
	.asciz	"Enter the key to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"
	.globl	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" # @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"
"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@":
	.asciz	"Enter the key to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"
	.globl	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" # @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"
"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@":
	.asciz	"Enter the key to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" # @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"
"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@":
	.asciz	"Height of tree is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" # @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"
"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@":
	.asciz	"Minimum key is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" # @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"
"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@":
	.asciz	"Maximum key is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"
	.globl	"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@" # @"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"
"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@":
	.asciz	"%d already present in tree\n"

	.section	.rdata,"dr",discard,"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" # @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@":
	.asciz	"%d not found\n"

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
	.globl	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" # @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
"??_C@_04PFOHOKJK@?5?5?5?5?$AA@":
	.asciz	"    "

	.section	.bss,"bw",discard,"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.globl	"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" # @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.p2align	3, 0x0
"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA":
	.quad	0                               # 0x0

	.section	.bss,"bw",discard,"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
	.globl	"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA" # @"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
	.p2align	3, 0x0
"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA":
	.quad	0                               # 0x0

	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display Tree"

.Lstr.1:                                # @str.1
	.asciz	"2.Search"

.Lstr.2:                                # @str.2
	.asciz	"3.Insert a new node"

.Lstr.3:                                # @str.3
	.asciz	"4.Delete a node"

.Lstr.4:                                # @str.4
	.asciz	"5.Preorder Traversal"

.Lstr.5:                                # @str.5
	.asciz	"6.Inorder Traversal"

.Lstr.6:                                # @str.6
	.asciz	"7.Postorder Traversal"

.Lstr.7:                                # @str.7
	.asciz	"8.Height of tree"

.Lstr.8:                                # @str.8
	.asciz	"9.Find Minimum key"

.Lstr.9:                                # @str.9
	.asciz	"10.Find Maximum key"

.Lstr.10:                               # @str.10
	.asciz	"11.Quit"

.Lstr.12:                               # @str.12
	.asciz	"Tree is empty"

.Lstr.13:                               # @str.13
	.asciz	"Key found"

.Lstr.14:                               # @str.14
	.asciz	"Key not found"

	.section	.drectve,"yni"
	.ascii	" /FAILIFMISMATCH:\"_CRT_STDIO_ISO_WIDE_SPECIFIERS=0\""
	.section	.debug$S,"dr"
	.p2align	2, 0x0
	.long	4                               # Debug section magic
	.long	241
	.long	.Ltmp1-.Ltmp0                   # Subsection size
.Ltmp0:
	.short	.Ltmp3-.Ltmp2                   # Record length
.Ltmp2:
	.short	4353                            # Record kind: S_OBJNAME
	.long	0                               # Signature
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_oe5qvlx_\\base.s" # Object name
	.p2align	2, 0x0
.Ltmp3:
	.short	.Ltmp5-.Ltmp4                   # Record length
.Ltmp4:
	.short	4412                            # Record kind: S_COMPILE3
	.long	1                               # Flags and language
	.short	208                             # CPUType
	.short	21                              # Frontend version
	.short	1
	.short	8
	.short	0
	.short	21018                           # Backend version
	.short	0
	.short	0
	.short	0
	.asciz	"clang version 21.1.8"          # Null-terminated compiler version string
	.p2align	2, 0x0
.Ltmp5:
.Ltmp1:
	.p2align	2, 0x0
