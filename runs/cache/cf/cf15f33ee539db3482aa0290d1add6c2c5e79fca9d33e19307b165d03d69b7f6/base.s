	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"queue-using-linked-list.c"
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
	movq	$0, front(%rip)
	movq	$0, rear(%rip)
	leaq	.Lstr(%rip), %rbx
	leaq	.Lstr.4(%rip), %r15
	leaq	.Lstr.5(%rip), %r12
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r13
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
	leaq	36(%rsp), %rsi
	leaq	.LJTI0_0(%rip), %r14
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	jmp	.LBB0_4
.LBB0_13:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	.p2align	4
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=1
	movl	$10, %ecx
	callq	putchar
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_16 Depth 2
	movq	%rbx, %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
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
	ja	.LBB0_13
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	movslq	(%r14,%rax,4), %rax
	addq	%r14, %rax
	jmpq	*%rax
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	testq	%rax, %rax
	je	.LBB0_21
# %bb.7:                                #   in Loop: Header=BB0_4 Depth=1
	movl	%ebx, (%rax)
	movq	$0, 8(%rax)
	cmpq	$0, front(%rip)
	je	.LBB0_23
# %bb.8:                                #   in Loop: Header=BB0_4 Depth=1
	movq	rear(%rip), %rcx
	movq	%rax, 8(%rcx)
	jmp	.LBB0_24
.LBB0_9:                                #   in Loop: Header=BB0_4 Depth=1
	movq	front(%rip), %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	je	.LBB0_1
	.p2align	4
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	incl	%edx
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.LBB0_10
.LBB0_1:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_2
.LBB0_11:                               #   in Loop: Header=BB0_4 Depth=1
	movq	front(%rip), %rax
	testq	%rax, %rax
	je	.LBB0_26
# %bb.12:                               #   in Loop: Header=BB0_4 Depth=1
	movl	(%rax), %edx
	leaq	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
.LBB0_2:                                #   in Loop: Header=BB0_4 Depth=1
	callq	printf
	jmp	.LBB0_3
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	movq	front(%rip), %rbx
	testq	%rbx, %rbx
	je	.LBB0_20
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	.p2align	4
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB0_16
# %bb.17:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.11(%rip), %rcx
	jmp	.LBB0_22
.LBB0_18:                               #   in Loop: Header=BB0_4 Depth=1
	movq	front(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB0_26
# %bb.19:                               #   in Loop: Header=BB0_4 Depth=1
	movl	(%rcx), %ebx
	movq	8(%rcx), %rax
	movq	%rax, front(%rip)
	callq	free
	movl	%ebx, 32(%rsp)
	leaq	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%ebx, %edx
	callq	printf
	leaq	.Lstr(%rip), %rbx
	jmp	.LBB0_3
.LBB0_20:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.12(%rip), %rcx
	jmp	.LBB0_22
.LBB0_21:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.7(%rip), %rcx
.LBB0_22:                               #   in Loop: Header=BB0_4 Depth=1
	callq	puts
	leaq	.Lstr(%rip), %rbx
	jmp	.LBB0_3
.LBB0_23:                               #   in Loop: Header=BB0_4 Depth=1
	movq	%rax, front(%rip)
.LBB0_24:                               #   in Loop: Header=BB0_4 Depth=1
	movq	%rax, rear(%rip)
	leaq	.Lstr(%rip), %rbx
	jmp	.LBB0_3
.LBB0_25:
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
.LBB0_26:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_18-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_14-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_25-.LJTI0_0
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
.seh_proc insert
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%ecx, %esi
	movl	$16, %ecx
	callq	malloc
	testq	%rax, %rax
	je	.LBB3_5
# %bb.1:
	movl	%esi, (%rax)
	movq	$0, 8(%rax)
	cmpq	$0, front(%rip)
	je	.LBB3_2
# %bb.3:
	movq	rear(%rip), %rcx
	movq	%rax, 8(%rcx)
	jmp	.LBB3_4
.LBB3_5:
	leaq	.Lstr.7(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB3_2:
	movq	%rax, front(%rip)
.LBB3_4:
	movq	%rax, rear(%rip)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
# %bb.0:
	movq	$0, front(%rip)
	movq	$0, rear(%rip)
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
	movq	front(%rip), %rcx
	xorl	%eax, %eax
	testq	%rcx, %rcx
	je	.LBB5_3
	.p2align	4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	incl	%eax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB5_1
.LBB5_3:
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
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	front(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB6_2
# %bb.1:
	movl	(%rcx), %esi
	movq	8(%rcx), %rax
	movq	%rax, front(%rip)
	callq	free
	movl	%esi, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB6_2:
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
	movq	front(%rip), %rax
	testq	%rax, %rax
	je	.LBB7_2
# %bb.1:
	movl	(%rax), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB7_2:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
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
	cmpq	$0, front(%rip)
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	front(%rip), %rbx
	testq	%rbx, %rbx
	je	.LBB9_1
# %bb.2:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	leaq	.Lstr.11(%rip), %rsi
	.p2align	4
.LBB9_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB9_3
	jmp	.LBB9_4
.LBB9_1:
	leaq	.Lstr.12(%rip), %rsi
.LBB9_4:
	movq	%rsi, %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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

	.section	.rdata,"dr",discard,"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@" # @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"
"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@":
	.asciz	"Size of the queue is %d\n"

	.bss
	.globl	front                           # @front
	.p2align	3, 0x0
front:
	.quad	0

	.globl	rear                            # @rear
	.p2align	3, 0x0
rear:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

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
	.asciz	"Memory not available"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_9aauwxi2\\base.s" # Object name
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
