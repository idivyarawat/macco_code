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
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %r13
	movl	$0, (%rax)
	movq	$0, 8(%rax)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	cmpl	$0, 44(%rsp)
	jle	.LBB0_5
# %bb.1:                                # %.preheader3
	movl	$1, %esi
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	40(%rsp), %r14
	.p2align	4
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	40(%rsp), %ebp
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	movq	%r13, %rdx
	.p2align	4
.LBB0_3:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB0_3
# %bb.4:                                #   in Loop: Header=BB0_2 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	cmpl	44(%rsp), %esi
	leal	1(%rsi), %eax
	movl	%eax, %esi
	jl	.LBB0_2
.LBB0_5:
	leaq	.Lstr(%rip), %rbp
	leaq	.Lstr.1(%rip), %r14
	leaq	.Lstr.2(%rip), %r12
	leaq	.Lstr.3(%rip), %rbx
	leaq	.Lstr.4(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %r15
	jmp	.LBB0_6
.LBB0_38:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	.p2align	4
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_36 Depth 2
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_17 Depth 2
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_11 Depth 2
	movq	%rbp, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	puts
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %eax
	decl	%eax
	cmpl	$6, %eax
	ja	.LBB0_38
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	movq	8(%r13), %rsi
	testq	%rsi, %rsi
	je	.LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	.p2align	4
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rsi), %edx
	movq	%r15, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	jmp	.LBB0_6
.LBB0_29:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	%r13, %rcx
	.p2align	4
.LBB0_30:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_40
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=2
	cmpl	%edx, (%rcx)
	jne	.LBB0_30
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	movq	8(%rcx), %rdx
	movq	%rdx, 8(%rax)
	callq	free
	jmp	.LBB0_6
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	movq	%r12, %rbx
	movq	%r14, %r12
	movq	%rbp, %r14
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %edx
	movl	40(%rsp), %esi
	movq	%r13, %rbp
	.p2align	4
.LBB0_17:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rbp, %rdi
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	je	.LBB0_20
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=2
	cmpl	%edx, (%rbp)
	jne	.LBB0_17
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%rbp, 8(%rax)
	movq	%rax, 8(%rdi)
	jmp	.LBB0_21
.LBB0_22:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %eax
	xorl	%edx, %edx
	movq	%r13, %rsi
	cmpl	$2, %eax
	jl	.LBB0_26
# %bb.23:                               # %.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	xorl	%edx, %edx
	movq	%r13, %rsi
	.p2align	4
.LBB0_24:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	8(%rsi), %rsi
	leal	2(%rdx), %ecx
	incl	%edx
	cmpl	%eax, %ecx
	jge	.LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	testq	%rsi, %rsi
	jne	.LBB0_24
.LBB0_26:                               #   in Loop: Header=BB0_6 Depth=1
	testq	%rsi, %rsi
	je	.LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_6 Depth=1
	movl	40(%rsp), %edi
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	leaq	.Lstr.4(%rip), %rdi
	movq	8(%rsi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rsi)
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	jmp	.LBB0_6
.LBB0_13:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %esi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%r13, %rdx
	.p2align	4
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	jmp	.LBB0_6
.LBB0_33:                               #   in Loop: Header=BB0_6 Depth=1
	movq	8(%r13), %rax
	testq	%rax, %rax
	je	.LBB0_34
# %bb.35:                               # %.preheader1
                                        #   in Loop: Header=BB0_6 Depth=1
	xorl	%edx, %edx
	.p2align	4
.LBB0_36:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rax, %rcx
	movq	8(%rax), %rax
	movq	%rdx, 8(%rcx)
	movq	%rcx, %rdx
	testq	%rax, %rax
	jne	.LBB0_36
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	movq	%rcx, 8(%r13)
	jmp	.LBB0_6
.LBB0_40:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_6
.LBB0_20:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_21:                               #   in Loop: Header=BB0_6 Depth=1
	movq	%r14, %rbp
	movq	%r12, %r14
	movq	%rbx, %r12
	leaq	.Lstr.3(%rip), %rbx
	leaq	.Lstr.4(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	jmp	.LBB0_6
.LBB0_27:                               #   in Loop: Header=BB0_6 Depth=1
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	jmp	.LBB0_6
.LBB0_9:                                #   in Loop: Header=BB0_6 Depth=1
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	jmp	.LBB0_6
.LBB0_34:                               #   in Loop: Header=BB0_6 Depth=1
	xorl	%ecx, %ecx
	movq	%rcx, 8(%r13)
	jmp	.LBB0_6
.LBB0_39:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
	.long	.LBB0_16-.LJTI0_0
	.long	.LBB0_22-.LJTI0_0
	.long	.LBB0_29-.LJTI0_0
	.long	.LBB0_33-.LJTI0_0
	.long	.LBB0_39-.LJTI0_0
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
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	cmpl	$0, 32(%rsp)
	jle	.LBB1_5
# %bb.1:                                # %.preheader
	movl	$1, %r15d
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	36(%rsp), %r14
	.p2align	4
.LBB1_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_3 Depth 2
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	36(%rsp), %ebp
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB1_3:                                #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB1_3
# %bb.4:                                #   in Loop: Header=BB1_2 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	cmpl	32(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jl	.LBB1_2
.LBB1_5:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	8(%rcx), %rdi
	testq	%rdi, %rdi
	je	.LBB4_4
# %bb.1:
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdi), %edx
	movq	%rsi, %rcx
	callq	printf
	movq	8(%rdi), %rdi
	testq	%rdi, %rdi
	jne	.LBB4_2
# %bb.3:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB4_4:
	leaq	.Lstr.9(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %edi
	movq	%rcx, %rsi
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	.p2align	4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB5_1
# %bb.2:
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, %esi
	movq	%rcx, %rdi
	.p2align	4
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rbx
	movq	8(%rdi), %rdi
	testq	%rdi, %rdi
	je	.LBB6_4
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	cmpl	%r8d, (%rdi)
	jne	.LBB6_1
# %bb.3:
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%rdi, 8(%rax)
	movq	%rax, 8(%rbx)
	jmp	.LBB6_5
.LBB6_4:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r8d, %edx
	callq	printf
.LBB6_5:
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %edi
	movq	%rcx, %rsi
	cmpl	$2, %r8d
	setl	%al
	testq	%rcx, %rcx
	sete	%cl
	xorl	%edx, %edx
	orb	%al, %cl
	jne	.LBB7_4
# %bb.1:                                # %.preheader
	xorl	%edx, %edx
	.p2align	4
.LBB7_2:                                # =>This Inner Loop Header: Depth=1
	movq	8(%rsi), %rsi
	leal	2(%rdx), %eax
	incl	%edx
	cmpl	%r8d, %eax
	jge	.LBB7_4
# %bb.3:                                #   in Loop: Header=BB7_2 Depth=1
	testq	%rsi, %rsi
	jne	.LBB7_2
.LBB7_4:
	testq	%rsi, %rsi
	je	.LBB7_6
# %bb.5:
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	8(%rsi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rsi)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB7_6:
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	.p2align	4
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	cmpl	%edx, (%rcx)
	jne	.LBB8_1
# %bb.3:
	movq	8(%rcx), %rdx
	movq	%rdx, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	jmp	free                            # TAILCALL
.LBB8_4:
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:
	movq	8(%rcx), %rax
	testq	%rax, %rax
	je	.LBB9_1
# %bb.2:                                # %.preheader
	xorl	%r8d, %r8d
	.p2align	4
.LBB9_3:                                # =>This Inner Loop Header: Depth=1
	movq	%rax, %rdx
	movq	8(%rax), %rax
	movq	%r8, 8(%rdx)
	movq	%rdx, %r8
	testq	%rax, %rax
	jne	.LBB9_3
# %bb.4:
	movq	%rdx, 8(%rcx)
	retq
.LBB9_1:
	xorl	%edx, %edx
	movq	%rdx, 8(%rcx)
	retq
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

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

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
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display list"

.Lstr.1:                                # @str.1
	.asciz	"2.Insert a node at the end of the list"

.Lstr.2:                                # @str.2
	.asciz	"3.Insert a new node before a node"

.Lstr.3:                                # @str.3
	.asciz	"4.Insert at a given position"

.Lstr.4:                                # @str.4
	.asciz	"5.Delete a node"

.Lstr.5:                                # @str.5
	.asciz	"6.Reverse the list"

.Lstr.6:                                # @str.6
	.asciz	"7.Quit\n"

.Lstr.7:                                # @str.7
	.asciz	"Wrong choice\n"

.Lstr.8:                                # @str.8
	.asciz	"List is :"

.Lstr.9:                                # @str.9
	.asciz	"List is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_ty9m9hjs\\base.s" # Object name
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
