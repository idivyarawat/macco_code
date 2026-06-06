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
# %bb.0:                                # %bb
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
	.pseudoprobe	15822663052811949562 1 0 0 main
	callq	createList
.LBB0_1:                                # %bb22
                                        # =>This Inner Loop Header: Depth=1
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
	movl	64(%rsp), %eax
	.pseudoprobe	15822663052811949562 4 0 0 main
	cmpl	$7, %eax
	jne	.LBB0_3
# %bb.2:                                # %bb34
	.pseudoprobe	15822663052811949562 14 0 0 main
	jmp	.LBB0_19
.LBB0_3:                                # %bb35
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	64(%rsp), %eax
	.pseudoprobe	15822663052811949562 15 0 0 main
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
# %bb.11:                               # %bb37
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 16 0 0 main
	jmp	.LBB0_18
.LBB0_12:                               # %bb39
                                        #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	insertAtEnd
	.pseudoprobe	15822663052811949562 18 0 0 main
	jmp	.LBB0_18
.LBB0_13:                               # %bb44
                                        #   in Loop: Header=BB0_1 Depth=1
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
	.pseudoprobe	15822663052811949562 22 0 0 main
	jmp	.LBB0_18
.LBB0_14:                               # %bb52
                                        #   in Loop: Header=BB0_1 Depth=1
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
	.pseudoprobe	15822663052811949562 28 0 0 main
	jmp	.LBB0_18
.LBB0_15:                               # %bb60
                                        #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	deleteNode
	.pseudoprobe	15822663052811949562 34 0 0 main
	jmp	.LBB0_18
.LBB0_16:                               # %bb65
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rcx
	callq	reverse
	.pseudoprobe	15822663052811949562 38 0 0 main
	jmp	.LBB0_18
.LBB0_17:                               # %bb67
                                        #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0P@PJBAFDMP@Wrong?5choice?6?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 40 0 0 main
	callq	printf
.LBB0_18:                               # %bb69
                                        #   in Loop: Header=BB0_1 Depth=1
	.pseudoprobe	15822663052811949562 42 0 0 main
	jmp	.LBB0_1
.LBB0_19:                               # %bb70
	movl	68(%rsp), %eax
	.pseudoprobe	15822663052811949562 43 0 0 main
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
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	.pseudoprobe	17866947234910746230 1 0 0 createList
	movl	$1, 44(%rsp)
.LBB1_1:                                # %bb6
                                        # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	movl	40(%rsp), %ecx
	.pseudoprobe	17866947234910746230 4 0 0 createList
	cmpl	%ecx, %eax
	jg	.LBB1_4
# %bb.2:                                # %bb10
                                        #   in Loop: Header=BB1_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %edx
	movq	48(%rsp), %rcx
	.pseudoprobe	17866947234910746230 5 0 0 createList
	callq	insertAtEnd
# %bb.3:                                # %bb15
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	.pseudoprobe	17866947234910746230 9 0 0 createList
	jmp	.LBB1_1
.LBB1_4:                                # %bb18
	.pseudoprobe	17866947234910746230 10 0 0 createList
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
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
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	3153621217108028480 1 0 0 displayList
	cmpq	$0, %rax
	jne	.LBB4_2
# %bb.1:                                # %bb6
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB4_6
.LBB4_2:                                # %bb8
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	callq	printf
.LBB4_3:                                # %bb13
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	cmpq	$0, %rax
	je	.LBB4_5
# %bb.4:                                # %bb16
                                        #   in Loop: Header=BB4_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	3153621217108028480 7 0 0 displayList
	jmp	.LBB4_3
.LBB4_5:                                # %bb24
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 9 0 0 displayList
	callq	printf
.LBB4_6:                                # %bb26
	.pseudoprobe	3153621217108028480 11 0 0 displayList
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
	.pseudoprobe	2513028884163909665 1 0 0 insertAtEnd
	movq	%rax, 48(%rsp)
.LBB5_1:                                # %bb10
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	2513028884163909665 3 0 0 insertAtEnd
	cmpq	$0, %rax
	je	.LBB5_3
# %bb.2:                                # %bb15
                                        #   in Loop: Header=BB5_1 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	2513028884163909665 4 0 0 insertAtEnd
	jmp	.LBB5_1
.LBB5_3:                                # %bb19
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	56(%rsp), %rax
	.pseudoprobe	9760163803766093097 1 0 0 insertBefore
	movq	%rax, 40(%rsp)
.LBB6_1:                                # %bb8
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	9760163803766093097 2 0 0 insertBefore
	cmpq	$0, %rax
	je	.LBB6_5
# %bb.2:                                # %bb13
                                        #   in Loop: Header=BB6_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	movl	68(%rsp), %ecx
	.pseudoprobe	9760163803766093097 3 0 0 insertBefore
	cmpl	%ecx, %eax
	jne	.LBB6_4
# %bb.3:                                # %bb21
	.pseudoprobe	9760163803766093097 4 0 0 insertBefore
	jmp	.LBB6_6
.LBB6_4:                                # %bb22
                                        #   in Loop: Header=BB6_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	9760163803766093097 5 0 0 insertBefore
	jmp	.LBB6_1
.LBB6_5:                                # %.loopexit
.LBB6_6:                                # %bb26
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	9760163803766093097 7 0 0 insertBefore
	cmpq	$0, %rax
	jne	.LBB6_8
# %bb.7:                                # %bb31
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9760163803766093097 8 0 0 insertBefore
	jmp	.LBB6_9
.LBB6_8:                                # %bb34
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
	.pseudoprobe	9760163803766093097 10 0 0 insertBefore
	movq	%rcx, 8(%rax)
.LBB6_9:                                # %bb47
	.pseudoprobe	9760163803766093097 12 0 0 insertBefore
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	17424019656319269924 1 0 0 insertAtPosition
	movl	$1, 36(%rsp)
.LBB7_1:                                # %bb9
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %ecx
	movl	68(%rsp), %edx
	subl	$1, %edx
	.pseudoprobe	17424019656319269924 2 0 0 insertAtPosition
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 35(%rsp)                   # 1-byte Spill
	jg	.LBB7_3
# %bb.2:                                # %bb14
                                        #   in Loop: Header=BB7_1 Depth=1
	cmpq	$0, 40(%rsp)
	setne	%al
	.pseudoprobe	17424019656319269924 3 0 0 insertAtPosition
	movb	%al, 35(%rsp)                   # 1-byte Spill
.LBB7_3:                                # %bb17
                                        #   in Loop: Header=BB7_1 Depth=1
	movb	35(%rsp), %al                   # 1-byte Reload
	.pseudoprobe	17424019656319269924 4 0 0 insertAtPosition
	testb	$1, %al
	jne	.LBB7_4
	jmp	.LBB7_6
.LBB7_4:                                # %bb19
                                        #   in Loop: Header=BB7_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	17424019656319269924 5 0 0 insertAtPosition
	movq	%rax, 40(%rsp)
# %bb.5:                                # %bb23
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	.pseudoprobe	17424019656319269924 6 0 0 insertAtPosition
	jmp	.LBB7_1
.LBB7_6:                                # %bb26
	movq	40(%rsp), %rax
	.pseudoprobe	17424019656319269924 7 0 0 insertAtPosition
	cmpq	$0, %rax
	jne	.LBB7_8
# %bb.7:                                # %bb29
	movl	36(%rsp), %edx
	subl	$1, %edx
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
	.pseudoprobe	17424019656319269924 8 0 0 insertAtPosition
	jmp	.LBB7_9
.LBB7_8:                                # %bb33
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
	.pseudoprobe	17424019656319269924 10 0 0 insertAtPosition
	movq	%rcx, 8(%rax)
.LBB7_9:                                # %bb46
	.pseudoprobe	17424019656319269924 12 0 0 insertAtPosition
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movq	56(%rsp), %rax
	.pseudoprobe	8137270386883048695 1 0 0 deleteNode
	movq	%rax, 40(%rsp)
.LBB8_1:                                # %bb6
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	8137270386883048695 2 0 0 deleteNode
	cmpq	$0, %rax
	je	.LBB8_5
# %bb.2:                                # %bb11
                                        #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	movl	68(%rsp), %ecx
	.pseudoprobe	8137270386883048695 3 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB8_4
# %bb.3:                                # %bb19
	.pseudoprobe	8137270386883048695 4 0 0 deleteNode
	jmp	.LBB8_6
.LBB8_4:                                # %bb20
                                        #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	8137270386883048695 5 0 0 deleteNode
	jmp	.LBB8_1
.LBB8_5:                                # %.loopexit
.LBB8_6:                                # %bb24
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	8137270386883048695 7 0 0 deleteNode
	cmpq	$0, %rax
	jne	.LBB8_8
# %bb.7:                                # %bb29
	movl	68(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	8137270386883048695 8 0 0 deleteNode
	jmp	.LBB8_9
.LBB8_8:                                # %bb32
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	.pseudoprobe	8137270386883048695 10 0 0 deleteNode
	callq	free
.LBB8_9:                                # %bb42
	.pseudoprobe	8137270386883048695 12 0 0 deleteNode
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
# %bb.0:                                # %bb
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, 24(%rsp)
	movq	$0, 16(%rsp)
	movq	24(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	12376634699913665613 1 0 0 reverse
	movq	%rax, 8(%rsp)
.LBB9_1:                                # %bb7
                                        # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax
	.pseudoprobe	12376634699913665613 2 0 0 reverse
	cmpq	$0, %rax
	je	.LBB9_3
# %bb.2:                                # %bb10
                                        #   in Loop: Header=BB9_1 Depth=1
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
	.pseudoprobe	12376634699913665613 3 0 0 reverse
	jmp	.LBB9_1
.LBB9_3:                                # %bb19
	movq	16(%rsp), %rcx
	movq	24(%rsp), %rax
	movq	%rcx, 8(%rax)
	.pseudoprobe	12376634699913665613 4 0 0 reverse
	.seh_startepilogue
	addq	$32, %rsp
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
# %bb.0:                                # %bb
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
# %bb.0:                                # %bb
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_5tgmxqvn\\opt.s" # Object name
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
