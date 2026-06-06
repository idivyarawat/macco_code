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
	orl	$-1, rear(%rip)
	orl	$-1, front(%rip)
	leaq	.Lstr.2(%rip), %rbx
	leaq	.Lstr.3(%rip), %r14
	leaq	.Lstr.4(%rip), %r15
	leaq	.Lstr.5(%rip), %r12
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r13
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
	leaq	36(%rsp), %rsi
	leaq	.LJTI0_0(%rip), %rdi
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
	ja	.LBB0_9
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
	movl	32(%rsp), %ecx
	callq	insert
	jmp	.LBB0_10
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	callq	size
	leaq	"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_6
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	callq	peek
	leaq	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_6
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	jmp	.LBB0_10
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	callq	display
	jmp	.LBB0_10
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	callq	Delete
	movl	%eax, 32(%rsp)
	leaq	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	movl	%eax, %edx
	callq	printf
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_1
.LBB0_11:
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
	.long	.LBB0_5-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.text
	.seh_endproc
                                        # -- End function
	.def	printf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,printf
	.globl	printf                          # -- Begin function printf
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfscanf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	andl	$0, front(%rip)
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
initializeQueue:                        # @initializeQueue
# %bb.0:
	orl	$-1, rear(%rip)
	orl	$-1, front(%rip)
	retq
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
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
size:                                   # @size
.seh_proc size
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	movl	rear(%rip), %edx
	subl	front(%rip), %edx
	incl	%edx
	xorl	%ecx, %ecx
	testl	%eax, %eax
	cmovel	%edx, %ecx
	movl	%ecx, %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Delete;
	.scl	2;
	.type	32;
	.endef
	.globl	Delete                          # -- Begin function Delete
Delete:                                 # @Delete
.seh_proc Delete
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	testl	%eax, %eax
	jne	.LBB8_2
# %bb.1:
	movslq	front(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	incl	%ecx
	movl	%ecx, front(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB8_2:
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
peek:                                   # @peek
.seh_proc peek
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	testl	%eax, %eax
	jne	.LBB9_2
# %bb.1:
	movslq	front(%rip), %rax
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB9_2:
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
	callq	isEmpty
	testl	%eax, %eax
	je	.LBB10_3
# %bb.1:
	leaq	.Lstr.12(%rip), %rsi
.LBB10_2:
	movq	%rsi, %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB10_3:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movslq	front(%rip), %rbx
	leaq	a(%rip), %rax
	leaq	(%rax,%rbx,4), %r14
	leaq	.Lstr.11(%rip), %rsi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
.LBB10_4:                               # =>This Inner Loop Header: Depth=1
	movslq	rear(%rip), %rax
	cmpq	%rax, %rbx
	jg	.LBB10_2
# %bb.5:                                #   in Loop: Header=BB10_4 Depth=1
	movl	(%r14), %edx
	movq	%rdi, %rcx
	callq	printf
	incq	%rbx
	addq	$4, %r14
	jmp	.LBB10_4
	.seh_endproc
                                        # -- End function
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
__local_stdio_printf_options:           # @__local_stdio_printf_options
# %bb.0:
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vfscanf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfscanf_l
	.globl	_vfscanf_l                      # -- Begin function _vfscanf_l
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__local_stdio_scanf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_scanf_options
	.globl	__local_stdio_scanf_options     # -- Begin function __local_stdio_scanf_options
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
	.byte	0                               # Object name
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
	.addrsig
	.addrsig_sym __local_stdio_printf_options._OptionsStorage
	.addrsig_sym __local_stdio_scanf_options._OptionsStorage
