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
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 1 0 0 main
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
	movq	%rcx, 48(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movq	$0, 48(%rsp)
	.pseudoprobe	16588384131427491321 1 0 0 createSortedList
	movl	$1, 44(%rsp)
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	movl	40(%rsp), %ecx
	.pseudoprobe	16588384131427491321 4 0 0 createSortedList
	cmpl	%ecx, %eax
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
	.pseudoprobe	16588384131427491321 5 0 0 createSortedList
	movq	%rax, 48(%rsp)
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	.pseudoprobe	16588384131427491321 9 0 0 createSortedList
	jmp	.LBB1_1
.LBB1_4:
	movq	48(%rsp), %rax
	.pseudoprobe	16588384131427491321 10 0 0 createSortedList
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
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
	movq	48(%rsp), %rax
	.pseudoprobe	3153621217108028480 1 0 0 displayList
	cmpq	$0, %rax
	jne	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB3_6
.LBB3_2:
	movq	48(%rsp), %rax
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	movq	%rax, 40(%rsp)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	.pseudoprobe	3153621217108028480 5 0 0 displayList
	cmpq	$0, %rax
	je	.LBB3_5
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	jmp	.LBB3_3
.LBB3_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 8 0 0 displayList
	callq	printf
.LBB3_6:
	.pseudoprobe	3153621217108028480 10 0 0 displayList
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	72(%rsp), %rax
	movl	(%rax), %eax
	movq	80(%rsp), %rcx
	movl	(%rcx), %ecx
	.pseudoprobe	336897725151594085 1 0 0 merge
	cmpl	%ecx, %eax
	jg	.LBB4_2
# %bb.1:
	movq	72(%rsp), %rax
	movl	(%rax), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	72(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 72(%rsp)
	.pseudoprobe	336897725151594085 3 0 0 merge
	jmp	.LBB4_3
.LBB4_2:
	movq	80(%rsp), %rax
	movl	(%rax), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	80(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	336897725151594085 4 0 0 merge
	movq	%rax, 80(%rsp)
.LBB4_3:
	movq	64(%rsp), %rax
	.pseudoprobe	336897725151594085 5 0 0 merge
	movq	%rax, 48(%rsp)
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rcx
	.pseudoprobe	336897725151594085 6 0 0 merge
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=1
	cmpq	$0, 80(%rsp)
	setne	%al
	.pseudoprobe	336897725151594085 7 0 0 merge
	movb	%al, 47(%rsp)                   # 1-byte Spill
.LBB4_6:                                #   in Loop: Header=BB4_4 Depth=1
	movb	47(%rsp), %al                   # 1-byte Reload
	.pseudoprobe	336897725151594085 8 0 0 merge
	testb	$1, %al
	jne	.LBB4_7
	jmp	.LBB4_11
.LBB4_7:                                #   in Loop: Header=BB4_4 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movq	72(%rsp), %rax
	movl	(%rax), %eax
	movq	80(%rsp), %rcx
	movl	(%rcx), %ecx
	.pseudoprobe	336897725151594085 9 0 0 merge
	cmpl	%ecx, %eax
	jg	.LBB4_9
# %bb.8:                                #   in Loop: Header=BB4_4 Depth=1
	movq	72(%rsp), %rax
	movl	(%rax), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	72(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 72(%rsp)
	.pseudoprobe	336897725151594085 11 0 0 merge
	jmp	.LBB4_10
.LBB4_9:                                #   in Loop: Header=BB4_4 Depth=1
	movq	80(%rsp), %rax
	movl	(%rax), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	80(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	336897725151594085 12 0 0 merge
	movq	%rax, 80(%rsp)
.LBB4_10:                               #   in Loop: Header=BB4_4 Depth=1
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	336897725151594085 13 0 0 merge
	jmp	.LBB4_4
.LBB4_11:
.LBB4_12:                               # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax
	.pseudoprobe	336897725151594085 15 0 0 merge
	cmpq	$0, %rax
	je	.LBB4_14
# %bb.13:                               #   in Loop: Header=BB4_12 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movq	72(%rsp), %rax
	movl	(%rax), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	72(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 72(%rsp)
	.pseudoprobe	336897725151594085 16 0 0 merge
	jmp	.LBB4_12
.LBB4_14:
.LBB4_15:                               # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax
	.pseudoprobe	336897725151594085 19 0 0 merge
	cmpq	$0, %rax
	je	.LBB4_17
# %bb.16:                               #   in Loop: Header=BB4_15 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movq	80(%rsp), %rax
	movl	(%rax), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	80(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	336897725151594085 20 0 0 merge
	jmp	.LBB4_15
.LBB4_17:
	movq	64(%rsp), %rax
	.pseudoprobe	336897725151594085 22 0 0 merge
	.seh_startepilogue
	addq	$88, %rsp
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 76(%rsp)
	movq	%rcx, 64(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	76(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, (%rax)
	movq	64(%rsp), %rax
	.pseudoprobe	15742704419993018349 1 0 0 insertInOrder
	cmpq	$0, %rax
	je	.LBB6_2
# %bb.1:
	movl	76(%rsp), %eax
	movq	64(%rsp), %rcx
	movl	(%rcx), %ecx
	.pseudoprobe	15742704419993018349 3 0 0 insertInOrder
	cmpl	%ecx, %eax
	jge	.LBB6_3
.LBB6_2:
	movq	64(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	15742704419993018349 4 0 0 insertInOrder
	jmp	.LBB6_10
.LBB6_3:
	movq	64(%rsp), %rax
	.pseudoprobe	15742704419993018349 5 0 0 insertInOrder
	movq	%rax, 56(%rsp)
.LBB6_4:                                # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rcx
	.pseudoprobe	15742704419993018349 6 0 0 insertInOrder
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB6_6
# %bb.5:                                #   in Loop: Header=BB6_4 Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	76(%rsp), %eax
	setl	%al
	.pseudoprobe	15742704419993018349 7 0 0 insertInOrder
	movb	%al, 47(%rsp)                   # 1-byte Spill
.LBB6_6:                                #   in Loop: Header=BB6_4 Depth=1
	movb	47(%rsp), %al                   # 1-byte Reload
	.pseudoprobe	15742704419993018349 8 0 0 insertInOrder
	testb	$1, %al
	jne	.LBB6_7
	jmp	.LBB6_8
.LBB6_7:                                #   in Loop: Header=BB6_4 Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	.pseudoprobe	15742704419993018349 9 0 0 insertInOrder
	jmp	.LBB6_4
.LBB6_8:
	movq	56(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	movq	56(%rsp), %rax
	.pseudoprobe	15742704419993018349 10 0 0 insertInOrder
	movq	%rcx, 8(%rax)
# %bb.9:
	movq	64(%rsp), %rax
	.pseudoprobe	15742704419993018349 11 0 0 insertInOrder
	movq	%rax, 80(%rsp)
.LBB6_10:
	movq	80(%rsp), %rax
	.pseudoprobe	15742704419993018349 12 0 0 insertInOrder
	.seh_startepilogue
	addq	$88, %rsp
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
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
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
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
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
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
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
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_h5yi2uww\\opt.s" # Object name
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
