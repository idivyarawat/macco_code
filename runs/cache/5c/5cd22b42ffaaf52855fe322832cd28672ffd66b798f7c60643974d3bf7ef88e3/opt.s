	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap-sort.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.Lfunc_begin0:
.seh_proc main
# %bb.0:
	subq	$264, %rsp                      # imm = 0x108
	.seh_stackalloc 264
	.seh_endprologue
	movl	$0, 260(%rsp)
	leaq	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	.pseudoprobe	15822663052811949562 1 0 0 main
	movl	$1, 256(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	256(%rsp), %eax
	movl	44(%rsp), %ecx
	.pseudoprobe	15822663052811949562 4 0 0 main
	cmpl	%ecx, %eax
	jg	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	256(%rsp), %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	256(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 5 0 0 main
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	256(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 256(%rsp)
	.pseudoprobe	15822663052811949562 8 0 0 main
	jmp	.LBB0_1
.LBB0_4:
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	heapSort
	leaq	"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 9 0 0 main
	movl	$1, 256(%rsp)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	256(%rsp), %eax
	movl	44(%rsp), %ecx
	.pseudoprobe	15822663052811949562 12 0 0 main
	cmpl	%ecx, %eax
	jg	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	movslq	256(%rsp), %rax
	movl	48(%rsp,%rax,4), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 13 0 0 main
	callq	printf
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	movl	256(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 256(%rsp)
	.pseudoprobe	15822663052811949562 15 0 0 main
	jmp	.LBB0_5
.LBB0_8:
	movl	260(%rsp), %eax
	.pseudoprobe	15822663052811949562 16 0 0 main
	.seh_startepilogue
	addq	$264, %rsp                      # imm = 0x108
	.seh_endepilogue
	retq
.Lfunc_end0:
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
.Lfunc_begin1:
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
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
.Lfunc_begin2:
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
	.seh_endproc
                                        # -- End function
	.def	heapSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	heapSort                        # -- Begin function heapSort
	.p2align	4
heapSort:                               # @heapSort
.Lfunc_begin3:
.seh_proc heapSort
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	52(%rsp), %edx
	movq	40(%rsp), %rcx
	.pseudoprobe	14717979696015909735 1 0 0 heapSort
	callq	buildHeap_BottomUp
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	.pseudoprobe	14717979696015909735 3 0 0 heapSort
	cmpl	$1, %eax
	jle	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	40(%rsp), %rcx
	leaq	52(%rsp), %rdx
	callq	deleteRoot
	movl	%eax, 36(%rsp)
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movl	52(%rsp), %ecx
	addl	$1, %ecx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	.pseudoprobe	14717979696015909735 4 0 0 heapSort
	jmp	.LBB3_1
.LBB3_3:
	.pseudoprobe	14717979696015909735 6 0 0 heapSort
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
	.seh_endproc
                                        # -- End function
	.def	buildHeap_BottomUp;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_BottomUp              # -- Begin function buildHeap_BottomUp
	.p2align	4
buildHeap_BottomUp:                     # @buildHeap_BottomUp
.Lfunc_begin4:
.seh_proc buildHeap_BottomUp
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	52(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	.pseudoprobe	1788220549092360078 1 0 0 buildHeap_BottomUp
	movl	%eax, 36(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	.pseudoprobe	1788220549092360078 2 0 0 buildHeap_BottomUp
	cmpl	$1, %eax
	jl	.LBB4_4
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	52(%rsp), %r8d
	movl	36(%rsp), %edx
	movq	40(%rsp), %rcx
	.pseudoprobe	1788220549092360078 3 0 0 buildHeap_BottomUp
	callq	restoreDown
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 36(%rsp)
	.pseudoprobe	1788220549092360078 5 0 0 buildHeap_BottomUp
	jmp	.LBB4_1
.LBB4_4:
	.pseudoprobe	1788220549092360078 6 0 0 buildHeap_BottomUp
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	deleteRoot;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRoot                      # -- Begin function deleteRoot
	.p2align	4
deleteRoot:                             # @deleteRoot
.Lfunc_begin5:
.seh_proc deleteRoot
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	40(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 36(%rsp)
	movq	40(%rsp), %rax
	movq	48(%rsp), %rcx
	movslq	(%rcx), %rcx
	movl	(%rax,%rcx,4), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, 4(%rax)
	movq	48(%rsp), %rax
	movl	(%rax), %ecx
	addl	$-1, %ecx
	movl	%ecx, (%rax)
	movq	48(%rsp), %rax
	movl	(%rax), %r8d
	movq	40(%rsp), %rcx
	movl	$1, %edx
	callq	restoreDown
	movl	36(%rsp), %eax
	.pseudoprobe	11000180618413834047 1 0 0 deleteRoot
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
	.seh_endproc
                                        # -- End function
	.def	restoreDown;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreDown                     # -- Begin function restoreDown
	.p2align	4
restoreDown:                            # @restoreDown
.Lfunc_begin6:
.seh_proc restoreDown
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%r8d, 28(%rsp)
	movl	%edx, 24(%rsp)
	movq	%rcx, 16(%rsp)
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 12(%rsp)
	movl	24(%rsp), %eax
	shll	%eax
	movl	%eax, 8(%rsp)
	movl	8(%rsp), %eax
	addl	$1, %eax
	.pseudoprobe	5750737179966644385 1 0 0 restoreDown
	movl	%eax, 4(%rsp)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %ecx
	movl	28(%rsp), %edx
	.pseudoprobe	5750737179966644385 2 0 0 restoreDown
	movb	$1, %al
	cmpl	%edx, %ecx
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jg	.LBB6_19
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	12(%rsp), %eax
	movq	16(%rsp), %rcx
	movslq	8(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	.pseudoprobe	5750737179966644385 3 0 0 restoreDown
	cmpl	%ecx, %eax
	jge	.LBB6_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB6_1 Depth=1
	.pseudoprobe	5750737179966644385 4 0 0 restoreDown
	jmp	.LBB6_7
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	movl	12(%rsp), %ecx
	movq	16(%rsp), %rax
	movslq	4(%rsp), %rdx
	movl	(%rax,%rdx,4), %edx
	.pseudoprobe	5750737179966644385 5 0 0 restoreDown
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jge	.LBB6_19
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB6_1 Depth=1
	.pseudoprobe	5750737179966644385 6 0 0 restoreDown
	jmp	.LBB6_7
.LBB6_6:
	movl	12(%rsp), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	.pseudoprobe	5750737179966644385 7 0 0 restoreDown
	jmp	.LBB6_18
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movq	16(%rsp), %rcx
	movslq	4(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	.pseudoprobe	5750737179966644385 8 0 0 restoreDown
	cmpl	%ecx, %eax
	jle	.LBB6_9
# %bb.8:                                #   in Loop: Header=BB6_1 Depth=1
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	8(%rsp), %eax
	movl	%eax, 24(%rsp)
	.pseudoprobe	5750737179966644385 9 0 0 restoreDown
	jmp	.LBB6_10
.LBB6_9:                                #   in Loop: Header=BB6_1 Depth=1
	movq	16(%rsp), %rax
	movslq	4(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	4(%rsp), %eax
	.pseudoprobe	5750737179966644385 10 0 0 restoreDown
	movl	%eax, 24(%rsp)
.LBB6_10:                               #   in Loop: Header=BB6_1 Depth=1
# %bb.11:                               #   in Loop: Header=BB6_1 Depth=1
	movl	24(%rsp), %eax
	shll	%eax
	movl	%eax, 8(%rsp)
	movl	8(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 4(%rsp)
	.pseudoprobe	5750737179966644385 12 0 0 restoreDown
	jmp	.LBB6_1
.LBB6_12:
	movl	8(%rsp), %eax
	movl	28(%rsp), %ecx
	.pseudoprobe	5750737179966644385 13 0 0 restoreDown
	cmpl	%ecx, %eax
	je	.LBB6_14
# %bb.13:                               # %._crit_edge2
	.pseudoprobe	5750737179966644385 14 0 0 restoreDown
	jmp	.LBB6_17
.LBB6_14:
	movl	12(%rsp), %eax
	movq	16(%rsp), %rcx
	movslq	8(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	.pseudoprobe	5750737179966644385 15 0 0 restoreDown
	cmpl	%ecx, %eax
	jl	.LBB6_16
# %bb.15:                               # %._crit_edge3
	.pseudoprobe	5750737179966644385 16 0 0 restoreDown
	jmp	.LBB6_17
.LBB6_16:
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	8(%rsp), %eax
	.pseudoprobe	5750737179966644385 17 0 0 restoreDown
	movl	%eax, 24(%rsp)
.LBB6_17:
	movl	12(%rsp), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	.pseudoprobe	5750737179966644385 18 0 0 restoreDown
	movl	%edx, (%rax,%rcx,4)
.LBB6_18:
	.pseudoprobe	5750737179966644385 19 0 0 restoreDown
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
.LBB6_19:                               # %loop.exit.guard
	movb	3(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB6_12
	jmp	.LBB6_6
.Lfunc_end6:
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
.Lfunc_begin7:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end7:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin8:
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
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end8:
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
.Lfunc_begin9:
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
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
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
.Lfunc_begin10:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end10:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@"
	.globl	"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@" # @"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@"
"??_C@_0BD@BHCBEBOJ@Sorted?5array?5is?5?3?6?$AA@":
	.asciz	"Sorted array is :\n"

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_6moa30bk\\opt.s" # Object name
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
