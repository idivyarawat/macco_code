	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"circular-linked-list.c"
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
	movq	%rax, %r14
	leaq	.Lstr(%rip), %r13
	leaq	.Lstr.1(%rip), %rbp
	leaq	.Lstr.2(%rip), %rdi
	leaq	.Lstr.3(%rip), %r15
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	jmp	.LBB0_1
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r12d
	movl	$16, %ecx
	callq	malloc
	movl	%r12d, (%rax)
	movq	8(%r14), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%r14)
	.p2align	4
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_6 Depth 2
	movq	%r13, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	cmpl	$6, %eax
	ja	.LBB0_20
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	testq	%r14, %r14
	je	.LBB0_4
# %bb.5:                                #   in Loop: Header=BB0_1 Depth=1
	movq	8(%r14), %r12
	.p2align	4
.LBB0_6:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r12), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%r12), %r12
	cmpq	8(%r14), %r12
	jne	.LBB0_6
# %bb.7:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_1
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %r15
	movq	%rbp, %rdi
	movq	%r13, %rbp
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movl	44(%rsp), %r13d
	movq	8(%r14), %rax
	movq	%rax, %r12
	.p2align	4
.LBB0_12:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	%edx, (%r12)
	je	.LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	movq	8(%r12), %r12
	cmpq	%rax, %r12
	jne	.LBB0_12
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	cmpq	%rax, %r12
	jne	.LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	%edx, (%r12)
	jne	.LBB0_16
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$16, %ecx
	callq	malloc
	movl	%r13d, (%rax)
	movq	8(%r12), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%r12)
	cmpq	%r14, %r12
	cmoveq	%rax, %r14
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbp, %r13
	movq	%rdi, %rbp
	movq	%r15, %rdi
	leaq	.Lstr.3(%rip), %r15
	jmp	.LBB0_1
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r12d
	movl	$16, %ecx
	callq	malloc
	movl	%r12d, (%rax)
	movq	8(%r14), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%r14)
	movq	%rax, %r14
	jmp	.LBB0_1
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r12d
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %r14
	movl	%r12d, (%rax)
	movq	%rax, 8(%rax)
	jmp	.LBB0_1
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	%r14, %rcx
	callq	deleteNode
	movq	%rax, %r14
	jmp	.LBB0_1
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	xorl	%r14d, %r14d
	jmp	.LBB0_1
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_17
.LBB0_21:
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
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_19-.LJTI0_0
	.long	.LBB0_21-.LJTI0_0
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
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edi
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rsi
	movl	%edi, (%rax)
	movq	%rax, 8(%rax)
	cmpl	$2, 36(%rsp)
	jge	.LBB1_4
# %bb.3:
	movq	%rsi, %rax
	jmp	.LBB1_6
.LBB1_1:
	xorl	%eax, %eax
	jmp	.LBB1_6
.LBB1_4:                                # %.preheader
	movl	$1, %ebp
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB1_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	32(%rsp), %r15d
	movl	$16, %ecx
	callq	malloc
	movl	%r15d, (%rax)
	movq	8(%rsi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rsi)
	incl	%ebp
	movq	%rax, %rsi
	cmpl	36(%rsp), %ebp
	jl	.LBB1_5
.LBB1_6:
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB4_4
# %bb.1:
	movq	%rcx, %rsi
	movq	8(%rcx), %rbx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	cmpq	8(%rsi), %rbx
	jne	.LBB4_2
# %bb.3:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB4_4:
	leaq	.Lstr.9(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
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
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%rax, 8(%rax)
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
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	8(%rdi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdi)
	movq	%rdi, %rax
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
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	8(%rdi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdi)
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
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	8(%rcx), %rax
	movq	%rax, %rbx
	.p2align	4
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	%r8d, (%rbx)
	je	.LBB8_3
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movq	8(%rbx), %rbx
	cmpq	%rax, %rbx
	jne	.LBB8_1
.LBB8_3:
	cmpq	%rax, %rbx
	jne	.LBB8_6
# %bb.4:
	cmpl	%r8d, (%rbx)
	jne	.LBB8_5
.LBB8_6:
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	8(%rbx), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rbx)
	cmpq	%rsi, %rbx
	cmoveq	%rax, %rsi
.LBB8_7:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB8_5:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r8d, %edx
	callq	printf
	jmp	.LBB8_7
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
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB9_1
# %bb.2:
	movq	%rcx, %rsi
	movq	8(%rcx), %rcx
	cmpq	%rsi, %rcx
	jne	.LBB9_5
# %bb.3:
	cmpl	%edx, (%rsi)
	jne	.LBB9_5
# %bb.4:
	movq	%rsi, %rcx
	callq	free
	xorl	%esi, %esi
	jmp	.LBB9_13
.LBB9_5:
	cmpl	%edx, (%rcx)
	jne	.LBB9_6
# %bb.14:
	movq	8(%rcx), %rax
	movq	%rax, 8(%rsi)
	callq	free
	jmp	.LBB9_13
.LBB9_1:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	xorl	%esi, %esi
	jmp	.LBB9_13
.LBB9_6:
	movq	%rcx, %rax
	.p2align	4
.LBB9_7:                                # =>This Inner Loop Header: Depth=1
	movq	%rax, %rdi
	movq	8(%rax), %rax
	cmpq	%rsi, %rax
	je	.LBB9_10
# %bb.8:                                #   in Loop: Header=BB9_7 Depth=1
	cmpl	%edx, (%rax)
	jne	.LBB9_7
# %bb.9:
	movq	8(%rax), %rcx
	movq	%rcx, 8(%rdi)
	movq	%rax, %rcx
	callq	free
	jmp	.LBB9_13
.LBB9_10:
	cmpl	%edx, (%rsi)
	jne	.LBB9_12
# %bb.11:
	movq	%rcx, 8(%rdi)
	movq	%rsi, %rcx
	callq	free
	movq	%rdi, %rsi
	jmp	.LBB9_13
.LBB9_12:
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB9_13:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	.asciz	"2.Insert in  empty list"

.Lstr.2:                                # @str.2
	.asciz	"3.Insert in the beginning"

.Lstr.3:                                # @str.3
	.asciz	"4.Insert at the end"

.Lstr.4:                                # @str.4
	.asciz	"5.Insert after a node"

.Lstr.5:                                # @str.5
	.asciz	"6.Delete a node"

.Lstr.6:                                # @str.6
	.asciz	"7.Quit"

.Lstr.7:                                # @str.7
	.asciz	"Wrong choice"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_mk_7ghf4\\base.s" # Object name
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
