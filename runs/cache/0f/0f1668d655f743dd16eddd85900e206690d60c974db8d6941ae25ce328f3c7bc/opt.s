	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"single-linked-list.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.seh_proc sprintf
# %bb.0:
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
.seh_proc vsprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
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
.seh_proc _snprintf
# %bb.0:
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
.seh_proc _vsnprintf
# %bb.0:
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
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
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
# %bb.1:                                # %codeRepl
	leaq	52(%rsp), %rcx
	leaq	56(%rsp), %rdx
	leaq	48(%rsp), %r8
	leaq	40(%rsp), %r9
	leaq	44(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	main.extracted
# %bb.2:
	jmp	.LBB4_3
.LBB4_3:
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
	cmpl	$0, 48(%rsp)
	jne	.LBB5_2
# %bb.1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB5_5
.LBB5_2:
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
# %bb.3:                                # %codeRepl
	leaq	52(%rsp), %rcx
	leaq	48(%rsp), %rdx
	leaq	44(%rsp), %r8
	leaq	56(%rsp), %r9
	callq	createList.extracted
# %bb.4:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB5_5:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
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
	jne	.LBB8_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_5
.LBB8_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
# %bb.3:                                # %codeRepl
	leaq	40(%rsp), %rcx
	callq	displayList.extracted
# %bb.4:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB8_5:
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	countNodes;
	.scl	2;
	.type	32;
	.endef
	.globl	countNodes                      # -- Begin function countNodes
	.p2align	4
countNodes:                             # @countNodes
.seh_proc countNodes
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movl	$0, 44(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 32(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 32(%rsp)
	je	.LBB9_3
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB9_1
.LBB9_3:
	movl	44(%rsp), %edx
	leaq	"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
.seh_proc search
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$1, 44(%rsp)
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
# %bb.1:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	68(%rsp), %rdx
	leaq	44(%rsp), %r8
	callq	search.extracted
	testb	$1, %al
	jne	.LBB10_3
# %bb.2:
	jmp	.LBB10_4
.LBB10_3:                               # %.loopexit
	jmp	.LBB10_4
.LBB10_4:
	cmpq	$0, 48(%rsp)
	jne	.LBB10_6
# %bb.5:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB10_7
.LBB10_6:
	movl	44(%rsp), %r8d
	movl	68(%rsp), %edx
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_7:
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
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
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rcx
	movq	%rcx, %rax
	addq	$8, %rax
	movq	8(%rcx), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	je	.LBB12_3
# %bb.2:                                #   in Loop: Header=BB12_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	jmp	.LBB12_1
.LBB12_3:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx
	movq	%rcx, (%rax)
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.seh_proc insertAfter
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rcx, 40(%rsp)
# %bb.1:                                # %codeRepl
	leaq	40(%rsp), %rcx
	leaq	68(%rsp), %rdx
	callq	insertAfter.extracted
	testb	$1, %al
	jne	.LBB13_3
# %bb.2:
	jmp	.LBB13_4
.LBB13_3:                               # %.loopexit
	jmp	.LBB13_4
.LBB13_4:
	cmpq	$0, 40(%rsp)
	jne	.LBB13_6
# %bb.5:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB13_7
.LBB13_6:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	64(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB13_7:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertBefore;
	.scl	2;
	.type	32;
	.endef
	.globl	insertBefore                    # -- Begin function insertBefore
	.p2align	4
insertBefore:                           # @insertBefore
.seh_proc insertBefore
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	cmpq	$0, %rcx
	jne	.LBB14_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB14_12
.LBB14_2:
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	76(%rsp), %eax
	cmpl	(%rcx), %eax
	jne	.LBB14_4
# %bb.3:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	%rax, 80(%rsp)
	jmp	.LBB14_12
.LBB14_4:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)
# %bb.5:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	76(%rsp), %rdx
	callq	insertBefore.extracted
	testb	$1, %al
	jne	.LBB14_7
# %bb.6:
	jmp	.LBB14_8
.LBB14_7:                               # %.loopexit
	jmp	.LBB14_8
.LBB14_8:
	movq	48(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB14_10
# %bb.9:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB14_11
.LBB14_10:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB14_11:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
.LBB14_12:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAtPosition;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtPosition                # -- Begin function insertAtPosition
	.p2align	4
insertAtPosition:                       # @insertAtPosition
.seh_proc insertAtPosition
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	cmpl	$1, 76(%rsp)
	jne	.LBB15_2
# %bb.1:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	%rax, 80(%rsp)
	jmp	.LBB15_8
.LBB15_2:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)
	movl	$1, 44(%rsp)
# %bb.3:                                # %codeRepl
	leaq	44(%rsp), %rcx
	leaq	76(%rsp), %rdx
	leaq	48(%rsp), %r8
	callq	insertAtPosition.extracted
# %bb.4:
	cmpq	$0, 48(%rsp)
	jne	.LBB15_6
# %bb.5:
	movl	44(%rsp), %edx
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
	jmp	.LBB15_7
.LBB15_6:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB15_7:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
.LBB15_8:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.seh_proc deleteNode
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 76(%rsp)
	movq	%rcx, 64(%rsp)
	cmpq	$0, %rcx
	jne	.LBB16_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB16_12
.LBB16_2:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	76(%rsp), %eax
	jne	.LBB16_4
# %bb.3:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	movq	56(%rsp), %rcx
	callq	free
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB16_12
.LBB16_4:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)
# %bb.5:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	76(%rsp), %rdx
	callq	deleteNode.extracted
	testb	$1, %al
	jne	.LBB16_7
# %bb.6:
	jmp	.LBB16_8
.LBB16_7:                               # %.loopexit
	jmp	.LBB16_8
.LBB16_8:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB16_10
# %bb.9:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB16_11
.LBB16_10:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rcx
	callq	free
.LBB16_11:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
.LBB16_12:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	reverseList;
	.scl	2;
	.type	32;
	.endef
	.globl	reverseList                     # -- Begin function reverseList
	.p2align	4
reverseList:                            # @reverseList
.seh_proc reverseList
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	movq	$0, 24(%rsp)
	movq	32(%rsp), %rax
	movq	%rax, 16(%rsp)
.LBB17_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB17_3
# %bb.2:                                #   in Loop: Header=BB17_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 8(%rsp)
	movq	24(%rsp), %rcx
	movq	16(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB17_1
.LBB17_3:
	movq	24(%rsp), %rax
	movq	%rax, 32(%rsp)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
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
.seh_proc _vsprintf_l
# %bb.0:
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
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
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
.seh_proc _vsnprintf_l
# %bb.0:
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	movq	176(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %r8                   # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	movq	80(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	cmpl	$0, %eax
	jge	.LBB19_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB19_3
.LBB19_2:
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB19_3
.LBB19_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
	.seh_startepilogue
	addq	$136, %rsp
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
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB24_1
.LBB24_1:                               # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	$11, %eax
	je	.LBB24_15
# %bb.2:                                #   in Loop: Header=BB24_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	subl	$9, %eax
	ja	.LBB24_13
# %bb.16:                               #   in Loop: Header=BB24_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI24_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB24_3:                               #   in Loop: Header=BB24_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	reverseList
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB24_14
.LBB24_4:                               #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	deleteNode
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB24_14
.LBB24_5:                               #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	leaq	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $r8d killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rdx), %r8d
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertAtPosition
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB24_14
.LBB24_6:                               #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	movq	80(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $r8d killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rdx), %r8d
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertBefore
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB24_14
.LBB24_7:                               #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	movq	80(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $r8d killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rdx), %r8d
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertAfter
	jmp	.LBB24_14
.LBB24_8:                               #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertAtEnd
	jmp	.LBB24_14
.LBB24_9:                               #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertInBeginning
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB24_14
.LBB24_10:                              #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	search
	jmp	.LBB24_14
.LBB24_11:                              #   in Loop: Header=BB24_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	countNodes
	jmp	.LBB24_14
.LBB24_12:                              #   in Loop: Header=BB24_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	displayList
	jmp	.LBB24_14
.LBB24_13:                              #   in Loop: Header=BB24_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB24_14:                              #   in Loop: Header=BB24_1 Depth=1
	jmp	.LBB24_1
.LBB24_15:                              # %.exitStub
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI24_0:
	.long	.LBB24_12-.LJTI24_0
	.long	.LBB24_11-.LJTI24_0
	.long	.LBB24_10-.LJTI24_0
	.long	.LBB24_9-.LJTI24_0
	.long	.LBB24_8-.LJTI24_0
	.long	.LBB24_7-.LJTI24_0
	.long	.LBB24_6-.LJTI24_0
	.long	.LBB24_5-.LJTI24_0
	.long	.LBB24_4-.LJTI24_0
	.long	.LBB24_3-.LJTI24_0
	.text
	.seh_endproc
                                        # -- End function
	.def	createList.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function createList.extracted
createList.extracted:                   # @createList.extracted
.seh_proc createList.extracted
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB25_1
.LBB25_1:                               # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jg	.LBB25_4
# %bb.2:                                #   in Loop: Header=BB25_1 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	48(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertAtEnd
# %bb.3:                                #   in Loop: Header=BB25_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB25_1
.LBB25_4:                               # %.exitStub
	.seh_startepilogue
	addq	$72, %rsp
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB26_1
.LBB26_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB26_3
# %bb.2:                                #   in Loop: Header=BB26_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB26_1
.LBB26_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	search.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function search.extracted
search.extracted:                       # @search.extracted
.seh_proc search.extracted
# %bb.0:                                # %newFuncRoot
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	jmp	.LBB27_1
.LBB27_1:                               # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB27_4
# %bb.2:                                #   in Loop: Header=BB27_1 Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	je	.LBB27_5
# %bb.3:                                #   in Loop: Header=BB27_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	(%rcx), %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB27_1
.LBB27_4:                               # %.loopexit.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
.LBB27_5:                               # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAfter.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function insertAfter.extracted
insertAfter.extracted:                  # @insertAfter.extracted
.seh_proc insertAfter.extracted
# %bb.0:                                # %newFuncRoot
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB28_1
.LBB28_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB28_4
# %bb.2:                                #   in Loop: Header=BB28_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	je	.LBB28_5
# %bb.3:                                #   in Loop: Header=BB28_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB28_1
.LBB28_4:                               # %.loopexit.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
.LBB28_5:                               # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertBefore.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function insertBefore.extracted
insertBefore.extracted:                 # @insertBefore.extracted
.seh_proc insertBefore.extracted
# %bb.0:                                # %newFuncRoot
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB29_1
.LBB29_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	8(%rax), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB29_4
# %bb.2:                                #   in Loop: Header=BB29_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	je	.LBB29_5
# %bb.3:                                #   in Loop: Header=BB29_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB29_1
.LBB29_4:                               # %.loopexit.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
.LBB29_5:                               # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAtPosition.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function insertAtPosition.extracted
insertAtPosition.extracted:             # @insertAtPosition.extracted
.seh_proc insertAtPosition.extracted
# %bb.0:                                # %newFuncRoot
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	jmp	.LBB30_1
.LBB30_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %ecx
	movl	(%rax), %edx
	subl	$1, %edx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 7(%rsp)                    # 1-byte Spill
	jge	.LBB30_3
# %bb.2:                                #   in Loop: Header=BB30_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	cmpq	$0, (%rax)
	setne	%al
	movb	%al, 7(%rsp)                    # 1-byte Spill
.LBB30_3:                               #   in Loop: Header=BB30_1 Depth=1
	movb	7(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB30_4
	jmp	.LBB30_6
.LBB30_4:                               #   in Loop: Header=BB30_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
# %bb.5:                                #   in Loop: Header=BB30_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB30_1
.LBB30_6:                               # %.exitStub
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteNode.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function deleteNode.extracted
deleteNode.extracted:                   # @deleteNode.extracted
.seh_proc deleteNode.extracted
# %bb.0:                                # %newFuncRoot
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB31_1
.LBB31_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	8(%rax), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB31_4
# %bb.2:                                #   in Loop: Header=BB31_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	je	.LBB31_5
# %bb.3:                                #   in Loop: Header=BB31_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB31_1
.LBB31_4:                               # %.loopexit.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
.LBB31_5:                               # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@"
	.globl	"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@" # @"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@"
"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@":
	.asciz	"1.Display list\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@"
	.globl	"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@" # @"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@"
"??_C@_0BN@DDEJKNML@2?4Count?5the?5number?5of?5nodes?6?$AA@":
	.asciz	"2.Count the number of nodes\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@"
	.globl	"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@" # @"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@"
"??_C@_0BJ@CGGCEOOL@3?4Search?5for?5an?5element?6?$AA@":
	.asciz	"3.Search for an element\n"

	.section	.rdata,"dr",discard,"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@"
	.globl	"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@" # @"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@"
"??_C@_0DK@MHIBPFNB@4?4Insert?5in?5empty?5list?5?1?5Insert?5@":
	.asciz	"4.Insert in empty list / Insert in beginning of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@"
	.globl	"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@" # @"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@"
"??_C@_0CI@MDHDMEJD@5?4Insert?5a?5node?5at?5the?5end?5of?5th@":
	.asciz	"5.Insert a node at the end of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@"
	.globl	"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@" # @"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@"
"??_C@_0CI@BJMGJKDA@6?4Insert?5a?5node?5after?5a?5specifie@":
	.asciz	"6.Insert a node after a specified node\n"

	.section	.rdata,"dr",discard,"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@"
	.globl	"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@" # @"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@"
"??_C@_0CJ@GEDFLKJF@7?4Insert?5a?5node?5before?5a?5specifi@":
	.asciz	"7.Insert a node before a specified node\n"

	.section	.rdata,"dr",discard,"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@"
	.globl	"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@" # @"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@"
"??_C@_0CF@GOKAMHFN@8?4Insert?5a?5node?5at?5a?5given?5posit@":
	.asciz	"8.Insert a node at a given position\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@"
	.globl	"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@" # @"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@"
"??_C@_0BB@DELLNBNF@9?4Delete?5a?5node?6?$AA@":
	.asciz	"9.Delete a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@"
	.globl	"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@" # @"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@"
"??_C@_0BF@BAEFFHIH@10?4Reverse?5the?5list?6?$AA@":
	.asciz	"10.Reverse the list\n"

	.section	.rdata,"dr",discard,"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@"
	.globl	"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@" # @"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@"
"??_C@_09BHLIOLKA@11?4Quit?6?6?$AA@":
	.asciz	"11.Quit\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
	.globl	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" # @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@":
	.asciz	"Enter the element to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
	.globl	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" # @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@":
	.asciz	"Enter the element after which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"
	.globl	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" # @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"
"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@":
	.asciz	"Enter the element before which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"
	.globl	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@" # @"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"
"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@":
	.asciz	"Enter the position at which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
	.globl	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" # @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@":
	.asciz	"Enter the element to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" # @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@":
	.asciz	"%d not present in the list\n"

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"
	.globl	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" # @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"
"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@":
	.asciz	"You can insert only upto %dth position\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
	.globl	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" # @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@":
	.asciz	"Enter the first element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
	.globl	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" # @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@":
	.asciz	"Enter the next element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Number of nodes in list = %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"
	.globl	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" # @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"
"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@":
	.asciz	"%d not found in list\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" # @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"
"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@":
	.asciz	"%d is at position %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"
	.globl	"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@" # @"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"
"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@":
	.asciz	"Element %d not in list\n\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_r1chhw4q\\opt.s" # Object name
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
