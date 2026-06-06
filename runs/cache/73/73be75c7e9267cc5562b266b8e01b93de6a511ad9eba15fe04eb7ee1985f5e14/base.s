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
	xorl	%ecx, %ecx
	callq	createList
	movq	%rax, %rbp
	leaq	.Lstr(%rip), %r14
	leaq	.Lstr.1(%rip), %r12
	leaq	.Lstr.2(%rip), %rdi
	leaq	.Lstr.3(%rip), %r13
	leaq	.Lstr.4(%rip), %r15
	jmp	.LBB0_1
.LBB0_60:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rbp
	movl	%ebx, (%rax)
	movq	%rsi, 8(%rax)
	.p2align	4
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #       Child Loop BB0_57 Depth 3
                                        #       Child Loop BB0_52 Depth 3
                                        #       Child Loop BB0_16 Depth 3
                                        #       Child Loop BB0_11 Depth 3
                                        #     Child Loop BB0_44 Depth 2
                                        #     Child Loop BB0_35 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_7 Depth 2
	leaq	.Lstr.5(%rip), %rbx
.LBB0_2:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_57 Depth 3
                                        #       Child Loop BB0_52 Depth 3
                                        #       Child Loop BB0_16 Depth 3
                                        #       Child Loop BB0_11 Depth 3
	movq	%rbp, %rsi
	movl	$10, %ecx
	callq	putchar
	movq	%r14, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	puts
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	cmpl	$10, %eax
	ja	.LBB0_58
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=2
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_4:                                #   in Loop: Header=BB0_2 Depth=2
	testq	%rsi, %rsi
	jne	.LBB0_6
	jmp	.LBB0_5
.LBB0_55:                               #   in Loop: Header=BB0_2 Depth=2
	movl	$0, %ebp
	testq	%rsi, %rsi
	je	.LBB0_2
# %bb.56:                               # %.preheader9
                                        #   in Loop: Header=BB0_2 Depth=2
	xorl	%eax, %eax
	.p2align	4
.LBB0_57:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movq	%rsi, %rbp
	movq	8(%rsi), %rsi
	movq	%rax, 8(%rbp)
	movq	%rbp, %rax
	testq	%rsi, %rsi
	jne	.LBB0_57
	jmp	.LBB0_2
.LBB0_14:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	testq	%rsi, %rsi
	je	.LBB0_18
# %bb.15:                               # %.preheader1
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	$1, %r8d
	movq	%rsi, %rax
	.p2align	4
.LBB0_16:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	cmpl	%edx, (%rax)
	je	.LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=3
	incl	%r8d
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.LBB0_16
.LBB0_18:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	jmp	.LBB0_13
.LBB0_20:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rbp
	movl	%ebx, (%rax)
	leaq	.Lstr.5(%rip), %rbx
	movq	%rsi, 8(%rax)
	jmp	.LBB0_2
.LBB0_9:                                #   in Loop: Header=BB0_2 Depth=2
	xorl	%edx, %edx
	testq	%rsi, %rsi
	je	.LBB0_12
# %bb.10:                               # %.preheader
                                        #   in Loop: Header=BB0_2 Depth=2
	movq	%rsi, %rax
	.p2align	4
.LBB0_11:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	incl	%edx
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.LBB0_11
.LBB0_12:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
.LBB0_13:                               #   in Loop: Header=BB0_2 Depth=2
	callq	printf
	movq	%rsi, %rbp
	jmp	.LBB0_2
.LBB0_32:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
	movq	%rbp, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	testq	%rsi, %rsi
	jne	.LBB0_33
	jmp	.LBB0_5
.LBB0_49:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	testq	%rsi, %rsi
	je	.LBB0_5
# %bb.50:                               #   in Loop: Header=BB0_2 Depth=2
	movl	40(%rsp), %edx
	movq	%rsi, %rcx
	cmpl	%edx, (%rsi)
	jne	.LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_2 Depth=2
	movq	8(%rsi), %rbp
	movq	%rsi, %rcx
	callq	free
	jmp	.LBB0_2
	.p2align	4
.LBB0_52:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movq	%rcx, %rax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_61
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=3
	cmpl	%edx, (%rcx)
	jne	.LBB0_52
# %bb.54:                               #   in Loop: Header=BB0_2 Depth=2
	movq	8(%rcx), %rdx
	movq	%rdx, 8(%rax)
	callq	free
	movq	%rsi, %rbp
	jmp	.LBB0_2
.LBB0_5:                                #   in Loop: Header=BB0_2 Depth=2
	leaq	.Lstr.14(%rip), %rcx
	callq	puts
	xorl	%ebp, %ebp
	jmp	.LBB0_2
.LBB0_58:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	.Lstr.11(%rip), %rcx
	callq	puts
	movq	%rsi, %rbp
	jmp	.LBB0_2
.LBB0_19:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rbp
	jmp	.LBB0_2
.LBB0_61:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"(%rip), %rcx
	jmp	.LBB0_13
	.p2align	4
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	movl	%ebx, (%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB0_22:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	movq	%rsi, %rbp
	jmp	.LBB0_1
	.p2align	4
.LBB0_41:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	movq	%rbx, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CJ@EPMDJMEA@Enter?5the?5position?5at?5which?5to?5i@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %eax
	movl	40(%rsp), %ebx
	cmpl	$1, %eax
	je	.LBB0_60
# %bb.42:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	$3, %eax
	setl	%cl
	testq	%rsi, %rsi
	sete	%r8b
	movl	$1, %edx
	orb	%cl, %r8b
	movq	%rsi, %rbp
	jne	.LBB0_46
# %bb.43:                               # %.preheader6
                                        #   in Loop: Header=BB0_1 Depth=1
	decl	%eax
	movq	%rsi, %rbp
	.p2align	4
.LBB0_44:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	8(%rbp), %rbp
	incl	%edx
	cmpl	%eax, %edx
	jge	.LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_44 Depth=2
	testq	%rbp, %rbp
	jne	.LBB0_44
.LBB0_46:                               #   in Loop: Header=BB0_1 Depth=1
	testq	%rbp, %rbp
	je	.LBB0_47
# %bb.48:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movl	%ebx, (%rax)
	movq	8(%rbp), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rbp)
	movq	%rsi, %rbp
	jmp	.LBB0_1
	.p2align	4
.LBB0_25:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	movq	%rbx, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	testq	%rsi, %rsi
	je	.LBB0_29
# %bb.26:                               # %.preheader3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %ebp
	movq	%rsi, %rbx
	.p2align	4
.LBB0_27:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	%edx, (%rbx)
	je	.LBB0_31
# %bb.28:                               #   in Loop: Header=BB0_27 Depth=2
	movq	8(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB0_27
.LBB0_29:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	jmp	.LBB0_30
.LBB0_33:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %r13
	movq	%r12, %rdi
	movq	%r14, %r12
	movl	44(%rsp), %edx
	movl	40(%rsp), %ebx
	movq	%rsi, %rbp
	cmpl	(%rsi), %edx
	jne	.LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rbp
	movl	%ebx, (%rax)
	movq	%rsi, 8(%rax)
	jmp	.LBB0_40
	.p2align	4
.LBB0_35:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rbp, %r14
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	je	.LBB0_38
# %bb.36:                               #   in Loop: Header=BB0_35 Depth=2
	cmpl	%edx, (%rbp)
	jne	.LBB0_35
# %bb.37:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movl	%ebx, (%rax)
	movq	%rbp, 8(%rax)
	movq	%rax, 8(%r14)
	jmp	.LBB0_39
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rbx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rbp
	.p2align	4
.LBB0_7:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rbx), %edx
	movq	%rbp, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB0_7
# %bb.8:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
	movq	%rsi, %rbp
	jmp	.LBB0_1
.LBB0_31:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	movq	8(%rbx), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rbx)
	movq	%rsi, %rbp
	jmp	.LBB0_1
.LBB0_47:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
.LBB0_30:                               #   in Loop: Header=BB0_1 Depth=1
	callq	printf
	movq	%rsi, %rbp
	jmp	.LBB0_1
.LBB0_38:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_39:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %rbp
.LBB0_40:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %r14
	movq	%rdi, %r12
	movq	%r13, %rdi
	leaq	.Lstr.3(%rip), %r13
	jmp	.LBB0_1
.LBB0_59:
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
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_14-.LJTI0_0
	.long	.LBB0_20-.LJTI0_0
	.long	.LBB0_21-.LJTI0_0
	.long	.LBB0_25-.LJTI0_0
	.long	.LBB0_32-.LJTI0_0
	.long	.LBB0_41-.LJTI0_0
	.long	.LBB0_49-.LJTI0_0
	.long	.LBB0_55-.LJTI0_0
	.long	.LBB0_59-.LJTI0_0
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
	movq	%rcx, %rdi
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	cmpl	$0, 36(%rsp)
	je	.LBB1_7
# %bb.1:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rsi
	movl	%ebx, (%rax)
	movq	%rdi, 8(%rax)
	cmpl	$2, 36(%rsp)
	jl	.LBB1_6
# %bb.2:                                # %.preheader
	movl	$2, %r15d
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB1_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_4 Depth 2
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	32(%rsp), %ebp
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB1_4:                                #   Parent Loop BB1_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB1_4
# %bb.5:                                #   in Loop: Header=BB1_3 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	cmpl	36(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jl	.LBB1_3
.LBB1_6:
	movq	%rsi, %rdi
.LBB1_7:
	movq	%rdi, %rax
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
	testq	%rcx, %rcx
	je	.LBB4_4
# %bb.1:
	movq	%rcx, %rsi
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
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
	leaq	.Lstr.14(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	xorl	%edx, %edx
	testq	%rcx, %rcx
	je	.LBB5_3
	.p2align	4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	incl	%edx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB5_1
.LBB5_3:
	leaq	"??_C@_0BO@HMAKLODB@Number?5of?5nodes?5in?5list?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB6_4
# %bb.1:                                # %.preheader
	movl	$1, %r8d
	.p2align	4
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	cmpl	%edx, (%rcx)
	je	.LBB6_6
# %bb.3:                                #   in Loop: Header=BB6_2 Depth=1
	incl	%r8d
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB6_2
.LBB6_4:
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_6:
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	nop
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%rdi, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB8_1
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
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.seh_proc insertAfter
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB9_3
	.p2align	4
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	%r8d, (%rcx)
	je	.LBB9_5
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB9_1
.LBB9_3:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r8d, %edx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB9_5:
	movq	%rcx, %rsi
	movl	$16, %ecx
	movl	%edx, %edi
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
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB10_1
# %bb.2:
	movl	%edx, %edi
	movq	%rcx, %rsi
	cmpl	(%rcx), %r8d
	jne	.LBB10_3
# %bb.8:
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	%rsi, 8(%rax)
	movq	%rax, %rsi
	jmp	.LBB10_7
.LBB10_1:
	leaq	.Lstr.14(%rip), %rcx
	callq	puts
	xorl	%esi, %esi
	jmp	.LBB10_7
.LBB10_3:
	movq	%rsi, %rbx
	.p2align	4
.LBB10_4:                               # =>This Inner Loop Header: Depth=1
	movq	%rbx, %r14
	movq	8(%rbx), %rbx
	testq	%rbx, %rbx
	je	.LBB10_9
# %bb.5:                                #   in Loop: Header=BB10_4 Depth=1
	cmpl	%r8d, (%rbx)
	jne	.LBB10_4
# %bb.6:
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	%rbx, 8(%rax)
	movq	%rax, 8(%r14)
	jmp	.LBB10_7
.LBB10_9:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r8d, %edx
	callq	printf
.LBB10_7:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, %edi
	movq	%rcx, %rsi
	cmpl	$1, %r8d
	jne	.LBB11_1
# %bb.9:
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	%rsi, 8(%rax)
	movq	%rax, %rsi
	jmp	.LBB11_8
.LBB11_1:
	cmpl	$3, %r8d
	setl	%al
	testq	%rsi, %rsi
	sete	%cl
	movl	$1, %edx
	orb	%al, %cl
	movq	%rsi, %rbx
	jne	.LBB11_5
# %bb.2:                                # %.preheader
	decl	%r8d
	movq	%rsi, %rbx
	.p2align	4
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rbx), %rbx
	incl	%edx
	cmpl	%r8d, %edx
	jge	.LBB11_5
# %bb.4:                                #   in Loop: Header=BB11_3 Depth=1
	testq	%rbx, %rbx
	jne	.LBB11_3
.LBB11_5:
	testq	%rbx, %rbx
	je	.LBB11_6
# %bb.7:
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	8(%rbx), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rbx)
	jmp	.LBB11_8
.LBB11_6:
	leaq	"??_C@_0CJ@IPDCJOIA@You?5can?5insert?5only?5upto?5?$CFdth?5po@"(%rip), %rcx
	callq	printf
.LBB11_8:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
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
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB12_3
# %bb.1:
	cmpl	%edx, (%rcx)
	jne	.LBB12_4
# %bb.2:
	movq	8(%rcx), %rsi
	jmp	.LBB12_8
.LBB12_3:
	leaq	.Lstr.14(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB12_4:
	movq	%rcx, %rax
	.p2align	4
.LBB12_5:                               # =>This Inner Loop Header: Depth=1
	movq	%rax, %r8
	movq	8(%rax), %rax
	testq	%rax, %rax
	je	.LBB12_11
# %bb.6:                                #   in Loop: Header=BB12_5 Depth=1
	cmpl	%edx, (%rax)
	jne	.LBB12_5
# %bb.7:
	movq	8(%rax), %rdx
	movq	%rdx, 8(%r8)
	movq	%rcx, %rsi
	movq	%rax, %rcx
.LBB12_8:
	callq	free
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB12_11:
	leaq	"??_C@_0BJ@FGBFAGMM@Element?5?$CFd?5not?5in?5list?6?6?$AA@"(%rip), %rax
	movq	%rcx, %rsi
	movq	%rax, %rcx
	callq	printf
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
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
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB13_1
# %bb.2:                                # %.preheader
	xorl	%edx, %edx
	.p2align	4
.LBB13_3:                               # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	movq	8(%rcx), %rcx
	movq	%rdx, 8(%rax)
	movq	%rax, %rdx
	testq	%rcx, %rcx
	jne	.LBB13_3
# %bb.4:
	retq
.LBB13_1:
	xorl	%eax, %eax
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

	.section	.rdata,"dr",discard,"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" # @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@":
	.asciz	"%d not present in the list\n"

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
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display list"

.Lstr.1:                                # @str.1
	.asciz	"2.Count the number of nodes"

.Lstr.2:                                # @str.2
	.asciz	"3.Search for an element"

.Lstr.3:                                # @str.3
	.asciz	"4.Insert in empty list / Insert in beginning of the list"

.Lstr.4:                                # @str.4
	.asciz	"5.Insert a node at the end of the list"

.Lstr.5:                                # @str.5
	.asciz	"6.Insert a node after a specified node"

.Lstr.6:                                # @str.6
	.asciz	"7.Insert a node before a specified node"

.Lstr.7:                                # @str.7
	.asciz	"8.Insert a node at a given position"

.Lstr.8:                                # @str.8
	.asciz	"9.Delete a node"

.Lstr.9:                                # @str.9
	.asciz	"10.Reverse the list"

.Lstr.10:                               # @str.10
	.asciz	"11.Quit\n"

.Lstr.11:                               # @str.11
	.asciz	"Wrong choice"

.Lstr.14:                               # @str.14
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_um6ud94l\\base.s" # Object name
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
