	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merging-sorted-lists.c"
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
	movq	$0, 48(%rsp)
	movq	$0, 40(%rsp)
	movq	48(%rsp), %rcx
	callq	createSortedList
	movq	%rax, 48(%rsp)
	movq	40(%rsp), %rcx
	callq	createSortedList
	movq	%rax, 40(%rsp)
	leaq	"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx
	callq	displayList
	leaq	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rcx
	callq	displayList
	movq	40(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	merge
	movq	%rax, %rcx
	callq	displayList
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	createSortedList;
	.scl	2;
	.type	32;
	.endef
	.globl	createSortedList                # -- Begin function createSortedList
	.p2align	4
createSortedList:                       # @createSortedList
.seh_proc createSortedList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movq	$0, 48(%rsp)
	movl	$1, 44(%rsp)
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	cmpl	40(%rsp), %eax
	jg	.LBB1_4
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInOrder
	movq	%rax, 48(%rsp)
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB1_1
.LBB1_4:
	movq	48(%rsp), %rax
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
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	cmpq	$0, %rcx
	jne	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_5
.LBB3_2:
	jmp	.LBB3_3
.LBB3_3:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	40(%rsp), %rdx
	callq	displayList.extracted
# %bb.4:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB3_5:
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
.seh_proc merge
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rdx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 72(%rsp)
	movq	$0, 8(%rax)
	movq	72(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	88(%rsp), %rax
	movl	(%rax), %eax
	movq	96(%rsp), %rcx
	cmpl	(%rcx), %eax
	jg	.LBB4_2
# %bb.1:
	leaq	88(%rsp), %rax
	movq	%rax, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB4_3
.LBB4_2:
	leaq	96(%rsp), %rax
	movq	%rax, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB4_3
.LBB4_3:
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rdx), %rdx
	movl	(%rdx), %r8d
	movq	72(%rsp), %rdx
	movl	%r8d, (%rdx)
	movq	(%rcx), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
# %bb.4:                                # %codeRepl
	leaq	80(%rsp), %rcx
	leaq	72(%rsp), %rdx
	leaq	64(%rsp), %r8
	leaq	88(%rsp), %r9
	leaq	96(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	merge.extracted
# %bb.5:
	leaq	88(%rsp), %rcx
	leaq	72(%rsp), %rdx
	leaq	64(%rsp), %r8
	callq	outlined_ir_func_0
# %bb.6:
	leaq	96(%rsp), %rcx
	leaq	72(%rsp), %rdx
	leaq	64(%rsp), %r8
	callq	outlined_ir_func_0
# %bb.7:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$104, %rsp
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
	.def	insertInOrder;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInOrder                   # -- Begin function insertInOrder
	.p2align	4
insertInOrder:                          # @insertInOrder
.seh_proc insertInOrder
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	68(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB6_2
# %bb.1:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %eax
	cmpl	(%rcx), %eax
	jge	.LBB6_3
.LBB6_2:
	movq	56(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB6_7
.LBB6_3:
	jmp	.LBB6_4
.LBB6_4:                                # %codeRepl
	leaq	56(%rsp), %rcx
	leaq	48(%rsp), %rdx
	leaq	68(%rsp), %r8
	callq	insertInOrder.extracted
# %bb.5:
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
# %bb.6:
	jmp	.LBB6_7
.LBB6_7:
	movq	56(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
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
	.def	outlined_ir_func_0;
	.scl	3;
	.type	32;
	.endef
	.text
outlined_ir_func_0:                     # -- Begin function outlined_ir_func_0
                                        # @outlined_ir_func_0
.seh_proc outlined_ir_func_0
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB11_1
.LBB11_1:                               # %_to_outline
	jmp	.LBB11_2
.LBB11_2:                               # %codeRepl
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	callq	outlined_ir_func_0.extracted
# %bb.3:                                # %.exitStub
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayList.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function displayList.extracted
displayList.extracted:                  # @displayList.extracted
.seh_proc displayList.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB12_1
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rax, (%rcx)
	cmpq	$0, %rax
	je	.LBB12_3
# %bb.2:                                #   in Loop: Header=BB12_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	addq	$8, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB12_1
.LBB12_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	merge.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function merge.extracted
merge.extracted:                        # @merge.extracted
.seh_proc merge.extracted
# %bb.0:                                # %newFuncRoot
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB13_1
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rdx
	movq	%rdx, (%rax)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, (%rcx)
	movb	%al, 63(%rsp)                   # 1-byte Spill
	je	.LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, (%rax)
	setne	%al
	movb	%al, 63(%rsp)                   # 1-byte Spill
.LBB13_3:                               #   in Loop: Header=BB13_1 Depth=1
	movb	63(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB13_4
	jmp	.LBB13_8
.LBB13_4:                               #   in Loop: Header=BB13_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, %r8
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%r8, (%rdx)
	movq	(%rax), %rax
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	cmpl	(%rcx), %eax
	jle	.LBB13_6
# %bb.5:                                #   in Loop: Header=BB13_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB13_7
.LBB13_6:                               #   in Loop: Header=BB13_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB13_7
.LBB13_7:                               #   in Loop: Header=BB13_1 Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %r9                   # 8-byte Reload
	movq	40(%rsp), %r8                   # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	(%r9), %r9
	movl	(%r9), %r10d
	movq	(%rax), %r9
	movl	%r10d, (%r9)
	movq	(%r8), %r8
	movq	8(%r8), %r8
	movq	%r8, (%rdx)
	movq	(%rax), %rdx
	movq	$0, 8(%rdx)
	movq	(%rax), %rdx
	movq	(%rcx), %rcx
	movq	%rdx, 8(%rcx)
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB13_1
.LBB13_8:                               # %.exitStub
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInOrder.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function insertInOrder.extracted
insertInOrder.extracted:                # @insertInOrder.extracted
.seh_proc insertInOrder.extracted
# %bb.0:                                # %newFuncRoot
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB14_1
.LBB14_1:                               # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, (%rcx)
	movq	8(%rax), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 15(%rsp)                   # 1-byte Spill
	je	.LBB14_3
# %bb.2:                                #   in Loop: Header=BB14_1 Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	setl	%al
	movb	%al, 15(%rsp)                   # 1-byte Spill
.LBB14_3:                               #   in Loop: Header=BB14_1 Depth=1
	movb	15(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB14_4
	jmp	.LBB14_5
.LBB14_4:                               #   in Loop: Header=BB14_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	addq	$8, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB14_1
.LBB14_5:                               # %.exitStub
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	outlined_ir_func_0.extracted;
	.scl	3;
	.type	32;
	.endef
outlined_ir_func_0.extracted:           # -- Begin function outlined_ir_func_0.extracted
                                        # @outlined_ir_func_0.extracted
.seh_proc outlined_ir_func_0.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB15_1
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, (%rax)
	je	.LBB15_3
# %bb.2:                                #   in Loop: Header=BB15_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, %r8
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%r8, (%rdx)
	movq	(%rax), %r9
	movl	(%r9), %r9d
	movl	%r9d, (%r8)
	movq	(%rdx), %r8
	movq	$0, 8(%r8)
	movq	(%rdx), %r9
	movq	(%rcx), %r8
	movq	%r9, 8(%r8)
	movq	(%rdx), %rdx
	movq	%rdx, (%rcx)
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB15_1
.LBB15_3:                               # %.exitStub.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"
	.globl	"??_C@_08CDMMFPFP@List1?5?3?5?$AA@" # @"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"
"??_C@_08CDMMFPFP@List1?5?3?5?$AA@":
	.asciz	"List1 : "

	.section	.rdata,"dr",discard,"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"
	.globl	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@" # @"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"
"??_C@_08GEGMCFIP@List2?5?3?5?$AA@":
	.asciz	"List2 : "

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_4xlrk4w1\\opt.s" # Object name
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
