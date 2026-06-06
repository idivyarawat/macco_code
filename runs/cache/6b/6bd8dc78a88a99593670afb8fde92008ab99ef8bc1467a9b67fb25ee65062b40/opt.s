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
.Lfunc_begin0:
.seh_proc main
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 56(%rsp)
	movq	56(%rsp), %rcx
	callq	createList
	.pseudoprobe	15822663052811949562 1 0 0 main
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
	movl	52(%rsp), %eax
	.pseudoprobe	15822663052811949562 3 0 0 main
	cmpl	$11, %eax
	jne	.LBB0_3
# %bb.2:
	.pseudoprobe	15822663052811949562 18 0 0 main
	jmp	.LBB0_16
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	52(%rsp), %eax
	.pseudoprobe	15822663052811949562 19 0 0 main
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	subl	$9, %eax
	ja	.LBB0_14
# %bb.17:                               #   in Loop: Header=BB0_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI0_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 20 0 0 main
	jmp	.LBB0_15
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	countNodes
	.pseudoprobe	15822663052811949562 22 0 0 main
	jmp	.LBB0_15
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	search
	.pseudoprobe	15822663052811949562 24 0 0 main
	jmp	.LBB0_15
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 56(%rsp)
	.pseudoprobe	15822663052811949562 28 0 0 main
	jmp	.LBB0_15
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	.pseudoprobe	15822663052811949562 32 0 0 main
	jmp	.LBB0_15
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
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
	.pseudoprobe	15822663052811949562 36 0 0 main
	jmp	.LBB0_15
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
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
	.pseudoprobe	15822663052811949562 42 0 0 main
	jmp	.LBB0_15
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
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
	.pseudoprobe	15822663052811949562 48 0 0 main
	jmp	.LBB0_15
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	deleteNode
	movq	%rax, 56(%rsp)
	.pseudoprobe	15822663052811949562 54 0 0 main
	jmp	.LBB0_15
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	reverseList
	movq	%rax, 56(%rsp)
	.pseudoprobe	15822663052811949562 58 0 0 main
	jmp	.LBB0_15
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 60 0 0 main
	callq	printf
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	.pseudoprobe	15822663052811949562 62 0 0 main
	jmp	.LBB0_1
.LBB0_16:
	movl	68(%rsp), %eax
	.pseudoprobe	15822663052811949562 63 0 0 main
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end0:
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_5-.LJTI0_0
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_12-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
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
.Lfunc_begin1:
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
	movl	48(%rsp), %eax
	.pseudoprobe	17866947234910746230 1 0 0 createList
	cmpl	$0, %eax
	jne	.LBB1_2
# %bb.1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	.pseudoprobe	17866947234910746230 4 0 0 createList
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
	.pseudoprobe	17866947234910746230 5 0 0 createList
	movl	$2, 52(%rsp)
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	48(%rsp), %ecx
	.pseudoprobe	17866947234910746230 9 0 0 createList
	cmpl	%ecx, %eax
	jg	.LBB1_6
# %bb.4:                                #   in Loop: Header=BB1_3 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	.pseudoprobe	17866947234910746230 10 0 0 createList
	callq	insertAtEnd
# %bb.5:                                #   in Loop: Header=BB1_3 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	.pseudoprobe	17866947234910746230 14 0 0 createList
	jmp	.LBB1_3
.LBB1_6:
	movq	56(%rsp), %rax
	.pseudoprobe	17866947234910746230 15 0 0 createList
	movq	%rax, 64(%rsp)
.LBB1_7:
	movq	64(%rsp), %rax
	.pseudoprobe	17866947234910746230 16 0 0 createList
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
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
.Lfunc_begin2:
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
.Lfunc_end2:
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
.Lfunc_begin3:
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
.Lfunc_end3:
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
.Lfunc_begin4:
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movq	48(%rsp), %rax
	.pseudoprobe	3153621217108028480 1 0 0 displayList
	cmpq	$0, %rax
	jne	.LBB4_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB4_6
.LBB4_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	movq	%rax, 40(%rsp)
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	cmpq	$0, %rax
	je	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	3153621217108028480 7 0 0 displayList
	jmp	.LBB4_3
.LBB4_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 9 0 0 displayList
	callq	printf
.LBB4_6:
	.pseudoprobe	3153621217108028480 11 0 0 displayList
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	countNodes;
	.scl	2;
	.type	32;
	.endef
	.globl	countNodes                      # -- Begin function countNodes
	.p2align	4
countNodes:                             # @countNodes
.Lfunc_begin5:
.seh_proc countNodes
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movl	$0, 44(%rsp)
	movq	48(%rsp), %rax
	.pseudoprobe	114191583357015754 1 0 0 countNodes
	movq	%rax, 32(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	.pseudoprobe	114191583357015754 2 0 0 countNodes
	cmpq	$0, %rax
	je	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	.pseudoprobe	114191583357015754 3 0 0 countNodes
	jmp	.LBB5_1
.LBB5_3:
	movl	44(%rsp), %edx
	leaq	"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	114191583357015754 4 0 0 countNodes
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
	.seh_endproc
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
.Lfunc_begin6:
.seh_proc search
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$1, 44(%rsp)
	movq	56(%rsp), %rax
	.pseudoprobe	5450256735350794502 1 0 0 search
	movq	%rax, 48(%rsp)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rcx
	.pseudoprobe	5450256735350794502 2 0 0 search
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB6_3
	jmp	.LBB6_10
.LBB6_2:                                # %._crit_edge
	.pseudoprobe	5450256735350794502 3 0 0 search
	jmp	.LBB6_6
.LBB6_3:                                #   in Loop: Header=BB6_1 Depth=1
	movq	48(%rsp), %rax
	movl	(%rax), %ecx
	movl	68(%rsp), %edx
	.pseudoprobe	5450256735350794502 4 0 0 search
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 43(%rsp)                   # 1-byte Spill
	je	.LBB6_10
	jmp	.LBB6_5
.LBB6_4:
	.pseudoprobe	5450256735350794502 5 0 0 search
	jmp	.LBB6_6
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	5450256735350794502 6 0 0 search
	jmp	.LBB6_1
.LBB6_6:
	movq	48(%rsp), %rax
	.pseudoprobe	5450256735350794502 7 0 0 search
	cmpq	$0, %rax
	jne	.LBB6_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5450256735350794502 8 0 0 search
	jmp	.LBB6_9
.LBB6_8:
	movl	44(%rsp), %r8d
	movl	68(%rsp), %edx
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	.pseudoprobe	5450256735350794502 10 0 0 search
	callq	printf
.LBB6_9:
	.pseudoprobe	5450256735350794502 12 0 0 search
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB6_10:                               # %loop.exit.guard
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB6_2
	jmp	.LBB6_4
.Lfunc_end6:
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.Lfunc_begin7:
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
	.pseudoprobe	9614157669005614193 1 0 0 insertInBeginning
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.Lfunc_begin8:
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
	.pseudoprobe	2513028884163909665 1 0 0 insertAtEnd
	movq	%rax, 48(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	2513028884163909665 3 0 0 insertAtEnd
	cmpq	$0, %rax
	je	.LBB8_3
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	2513028884163909665 4 0 0 insertAtEnd
	jmp	.LBB8_1
.LBB8_3:
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
	.pseudoprobe	2513028884163909665 5 0 0 insertAtEnd
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end8:
	.seh_endproc
                                        # -- End function
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.Lfunc_begin9:
.seh_proc insertAfter
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	56(%rsp), %rax
	.pseudoprobe	9431261934422497842 1 0 0 insertAfter
	movq	%rax, 40(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx
	.pseudoprobe	9431261934422497842 2 0 0 insertAfter
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jne	.LBB9_3
	jmp	.LBB9_10
.LBB9_2:                                # %._crit_edge
	.pseudoprobe	9431261934422497842 3 0 0 insertAfter
	jmp	.LBB9_6
.LBB9_3:                                #   in Loop: Header=BB9_1 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %ecx
	movl	68(%rsp), %edx
	.pseudoprobe	9431261934422497842 4 0 0 insertAfter
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB9_10
	jmp	.LBB9_5
.LBB9_4:
	.pseudoprobe	9431261934422497842 5 0 0 insertAfter
	jmp	.LBB9_6
.LBB9_5:                                #   in Loop: Header=BB9_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	9431261934422497842 6 0 0 insertAfter
	jmp	.LBB9_1
.LBB9_6:
	movq	40(%rsp), %rax
	.pseudoprobe	9431261934422497842 7 0 0 insertAfter
	cmpq	$0, %rax
	jne	.LBB9_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9431261934422497842 8 0 0 insertAfter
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
	.pseudoprobe	9431261934422497842 10 0 0 insertAfter
	movq	%rcx, 8(%rax)
.LBB9_9:
	.pseudoprobe	9431261934422497842 12 0 0 insertAfter
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB9_10:                               # %loop.exit.guard
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB9_2
	jmp	.LBB9_4
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	insertBefore;
	.scl	2;
	.type	32;
	.endef
	.globl	insertBefore                    # -- Begin function insertBefore
	.p2align	4
insertBefore:                           # @insertBefore
.Lfunc_begin10:
.seh_proc insertBefore
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	movq	64(%rsp), %rax
	.pseudoprobe	9760163803766093097 1 0 0 insertBefore
	cmpq	$0, %rax
	jne	.LBB10_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	9760163803766093097 2 0 0 insertBefore
	jmp	.LBB10_14
.LBB10_2:
	movl	76(%rsp), %eax
	movq	64(%rsp), %rcx
	movl	(%rcx), %ecx
	.pseudoprobe	9760163803766093097 4 0 0 insertBefore
	cmpl	%ecx, %eax
	jne	.LBB10_4
# %bb.3:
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
	.pseudoprobe	9760163803766093097 5 0 0 insertBefore
	jmp	.LBB10_14
.LBB10_4:
	movq	64(%rsp), %rax
	.pseudoprobe	9760163803766093097 7 0 0 insertBefore
	movq	%rax, 48(%rsp)
.LBB10_5:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	.pseudoprobe	9760163803766093097 8 0 0 insertBefore
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB10_7
	jmp	.LBB10_15
.LBB10_6:                               # %._crit_edge
	.pseudoprobe	9760163803766093097 9 0 0 insertBefore
	jmp	.LBB10_10
.LBB10_7:                               #   in Loop: Header=BB10_5 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %ecx
	movl	76(%rsp), %edx
	.pseudoprobe	9760163803766093097 10 0 0 insertBefore
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB10_15
	jmp	.LBB10_9
.LBB10_8:
	.pseudoprobe	9760163803766093097 11 0 0 insertBefore
	jmp	.LBB10_10
.LBB10_9:                               #   in Loop: Header=BB10_5 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	9760163803766093097 12 0 0 insertBefore
	jmp	.LBB10_5
.LBB10_10:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	9760163803766093097 13 0 0 insertBefore
	cmpq	$0, %rax
	jne	.LBB10_12
# %bb.11:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9760163803766093097 14 0 0 insertBefore
	jmp	.LBB10_13
.LBB10_12:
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
	.pseudoprobe	9760163803766093097 16 0 0 insertBefore
	movq	%rcx, 8(%rax)
.LBB10_13:
	movq	64(%rsp), %rax
	.pseudoprobe	9760163803766093097 18 0 0 insertBefore
	movq	%rax, 80(%rsp)
.LBB10_14:
	movq	80(%rsp), %rax
	.pseudoprobe	9760163803766093097 19 0 0 insertBefore
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.LBB10_15:                              # %loop.exit.guard
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_6
	jmp	.LBB10_8
.Lfunc_end10:
	.seh_endproc
                                        # -- End function
	.def	insertAtPosition;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtPosition                # -- Begin function insertAtPosition
	.p2align	4
insertAtPosition:                       # @insertAtPosition
.Lfunc_begin11:
.seh_proc insertAtPosition
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	movl	76(%rsp), %eax
	.pseudoprobe	17424019656319269924 1 0 0 insertAtPosition
	cmpl	$1, %eax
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
	.pseudoprobe	17424019656319269924 2 0 0 insertAtPosition
	jmp	.LBB11_13
.LBB11_2:
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	17424019656319269924 4 0 0 insertAtPosition
	movl	$1, 44(%rsp)
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	movl	76(%rsp), %ecx
	subl	$1, %ecx
	.pseudoprobe	17424019656319269924 5 0 0 insertAtPosition
	cmpl	%ecx, %eax
	jl	.LBB11_5
# %bb.4:                                # %._crit_edge
                                        #   in Loop: Header=BB11_3 Depth=1
	movb	$0, 42(%rsp)
	.pseudoprobe	17424019656319269924 6 0 0 insertAtPosition
	jmp	.LBB11_6
.LBB11_5:                               #   in Loop: Header=BB11_3 Depth=1
	cmpq	$0, 48(%rsp)
	setne	%al
	andb	$1, %al
	movb	%al, 43(%rsp)
	movb	43(%rsp), %al
	andb	$1, %al
	.pseudoprobe	17424019656319269924 7 0 0 insertAtPosition
	movb	%al, 42(%rsp)
.LBB11_6:                               #   in Loop: Header=BB11_3 Depth=1
	movb	42(%rsp), %al
	.pseudoprobe	17424019656319269924 8 0 0 insertAtPosition
	testb	$1, %al
	jne	.LBB11_7
	jmp	.LBB11_9
.LBB11_7:                               #   in Loop: Header=BB11_3 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	17424019656319269924 9 0 0 insertAtPosition
	movq	%rax, 48(%rsp)
# %bb.8:                                #   in Loop: Header=BB11_3 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	.pseudoprobe	17424019656319269924 10 0 0 insertAtPosition
	jmp	.LBB11_3
.LBB11_9:
	movq	48(%rsp), %rax
	.pseudoprobe	17424019656319269924 11 0 0 insertAtPosition
	cmpq	$0, %rax
	jne	.LBB11_11
# %bb.10:
	movl	44(%rsp), %edx
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
	.pseudoprobe	17424019656319269924 12 0 0 insertAtPosition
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
	.pseudoprobe	17424019656319269924 14 0 0 insertAtPosition
	movq	%rcx, 8(%rax)
.LBB11_12:
	movq	64(%rsp), %rax
	.pseudoprobe	17424019656319269924 16 0 0 insertAtPosition
	movq	%rax, 80(%rsp)
.LBB11_13:
	movq	80(%rsp), %rax
	.pseudoprobe	17424019656319269924 17 0 0 insertAtPosition
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end11:
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.Lfunc_begin12:
.seh_proc deleteNode
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 76(%rsp)
	movq	%rcx, 64(%rsp)
	movq	64(%rsp), %rax
	.pseudoprobe	8137270386883048695 1 0 0 deleteNode
	cmpq	$0, %rax
	jne	.LBB12_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	8137270386883048695 2 0 0 deleteNode
	jmp	.LBB12_14
.LBB12_2:
	movq	64(%rsp), %rax
	movl	(%rax), %eax
	movl	76(%rsp), %ecx
	.pseudoprobe	8137270386883048695 4 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB12_4
# %bb.3:
	movq	64(%rsp), %rax
	movq	%rax, 56(%rsp)
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	movq	56(%rsp), %rcx
	callq	free
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	8137270386883048695 5 0 0 deleteNode
	jmp	.LBB12_14
.LBB12_4:
	movq	64(%rsp), %rax
	.pseudoprobe	8137270386883048695 7 0 0 deleteNode
	movq	%rax, 48(%rsp)
.LBB12_5:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	.pseudoprobe	8137270386883048695 8 0 0 deleteNode
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB12_7
	jmp	.LBB12_15
.LBB12_6:                               # %._crit_edge
	.pseudoprobe	8137270386883048695 9 0 0 deleteNode
	jmp	.LBB12_10
.LBB12_7:                               #   in Loop: Header=BB12_5 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %ecx
	movl	76(%rsp), %edx
	.pseudoprobe	8137270386883048695 10 0 0 deleteNode
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB12_15
	jmp	.LBB12_9
.LBB12_8:
	.pseudoprobe	8137270386883048695 11 0 0 deleteNode
	jmp	.LBB12_10
.LBB12_9:                               #   in Loop: Header=BB12_5 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	8137270386883048695 12 0 0 deleteNode
	jmp	.LBB12_5
.LBB12_10:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	8137270386883048695 13 0 0 deleteNode
	cmpq	$0, %rax
	jne	.LBB12_12
# %bb.11:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	8137270386883048695 14 0 0 deleteNode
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
	.pseudoprobe	8137270386883048695 16 0 0 deleteNode
	callq	free
.LBB12_13:
	movq	64(%rsp), %rax
	.pseudoprobe	8137270386883048695 18 0 0 deleteNode
	movq	%rax, 80(%rsp)
.LBB12_14:
	movq	80(%rsp), %rax
	.pseudoprobe	8137270386883048695 19 0 0 deleteNode
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.LBB12_15:                              # %loop.exit.guard
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB12_6
	jmp	.LBB12_8
.Lfunc_end12:
	.seh_endproc
                                        # -- End function
	.def	reverseList;
	.scl	2;
	.type	32;
	.endef
	.globl	reverseList                     # -- Begin function reverseList
	.p2align	4
reverseList:                            # @reverseList
.Lfunc_begin13:
.seh_proc reverseList
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, 24(%rsp)
	movq	$0, 16(%rsp)
	movq	24(%rsp), %rax
	.pseudoprobe	8973317739345246896 1 0 0 reverseList
	movq	%rax, 8(%rsp)
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax
	.pseudoprobe	8973317739345246896 2 0 0 reverseList
	cmpq	$0, %rax
	je	.LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
	movq	8(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, (%rsp)
	movq	16(%rsp), %rcx
	movq	8(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	movq	(%rsp), %rax
	movq	%rax, 8(%rsp)
	.pseudoprobe	8973317739345246896 3 0 0 reverseList
	jmp	.LBB13_1
.LBB13_3:
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	24(%rsp), %rax
	.pseudoprobe	8973317739345246896 4 0 0 reverseList
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
.Lfunc_end13:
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
.Lfunc_begin14:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end14:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin15:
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
.Lfunc_end15:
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
.Lfunc_begin16:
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
.Lfunc_end16:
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
.Lfunc_begin17:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end17:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_k581961i\\opt.s" # Object name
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
