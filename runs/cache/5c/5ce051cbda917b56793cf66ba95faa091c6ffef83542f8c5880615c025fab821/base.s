	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"deque.c"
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
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	leaq	.Lstr.2(%rip), %rbx
	leaq	.Lstr.3(%rip), %r14
	leaq	.Lstr.4(%rip), %r15
	leaq	.Lstr.5(%rip), %r12
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r13
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
	leaq	36(%rsp), %rsi
	leaq	.LJTI0_0(%rip), %rdi
	jmp	.LBB0_1
.LBB0_27:                               #   in Loop: Header=BB0_1 Depth=1
	callq	display
	.p2align	4
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	printf
	movq	%rbp, %rcx
	movq	%rsi, %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$5, %eax
	ja	.LBB0_28
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%rdi,%rax,4), %rax
	addq	%rdi, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	movl	%ecx, %edx
	xorl	$9, %edx
	orl	%eax, %edx
	setne	%dl
	incl	%ecx
	cmpl	%ecx, %eax
	setne	%cl
	testb	%cl, %dl
	je	.LBB0_4
# %bb.5:                                #   in Loop: Header=BB0_1 Depth=1
	testl	%eax, %eax
	je	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	cmpl	$-1, %eax
	jne	.LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$0, front(%rip)
	movl	$0, rear(%rip)
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	movslq	front(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB0_30
# %bb.16:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	rear(%rip), %eax
	jne	.LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	jmp	.LBB0_21
.LBB0_28:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	movl	front(%rip), %ecx
	cmpl	$-1, %ecx
	je	.LBB0_30
# %bb.23:                               #   in Loop: Header=BB0_1 Depth=1
	movslq	rear(%rip), %rax
	cmpl	%eax, %ecx
	jne	.LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$-1, front(%rip)
	movl	$-1, %ecx
	jmp	.LBB0_26
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	front(%rip), %edx
	movl	rear(%rip), %eax
	movl	%eax, %ecx
	xorl	$9, %ecx
	orl	%edx, %ecx
	setne	%r8b
	leal	1(%rax), %ecx
	cmpl	%ecx, %edx
	setne	%r9b
	testb	%r9b, %r8b
	je	.LBB0_4
# %bb.12:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	$-1, %edx
	jne	.LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$0, front(%rip)
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	$9, %eax
	movl	$0, %eax
	cmovel	%eax, %ecx
	movl	32(%rsp), %eax
	movl	%ecx, rear(%rip)
	movslq	%ecx, %rcx
	leaq	a(%rip), %rdx
	movl	%eax, (%rdx,%rcx,4)
	jmp	.LBB0_1
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	$9, %eax
	jne	.LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$0, front(%rip)
	jmp	.LBB0_21
.LBB0_25:                               #   in Loop: Header=BB0_1 Depth=1
	movl	%eax, %ecx
	subl	$1, %ecx
	movl	$9, %edx
	cmovbl	%edx, %ecx
.LBB0_26:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	a(%rip), %rdx
	movl	(%rdx,%rax,4), %edx
	movl	%ecx, rear(%rip)
	leaq	"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leal	1(%rax), %ecx
	movl	%ecx, front(%rip)
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %edx
	leaq	"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$9, front(%rip)
	movl	$9, %eax
	jmp	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	cltq
	decq	%rax
	movl	%eax, front(%rip)
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %ecx
	leaq	a(%rip), %rdx
	movl	%ecx, (%rdx,%rax,4)
	jmp	.LBB0_1
.LBB0_29:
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
.LBB0_30:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_15-.LJTI0_0
	.long	.LBB0_22-.LJTI0_0
	.long	.LBB0_27-.LJTI0_0
	.long	.LBB0_29-.LJTI0_0
	.text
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
	.def	insertFront;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertFront                     # -- Begin function insertFront
	.p2align	4
insertFront:                            # @insertFront
# %bb.0:
	movl	front(%rip), %eax
	movl	rear(%rip), %edx
	movl	%edx, %r8d
	xorl	$9, %r8d
	orl	%eax, %r8d
	setne	%r8b
	incl	%edx
	cmpl	%edx, %eax
	setne	%dl
	testb	%dl, %r8b
	je	.LBB3_7
# %bb.1:
	testl	%eax, %eax
	je	.LBB3_4
# %bb.2:
	cmpl	$-1, %eax
	jne	.LBB3_5
# %bb.3:
	movl	$0, front(%rip)
	movl	$0, rear(%rip)
	xorl	%eax, %eax
	leaq	a(%rip), %rdx
	movl	%ecx, (%rdx,%rax,4)
	retq
.LBB3_7:
	leaq	.Lstr.8(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB3_4:
	movl	$9, front(%rip)
	movl	$9, %eax
	leaq	a(%rip), %rdx
	movl	%ecx, (%rdx,%rax,4)
	retq
.LBB3_5:
	cltq
	decq	%rax
	movl	%eax, front(%rip)
	leaq	a(%rip), %rdx
	movl	%ecx, (%rdx,%rax,4)
	retq
                                        # -- End function
	.def	insertRear;
	.scl	2;
	.type	32;
	.endef
	.globl	insertRear                      # -- Begin function insertRear
	.p2align	4
insertRear:                             # @insertRear
# %bb.0:
	movl	front(%rip), %r8d
	movl	rear(%rip), %eax
	movl	%eax, %edx
	xorl	$9, %edx
	orl	%r8d, %edx
	setne	%r9b
	leal	1(%rax), %edx
	cmpl	%edx, %r8d
	setne	%r10b
	testb	%r10b, %r9b
	je	.LBB4_4
# %bb.1:
	cmpl	$-1, %r8d
	jne	.LBB4_3
# %bb.2:
	movl	$0, front(%rip)
.LBB4_3:
	xorl	%r8d, %r8d
	cmpl	$9, %eax
	cmovnel	%edx, %r8d
	movl	%r8d, rear(%rip)
	movslq	%r8d, %rax
	leaq	a(%rip), %rdx
	movl	%ecx, (%rdx,%rax,4)
	retq
.LBB4_4:
	leaq	.Lstr.8(%rip), %rcx
	jmp	puts                            # TAILCALL
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
# %bb.0:
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	retq
                                        # -- End function
	.def	deleteFront;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteFront                     # -- Begin function deleteFront
	.p2align	4
deleteFront:                            # @deleteFront
.seh_proc deleteFront
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	front(%rip), %rcx
	cmpq	$-1, %rcx
	je	.LBB6_7
# %bb.1:
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	cmpl	rear(%rip), %ecx
	jne	.LBB6_3
# %bb.2:
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_3:
	cmpl	$9, %ecx
	jne	.LBB6_5
# %bb.4:
	movl	$0, front(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_5:
	incl	%ecx
	movl	%ecx, front(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_7:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	deleteRear;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRear                      # -- Begin function deleteRear
	.p2align	4
deleteRear:                             # @deleteRear
.seh_proc deleteRear
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	front(%rip), %edx
	cmpl	$-1, %edx
	je	.LBB7_5
# %bb.1:
	movslq	rear(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	cmpl	%ecx, %edx
	jne	.LBB7_4
# %bb.2:
	movl	$-1, front(%rip)
	movl	$-1, %edx
	movl	%edx, rear(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB7_4:
	subl	$1, %ecx
	movl	$9, %edx
	cmovael	%ecx, %edx
	movl	%edx, rear(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB7_5:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	isFull;
	.scl	2;
	.type	32;
	.endef
	.globl	isFull                          # -- Begin function isFull
	.p2align	4
isFull:                                 # @isFull
# %bb.0:
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	movl	%ecx, %edx
	xorl	$9, %edx
	orl	%eax, %edx
	sete	%dl
	incl	%ecx
	cmpl	%ecx, %eax
	sete	%al
	orb	%dl, %al
	movzbl	%al, %eax
	retq
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
# %bb.0:
	xorl	%eax, %eax
	cmpl	$-1, front(%rip)
	sete	%al
	retq
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.seh_proc display
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	cmpl	$-1, front(%rip)
	je	.LBB10_12
# %bb.1:
	leaq	.Lstr.11(%rip), %rcx
	callq	puts
	movslq	front(%rip), %rdi
	movl	rear(%rip), %eax
	cmpl	%eax, %edi
	jle	.LBB10_2
# %bb.4:
	cmpl	$9, %edi
	jg	.LBB10_8
# %bb.5:
	leaq	a(%rip), %rax
	leaq	(%rax,%rdi,4), %rbx
	incq	%rdi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	movq	%rdi, %r14
	.p2align	4
.LBB10_6:                               # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rsi, %rcx
	callq	printf
	addq	$4, %rbx
	incq	%r14
	cmpl	$10, %edi
	movq	%r14, %rdi
	jne	.LBB10_6
# %bb.7:
	movl	rear(%rip), %eax
.LBB10_8:
	testl	%eax, %eax
	js	.LBB10_11
# %bb.9:                                # %.preheader
	movq	$-1, %rdi
	leaq	a(%rip), %rbx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB10_10:                              # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rsi, %rcx
	callq	printf
	movslq	rear(%rip), %rax
	incq	%rdi
	addq	$4, %rbx
	cmpq	%rax, %rdi
	jl	.LBB10_10
	jmp	.LBB10_11
.LBB10_12:
	leaq	.Lstr.12(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB10_2:
	leaq	a(%rip), %rax
	leaq	(%rax,%rdi,4), %rbx
	decq	%rdi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB10_3:                               # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rsi, %rcx
	callq	printf
	movslq	rear(%rip), %rax
	incq	%rdi
	addq	$4, %rbx
	cmpq	%rax, %rdi
	jl	.LBB10_3
.LBB10_11:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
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
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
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
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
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

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@"
	.globl	"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@" # @"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@"
"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@":
	.asciz	"Element deleted from front end is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@"
	.globl	"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@" # @"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@"
"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@":
	.asciz	"Element deleted from rear end is : %d\n"

	.bss
	.globl	front                           # @front
	.p2align	2, 0x0
front:
	.long	0                               # 0x0

	.globl	rear                            # @rear
	.p2align	2, 0x0
rear:
	.long	0                               # 0x0

	.globl	a                               # @a
	.p2align	4, 0x0
a:
	.zero	40

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Insert at the front end"

.Lstr.1:                                # @str.1
	.asciz	"2.Insert at the rear end"

.Lstr.2:                                # @str.2
	.asciz	"3.Delete from front end"

.Lstr.3:                                # @str.3
	.asciz	"4.Delete from rear end"

.Lstr.4:                                # @str.4
	.asciz	"5.Display all elements of deque"

.Lstr.5:                                # @str.5
	.asciz	"6.Quit"

.Lstr.6:                                # @str.6
	.asciz	"Wrong choice"

.Lstr.8:                                # @str.8
	.asciz	"Queue Overflow"

.Lstr.10:                               # @str.10
	.asciz	"Queue Underflow"

.Lstr.11:                               # @str.11
	.asciz	"Queue is : "

.Lstr.12:                               # @str.12
	.asciz	"Queue is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_r8p85fs5\\base.s" # Object name
	.p2align	2, 0x0
.Ltmp3:
	.short	.Ltmp5-.Ltmp4                   # Record length
.Ltmp4:
	.short	4412                            # Record kind: S_COMPILE3
	.long	0                               # Flags and language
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
