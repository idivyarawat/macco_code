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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 52(%rsp)
	callq	initializeQueue
# %bb.1:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	44(%rsp), %rdx
	callq	main.extracted
# %bb.2:
	jmp	.LBB0_3
.LBB0_3:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	movl	%eax, 60(%rsp)
	movl	60(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 80(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	movl	%eax, 76(%rsp)
	movl	76(%rsp), %eax
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, 36(%rsp)
	callq	isFull
	cmpl	$0, %eax
	je	.LBB3_2
# %bb.1:
	leaq	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_5
.LBB3_2:
	cmpl	$-1, front(%rip)
	jne	.LBB3_4
# %bb.3:
	movl	$0, front(%rip)
.LBB3_4:
	movl	rear(%rip), %eax
	addl	$1, %eax
	movl	%eax, rear(%rip)
	movl	36(%rsp), %edx
	movslq	rear(%rip), %rcx
	leaq	a(%rip), %rax
	movl	%edx, (%rax,%rcx,4)
.LBB3_5:
	.seh_startepilogue
	addq	$40, %rsp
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
.seh_proc isEmpty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpl	$-1, front(%rip)
	je	.LBB5_2
# %bb.1:
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	addl	$1, %ecx
	cmpl	%ecx, %eax
	jne	.LBB5_3
.LBB5_2:
	movl	$1, 4(%rsp)
	jmp	.LBB5_4
.LBB5_3:
	movl	$0, 4(%rsp)
.LBB5_4:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	isFull;
	.scl	2;
	.type	32;
	.endef
	.globl	isFull                          # -- Begin function isFull
	.p2align	4
isFull:                                 # @isFull
.seh_proc isFull
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpl	$9, rear(%rip)
	jne	.LBB6_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB6_3
.LBB6_2:
	movl	$0, 4(%rsp)
.LBB6_3:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	size;
	.scl	2;
	.type	32;
	.endef
	.globl	size                            # -- Begin function size
	.p2align	4
size:                                   # @size
.seh_proc size
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB7_2
# %bb.1:
	movl	$0, 36(%rsp)
	jmp	.LBB7_3
.LBB7_2:
	movl	rear(%rip), %eax
	xorl	%ecx, %ecx
	subl	front(%rip), %ecx
	addl	$1, %eax
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)
.LBB7_3:
	movl	36(%rsp), %eax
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
	.p2align	4
Delete:                                 # @Delete
.seh_proc Delete
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB8_2
# %bb.1:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB8_2:
	movslq	front(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 36(%rsp)
	movl	front(%rip), %eax
	addl	$1, %eax
	movl	%eax, front(%rip)
	movl	36(%rsp), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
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
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB9_2
# %bb.1:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB9_2:
	movslq	front(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB10_2
# %bb.1:
	leaq	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB10_5
.LBB10_2:
	leaq	"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@"(%rip), %rcx
	callq	printf
	movl	front(%rip), %eax
	movl	%eax, 36(%rsp)
# %bb.3:                                # %codeRepl
	leaq	36(%rsp), %rcx
	callq	display.extracted
# %bb.4:
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_5:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$104, %rsp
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
	.p2align	4
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$104, %rsp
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
	.p2align	4
__local_stdio_scanf_options:            # @__local_stdio_scanf_options
# %bb.0:
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB15_1
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpl	$6, (%rax)
	je	.LBB15_10
# %bb.2:                                #   in Loop: Header=BB15_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	subl	$4, %eax
	ja	.LBB15_8
# %bb.11:                               #   in Loop: Header=BB15_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI15_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB15_3:                               #   in Loop: Header=BB15_1 Depth=1
	callq	size
	movl	%eax, %edx
	leaq	"??_C@_0BF@OKHENEMB@Size?5of?5queue?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB15_9
.LBB15_4:                               #   in Loop: Header=BB15_1 Depth=1
	callq	display
	jmp	.LBB15_9
.LBB15_5:                               #   in Loop: Header=BB15_1 Depth=1
	callq	peek
	movl	%eax, %edx
	leaq	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB15_9
.LBB15_6:                               #   in Loop: Header=BB15_1 Depth=1
	callq	Delete
	movl	%eax, %ecx
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	%ecx, (%rax)
	movl	(%rax), %edx
	leaq	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB15_9
.LBB15_7:                               #   in Loop: Header=BB15_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	callq	insert
	jmp	.LBB15_9
.LBB15_8:                               #   in Loop: Header=BB15_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB15_9:                               #   in Loop: Header=BB15_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB15_1
.LBB15_10:                              # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI15_0:
	.long	.LBB15_7-.LJTI15_0
	.long	.LBB15_6-.LJTI15_0
	.long	.LBB15_5-.LJTI15_0
	.long	.LBB15_4-.LJTI15_0
	.long	.LBB15_3-.LJTI15_0
	.text
	.seh_endproc
                                        # -- End function
	.def	display.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.extracted
display.extracted:                      # @display.extracted
.seh_proc display.extracted
# %bb.0:                                # %newFuncRoot
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB16_1
.LBB16_1:                               # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	rear(%rip), %eax
	jg	.LBB16_4
# %bb.2:                                #   in Loop: Header=BB16_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movslq	(%rax), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.3:                                #   in Loop: Header=BB16_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB16_1
.LBB16_4:                               # %.exitStub
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@"
	.globl	"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@" # @"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@"
"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@":
	.asciz	"1.Insert an element in the queue\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@"
	.globl	"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@" # @"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@"
"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@":
	.asciz	"2.Delete an element from the queue\n"

	.section	.rdata,"dr",discard,"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@"
	.globl	"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@" # @"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@"
"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@":
	.asciz	"3.Display element at the front\n"

	.section	.rdata,"dr",discard,"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@"
	.globl	"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@" # @"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@"
"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@":
	.asciz	"4.Display all elements of the queue\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@"
	.globl	"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@" # @"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@"
"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@":
	.asciz	"5.Display size of the queue\n"

	.section	.rdata,"dr",discard,"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
	.globl	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" # @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
"??_C@_07FPCEBMMP@6?4Quit?6?$AA@":
	.asciz	"6.Quit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.bss
	.globl	rear                            # @rear
	.p2align	2, 0x0
rear:
	.long	0                               # 0x0

	.globl	front                           # @front
	.p2align	2, 0x0
front:
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"
	.globl	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" # @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"
"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@":
	.asciz	"Queue Overflow\n"

	.bss
	.globl	a                               # @a
	.p2align	4, 0x0
a:
	.zero	40

	.section	.rdata,"dr",discard,"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" # @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@":
	.asciz	"Queue Underflow\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
	.globl	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" # @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@":
	.asciz	"Queue is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@"
	.globl	"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@" # @"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@"
"??_C@_0N@HMKIFPLC@Queue?5is?5?3?6?6?$AA@":
	.asciz	"Queue is :\n\n"

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_02PHMGELLB@?6?6?$AA@"
	.globl	"??_C@_02PHMGELLB@?6?6?$AA@"    # @"??_C@_02PHMGELLB@?6?6?$AA@"
"??_C@_02PHMGELLB@?6?6?$AA@":
	.asciz	"\n\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_e6yxpior\\opt.s" # Object name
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
