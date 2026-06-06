	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"queue-using-circular-linked-list.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	initializeQueue
# %bb.1:                                # %codeRepl
	leaq	36(%rsp), %rcx
	leaq	32(%rsp), %rdx
	callq	main.bb3
# %bb.2:                                # %bb14
	jmp	.LBB0_3
.LBB0_3:                                # %bb36
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 88(%rsp)
	movq	%r8, 80(%rsp)
	movq	%rdx, 72(%rsp)
	leaq	72(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	$16, %ecx
	callq	malloc
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movl	%ecx, (%rax)
	cmpq	$0, %rax
	jne	.LBB3_2
# %bb.1:                                # %bb8
	leaq	"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_5
.LBB3_2:                                # %bb10
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB3_4
# %bb.3:                                # %bb13
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, rear(%rip)
	movq	%rax, 8(%rax)
	jmp	.LBB3_5
.LBB3_4:                                # %bb18
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	rear(%rip), %rcx
	movq	8(%rcx), %rdx
	movq	%rdx, 8(%rax)
	movq	%rax, 8(%rcx)
	movq	%rax, rear(%rip)
.LBB3_5:                                # %bb28
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:                                # %bb
	movq	$0, rear(%rip)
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
# %bb.0:                                # %bb
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpq	$0, rear(%rip)
	jne	.LBB5_2
# %bb.1:                                # %bb3
	movl	$1, 4(%rsp)
	jmp	.LBB5_3
.LBB5_2:                                # %bb4
	movl	$0, 4(%rsp)
.LBB5_3:                                # %bb5
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB6_2
# %bb.1:                                # %bb4
	leaq	"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB6_2:                                # %bb6
	movq	rear(%rip), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, %rax
	addq	$8, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	8(%rcx), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	%rcx, %rax
	jne	.LBB6_4
# %bb.3:                                # %bb12
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	movq	$0, rear(%rip)
	jmp	.LBB6_5
.LBB6_4:                                # %bb14
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 64(%rsp)
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
.LBB6_5:                                # %bb23
	movq	64(%rsp), %rcx
	movl	(%rcx), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	callq	free
	movl	36(%rsp), %eax                  # 4-byte Reload
	.seh_startepilogue
	addq	$72, %rsp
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
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB7_2
# %bb.1:                                # %bb2
	leaq	"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB7_2:                                # %bb4
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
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
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB8_2
# %bb.1:                                # %bb3
	leaq	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_5
.LBB8_2:                                # %bb5
	leaq	"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
# %bb.3:                                # %codeRepl
	leaq	32(%rsp), %rcx
	callq	display.bb10
# %bb.4:                                # %bb24
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB8_5:                                # %bb26
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 36(%rsp)
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB9_2
# %bb.1:                                # %bb5
	movl	$0, 48(%rsp)
	jmp	.LBB9_5
.LBB9_2:                                # %bb6
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
# %bb.3:                                # %codeRepl
	leaq	36(%rsp), %rcx
	leaq	40(%rsp), %rdx
	leaq	52(%rsp), %r8
	callq	size.bb10
	movl	52(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
# %bb.4:                                # %bb22
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 48(%rsp)
.LBB9_5:                                # %bb24
	movl	48(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:                                # %bb
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	_vfprintf_l.Tgm;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function _vfprintf_l.Tgm
_vfprintf_l.Tgm:                        # @_vfprintf_l.Tgm
.seh_proc _vfprintf_l.Tgm
# %bb.0:                                # %bb
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	callq	*%rax
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%r10, 32(%rsp)
	callq	*%rax
	nop
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	__stdio_common_vfprintf(%rip), %r10
	movq	%rsp, %rax
	movq	%r10, 40(%rax)
	leaq	__local_stdio_printf_options(%rip), %r10
	movq	%r10, 32(%rax)
	callq	_vfprintf_l.Tgm
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vfscanf_l.Tgm;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function _vfscanf_l.Tgm
_vfscanf_l.Tgm:                         # @_vfscanf_l.Tgm
.seh_proc _vfscanf_l.Tgm
# %bb.0:                                # %bb
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	callq	*%rax
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%r10, 32(%rsp)
	callq	*%rax
	nop
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	__stdio_common_vfscanf(%rip), %r10
	movq	%rsp, %rax
	movq	%r10, 40(%rax)
	leaq	__local_stdio_scanf_options(%rip), %r10
	movq	%r10, 32(%rax)
	callq	_vfscanf_l.Tgm
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:                                # %bb
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	outlined_ir_func_0;
	.scl	3;
	.type	32;
	.endef
	.text
outlined_ir_func_0:                     # -- Begin function outlined_ir_func_0
                                        # @outlined_ir_func_0
.seh_proc outlined_ir_func_0
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB16_1
.LBB16_1:                               # %bb10_to_outline
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	movq	%rcx, (%rax)
# %bb.2:                                # %bb18
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	rear(%rip), %rcx
	cmpq	8(%rcx), %rax
	je	.LBB16_4
# %bb.3:                                # %bb10.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
.LBB16_4:                               # %bb24.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	main.bb3;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function main.bb3
main.bb3:                               # @main.bb3
.seh_proc main.bb3
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB17_1
.LBB17_1:                               # %bb3
                                        # =>This Inner Loop Header: Depth=1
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
	movq	64(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	$6, %eax
	je	.LBB17_10
# %bb.2:                                # %bb15
                                        #   in Loop: Header=BB17_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$4, %eax
	ja	.LBB17_8
# %bb.11:                               # %bb15
                                        #   in Loop: Header=BB17_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI17_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB17_3:                               # %bb29
                                        #   in Loop: Header=BB17_1 Depth=1
	callq	size
	movl	%eax, %edx
	leaq	"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB17_9
.LBB17_4:                               # %bb28
                                        #   in Loop: Header=BB17_1 Depth=1
	callq	display
	jmp	.LBB17_9
.LBB17_5:                               # %bb25
                                        #   in Loop: Header=BB17_1 Depth=1
	callq	peek
	movl	%eax, %edx
	leaq	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB17_9
.LBB17_6:                               # %bb21
                                        #   in Loop: Header=BB17_1 Depth=1
	callq	Delete
	movl	%eax, %edx
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	%edx, (%rax)
	leaq	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB17_9
.LBB17_7:                               # %bb17
                                        #   in Loop: Header=BB17_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	callq	insert
	jmp	.LBB17_9
.LBB17_8:                               # %bb32
                                        #   in Loop: Header=BB17_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB17_9:                               # %bb34
                                        #   in Loop: Header=BB17_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB17_1
.LBB17_10:                              # %bb14.exitStub
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI17_0:
	.long	.LBB17_7-.LJTI17_0
	.long	.LBB17_6-.LJTI17_0
	.long	.LBB17_5-.LJTI17_0
	.long	.LBB17_4-.LJTI17_0
	.long	.LBB17_3-.LJTI17_0
	.text
	.seh_endproc
                                        # -- End function
	.def	display.bb10;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.bb10
display.bb10:                           # @display.bb10
.seh_proc display.bb10
# %bb.0:                                # %newFuncRoot
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB18_1
.LBB18_1:                               # %bb10
                                        # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rcx                  # 8-byte Reload
	callq	outlined_ir_func_0
	testb	$1, %al
	jne	.LBB18_1
# %bb.2:                                # %bb24.exitStub
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	size.bb10;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function size.bb10
size.bb10:                              # @size.bb10
.seh_proc size.bb10
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB19_1
.LBB19_1:                               # %bb10
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %r8                   # 8-byte Reload
	movl	(%rax), %edx
	addl	$1, %edx
	movl	%edx, (%r8)
	movl	%edx, (%rax)
	callq	outlined_ir_func_0
	testb	$1, %al
	jne	.LBB19_1
# %bb.2:                                # %bb22.exitStub
	.seh_startepilogue
	addq	$56, %rsp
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

	.section	.rdata,"dr",discard,"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@" # @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"
"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@":
	.asciz	"Size of the queue is %d\n"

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
	.p2align	3, 0x0
rear:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"
	.globl	"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@" # @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"
"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@":
	.asciz	"Memory not available\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@"
	.globl	"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@" # @"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@"
"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@":
	.asciz	"Queue underflow\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@"
	.globl	"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@" # @"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@"
"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@":
	.asciz	"Queue is Empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
	.globl	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" # @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@":
	.asciz	"Queue is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"
	.globl	"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@" # @"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"
"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@":
	.asciz	"Queue is :\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ywa5um21\\opt.s" # Object name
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
