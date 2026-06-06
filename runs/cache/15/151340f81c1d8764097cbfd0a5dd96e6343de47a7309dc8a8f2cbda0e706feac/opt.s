	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"cycle-in-linked-list.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.Lfunc_begin0:
.seh_proc sprintf
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %r9
	movq	64(%rsp), %rdx
	movq	56(%rsp), %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end0:
	.seh_endproc
                                        # -- End function
	.def	vsprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,vsprintf
	.globl	vsprintf                        # -- Begin function vsprintf
	.p2align	4
vsprintf:                               # @vsprintf
.Lfunc_begin1:
.seh_proc vsprintf
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rcx
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
	.seh_endproc
                                        # -- End function
	.def	_snprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_snprintf
	.globl	_snprintf                       # -- Begin function _snprintf
	.p2align	4
_snprintf:                              # @_snprintf
.Lfunc_begin2:
.seh_proc _snprintf
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	movq	64(%rsp), %r8
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
	.seh_endproc
                                        # -- End function
	.def	_vsnprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsnprintf
	.globl	_vsnprintf                      # -- Begin function _vsnprintf
	.p2align	4
_vsnprintf:                             # @_vsnprintf
.Lfunc_begin3:
.seh_proc _vsnprintf
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
	.seh_endproc
                                        # -- End function
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.Lfunc_begin4:
.seh_proc main
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 56(%rsp)
	movq	56(%rsp), %rcx
	callq	createList
	movq	%rax, 56(%rsp)
	cmpq	$0, 56(%rsp)
	jne	.LBB4_2
# %bb.1:                                # %bb8
	movl	$1, %ecx
	callq	exit
.LBB4_2:                                # %bb9
	movl	$40, 44(%rsp)
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertCycle
	movq	56(%rsp), %rcx
	callq	findCycle
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB4_4
# %bb.3:                                # %bb16
	leaq	"??_C@_0BJ@DCAHNFAJ@List?5is?5NULL?5terminated?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_5
.LBB4_4:                                # %bb18
	leaq	"??_C@_0BJ@JPBCBJLI@Cycle?5found?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx
	movq	56(%rsp), %rcx
	callq	removeCycle
	leaq	"??_C@_0CM@MPLBDLK@Cycle?5Removed?0?5now?5list?5is?5NULL?5@"(%rip), %rcx
	callq	printf
.LBB4_5:                                # %bb23
	movq	56(%rsp), %rcx
	callq	displayList
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.Lfunc_begin5:
.seh_proc createList
# %bb.0:                                # %bb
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
	jne	.LBB5_2
# %bb.1:                                # %bb9
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB5_6
.LBB5_2:                                # %bb11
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
.LBB5_3:                                # %bb17
                                        # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	cmpl	48(%rsp), %eax
	jg	.LBB5_5
# %bb.4:                                # %bb21
                                        #   in Loop: Header=BB5_3 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	movq	%rax, 56(%rsp)
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB5_3
.LBB5_5:                                # %bb29
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB5_6:                                # %bb31
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
	.seh_endproc
                                        # -- End function
	.def	insertCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	insertCycle                     # -- Begin function insertCycle
	.p2align	4
insertCycle:                            # @insertCycle
.Lfunc_begin6:
.seh_proc insertCycle
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, 36(%rsp)
	movq	%rcx, 24(%rsp)
	movq	$0, 8(%rsp)
	movq	24(%rsp), %rax
	movq	%rax, 16(%rsp)
.LBB6_1:                                # %bb8
                                        # =>This Inner Loop Header: Depth=1
	cmpq	$0, 16(%rsp)
	je	.LBB6_6
# %bb.2:                                # %bb11
                                        #   in Loop: Header=BB6_1 Depth=1
	movq	16(%rsp), %rax
	movl	(%rax), %eax
	cmpl	36(%rsp), %eax
	je	.LBB6_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_5
.LBB6_4:                                # %bb16
                                        #   in Loop: Header=BB6_1 Depth=1
	movq	16(%rsp), %rax
	movq	%rax, 8(%rsp)
.LBB6_5:                                # %bb18
                                        #   in Loop: Header=BB6_1 Depth=1
	movq	16(%rsp), %rax
	movq	%rax, (%rsp)
	movq	16(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB6_1
.LBB6_6:                                # %bb23
	cmpq	$0, 8(%rsp)
	jne	.LBB6_8
# %bb.7:                                # %._crit_edge1
	jmp	.LBB6_9
.LBB6_8:                                # %bb26
	movq	8(%rsp), %rcx
	movq	(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB6_9:                                # %bb30
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
	.seh_endproc
                                        # -- End function
	.def	findCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	findCycle                       # -- Begin function findCycle
	.p2align	4
findCycle:                              # @findCycle
.Lfunc_begin7:
.seh_proc findCycle
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 24(%rsp)
	movq	24(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB7_2
# %bb.1:                                # %bb10
	movq	$0, 32(%rsp)
	jmp	.LBB7_11
.LBB7_2:                                # %bb11
	movq	24(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	%rax, 16(%rsp)
.LBB7_3:                                # %bb13
                                        # =>This Inner Loop Header: Depth=1
	cmpq	$0, 8(%rsp)
	jne	.LBB7_5
# %bb.4:                                # %._crit_edge
                                        #   in Loop: Header=BB7_3 Depth=1
	movb	$0, 6(%rsp)
	jmp	.LBB7_6
.LBB7_5:                                # %bb16
                                        #   in Loop: Header=BB7_3 Depth=1
	movq	8(%rsp), %rax
	cmpq	$0, 8(%rax)
	setne	%al
	andb	$1, %al
	movb	%al, 7(%rsp)
	movb	7(%rsp), %al
	andb	$1, %al
	movb	%al, 6(%rsp)
.LBB7_6:                                # %bb21
                                        #   in Loop: Header=BB7_3 Depth=1
	testb	$1, 6(%rsp)
	jne	.LBB7_7
	jmp	.LBB7_10
.LBB7_7:                                # %bb22
                                        #   in Loop: Header=BB7_3 Depth=1
	movq	16(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 16(%rsp)
	movq	8(%rsp), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	%rax, 8(%rsp)
	movq	16(%rsp), %rax
	cmpq	8(%rsp), %rax
	jne	.LBB7_9
# %bb.8:                                # %bb34
	movq	16(%rsp), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB7_11
.LBB7_9:                                # %bb36
                                        #   in Loop: Header=BB7_3 Depth=1
	jmp	.LBB7_3
.LBB7_10:                               # %bb37
	movq	$0, 32(%rsp)
.LBB7_11:                               # %bb38
	movq	32(%rsp), %rax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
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
.Lfunc_begin8:
.seh_proc printf
# %bb.0:                                # %bb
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
.Lfunc_end8:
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
.Lfunc_begin9:
.seh_proc removeCycle
# %bb.0:                                # %bb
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
.LBB9_1:                                # %bb13
                                        # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	movq	64(%rsp), %rax
	cmpq	56(%rsp), %rax
	je	.LBB9_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_1
.LBB9_3:                                # %bb22
	movl	48(%rsp), %edx
	leaq	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 44(%rsp)
	movq	72(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB9_4:                                # %bb26
                                        # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax
	cmpq	56(%rsp), %rax
	je	.LBB9_6
# %bb.5:                                # %bb30
                                        #   in Loop: Header=BB9_4 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB9_4
.LBB9_6:                                # %bb39
	movl	44(%rsp), %edx
	leaq	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"(%rip), %rcx
	callq	printf
	movl	48(%rsp), %eax
	addl	44(%rsp), %eax
	movl	%eax, 40(%rsp)
	movl	40(%rsp), %edx
	leaq	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rax
	movq	%rax, 64(%rsp)
	movl	$1, 52(%rsp)
.LBB9_7:                                # %bb48
                                        # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	40(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB9_9
# %bb.8:                                # %bb53
                                        #   in Loop: Header=BB9_7 Depth=1
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB9_7
.LBB9_9:                                # %bb59
	movq	64(%rsp), %rax
	movq	$0, 8(%rax)
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.Lfunc_begin10:
.seh_proc displayList
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB10_2
# %bb.1:                                # %bb4
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB10_6
.LBB10_2:                               # %bb6
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_3:                               # %bb9
                                        # =>This Inner Loop Header: Depth=1
	cmpq	$0, 40(%rsp)
	je	.LBB10_5
# %bb.4:                                # %bb12
                                        #   in Loop: Header=BB10_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB10_3
.LBB10_5:                               # %bb19
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_6:                               # %bb21
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end10:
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
.Lfunc_begin11:
.seh_proc scanf
# %bb.0:                                # %bb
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
.Lfunc_end11:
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
.Lfunc_begin12:
.seh_proc insertInBeginning
# %bb.0:                                # %bb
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
.Lfunc_end12:
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.Lfunc_begin13:
.seh_proc insertAtEnd
# %bb.0:                                # %bb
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
.LBB13_1:                               # %bb9
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	cmpq	$0, 8(%rax)
	je	.LBB13_3
# %bb.2:                                # %bb14
                                        #   in Loop: Header=BB13_1 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB13_1
.LBB13_3:                               # %bb18
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
	movq	56(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end13:
	.seh_endproc
                                        # -- End function
	.def	_vsprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsprintf_l
	.globl	_vsprintf_l                     # -- Begin function _vsprintf_l
	.p2align	4
_vsprintf_l:                            # @_vsprintf_l
.Lfunc_begin14:
.seh_proc _vsprintf_l
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r9
	movq	48(%rsp), %r8
	movq	40(%rsp), %rcx
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end14:
	.seh_endproc
                                        # -- End function
	.def	_vsnprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsnprintf_l
	.globl	_vsnprintf_l                    # -- Begin function _vsnprintf_l
	.p2align	4
_vsnprintf_l:                           # @_vsnprintf_l
.Lfunc_begin15:
.seh_proc _vsnprintf_l
# %bb.0:                                # %bb
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	176(%rsp), %rax
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	movq	176(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 100(%rsp)
	cmpl	$0, 100(%rsp)
	jge	.LBB15_2
# %bb.1:                                # %bb23
	movl	$-1, 92(%rsp)
	jmp	.LBB15_3
.LBB15_2:                               # %bb24
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	movl	%eax, 92(%rsp)
.LBB15_3:                               # %bb26
	movl	92(%rsp), %eax
	.seh_startepilogue
	addq	$136, %rsp
	.seh_endepilogue
	retq
.Lfunc_end15:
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
.Lfunc_begin16:
# %bb.0:                                # %bb
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end16:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin17:
.seh_proc _vfprintf_l
# %bb.0:                                # %bb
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
.Lfunc_end17:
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
.Lfunc_begin18:
.seh_proc _vfscanf_l
# %bb.0:                                # %bb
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
.Lfunc_end18:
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
.Lfunc_begin19:
# %bb.0:                                # %bb
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end19:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_n20qx5s6\\opt.s" # Object name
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
