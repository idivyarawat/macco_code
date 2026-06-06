	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"doubly-linked-list.c"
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
	movq	$0, 48(%rsp)
	movq	48(%rsp), %rcx
	callq	createList
	.pseudoprobe	15822663052811949562 1 0 0 main
	movq	%rax, 48(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07IGAEAOGD@9?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	movl	64(%rsp), %eax
	.pseudoprobe	15822663052811949562 3 0 0 main
	cmpl	$9, %eax
	jne	.LBB0_3
# %bb.2:
	.pseudoprobe	15822663052811949562 16 0 0 main
	jmp	.LBB0_23
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	64(%rsp), %eax
	.pseudoprobe	15822663052811949562 17 0 0 main
	movl	%eax, 44(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock13
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 18 0 0 main
	cmpl	$5, %eax
	jl	.LBB0_9
# %bb.5:                                # %NodeBlock11
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 19 0 0 main
	cmpl	$7, %eax
	jl	.LBB0_8
# %bb.6:                                # %NodeBlock9
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 20 0 0 main
	cmpl	$8, %eax
	jl	.LBB0_19
# %bb.7:                                # %LeafBlock7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 21 0 0 main
	cmpl	$8, %eax
	je	.LBB0_20
	jmp	.LBB0_21
.LBB0_8:                                # %NodeBlock5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 22 0 0 main
	cmpl	$6, %eax
	jl	.LBB0_17
	jmp	.LBB0_18
.LBB0_9:                                # %NodeBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 23 0 0 main
	cmpl	$3, %eax
	jl	.LBB0_11
# %bb.10:                               # %NodeBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 24 0 0 main
	cmpl	$4, %eax
	jl	.LBB0_15
	jmp	.LBB0_16
.LBB0_11:                               # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 25 0 0 main
	cmpl	$2, %eax
	jge	.LBB0_14
# %bb.12:                               # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 26 0 0 main
	cmpl	$1, %eax
	jne	.LBB0_21
# %bb.13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 27 0 0 main
	jmp	.LBB0_22
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInEmptyList
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 29 0 0 main
	jmp	.LBB0_22
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 33 0 0 main
	jmp	.LBB0_22
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAtEnd
	.pseudoprobe	15822663052811949562 37 0 0 main
	jmp	.LBB0_22
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	56(%rsp), %r8d
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAfter
	.pseudoprobe	15822663052811949562 41 0 0 main
	jmp	.LBB0_22
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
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
	movq	48(%rsp), %rcx
	callq	insertBefore
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 47 0 0 main
	jmp	.LBB0_22
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	deleteNode
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 53 0 0 main
	jmp	.LBB0_22
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rcx
	callq	reverseList
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 57 0 0 main
	jmp	.LBB0_22
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 59 0 0 main
	callq	printf
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	.pseudoprobe	15822663052811949562 61 0 0 main
	jmp	.LBB0_1
.LBB0_23:
	movl	68(%rsp), %eax
	.pseudoprobe	15822663052811949562 62 0 0 main
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end0:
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
	movq	$0, 56(%rsp)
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
	callq	insertInEmptyList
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
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	callq	printf
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	cmpq	$0, %rax
	je	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	movq	40(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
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
	.def	insertInEmptyList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInEmptyList               # -- Begin function insertInEmptyList
	.p2align	4
insertInEmptyList:                      # @insertInEmptyList
.Lfunc_begin5:
.seh_proc insertInEmptyList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	32(%rsp), %rax
	movq	$0, (%rax)
	movq	32(%rsp), %rax
	movq	$0, 16(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.pseudoprobe	6218662787341196528 1 0 0 insertInEmptyList
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.Lfunc_begin6:
.seh_proc insertInBeginning
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	32(%rsp), %rax
	movq	$0, (%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	32(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, (%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.pseudoprobe	9614157669005614193 1 0 0 insertInBeginning
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.Lfunc_begin7:
.seh_proc insertAtEnd
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	68(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	56(%rsp), %rax
	.pseudoprobe	2513028884163909665 1 0 0 insertAtEnd
	movq	%rax, 40(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	.pseudoprobe	2513028884163909665 3 0 0 insertAtEnd
	cmpq	$0, %rax
	je	.LBB7_3
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	2513028884163909665 4 0 0 insertAtEnd
	jmp	.LBB7_1
.LBB7_3:
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	48(%rsp), %rax
	movq	$0, 16(%rax)
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	.pseudoprobe	2513028884163909665 5 0 0 insertAtEnd
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.Lfunc_begin8:
.seh_proc insertAfter
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	64(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	56(%rsp), %rax
	.pseudoprobe	9431261934422497842 1 0 0 insertAfter
	movq	%rax, 40(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx
	.pseudoprobe	9431261934422497842 3 0 0 insertAfter
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jne	.LBB8_3
	jmp	.LBB8_13
.LBB8_2:                                # %._crit_edge
	.pseudoprobe	9431261934422497842 4 0 0 insertAfter
	jmp	.LBB8_6
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movl	8(%rax), %ecx
	movl	68(%rsp), %edx
	.pseudoprobe	9431261934422497842 5 0 0 insertAfter
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB8_13
	jmp	.LBB8_5
.LBB8_4:
	.pseudoprobe	9431261934422497842 6 0 0 insertAfter
	jmp	.LBB8_6
.LBB8_5:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	9431261934422497842 7 0 0 insertAfter
	jmp	.LBB8_1
.LBB8_6:
	movq	40(%rsp), %rax
	.pseudoprobe	9431261934422497842 8 0 0 insertAfter
	cmpq	$0, %rax
	jne	.LBB8_8
# %bb.7:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9431261934422497842 9 0 0 insertAfter
	jmp	.LBB8_12
.LBB8_8:
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	.pseudoprobe	9431261934422497842 11 0 0 insertAfter
	cmpq	$0, %rax
	jne	.LBB8_10
# %bb.9:                                # %._crit_edge1
	.pseudoprobe	9431261934422497842 12 0 0 insertAfter
	jmp	.LBB8_11
.LBB8_10:
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	.pseudoprobe	9431261934422497842 13 0 0 insertAfter
	movq	%rcx, (%rax)
.LBB8_11:
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	.pseudoprobe	9431261934422497842 14 0 0 insertAfter
	movq	%rcx, 16(%rax)
.LBB8_12:
	.pseudoprobe	9431261934422497842 15 0 0 insertAfter
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB8_13:                               # %loop.exit.guard
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB8_2
	jmp	.LBB8_4
.Lfunc_end8:
	.seh_endproc
                                        # -- End function
	.def	insertBefore;
	.scl	2;
	.type	32;
	.endef
	.globl	insertBefore                    # -- Begin function insertBefore
	.p2align	4
insertBefore:                           # @insertBefore
.Lfunc_begin9:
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
	jne	.LBB9_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	9760163803766093097 2 0 0 insertBefore
	jmp	.LBB9_14
.LBB9_2:
	movq	64(%rsp), %rax
	movl	8(%rax), %eax
	movl	76(%rsp), %ecx
	.pseudoprobe	9760163803766093097 4 0 0 insertBefore
	cmpl	%ecx, %eax
	jne	.LBB9_4
# %bb.3:
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	56(%rsp), %rax
	movq	$0, (%rax)
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rcx
	movq	64(%rsp), %rax
	movq	%rcx, (%rax)
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	.pseudoprobe	9760163803766093097 5 0 0 insertBefore
	jmp	.LBB9_14
.LBB9_4:
	movq	64(%rsp), %rax
	.pseudoprobe	9760163803766093097 7 0 0 insertBefore
	movq	%rax, 48(%rsp)
.LBB9_5:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rcx
	.pseudoprobe	9760163803766093097 8 0 0 insertBefore
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB9_7
	jmp	.LBB9_15
.LBB9_6:                                # %._crit_edge
	.pseudoprobe	9760163803766093097 9 0 0 insertBefore
	jmp	.LBB9_10
.LBB9_7:                                #   in Loop: Header=BB9_5 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %ecx
	movl	76(%rsp), %edx
	.pseudoprobe	9760163803766093097 10 0 0 insertBefore
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB9_15
	jmp	.LBB9_9
.LBB9_8:
	.pseudoprobe	9760163803766093097 11 0 0 insertBefore
	jmp	.LBB9_10
.LBB9_9:                                #   in Loop: Header=BB9_5 Depth=1
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	9760163803766093097 12 0 0 insertBefore
	jmp	.LBB9_5
.LBB9_10:
	movq	48(%rsp), %rax
	.pseudoprobe	9760163803766093097 13 0 0 insertBefore
	cmpq	$0, %rax
	jne	.LBB9_12
# %bb.11:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9760163803766093097 14 0 0 insertBefore
	jmp	.LBB9_13
.LBB9_12:
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	48(%rsp), %rax
	movq	(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, (%rax)
	movq	48(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	(%rax), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	.pseudoprobe	9760163803766093097 16 0 0 insertBefore
	movq	%rcx, (%rax)
.LBB9_13:
	movq	64(%rsp), %rax
	.pseudoprobe	9760163803766093097 18 0 0 insertBefore
	movq	%rax, 80(%rsp)
.LBB9_14:
	movq	80(%rsp), %rax
	.pseudoprobe	9760163803766093097 19 0 0 insertBefore
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.LBB9_15:                               # %loop.exit.guard
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB9_6
	jmp	.LBB9_8
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.Lfunc_begin10:
.seh_proc deleteNode
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 60(%rsp)
	movq	%rcx, 48(%rsp)
	movq	48(%rsp), %rax
	.pseudoprobe	8137270386883048695 1 0 0 deleteNode
	cmpq	$0, %rax
	jne	.LBB10_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	.pseudoprobe	8137270386883048695 2 0 0 deleteNode
	jmp	.LBB10_22
.LBB10_2:
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	.pseudoprobe	8137270386883048695 4 0 0 deleteNode
	cmpq	$0, %rax
	jne	.LBB10_7
# %bb.3:
	movq	48(%rsp), %rax
	movl	8(%rax), %eax
	movl	60(%rsp), %ecx
	.pseudoprobe	8137270386883048695 5 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB10_5
# %bb.4:
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	$0, 48(%rsp)
	movq	40(%rsp), %rcx
	callq	free
	.pseudoprobe	8137270386883048695 6 0 0 deleteNode
	jmp	.LBB10_6
.LBB10_5:
	movl	60(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	.pseudoprobe	8137270386883048695 8 0 0 deleteNode
	callq	printf
.LBB10_6:
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	.pseudoprobe	8137270386883048695 10 0 0 deleteNode
	jmp	.LBB10_22
.LBB10_7:
	movq	48(%rsp), %rax
	movl	8(%rax), %eax
	movl	60(%rsp), %ecx
	.pseudoprobe	8137270386883048695 11 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB10_9
# %bb.8:
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	$0, (%rax)
	movq	40(%rsp), %rcx
	callq	free
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	.pseudoprobe	8137270386883048695 12 0 0 deleteNode
	jmp	.LBB10_22
.LBB10_9:
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	.pseudoprobe	8137270386883048695 14 0 0 deleteNode
	movq	%rax, 40(%rsp)
.LBB10_10:                              # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	.pseudoprobe	8137270386883048695 15 0 0 deleteNode
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jne	.LBB10_12
	jmp	.LBB10_23
.LBB10_11:                              # %._crit_edge
	.pseudoprobe	8137270386883048695 16 0 0 deleteNode
	jmp	.LBB10_15
.LBB10_12:                              #   in Loop: Header=BB10_10 Depth=1
	movq	40(%rsp), %rax
	movl	8(%rax), %ecx
	movl	60(%rsp), %edx
	.pseudoprobe	8137270386883048695 17 0 0 deleteNode
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB10_23
	jmp	.LBB10_14
.LBB10_13:
	.pseudoprobe	8137270386883048695 18 0 0 deleteNode
	jmp	.LBB10_15
.LBB10_14:                              #   in Loop: Header=BB10_10 Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	8137270386883048695 19 0 0 deleteNode
	jmp	.LBB10_10
.LBB10_15:
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	.pseudoprobe	8137270386883048695 20 0 0 deleteNode
	cmpq	$0, %rax
	je	.LBB10_17
# %bb.16:
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	movq	40(%rsp), %rax
	movq	(%rax), %rax
	movq	%rcx, 16(%rax)
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rcx, (%rax)
	movq	40(%rsp), %rcx
	callq	free
	.pseudoprobe	8137270386883048695 21 0 0 deleteNode
	jmp	.LBB10_21
.LBB10_17:
	movq	40(%rsp), %rax
	movl	8(%rax), %eax
	movl	60(%rsp), %ecx
	.pseudoprobe	8137270386883048695 23 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB10_19
# %bb.18:
	movq	40(%rsp), %rax
	movq	(%rax), %rax
	movq	$0, 16(%rax)
	movq	40(%rsp), %rcx
	callq	free
	.pseudoprobe	8137270386883048695 24 0 0 deleteNode
	jmp	.LBB10_20
.LBB10_19:
	movl	60(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	.pseudoprobe	8137270386883048695 26 0 0 deleteNode
	callq	printf
.LBB10_20:
.LBB10_21:
	movq	48(%rsp), %rax
	.pseudoprobe	8137270386883048695 29 0 0 deleteNode
	movq	%rax, 64(%rsp)
.LBB10_22:
	movq	64(%rsp), %rax
	.pseudoprobe	8137270386883048695 30 0 0 deleteNode
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB10_23:                              # %loop.exit.guard
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_11
	jmp	.LBB10_13
.Lfunc_end10:
	.seh_endproc
                                        # -- End function
	.def	reverseList;
	.scl	2;
	.type	32;
	.endef
	.globl	reverseList                     # -- Begin function reverseList
	.p2align	4
reverseList:                            # @reverseList
.Lfunc_begin11:
.seh_proc reverseList
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, 16(%rsp)
	movq	16(%rsp), %rax
	.pseudoprobe	8973317739345246896 1 0 0 reverseList
	cmpq	$0, %rax
	jne	.LBB11_2
# %bb.1:
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	.pseudoprobe	8973317739345246896 2 0 0 reverseList
	jmp	.LBB11_6
.LBB11_2:
	movq	16(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	8(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, (%rsp)
	movq	8(%rsp), %rax
	movq	$0, 16(%rax)
	movq	(%rsp), %rcx
	movq	8(%rsp), %rax
	.pseudoprobe	8973317739345246896 3 0 0 reverseList
	movq	%rcx, (%rax)
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax
	.pseudoprobe	8973317739345246896 4 0 0 reverseList
	cmpq	$0, %rax
	je	.LBB11_5
# %bb.4:                                #   in Loop: Header=BB11_3 Depth=1
	movq	(%rsp), %rax
	movq	16(%rax), %rcx
	movq	(%rsp), %rax
	movq	%rcx, (%rax)
	movq	8(%rsp), %rcx
	movq	(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, (%rsp)
	.pseudoprobe	8973317739345246896 5 0 0 reverseList
	jmp	.LBB11_3
.LBB11_5:
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	movq	16(%rsp), %rax
	.pseudoprobe	8973317739345246896 6 0 0 reverseList
	movq	%rax, 24(%rsp)
.LBB11_6:
	movq	24(%rsp), %rax
	.pseudoprobe	8973317739345246896 7 0 0 reverseList
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
.Lfunc_end11:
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
.Lfunc_begin12:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end12:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin13:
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
.Lfunc_end13:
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
.Lfunc_begin14:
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
.Lfunc_end14:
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
.Lfunc_begin15:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end15:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
	.globl	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" # @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@":
	.asciz	"1.Display List\n"

	.section	.rdata,"dr",discard,"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@"
	.globl	"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@" # @"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@"
"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@":
	.asciz	"2.Insert in empty list\n"

	.section	.rdata,"dr",discard,"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@"
	.globl	"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@" # @"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@"
"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@":
	.asciz	"3.Insert a node in beginning of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@"
	.globl	"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@" # @"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@"
"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@":
	.asciz	"4.Insert a node at the end of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@"
	.globl	"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@" # @"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@"
"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@":
	.asciz	"5.Insert a node after a specified node\n"

	.section	.rdata,"dr",discard,"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@"
	.globl	"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@" # @"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@"
"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@":
	.asciz	"6.Insert a node before a specified node\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@"
	.globl	"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@" # @"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@"
"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@":
	.asciz	"7.Delete a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@"
	.globl	"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@" # @"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@"
"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@":
	.asciz	"8.Reverse the list\n"

	.section	.rdata,"dr",discard,"??_C@_07IGAEAOGD@9?4Quit?6?$AA@"
	.globl	"??_C@_07IGAEAOGD@9?4Quit?6?$AA@" # @"??_C@_07IGAEAOGD@9?4Quit?6?$AA@"
"??_C@_07IGAEAOGD@9?4Quit?6?$AA@":
	.asciz	"9.Quit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
	.globl	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" # @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@":
	.asciz	"Enter the element after which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"
	.globl	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" # @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"
"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@":
	.asciz	"Enter the element before which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
	.globl	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" # @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@":
	.asciz	"Enter the element to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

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

	.section	.rdata,"dr",discard,"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" # @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@":
	.asciz	"%d not present in the list\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_16_vu3_b\\opt.s" # Object name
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
