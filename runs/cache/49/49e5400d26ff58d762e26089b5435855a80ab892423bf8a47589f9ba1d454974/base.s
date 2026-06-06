	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"queue-using-array.c"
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
	movl	$-1, rear(%rip)
	movl	$-1, front(%rip)
	leaq	.Lstr(%rip), %r15
	leaq	.Lstr.1(%rip), %r14
	leaq	.Lstr.2(%rip), %r12
	leaq	.Lstr.3(%rip), %r13
	leaq	.Lstr.4(%rip), %rsi
	leaq	.Lstr.5(%rip), %rbp
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	jmp	.LBB0_4
.LBB0_1:                                #   in Loop: Header=BB0_4 Depth=1
	movl	front(%rip), %eax
	movl	rear(%rip), %edx
	leal	1(%rdx), %ecx
	subl	%eax, %edx
	incl	%edx
	cmpl	%ecx, %eax
	movl	$0, %ecx
	cmovel	%ecx, %edx
	cmpl	$-1, %eax
	cmovel	%ecx, %edx
	leaq	"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
.LBB0_2:                                #   in Loop: Header=BB0_4 Depth=1
	callq	printf
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=1
	movl	$10, %ecx
	callq	putchar
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_17 Depth 2
	movq	%r15, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$5, %eax
	ja	.LBB0_11
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movslq	rear(%rip), %rax
	cmpq	$9, %rax
	jne	.LBB0_23
# %bb.7:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	jmp	.LBB0_12
.LBB0_8:                                #   in Loop: Header=BB0_4 Depth=1
	movslq	front(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB0_27
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=1
	movl	rear(%rip), %ecx
	incl	%ecx
	cmpl	%ecx, %eax
	je	.LBB0_27
# %bb.10:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %edx
	leaq	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_2
.LBB0_11:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.6(%rip), %rcx
.LBB0_12:                               #   in Loop: Header=BB0_4 Depth=1
	callq	puts
	jmp	.LBB0_3
.LBB0_13:                               #   in Loop: Header=BB0_4 Depth=1
	movq	%rbp, %rdi
	movq	%rsi, %rbp
	movq	%r13, %rsi
	movq	%r12, %r13
	movq	%r14, %r12
	movl	front(%rip), %eax
	leaq	.Lstr.12(%rip), %rcx
	cmpl	$-1, %eax
	je	.LBB0_19
# %bb.14:                               #   in Loop: Header=BB0_4 Depth=1
	movl	rear(%rip), %edx
	incl	%edx
	leaq	.Lstr.12(%rip), %rcx
	cmpl	%edx, %eax
	je	.LBB0_19
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movslq	front(%rip), %r14
	leaq	.Lstr.11(%rip), %rcx
	cmpl	rear(%rip), %r14d
	jg	.LBB0_19
# %bb.16:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	a(%rip), %rax
	leaq	(%rax,%r14,4), %r15
	decq	%r14
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rbx
	.p2align	4
.LBB0_17:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r15), %edx
	movq	%rbx, %rcx
	callq	printf
	movslq	rear(%rip), %rax
	incq	%r14
	addq	$4, %r15
	cmpq	%rax, %r14
	jl	.LBB0_17
# %bb.18:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.11(%rip), %rcx
	leaq	.Lstr(%rip), %r15
.LBB0_19:                               #   in Loop: Header=BB0_4 Depth=1
	callq	puts
	movq	%r12, %r14
	movq	%r13, %r12
	movq	%rsi, %r13
	movq	%rbp, %rsi
	movq	%rdi, %rbp
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	jmp	.LBB0_3
.LBB0_20:                               #   in Loop: Header=BB0_4 Depth=1
	movslq	front(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB0_27
# %bb.21:                               #   in Loop: Header=BB0_4 Depth=1
	movl	rear(%rip), %ecx
	incl	%ecx
	cmpl	%ecx, %eax
	je	.LBB0_27
# %bb.22:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %edx
	incl	%eax
	movl	%eax, front(%rip)
	movl	%edx, 32(%rsp)
	leaq	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_2
.LBB0_23:                               #   in Loop: Header=BB0_4 Depth=1
	cmpl	$-1, front(%rip)
	jne	.LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_4 Depth=1
	movl	$0, front(%rip)
.LBB0_25:                               #   in Loop: Header=BB0_4 Depth=1
	movl	32(%rsp), %ecx
	leaq	1(%rax), %rdx
	movl	%edx, rear(%rip)
	leaq	a(%rip), %rdx
	movl	%ecx, 4(%rdx,%rax,4)
	jmp	.LBB0_3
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
.LBB0_27:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_20-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
	.long	.LBB0_1-.LJTI0_0
	.long	.LBB0_26-.LJTI0_0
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
# %bb.0:
	movslq	rear(%rip), %rax
	cmpq	$9, %rax
	jne	.LBB3_1
# %bb.4:
	leaq	.Lstr.7(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB3_1:
	cmpl	$-1, front(%rip)
	jne	.LBB3_3
# %bb.2:
	movl	$0, front(%rip)
.LBB3_3:
	leaq	1(%rax), %rdx
	movl	%edx, rear(%rip)
	leaq	a(%rip), %rdx
	movl	%ecx, 4(%rdx,%rax,4)
	retq
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
# %bb.0:
	movl	$-1, rear(%rip)
	movl	$-1, front(%rip)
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
	movl	front(%rip), %eax
	cmpl	$-1, %eax
	sete	%cl
	movl	rear(%rip), %edx
	incl	%edx
	cmpl	%edx, %eax
	sete	%al
	orb	%cl, %al
	movzbl	%al, %eax
	retq
                                        # -- End function
	.def	isFull;
	.scl	2;
	.type	32;
	.endef
	.globl	isFull                          # -- Begin function isFull
	.p2align	4
isFull:                                 # @isFull
# %bb.0:
	xorl	%eax, %eax
	cmpl	$9, rear(%rip)
	sete	%al
	retq
                                        # -- End function
	.def	size;
	.scl	2;
	.type	32;
	.endef
	.globl	size                            # -- Begin function size
	.p2align	4
size:                                   # @size
# %bb.0:
	movl	front(%rip), %ecx
	movl	rear(%rip), %eax
	leal	1(%rax), %edx
	subl	%ecx, %eax
	incl	%eax
	xorl	%r8d, %r8d
	cmpl	%edx, %ecx
	cmovel	%r8d, %eax
	cmpl	$-1, %ecx
	cmovel	%r8d, %eax
                                        # kill: def $eax killed $eax killed $rax
	retq
                                        # -- End function
	.def	Delete;
	.scl	2;
	.type	32;
	.endef
	.globl	Delete                          # -- Begin function Delete
	.p2align	4
Delete:                                 # @Delete
.seh_proc Delete
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	front(%rip), %rcx
	cmpq	$-1, %rcx
	je	.LBB8_3
# %bb.1:
	movl	rear(%rip), %eax
	incl	%eax
	cmpl	%eax, %ecx
	je	.LBB8_3
# %bb.2:
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	incl	%ecx
	movl	%ecx, front(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB8_3:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	peek;
	.scl	2;
	.type	32;
	.endef
	.globl	peek                            # -- Begin function peek
	.p2align	4
peek:                                   # @peek
.seh_proc peek
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	front(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB9_3
# %bb.1:
	movl	rear(%rip), %ecx
	incl	%ecx
	cmpl	%ecx, %eax
	je	.LBB9_3
# %bb.2:
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB9_3:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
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
	movl	front(%rip), %eax
	leaq	.Lstr.12(%rip), %rcx
	cmpl	$-1, %eax
	je	.LBB10_6
# %bb.1:
	movl	rear(%rip), %edx
	incl	%edx
	cmpl	%edx, %eax
	je	.LBB10_6
# %bb.2:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movslq	front(%rip), %rdi
	leaq	.Lstr.11(%rip), %rcx
	cmpl	rear(%rip), %edi
	jg	.LBB10_6
# %bb.3:
	movq	%rcx, %rbx
	leaq	a(%rip), %rax
	leaq	(%rax,%rdi,4), %r14
	decq	%rdi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB10_4:                               # =>This Inner Loop Header: Depth=1
	movl	(%r14), %edx
	movq	%rsi, %rcx
	callq	printf
	movslq	rear(%rip), %rax
	incq	%rdi
	addq	$4, %r14
	cmpq	%rax, %rdi
	jl	.LBB10_4
# %bb.5:
	movq	%rbx, %rcx
.LBB10_6:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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

	.section	.rdata,"dr",discard,"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Element Deleted is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Element at the front is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@" # @"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@"
"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@":
	.asciz	"Size of queue is %d\n"

	.bss
	.globl	rear                            # @rear
	.p2align	2, 0x0
rear:
	.long	0                               # 0x0

	.globl	front                           # @front
	.p2align	2, 0x0
front:
	.long	0                               # 0x0

	.globl	a                               # @a
	.p2align	4, 0x0
a:
	.zero	40

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Insert an element in the queue"

.Lstr.1:                                # @str.1
	.asciz	"2.Delete an element from the queue"

.Lstr.2:                                # @str.2
	.asciz	"3.Display element at the front"

.Lstr.3:                                # @str.3
	.asciz	"4.Display all elements of the queue"

.Lstr.4:                                # @str.4
	.asciz	"5.Display size of the queue"

.Lstr.5:                                # @str.5
	.asciz	"6.Quit"

.Lstr.6:                                # @str.6
	.asciz	"Wrong choice"

.Lstr.7:                                # @str.7
	.asciz	"Queue Overflow"

.Lstr.9:                                # @str.9
	.asciz	"Queue Underflow"

.Lstr.10:                               # @str.10
	.asciz	"Queue is :\n"

.Lstr.11:                               # @str.11
	.asciz	"\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_7r_sqc3n\\base.s" # Object name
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
