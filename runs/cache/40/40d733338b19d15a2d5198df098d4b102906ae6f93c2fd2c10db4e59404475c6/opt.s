	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"single-linked-list-header-node.c"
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
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	movl	$0, (%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
	movq	40(%rsp), %rcx
	callq	createList
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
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
	leaq	64(%rsp), %rdx
	callq	scanf
	cmpl	$7, 64(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_19
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	64(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock9
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB0_8
# %bb.5:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB0_14
# %bb.6:                                # %NodeBlock5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	jl	.LBB0_15
# %bb.7:                                # %LeafBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	je	.LBB0_16
	jmp	.LBB0_17
.LBB0_8:                                # %NodeBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jl	.LBB0_10
# %bb.9:                                # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_12
	jmp	.LBB0_13
.LBB0_10:                               # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_17
# %bb.11:                               #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rcx
	callq	displayList
	jmp	.LBB0_18
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	insertAtEnd
	jmp	.LBB0_18
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	56(%rsp), %r8d
	movl	60(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	insertBefore
	jmp	.LBB0_18
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %r8d
	movl	60(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	insertAtPosition
	jmp	.LBB0_18
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	deleteNode
	jmp	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rcx
	callq	reverse
	jmp	.LBB0_18
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_19:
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
	callq	insertAtEnd
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB1_1
.LBB1_4:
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movq	48(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB4_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_6
.LBB4_2:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 40(%rsp)
	je	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB4_3
.LBB4_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_6:
	nop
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
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	48(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB5_1
.LBB5_3:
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
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB6_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB6_6
.LBB6_3:                                #   in Loop: Header=BB6_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB6_5
# %bb.4:
	jmp	.LBB6_6
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB6_1
.LBB6_6:
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB6_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB6_9
.LBB6_8:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	64(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB6_9:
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%r8d, 84(%rsp)
	movl	%edx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	72(%rsp), %rax
	movq	%rax, 56(%rsp)
	movl	$1, 52(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	84(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jle	.LBB7_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB7_1 Depth=1
	movb	$0, 50(%rsp)
	jmp	.LBB7_4
.LBB7_3:                                #   in Loop: Header=BB7_1 Depth=1
	cmpq	$0, 56(%rsp)
	setne	%al
	andb	$1, %al
	movb	%al, 51(%rsp)
	movb	51(%rsp), %al
	andb	$1, %al
	movb	%al, 50(%rsp)
.LBB7_4:                                #   in Loop: Header=BB7_1 Depth=1
	movb	50(%rsp), %al
	movq	56(%rsp), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	testb	$1, %al
	jne	.LBB7_5
	jmp	.LBB7_7
.LBB7_5:                                #   in Loop: Header=BB7_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
# %bb.6:                                #   in Loop: Header=BB7_1 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB7_1
.LBB7_7:
	movq	40(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, %rax
	jne	.LBB7_9
# %bb.8:
	movl	52(%rsp), %edx
	subl	$1, %edx
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_10
.LBB7_9:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 64(%rsp)
	movl	80(%rsp), %ecx
	movq	64(%rsp), %rax
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	movq	8(%rax), %rcx
	movq	64(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB7_10:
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB8_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB8_6
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB8_5
# %bb.4:
	jmp	.LBB8_6
.LBB8_5:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB8_1
.LBB8_6:
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB8_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_9
.LBB8_8:
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	callq	free
.LBB8_9:
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax
	movq	24(%rsp), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB9_3
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	16(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 8(%rsp)
	movq	16(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB9_1
.LBB9_3:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_dillsurv\\opt.s" # Object name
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
