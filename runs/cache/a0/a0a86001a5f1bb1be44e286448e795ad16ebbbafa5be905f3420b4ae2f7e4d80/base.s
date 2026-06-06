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
	callq	createList
	leaq	.Lstr(%rip), %r13
	leaq	.Lstr.1(%rip), %r12
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	52(%rsp), %r14
	leaq	.LJTI0_0(%rip), %rbp
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %r15
	jmp	.LBB0_1
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r12d
	movl	$24, %ecx
	callq	malloc
	movl	%r12d, 8(%rax)
	leaq	.Lstr.1(%rip), %r12
	movq	$0, (%rax)
	movq	%rsi, 16(%rax)
	movq	%rax, (%rsi)
	.p2align	4
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_38 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_17 Depth 2
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_7 Depth 2
	movq	%rax, %rsi
	movl	$10, %ecx
	callq	putchar
	movq	%r13, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	cmpl	$8, %eax
	ja	.LBB0_39
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	testq	%rsi, %rsi
	je	.LBB0_4
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movq	%rsi, %r12
	.p2align	4
.LBB0_7:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	8(%r12), %edx
	movq	%r15, %rcx
	callq	printf
	movq	16(%r12), %r12
	testq	%r12, %r12
	jne	.LBB0_7
# %bb.8:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_14
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %r13d
	movl	44(%rsp), %r12d
	movl	$24, %ecx
	callq	malloc
	movl	%r12d, 8(%rax)
	testq	%rsi, %rsi
	je	.LBB0_19
# %bb.16:                               # %.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %rcx
	.p2align	4
.LBB0_17:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	%r13d, 8(%rcx)
	je	.LBB0_20
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=2
	movq	16(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB0_17
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r13d, %edx
.LBB0_30:                               #   in Loop: Header=BB0_1 Depth=1
	callq	printf
.LBB0_31:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %rax
	jmp	.LBB0_32
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r12d
	movl	$24, %ecx
	callq	malloc
	movl	%r12d, 8(%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB0_12:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	16(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rax, 16(%rcx)
	movq	$0, 16(%rax)
	movq	%rcx, (%rax)
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %rax
	leaq	.Lstr.1(%rip), %r12
	jmp	.LBB0_1
.LBB0_35:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$0, %eax
	testq	%rsi, %rsi
	je	.LBB0_1
# %bb.36:                               #   in Loop: Header=BB0_1 Depth=1
	movq	16(%rsi), %rcx
	movq	$0, 16(%rsi)
	movq	%rcx, (%rsi)
	movq	%rsi, %rax
	testq	%rcx, %rcx
	je	.LBB0_1
	.p2align	4
.LBB0_38:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rax
	movq	16(%rcx), %rcx
	movq	%rcx, (%rax)
	movq	%rsi, 16(%rax)
	movq	%rax, %rsi
	testq	%rcx, %rcx
	jne	.LBB0_38
	jmp	.LBB0_1
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %esi
	movl	$24, %ecx
	callq	malloc
	movl	%esi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	jmp	.LBB0_1
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	testq	%rsi, %rsi
	je	.LBB0_24
# %bb.25:                               #   in Loop: Header=BB0_1 Depth=1
	movl	48(%rsp), %edx
	movl	44(%rsp), %r13d
	movq	%rsi, %r12
	cmpl	%edx, 8(%rsi)
	jne	.LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$24, %ecx
	callq	malloc
	movl	%r13d, 8(%rax)
	movq	$0, (%rax)
	movq	%rsi, 16(%rax)
	movq	%rax, (%rsi)
.LBB0_32:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr(%rip), %r13
	leaq	.Lstr.1(%rip), %r12
	jmp	.LBB0_1
	.p2align	4
.LBB0_27:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	%edx, 8(%r12)
	je	.LBB0_33
# %bb.28:                               #   in Loop: Header=BB0_27 Depth=2
	movq	16(%r12), %r12
	testq	%r12, %r12
	jne	.LBB0_27
# %bb.29:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	jmp	.LBB0_30
.LBB0_34:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	%rsi, %rcx
	callq	deleteNode
	jmp	.LBB0_1
.LBB0_39:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.9(%rip), %rcx
	jmp	.LBB0_5
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.13(%rip), %rcx
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	callq	puts
	movq	%rsi, %rax
	jmp	.LBB0_1
.LBB0_24:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.13(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
	jmp	.LBB0_1
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rcx, (%rax)
	movq	16(%rcx), %rdx
	movq	%rdx, 16(%rax)
	movq	16(%rcx), %rdx
	testq	%rdx, %rdx
	leaq	.Lstr.1(%rip), %r12
	je	.LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rax, (%rdx)
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rax, 16(%rcx)
	movq	%rsi, %rax
	leaq	.Lstr(%rip), %r13
	jmp	.LBB0_1
.LBB0_33:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$24, %ecx
	callq	malloc
	movl	%r13d, 8(%rax)
	movq	(%r12), %rcx
	movq	%rcx, (%rax)
	movq	%r12, 16(%rax)
	movq	(%r12), %rcx
	movq	%rax, 16(%rcx)
	movq	%rax, (%r12)
	jmp	.LBB0_31
.LBB0_40:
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
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_15-.LJTI0_0
	.long	.LBB0_23-.LJTI0_0
	.long	.LBB0_34-.LJTI0_0
	.long	.LBB0_35-.LJTI0_0
	.long	.LBB0_40-.LJTI0_0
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
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	cmpl	$0, 36(%rsp)
	je	.LBB1_1
# %bb.2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edi
	movl	$24, %ecx
	callq	malloc
	movq	%rax, %rsi
	movl	%edi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	cmpl	$2, 36(%rsp)
	jl	.LBB1_7
# %bb.3:                                # %.preheader
	movl	$2, %r15d
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB1_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_5 Depth 2
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	32(%rsp), %ebp
	movl	$24, %ecx
	callq	malloc
	movl	%ebp, 8(%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB1_5:                                #   Parent Loop BB1_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	16(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB1_5
# %bb.6:                                #   in Loop: Header=BB1_4 Depth=1
	movq	%rax, 16(%rcx)
	movq	$0, 16(%rax)
	movq	%rcx, (%rax)
	cmpl	36(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jl	.LBB1_4
	jmp	.LBB1_7
.LBB1_1:
	xorl	%esi, %esi
.LBB1_7:
	movq	%rsi, %rax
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
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	16(%rsi), %rsi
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
	leaq	.Lstr.13(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, %esi
	movl	$24, %ecx
	callq	malloc
	movl	%esi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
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
	movl	$24, %ecx
	callq	malloc
	movl	%esi, 8(%rax)
	movq	$0, (%rax)
	movq	%rdi, 16(%rax)
	movq	%rax, (%rdi)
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
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	.p2align	4
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB7_1
# %bb.2:
	movq	%rax, 16(%rcx)
	movq	$0, 16(%rax)
	movq	%rcx, (%rax)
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%r8d, %edi
	movl	%edx, %ebx
	movq	%rcx, %rsi
	movl	$24, %ecx
	callq	malloc
	movl	%ebx, 8(%rax)
	testq	%rsi, %rsi
	je	.LBB8_4
	.p2align	4
.LBB8_2:                                # =>This Inner Loop Header: Depth=1
	cmpl	%edi, 8(%rsi)
	je	.LBB8_5
# %bb.3:                                #   in Loop: Header=BB8_2 Depth=1
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB8_2
.LBB8_4:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	jmp	.LBB8_8
.LBB8_5:
	movq	%rsi, (%rax)
	movq	16(%rsi), %rcx
	movq	%rcx, 16(%rax)
	movq	16(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB8_7
# %bb.6:
	movq	%rax, (%rcx)
.LBB8_7:
	movq	%rax, 16(%rsi)
.LBB8_8:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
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
	testq	%rcx, %rcx
	je	.LBB9_1
# %bb.2:
	movl	%edx, %edi
	movq	%rcx, %rsi
	cmpl	%r8d, 8(%rcx)
	jne	.LBB9_3
# %bb.9:
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	movq	$0, (%rax)
	movq	%rsi, 16(%rax)
	movq	%rax, (%rsi)
	movq	%rax, %rsi
	jmp	.LBB9_8
.LBB9_1:
	leaq	.Lstr.13(%rip), %rcx
	callq	puts
	xorl	%esi, %esi
	jmp	.LBB9_8
.LBB9_3:
	movq	%rsi, %rbx
	.p2align	4
.LBB9_4:                                # =>This Inner Loop Header: Depth=1
	cmpl	%r8d, 8(%rbx)
	je	.LBB9_7
# %bb.5:                                #   in Loop: Header=BB9_4 Depth=1
	movq	16(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB9_4
# %bb.6:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r8d, %edx
	callq	printf
	jmp	.LBB9_8
.LBB9_7:
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	movq	(%rbx), %rcx
	movq	%rcx, (%rax)
	movq	%rbx, 16(%rax)
	movq	(%rbx), %rcx
	movq	%rax, 16(%rcx)
	movq	%rax, (%rbx)
.LBB9_8:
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
	je	.LBB10_1
# %bb.2:
	movq	16(%rcx), %rsi
	movl	8(%rcx), %eax
	testq	%rsi, %rsi
	je	.LBB10_3
# %bb.6:
	cmpl	%edx, %eax
	jne	.LBB10_8
# %bb.7:
	movq	$0, (%rsi)
	callq	free
	jmp	.LBB10_17
	.p2align	4
.LBB10_8:                               # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rax
	movq	16(%rsi), %rsi
	movl	8(%rax), %r8d
	testq	%rsi, %rsi
	je	.LBB10_11
# %bb.9:                                #   in Loop: Header=BB10_8 Depth=1
	cmpl	%edx, %r8d
	jne	.LBB10_8
# %bb.10:
	movq	(%rax), %rdx
	movq	%rsi, 16(%rdx)
	movq	(%rax), %rdx
	movq	16(%rax), %r8
	movq	%rdx, (%r8)
	movq	%rcx, %rsi
	jmp	.LBB10_13
.LBB10_1:
	leaq	.Lstr.13(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
	jmp	.LBB10_18
.LBB10_3:
	cmpl	%edx, %eax
	jne	.LBB10_5
# %bb.4:
	callq	free
	xorl	%eax, %eax
	jmp	.LBB10_18
.LBB10_5:
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rax
	movq	%rcx, %rsi
	movq	%rax, %rcx
	jmp	.LBB10_16
.LBB10_11:
	movq	%rcx, %rsi
	cmpl	%edx, %r8d
	jne	.LBB10_15
# %bb.12:
	movq	(%rax), %rcx
	movq	$0, 16(%rcx)
.LBB10_13:
	movq	%rax, %rcx
	callq	free
	jmp	.LBB10_17
.LBB10_15:
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
.LBB10_16:
	callq	printf
.LBB10_17:
	movq	%rsi, %rax
.LBB10_18:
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
	je	.LBB11_1
# %bb.2:
	movq	16(%rcx), %rdx
	movq	$0, 16(%rcx)
	movq	%rdx, (%rcx)
	testq	%rdx, %rdx
	je	.LBB11_3
	.p2align	4
.LBB11_4:                               # =>This Inner Loop Header: Depth=1
	movq	%rdx, %rax
	movq	16(%rdx), %rdx
	movq	%rdx, (%rax)
	movq	%rcx, 16(%rax)
	movq	%rax, %rcx
	testq	%rdx, %rdx
	jne	.LBB11_4
# %bb.5:
	retq
.LBB11_1:
	xorl	%eax, %eax
	retq
.LBB11_3:
	movq	%rcx, %rax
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
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display List"

.Lstr.1:                                # @str.1
	.asciz	"2.Insert in empty list"

.Lstr.2:                                # @str.2
	.asciz	"3.Insert a node in beginning of the list"

.Lstr.3:                                # @str.3
	.asciz	"4.Insert a node at the end of the list"

.Lstr.4:                                # @str.4
	.asciz	"5.Insert a node after a specified node"

.Lstr.5:                                # @str.5
	.asciz	"6.Insert a node before a specified node"

.Lstr.6:                                # @str.6
	.asciz	"7.Delete a node"

.Lstr.7:                                # @str.7
	.asciz	"8.Reverse the list"

.Lstr.8:                                # @str.8
	.asciz	"9.Quit"

.Lstr.9:                                # @str.9
	.asciz	"Wrong choice"

.Lstr.10:                               # @str.10
	.asciz	"List is :"

.Lstr.13:                               # @str.13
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_kpdejeep\\base.s" # Object name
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
