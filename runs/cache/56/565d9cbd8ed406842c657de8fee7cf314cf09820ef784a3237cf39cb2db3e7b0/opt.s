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
.seh_proc main
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	createList
	movq	%rax, 64(%rsp)                  # 8-byte Spill
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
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
	leaq	84(%rsp), %rdx
	callq	scanf
	cmpl	$9, 84(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_14
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	84(%rsp), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	subl	$7, %eax
	ja	.LBB0_12
# %bb.15:                               #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI0_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	callq	displayList
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	insertInEmptyList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	insertInBeginning
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	insertAtEnd
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	76(%rsp), %r8d
	movl	80(%rsp), %edx
	callq	insertAfter
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	76(%rsp), %r8d
	movl	80(%rsp), %edx
	callq	insertBefore
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	deleteNode
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	callq	reverseList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB0_1
.LBB0_14:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	68(%rsp), %rdx
	callq	scanf
	cmpl	$0, 68(%rsp)
	jne	.LBB1_2
# %bb.1:
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB1_7
.LBB1_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	movl	64(%rsp), %edx
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	insertInEmptyList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	$2, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	68(%rsp), %eax
	jg	.LBB1_6
# %bb.4:                                #   in Loop: Header=BB1_3 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	64(%rsp), %edx
	callq	insertAtEnd
# %bb.5:                                #   in Loop: Header=BB1_3 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_6:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB1_7
.LBB1_7:
	movq	56(%rsp), %rax                  # 8-byte Reload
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 88(%rsp)
	movq	%r8, 80(%rsp)
	movq	%rdx, 72(%rsp)
	leaq	72(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	nop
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
	.text
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	jne	.LBB4_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_6
.LBB4_2:
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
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
	.def	insertInEmptyList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInEmptyList               # -- Begin function insertInEmptyList
	.p2align	4
insertInEmptyList:                      # @insertInEmptyList
.seh_proc insertInEmptyList
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movl	$24, %ecx
	callq	malloc
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	.seh_startepilogue
	addq	$40, %rsp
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
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	$24, %ecx
	callq	malloc
	movl	44(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	%edx, 8(%rax)
	movq	$0, (%rax)
	movq	%rcx, 16(%rax)
	movq	%rax, (%rcx)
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
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movl	$24, %ecx
	callq	malloc
	movl	60(%rsp), %edx                  # 4-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movl	%edx, 8(%rax)
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, 16(%rax)
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	je	.LBB7_3
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB7_1
.LBB7_3:
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 16(%rcx)
	movq	$0, 16(%rax)
	movq	%rcx, (%rax)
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
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%r8d, 72(%rsp)                  # 4-byte Spill
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movl	$24, %ecx
	callq	malloc
	movl	76(%rsp), %edx                  # 4-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movl	%edx, 8(%rax)
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB8_3
# %bb.2:                                # %._crit_edge
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB8_6
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	72(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB8_5
# %bb.4:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB8_6
.LBB8_5:                                #   in Loop: Header=BB8_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB8_1
.LBB8_6:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB8_8
# %bb.7:
	movl	72(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_12
.LBB8_8:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, (%rcx)
	movq	16(%rax), %rdx
	movq	%rdx, 16(%rcx)
	cmpq	$0, 16(%rax)
	jne	.LBB8_10
# %bb.9:                                # %._crit_edge1
	jmp	.LBB8_11
.LBB8_10:
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rcx, (%rax)
.LBB8_11:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rax)
.LBB8_12:
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%r8d, 88(%rsp)                  # 4-byte Spill
	movl	%edx, 92(%rsp)                  # 4-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	jne	.LBB9_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB9_14
.LBB9_2:
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	jne	.LBB9_4
# %bb.3:
	movl	$24, %ecx
	callq	malloc
	movl	92(%rsp), %edx                  # 4-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movl	%edx, 8(%rax)
	movq	$0, (%rax)
	movq	%rcx, 16(%rax)
	movq	%rax, (%rcx)
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB9_14
.LBB9_4:
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB9_5
.LBB9_5:                                # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB9_7
# %bb.6:                                # %._crit_edge
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB9_10
.LBB9_7:                                #   in Loop: Header=BB9_5 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB9_9
# %bb.8:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB9_10
.LBB9_9:                                #   in Loop: Header=BB9_5 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB9_5
.LBB9_10:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB9_12
# %bb.11:
	movl	88(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB9_13
.LBB9_12:
	movl	$24, %ecx
	callq	malloc
	movl	92(%rsp), %edx                  # 4-byte Reload
	movq	%rax, %rcx
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	%edx, 8(%rcx)
	movq	(%rax), %rdx
	movq	%rdx, (%rcx)
	movq	%rax, 16(%rcx)
	movq	(%rax), %rdx
	movq	%rcx, 16(%rdx)
	movq	%rcx, (%rax)
.LBB9_13:
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB9_14
.LBB9_14:
	movq	80(%rsp), %rax                  # 8-byte Reload
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 108(%rsp)                 # 4-byte Spill
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	cmpq	$0, %rcx
	jne	.LBB10_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB10_22
.LBB10_2:
	movq	112(%rsp), %rax                 # 8-byte Reload
	cmpq	$0, 16(%rax)
	jne	.LBB10_7
# %bb.3:
	movq	112(%rsp), %rax                 # 8-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	jne	.LBB10_5
# %bb.4:
	movq	112(%rsp), %rcx                 # 8-byte Reload
	callq	free
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jmp	.LBB10_6
.LBB10_5:
	movl	108(%rsp), %edx                 # 4-byte Reload
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 88(%rsp)                  # 8-byte Spill
.LBB10_6:
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB10_22
.LBB10_7:
	movq	112(%rsp), %rax                 # 8-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	jne	.LBB10_9
# %bb.8:
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	16(%rcx), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	$0, (%rax)
	callq	free
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB10_22
.LBB10_9:
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB10_10
.LBB10_10:                              # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, 16(%rax)
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB10_12
# %bb.11:                               # %._crit_edge
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB10_15
.LBB10_12:                              #   in Loop: Header=BB10_10 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB10_14
# %bb.13:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB10_15
.LBB10_14:                              #   in Loop: Header=BB10_10 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB10_10
.LBB10_15:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, 16(%rax)
	je	.LBB10_17
# %bb.16:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	16(%rcx), %rdx
	movq	(%rcx), %rax
	movq	%rdx, 16(%rax)
	movq	(%rcx), %rdx
	movq	16(%rcx), %rax
	movq	%rdx, (%rax)
	callq	free
	jmp	.LBB10_21
.LBB10_17:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, 8(%rax)
	jne	.LBB10_19
# %bb.18:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rax
	movq	$0, 16(%rax)
	callq	free
	jmp	.LBB10_20
.LBB10_19:
	movl	108(%rsp), %edx                 # 4-byte Reload
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_20:
	jmp	.LBB10_21
.LBB10_21:
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB10_22
.LBB10_22:
	movq	96(%rsp), %rax                  # 8-byte Reload
	.seh_startepilogue
	addq	$120, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	jne	.LBB11_2
# %bb.1:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB11_6
.LBB11_2:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rcx
	movq	$0, 16(%rax)
	movq	%rcx, (%rax)
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	cmpq	$0, %rcx
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	je	.LBB11_5
# %bb.4:                                #   in Loop: Header=BB11_3 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	16(%rax), %rdx
	movq	%rdx, (%rax)
	movq	%rcx, 16(%rax)
	movq	(%rax), %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB11_3
.LBB11_5:
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB11_6:
	movq	40(%rsp), %rax                  # 8-byte Reload
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	addq	$72, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	addq	$72, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_jht7xmly\\opt.s" # Object name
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
