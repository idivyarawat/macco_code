	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"single-linked-list.c"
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
	movq	56(%rsp), %rcx
	callq	createList
	movq	%rax, 56(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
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
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	cmpl	$11, 52(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_27
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	52(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock17
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	jl	.LBB0_10
# %bb.5:                                # %NodeBlock15
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$8, %eax
	jl	.LBB0_9
# %bb.6:                                # %NodeBlock13
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$9, %eax
	jl	.LBB0_22
# %bb.7:                                # %NodeBlock11
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$10, %eax
	jl	.LBB0_23
# %bb.8:                                # %LeafBlock9
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$10, %eax
	je	.LBB0_24
	jmp	.LBB0_25
.LBB0_9:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$7, %eax
	jl	.LBB0_20
	jmp	.LBB0_21
.LBB0_10:                               # %NodeBlock5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_13
# %bb.11:                               # %NodeBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB0_17
# %bb.12:                               # %NodeBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB0_18
	jmp	.LBB0_19
.LBB0_13:                               # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jge	.LBB0_16
# %bb.14:                               # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_25
# %bb.15:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	displayList
	jmp	.LBB0_26
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	countNodes
	jmp	.LBB0_26
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	search
	jmp	.LBB0_26
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 56(%rsp)
	jmp	.LBB0_26
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	jmp	.LBB0_26
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r8d
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAfter
	jmp	.LBB0_26
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r8d
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertBefore
	movq	%rax, 56(%rsp)
	jmp	.LBB0_26
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %r8d
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtPosition
	movq	%rax, 56(%rsp)
	jmp	.LBB0_26
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	deleteNode
	movq	%rax, 56(%rsp)
	jmp	.LBB0_26
.LBB0_24:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	reverseList
	movq	%rax, 56(%rsp)
	jmp	.LBB0_26
.LBB0_25:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_26:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_27:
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
	jne	.LBB1_2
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
	cmpq	$0, 48(%rsp)
	jne	.LBB4_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_6
.LBB4_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 40(%rsp)
	je	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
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
	.def	countNodes;
	.scl	2;
	.type	32;
	.endef
	.globl	countNodes                      # -- Begin function countNodes
	.p2align	4
countNodes:                             # @countNodes
.seh_proc countNodes
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 64(%rsp)
	movl	$0, 60(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movl	60(%rsp), %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	cmpq	$0, %rax
	je	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB5_1
.LBB5_3:
	movl	44(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 48(%rsp)
	jne	.LBB6_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB6_6
.LBB6_3:                                #   in Loop: Header=BB6_1 Depth=1
	movq	48(%rsp), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB6_5
# %bb.4:
	jmp	.LBB6_6
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB6_1
.LBB6_6:
	movq	48(%rsp), %rax
	movl	68(%rsp), %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	cmpq	$0, %rax
	jne	.LBB6_8
# %bb.7:
	movl	40(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB6_9
.LBB6_8:
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %r8d
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB6_9:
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
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	48(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB8_3
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB8_1
.LBB8_3:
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
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 40(%rsp)
	jne	.LBB9_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB9_6
.LBB9_3:                                #   in Loop: Header=BB9_1 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB9_5
# %bb.4:
	jmp	.LBB9_6
.LBB9_5:                                #   in Loop: Header=BB9_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB9_1
.LBB9_6:
	cmpq	$0, 40(%rsp)
	jne	.LBB9_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB9_9
.LBB9_8:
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
.LBB9_9:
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
	movl	%r8d, 60(%rsp)
	movl	%edx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB10_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB10_14
.LBB10_2:
	movl	60(%rsp), %eax
	movq	48(%rsp), %rcx
	cmpl	(%rcx), %eax
	jne	.LBB10_4
# %bb.3:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	56(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB10_14
.LBB10_4:
	movq	48(%rsp), %rax
	movq	%rax, 32(%rsp)
.LBB10_5:                               # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB10_7
# %bb.6:                                # %._crit_edge
	jmp	.LBB10_10
.LBB10_7:                               #   in Loop: Header=BB10_5 Depth=1
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	60(%rsp), %eax
	jne	.LBB10_9
# %bb.8:
	jmp	.LBB10_10
.LBB10_9:                               #   in Loop: Header=BB10_5 Depth=1
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB10_5
.LBB10_10:
	movq	32(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB10_12
# %bb.11:
	movl	60(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB10_13
.LBB10_12:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	56(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	32(%rsp), %rax
	movq	8(%rax), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB10_13:
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB10_14:
	movq	64(%rsp), %rax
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
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	cmpl	$1, 76(%rsp)
	jne	.LBB11_2
# %bb.1:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB11_13
.LBB11_2:
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)
	movl	$1, 44(%rsp)
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	movl	76(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jl	.LBB11_5
# %bb.4:                                # %._crit_edge
                                        #   in Loop: Header=BB11_3 Depth=1
	movb	$0, 42(%rsp)
	jmp	.LBB11_6
.LBB11_5:                               #   in Loop: Header=BB11_3 Depth=1
	cmpq	$0, 48(%rsp)
	setne	%al
	andb	$1, %al
	movb	%al, 43(%rsp)
	movb	43(%rsp), %al
	andb	$1, %al
	movb	%al, 42(%rsp)
.LBB11_6:                               #   in Loop: Header=BB11_3 Depth=1
	movb	42(%rsp), %al
	movq	48(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	testb	$1, %al
	jne	.LBB11_7
	jmp	.LBB11_9
.LBB11_7:                               #   in Loop: Header=BB11_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
# %bb.8:                                #   in Loop: Header=BB11_3 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB11_3
.LBB11_9:
	movq	32(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, %rax
	jne	.LBB11_11
# %bb.10:
	movl	44(%rsp), %edx
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
	jmp	.LBB11_12
.LBB11_11:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB11_12:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
.LBB11_13:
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
	movl	%edx, 76(%rsp)
	movq	%rcx, 64(%rsp)
	cmpq	$0, 64(%rsp)
	jne	.LBB12_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB12_14
.LBB12_2:
	movq	64(%rsp), %rax
	movl	(%rax), %eax
	movl	76(%rsp), %ecx
	movq	64(%rsp), %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jne	.LBB12_4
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
	jmp	.LBB12_14
.LBB12_4:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)
.LBB12_5:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB12_7
# %bb.6:                                # %._crit_edge
	jmp	.LBB12_10
.LBB12_7:                               #   in Loop: Header=BB12_5 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	76(%rsp), %eax
	jne	.LBB12_9
# %bb.8:
	jmp	.LBB12_10
.LBB12_9:                               #   in Loop: Header=BB12_5 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB12_5
.LBB12_10:
	movq	48(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB12_12
# %bb.11:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB12_13
.LBB12_12:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rcx
	callq	free
.LBB12_13:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
.LBB12_14:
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
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax
	movq	24(%rsp), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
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
	jmp	.LBB13_1
.LBB13_3:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rax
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_cs__lx42\\opt.s" # Object name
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
