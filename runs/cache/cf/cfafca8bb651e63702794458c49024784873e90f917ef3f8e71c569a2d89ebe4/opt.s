	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-linked-list.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	$0, 32(%rsp)
	movq	32(%rsp), %rcx
	callq	createList
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rcx
	callq	mergeSort
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rcx
	callq	displayList
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.seh_proc createList
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	cmpl	$0, 48(%rsp)
	jg	.LBB1_2
# %bb.1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB1_7
.LBB1_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 56(%rsp)
	movl	$2, 52(%rsp)
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	cmpl	48(%rsp), %eax
	jg	.LBB1_6
# %bb.4:                                #   in Loop: Header=BB1_3 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
# %bb.5:                                #   in Loop: Header=BB1_3 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB1_3
.LBB1_6:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB1_7:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	mergeSort;
	.scl	2;
	.type	32;
	.endef
	.globl	mergeSort                       # -- Begin function mergeSort
	.p2align	4
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)
	cmpq	$0, 56(%rsp)
	jne	.LBB2_2
# %bb.1:                                # %._crit_edge
	jmp	.LBB2_4
.LBB2_2:
	movq	56(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB2_5
# %bb.3:                                # %._crit_edge1
	jmp	.LBB2_4
.LBB2_4:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB2_6
.LBB2_5:
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	56(%rsp), %rcx
	callq	divideList
	movq	%rax, 40(%rsp)
	movq	48(%rsp), %rcx
	callq	mergeSort
	movq	%rax, 48(%rsp)
	movq	40(%rsp), %rcx
	callq	mergeSort
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	merge
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB2_6:
	movq	64(%rsp), %rax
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
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_6
.LBB3_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 40(%rsp)
	je	.LBB3_5
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB3_3
.LBB3_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB3_6:
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	divideList;
	.scl	2;
	.type	32;
	.endef
	.globl	divideList                      # -- Begin function divideList
	.p2align	4
divideList:                             # @divideList
.seh_proc divideList
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	%rax, 24(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 24(%rsp)
	jne	.LBB4_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB4_1 Depth=1
	movb	$0, 14(%rsp)
	jmp	.LBB4_4
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movq	24(%rsp), %rax
	cmpq	$0, 8(%rax)
	setne	%al
	andb	$1, %al
	movb	%al, 15(%rsp)
	movb	15(%rsp), %al
	andb	$1, %al
	movb	%al, 14(%rsp)
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movb	14(%rsp), %al
	movq	32(%rsp), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	testb	$1, %al
	jne	.LBB4_5
	jmp	.LBB4_6
.LBB4_5:                                #   in Loop: Header=BB4_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 32(%rsp)
	movq	24(%rsp), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	%rax, 24(%rsp)
	jmp	.LBB4_1
.LBB4_6:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 16(%rsp)
	movq	32(%rsp), %rax
	movq	$0, 8(%rax)
	movq	16(%rsp), %rax
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$64, %rsp
	.seh_stackalloc 64
	.seh_endprologue
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	48(%rsp), %rax
	movl	(%rax), %eax
	movq	56(%rsp), %rcx
	cmpl	(%rcx), %eax
	jg	.LBB5_2
# %bb.1:
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB5_3
.LBB5_2:
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
.LBB5_3:
	movq	40(%rsp), %rax
	movq	%rax, 32(%rsp)
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 48(%rsp)
	jne	.LBB5_6
# %bb.5:                                # %._crit_edge
                                        #   in Loop: Header=BB5_4 Depth=1
	movb	$0, 30(%rsp)
	jmp	.LBB5_7
.LBB5_6:                                #   in Loop: Header=BB5_4 Depth=1
	cmpq	$0, 56(%rsp)
	setne	%al
	andb	$1, %al
	movb	%al, 31(%rsp)
	movb	31(%rsp), %al
	andb	$1, %al
	movb	%al, 30(%rsp)
.LBB5_7:                                #   in Loop: Header=BB5_4 Depth=1
	movb	30(%rsp), %al
	movq	48(%rsp), %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	32(%rsp), %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	testb	$1, %al
	jne	.LBB5_8
	jmp	.LBB5_12
.LBB5_8:                                #   in Loop: Header=BB5_4 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	movq	56(%rsp), %rcx
	movl	(%rcx), %ecx
	movq	32(%rsp), %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB5_10
# %bb.9:                                #   in Loop: Header=BB5_4 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx
	movq	%rdx, 8(%rcx)
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB5_11
.LBB5_10:                               #   in Loop: Header=BB5_4 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	56(%rsp), %rdx
	movq	%rdx, 8(%rcx)
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
.LBB5_11:                               #   in Loop: Header=BB5_4 Depth=1
	jmp	.LBB5_4
.LBB5_12:
	movq	8(%rsp), %rax                   # 8-byte Reload
	cmpq	$0, %rax
	jne	.LBB5_14
# %bb.13:
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx
	movq	%rcx, 8(%rax)
	jmp	.LBB5_15
.LBB5_14:
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx
	movq	%rcx, 8(%rax)
.LBB5_15:
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$64, %rsp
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
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.seh_proc insertInBeginning
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.seh_proc insertAtEnd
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
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	48(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB9_3
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB9_1
.LBB9_3:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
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
	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
	.globl	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" # @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@":
	.asciz	"Enter the first element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
	.globl	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" # @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@":
	.asciz	"Enter the next element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_e_ucqh4g\\opt.s" # Object name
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
