	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"single-linked-list-header-node.c"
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	$0, 84(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	$0, (%rax)
	movq	56(%rsp), %rax
	movq	$0, 8(%rax)
	movq	56(%rsp), %rcx
	callq	createList
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movl	80(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	$7, %eax
	jne	.LBB4_3
# %bb.2:
	jmp	.LBB4_12
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$5, %eax
	ja	.LBB4_10
# %bb.13:                               #   in Loop: Header=BB4_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI4_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rcx
	callq	displayList
	jmp	.LBB4_11
.LBB4_5:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	movl	76(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	jmp	.LBB4_11
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	72(%rsp), %rdx
	callq	scanf
	movl	72(%rsp), %r8d
	movl	76(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertBefore
	jmp	.LBB4_11
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	68(%rsp), %rdx
	callq	scanf
	movl	68(%rsp), %r8d
	movl	76(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtPosition
	jmp	.LBB4_11
.LBB4_8:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	movl	76(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	deleteNode
	jmp	.LBB4_11
.LBB4_9:                                #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rcx
	callq	reverse
	jmp	.LBB4_11
.LBB4_10:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_11:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_1
.LBB4_12:
	movl	84(%rsp), %eax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI4_0:
	.long	.LBB4_4-.LJTI4_0
	.long	.LBB4_5-.LJTI4_0
	.long	.LBB4_6-.LJTI4_0
	.long	.LBB4_7-.LJTI4_0
	.long	.LBB4_8-.LJTI4_0
	.long	.LBB4_9-.LJTI4_0
	.text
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	$1, 44(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	cmpl	40(%rsp), %eax
	jg	.LBB5_4
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAtEnd
# %bb.3:                                #   in Loop: Header=BB5_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB5_1
.LBB5_4:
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 64(%rsp)
	movq	8(%rcx), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB8_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_6
.LBB8_2:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB8_5
# %bb.4:                                #   in Loop: Header=BB8_3 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB8_3
.LBB8_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB8_6:
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rcx, 40(%rsp)
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB10_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB10_6
.LBB10_3:                               #   in Loop: Header=BB10_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB10_5
# %bb.4:
	jmp	.LBB10_6
.LBB10_5:                               #   in Loop: Header=BB10_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)
	jmp	.LBB10_1
.LBB10_6:
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB10_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB10_9
.LBB10_8:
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
.LBB10_9:
	.seh_startepilogue
	addq	$72, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$1, 36(%rsp)
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	movl	68(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jle	.LBB11_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB11_1 Depth=1
	movb	$0, 34(%rsp)
	jmp	.LBB11_4
.LBB11_3:                               #   in Loop: Header=BB11_1 Depth=1
	cmpq	$0, 40(%rsp)
	setne	%al
	movb	%al, %cl
	andb	$1, %cl
	movb	%cl, 35(%rsp)
	andb	$1, %al
	movb	%al, 34(%rsp)
.LBB11_4:                               #   in Loop: Header=BB11_1 Depth=1
	testb	$1, 34(%rsp)
	jne	.LBB11_5
	jmp	.LBB11_7
.LBB11_5:                               #   in Loop: Header=BB11_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
# %bb.6:                                #   in Loop: Header=BB11_1 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB11_1
.LBB11_7:
	cmpq	$0, 40(%rsp)
	jne	.LBB11_9
# %bb.8:
	movl	36(%rsp), %edx
	subl	$1, %edx
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
	jmp	.LBB11_10
.LBB11_9:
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
.LBB11_10:
	.seh_startepilogue
	addq	$72, %rsp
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
	movl	%edx, 84(%rsp)
	movq	%rcx, 72(%rsp)
	movq	%rcx, 56(%rsp)
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB12_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB12_6
.LBB12_3:                               #   in Loop: Header=BB12_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	84(%rsp), %eax
	jne	.LBB12_5
# %bb.4:
	jmp	.LBB12_6
.LBB12_5:                               #   in Loop: Header=BB12_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
	jmp	.LBB12_1
.LBB12_6:
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB12_8
# %bb.7:
	movl	84(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB12_9
.LBB12_8:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	movq	8(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	64(%rsp), %rcx
	callq	free
.LBB12_9:
	nop
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	reverse;
	.scl	2;
	.type	32;
	.endef
	.globl	reverse                         # -- Begin function reverse
	.p2align	4
reverse:                                # @reverse
.seh_proc reverse
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	movq	$0, 24(%rsp)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 16(%rsp)
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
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
	jmp	.LBB13_1
.LBB13_3:
	movq	24(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	cmpl	$0, %eax
	jge	.LBB15_2
# %bb.1:
	movl	$-1, 92(%rsp)
	jmp	.LBB15_3
.LBB15_2:
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 96(%rsp)
	movl	%eax, 92(%rsp)
.LBB15_3:
	movl	92(%rsp), %eax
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
	.section	.rdata,"dr",discard,"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@"
	.globl	"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@" # @"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@"
"??_C@_0BA@JCOPNAMP@1?4Display?5list?6?$AA@":
	.asciz	"1.Display list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@"
	.globl	"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@" # @"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@"
"??_C@_0CI@DJEODHME@2?4Insert?5a?5node?5at?5the?5end?5of?5th@":
	.asciz	"2.Insert a node at the end of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@"
	.globl	"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@" # @"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@"
"??_C@_0CD@MJPLPNHA@3?4Insert?5a?5new?5node?5before?5a?5nod@":
	.asciz	"3.Insert a new node before a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@"
	.globl	"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@" # @"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@"
"??_C@_0BO@JMBGFNOO@4?4Insert?5at?5a?5given?5position?6?$AA@":
	.asciz	"4.Insert at a given position\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@"
	.globl	"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@" # @"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@"
"??_C@_0BB@KBKDLJIE@5?4Delete?5a?5node?6?$AA@":
	.asciz	"5.Delete a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@"
	.globl	"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@" # @"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@"
"??_C@_0BE@JJEBCAPO@6?4Reverse?5the?5list?6?$AA@":
	.asciz	"6.Reverse the list\n"

	.section	.rdata,"dr",discard,"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@"
	.globl	"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@" # @"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@"
"??_C@_08OGBAAHPE@7?4Quit?6?6?$AA@":
	.asciz	"7.Quit\n\n"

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

	.section	.rdata,"dr",discard,"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@"
	.globl	"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@" # @"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@"
"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@":
	.asciz	"Wrong choice\n\n"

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

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" # @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@":
	.asciz	"%d not present in the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"
	.globl	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@" # @"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"
"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@":
	.asciz	"You can insert only upto %dth position\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" # @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"
"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@":
	.asciz	"Element %d not found\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_5gmai5ji\\opt.s" # Object name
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
