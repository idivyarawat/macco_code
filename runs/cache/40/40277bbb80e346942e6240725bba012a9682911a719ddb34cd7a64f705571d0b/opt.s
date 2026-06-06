	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-tree-sort.c"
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
	subq	$472, %rsp                      # imm = 0x1D8
	.seh_stackalloc 472
	.seh_endprologue
	movl	$0, 468(%rsp)
	movq	$0, 456(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	$0, 40(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %eax
	cmpl	44(%rsp), %eax
	jge	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %edx
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	40(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	jmp	.LBB0_1
.LBB0_4:
	movl	$0, 40(%rsp)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %eax
	movl	44(%rsp), %ecx
	movq	456(%rsp), %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movslq	40(%rsp), %rax
	movl	48(%rsp,%rax,4), %edx
	callq	insertNode
	movq	%rax, 456(%rsp)
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	jmp	.LBB0_5
.LBB0_8:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	48(%rsp), %rdx
	callq	inorder
	leaq	"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 40(%rsp)
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %eax
	cmpl	44(%rsp), %eax
	jge	.LBB0_12
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	movslq	40(%rsp), %rax
	movl	48(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	jmp	.LBB0_9
.LBB0_12:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movq	456(%rsp), %rcx
	callq	Destroy
	movq	%rax, 456(%rsp)
	movl	468(%rsp), %eax
	.seh_startepilogue
	addq	$472, %rsp                      # imm = 0x1D8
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
	.def	insertNode;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertNode                      # -- Begin function insertNode
	.p2align	4
insertNode:                             # @insertNode
.seh_proc insertNode
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 100(%rsp)
	movq	%rcx, 88(%rsp)
	movq	88(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	$0, 72(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax
	movl	100(%rsp), %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	cmpq	$0, %rax
	je	.LBB3_6
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movl	60(%rsp), %eax                  # 4-byte Reload
	movq	64(%rsp), %rcx
	movq	%rcx, 72(%rsp)
	movq	64(%rsp), %rcx
	movl	8(%rcx), %ecx
	movq	64(%rsp), %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB3_4
# %bb.3:                                #   in Loop: Header=BB3_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB3_5
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 64(%rsp)
.LBB3_5:                                #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_1
.LBB3_6:
	movl	60(%rsp), %ecx                  # 4-byte Reload
	callq	getnode
	movq	%rax, 80(%rsp)
	movq	72(%rsp), %rax
	movq	80(%rsp), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB3_8
# %bb.7:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 88(%rsp)
	jmp	.LBB3_12
.LBB3_8:
	movl	100(%rsp), %eax
	movq	72(%rsp), %rcx
	movl	8(%rcx), %ecx
	movq	72(%rsp), %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB3_10
# %bb.9:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB3_11
.LBB3_10:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rax)
.LBB3_11:
	jmp	.LBB3_12
.LBB3_12:
	movq	88(%rsp), %rax
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	inorder;
	.scl	2;
	.type	32;
	.endef
	.globl	inorder                         # -- Begin function inorder
	.p2align	4
inorder:                                # @inorder
.seh_proc inorder
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	cmpq	$0, 56(%rsp)
	jne	.LBB4_2
# %bb.1:
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_12
.LBB4_2:
	callq	initializeStack
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
	movl	$0, 44(%rsp)
.LBB4_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_4 Depth 2
                                        #     Child Loop BB4_7 Depth 2
	jmp	.LBB4_4
.LBB4_4:                                #   Parent Loop BB4_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	48(%rsp), %rax
	cmpq	$0, (%rax)
	je	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=2
	movq	48(%rsp), %rcx
	callq	push
	movq	48(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB4_4
.LBB4_6:                                #   in Loop: Header=BB4_3 Depth=1
	jmp	.LBB4_7
.LBB4_7:                                #   Parent Loop BB4_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	64(%rsp), %rcx
	movq	48(%rsp), %r8
	movl	44(%rsp), %edx
	movl	%edx, %r9d
	addl	$1, %r9d
	movslq	%edx, %rdx
	movl	8(%r8), %r8d
	movl	%r9d, 44(%rsp)
	movl	%r8d, (%rcx,%rdx,4)
	cmpq	$0, %rax
	jne	.LBB4_11
# %bb.8:                                #   in Loop: Header=BB4_7 Depth=2
	callq	empty
	cmpl	$0, %eax
	je	.LBB4_10
# %bb.9:
	jmp	.LBB4_12
.LBB4_10:                               #   in Loop: Header=BB4_7 Depth=2
	callq	pop
	movq	%rax, 48(%rsp)
	jmp	.LBB4_7
.LBB4_11:                               #   in Loop: Header=BB4_3 Depth=1
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB4_3
.LBB4_12:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Destroy;
	.scl	2;
	.type	32;
	.endef
	.globl	Destroy                         # -- Begin function Destroy
	.p2align	4
Destroy:                                # @Destroy
.seh_proc Destroy
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB5_2
# %bb.1:                                # %._crit_edge
	jmp	.LBB5_3
.LBB5_2:
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	Destroy
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	Destroy
	movq	32(%rsp), %rcx
	callq	free
.LBB5_3:
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	getnode;
	.scl	2;
	.type	32;
	.endef
	.globl	getnode                         # -- Begin function getnode
	.p2align	4
getnode:                                # @getnode
.seh_proc getnode
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 52(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	52(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, (%rax)
	movq	40(%rsp), %rax
	movq	$0, 16(%rax)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpl	$99, top(%rip)
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_3
.LBB7_2:
	movq	32(%rsp), %rcx
	movl	top(%rip), %eax
	movl	%eax, %edx
	addl	$1, %edx
	movl	%edx, top(%rip)
	movslq	%eax, %rdx
	shlq	$3, %rdx
	leaq	stack(%rip), %rax
	addq	%rdx, %rax
	movq	%rcx, 8(%rax)
.LBB7_3:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	initializeStack;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeStack                 # -- Begin function initializeStack
	.p2align	4
initializeStack:                        # @initializeStack
# %bb.0:
	movl	$-1, top(%rip)
	retq
                                        # -- End function
	.def	pop;
	.scl	2;
	.type	32;
	.endef
	.globl	pop                             # -- Begin function pop
	.p2align	4
pop:                                    # @pop
.seh_proc pop
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	cmpl	$-1, top(%rip)
	jne	.LBB9_2
# %bb.1:
	leaq	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB9_2:
	movl	top(%rip), %eax
	movl	%eax, %ecx
	addl	$-1, %ecx
	movl	%ecx, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	empty;
	.scl	2;
	.type	32;
	.endef
	.globl	empty                           # -- Begin function empty
	.p2align	4
empty:                                  # @empty
.seh_proc empty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpl	$-1, top(%rip)
	jne	.LBB10_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB10_3
.LBB10_2:
	movl	$0, 4(%rsp)
.LBB10_3:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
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
	.section	.rdata,"dr",discard,"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter the number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@"
	.globl	"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@" # @"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@"
"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@":
	.asciz	"\nSorted list is :\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" # @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@":
	.asciz	"Tree is empty\n"

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"
	.globl	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" # @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"
"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@":
	.asciz	"Stack Overflow\n"

	.bss
	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	800

	.section	.rdata,"dr",discard,"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" # @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"
"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@":
	.asciz	"Stack Underflow\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_tyhqsmya\\opt.s" # Object name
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
