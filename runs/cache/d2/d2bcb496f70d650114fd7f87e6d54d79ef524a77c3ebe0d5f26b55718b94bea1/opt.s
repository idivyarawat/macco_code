	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"cycle-in-linked-list.c"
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 56(%rsp)
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	createList
	movq	%rax, 56(%rsp)
	cmpq	$0, %rax
	jne	.LBB0_2
# %bb.1:
	movl	$1, %ecx
	callq	exit
.LBB0_2:
	movl	$40, 44(%rsp)
	movq	56(%rsp), %rcx
	movl	$40, %edx
	callq	insertCycle
	movq	56(%rsp), %rcx
	callq	findCycle
	movq	%rax, 48(%rsp)
	cmpq	$0, %rax
	jne	.LBB0_4
# %bb.3:
	leaq	"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_5
.LBB0_4:
	leaq	"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx
	movq	56(%rsp), %rcx
	callq	removeCycle
	leaq	"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@"(%rip), %rcx
	callq	printf
.LBB0_5:
	movq	56(%rsp), %rcx
	callq	displayList
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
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
	movq	$0, 56(%rsp)
	cmpl	$0, 48(%rsp)
	jne	.LBB1_2
# %bb.1:
	movq	$0, 64(%rsp)
	jmp	.LBB1_7
.LBB1_2:
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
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
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	movq	%rax, 56(%rsp)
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
	.def	insertCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	insertCycle                     # -- Begin function insertCycle
	.p2align	4
insertCycle:                            # @insertCycle
.seh_proc insertCycle
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movq	$0, 24(%rsp)
	movq	40(%rsp), %rax
	movq	%rax, 32(%rsp)
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB2_6
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	cmpl	52(%rsp), %eax
	je	.LBB2_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_5
.LBB2_4:                                #   in Loop: Header=BB2_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	%rax, 24(%rsp)
.LBB2_5:                                #   in Loop: Header=BB2_1 Depth=1
	movq	32(%rsp), %rax
	movq	%rax, 16(%rsp)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB2_1
.LBB2_6:
	movq	24(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB2_8
# %bb.7:                                # %._crit_edge1
	jmp	.LBB2_9
.LBB2_8:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	16(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB2_9:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	findCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	findCycle                       # -- Begin function findCycle
	.p2align	4
findCycle:                              # @findCycle
.seh_proc findCycle
# %bb.0:
	subq	$64, %rsp
	.seh_stackalloc 64
	.seh_endprologue
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)
	cmpq	$0, 8(%rcx)
	jne	.LBB3_2
# %bb.1:
	movq	$0, 56(%rsp)
	jmp	.LBB3_11
.LBB3_2:
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)
	movq	%rax, 40(%rsp)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB3_5
# %bb.4:                                # %._crit_edge
                                        #   in Loop: Header=BB3_3 Depth=1
	movb	$0, 30(%rsp)
	jmp	.LBB3_6
.LBB3_5:                                #   in Loop: Header=BB3_3 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	cmpq	$0, 8(%rax)
	setne	%al
	movb	%al, %cl
	andb	$1, %cl
	movb	%cl, 31(%rsp)
	andb	$1, %al
	movb	%al, 30(%rsp)
.LBB3_6:                                #   in Loop: Header=BB3_3 Depth=1
	testb	$1, 30(%rsp)
	jne	.LBB3_7
	jmp	.LBB3_10
.LBB3_7:                                #   in Loop: Header=BB3_3 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rcx
	movq	%rcx, 32(%rsp)
	movq	40(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	%rcx, %rax
	jne	.LBB3_9
# %bb.8:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 56(%rsp)
	jmp	.LBB3_11
.LBB3_9:                                #   in Loop: Header=BB3_3 Depth=1
	jmp	.LBB3_3
.LBB3_10:
	movq	$0, 56(%rsp)
.LBB3_11:
	movq	56(%rsp), %rax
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
	.def	removeCycle;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	removeCycle                     # -- Begin function removeCycle
	.p2align	4
removeCycle:                            # @removeCycle
.seh_proc removeCycle
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	80(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"(%rip), %rcx
	callq	printf
	movq	80(%rsp), %rax
	movq	%rax, 56(%rsp)
	movq	%rax, 64(%rsp)
	movl	$0, 48(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	cmpq	%rax, 64(%rsp)
	je	.LBB5_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_1
.LBB5_4:
	movl	48(%rsp), %edx
	leaq	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 44(%rsp)
	movq	72(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB5_5:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax
	cmpq	56(%rsp), %rax
	je	.LBB5_7
# %bb.6:                                #   in Loop: Header=BB5_5 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB5_5
.LBB5_7:
	movl	44(%rsp), %edx
	leaq	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"(%rip), %rcx
	callq	printf
	movl	48(%rsp), %edx
	addl	44(%rsp), %edx
	movl	%edx, 40(%rsp)
	leaq	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rax
	movq	%rax, 64(%rsp)
	movl	$1, 52(%rsp)
.LBB5_8:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	40(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB5_11
# %bb.9:                                #   in Loop: Header=BB5_8 Depth=1
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
# %bb.10:                               #   in Loop: Header=BB5_8 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB5_8
.LBB5_11:
	movq	64(%rsp), %rax
	movq	$0, 8(%rax)
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)
	cmpq	$0, %rcx
	jne	.LBB6_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB6_6
.LBB6_2:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
.LBB6_3:                                # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB6_5
# %bb.4:                                #   in Loop: Header=BB6_3 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB6_3
.LBB6_5:
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB6_6:
	nop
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
	movl	%ecx, (%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 84(%rsp)
	movq	%rcx, 72(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	84(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	72(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax
	movq	%rax, %rcx
	addq	$8, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB9_3
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	jmp	.LBB9_1
.LBB9_3:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx
	movq	%rcx, (%rax)
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	movq	72(%rsp), %rax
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
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	.section	.rdata,"dr",discard,"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@"
	.globl	"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@" # @"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@"
"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@":
	.asciz	"List is NULL terminated\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@" # @"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@"
"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@":
	.asciz	"Cycle found in the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@"
	.globl	"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@" # @"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@"
"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@":
	.asciz	"Cycle Removed, now list is NULL terminated\n"

	.section	.rdata,"dr",discard,"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"
	.globl	"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@" # @"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"
"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@":
	.asciz	"Node at which the cycle was detected is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Length of cycle is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"
	.globl	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@" # @"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"
"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@":
	.asciz	"Number of nodes not included in the cycle are : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Length of the list is : %d\n"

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

	.section	.rdata,"dr",discard,"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"
	.globl	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" # @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"
"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@":
	.asciz	"List is :\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_lhsffu7a\\opt.s" # Object name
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
