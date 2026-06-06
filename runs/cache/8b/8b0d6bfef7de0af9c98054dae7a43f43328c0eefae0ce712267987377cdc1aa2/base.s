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
	movq	%rax, %r15
	leaq	.Lstr.6(%rip), %r13
	leaq	.Lstr.7(%rip), %rbp
	leaq	.Lstr.8(%rip), %rsi
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	52(%rsp), %r14
	leaq	.LJTI0_0(%rip), %r12
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	$10, %ecx
	callq	putchar
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	cmpl	$8, %eax
	ja	.LBB0_11
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%r12,%rax,4), %rax
	addq	%r12, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r15, %rcx
	callq	displayList
	jmp	.LBB0_1
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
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
	movl	48(%rsp), %r8d
	movl	44(%rsp), %edx
	movq	%r15, %rcx
	callq	insertAfter
	jmp	.LBB0_1
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	%r15, %rcx
	callq	insertInBeginning
	movq	%rax, %r15
	jmp	.LBB0_1
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	%r15, %rcx
	callq	insertAtEnd
	jmp	.LBB0_1
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r15, %rcx
	callq	reverseList
	movq	%rax, %r15
	jmp	.LBB0_1
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	callq	insertInEmptyList
	movq	%rax, %r15
	jmp	.LBB0_1
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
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
	movl	48(%rsp), %r8d
	movl	44(%rsp), %edx
	movq	%r15, %rcx
	callq	insertBefore
	movq	%rax, %r15
	jmp	.LBB0_1
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	movq	%rbx, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	%r15, %rcx
	callq	deleteNode
	movq	%rax, %r15
	jmp	.LBB0_1
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_12:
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
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_5-.LJTI0_0
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
	.long	.LBB0_12-.LJTI0_0
	.text
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
createList:                             # @createList
.seh_proc createList
# %bb.0:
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
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rsi
	movq	%rsi, %rdx
	callq	scanf
	cmpl	$0, (%rsi)
	je	.LBB1_1
# %bb.3:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	40(%rsp), %rdi
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	scanf
	movl	(%rdi), %edx
	callq	insertInEmptyList
	movq	%rax, %rbx
	movl	$2, %ebp
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %r14
.LBB1_4:                                # =>This Inner Loop Header: Depth=1
	cmpl	44(%rsp), %ebp
	jg	.LBB1_2
# %bb.5:                                #   in Loop: Header=BB1_4 Depth=1
	movq	%r14, %rcx
	callq	printf
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	%rbx, %rcx
	callq	insertAtEnd
	incl	%ebp
	jmp	.LBB1_4
.LBB1_1:
	xorl	%ebx, %ebx
.LBB1_2:
	movq	%rbx, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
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
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfscanf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	je	.LBB4_5
# %bb.1:
	movq	%rcx, %rsi
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	testq	%rsi, %rsi
	je	.LBB4_4
# %bb.3:                                #   in Loop: Header=BB4_2 Depth=1
	movl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	16(%rsi), %rsi
	jmp	.LBB4_2
.LBB4_4:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB4_5:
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
	andq	$0, (%rax)
	andq	$0, 16(%rax)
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
	andq	$0, (%rax)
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
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB7_1
# %bb.2:
	movq	%rax, 16(%rcx)
	andq	$0, 16(%rax)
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
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	testq	%rsi, %rsi
	je	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	cmpl	%edi, 8(%rsi)
	je	.LBB8_5
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	16(%rsi), %rsi
	jmp	.LBB8_1
.LBB8_4:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	jmp	.LBB8_8
.LBB8_5:
	movq	%rsi, (%rax)
	movq	16(%rsi), %rcx
	movq	%rcx, 16(%rax)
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
# %bb.10:
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	andq	$0, (%rax)
	movq	%rsi, 16(%rax)
	movq	%rax, (%rsi)
	movq	%rax, %rsi
	jmp	.LBB9_9
.LBB9_1:
	leaq	.Lstr.13(%rip), %rcx
	callq	puts
	xorl	%esi, %esi
	jmp	.LBB9_9
.LBB9_3:
	movq	%rsi, %rbx
.LBB9_4:                                # =>This Inner Loop Header: Depth=1
	testq	%rbx, %rbx
	je	.LBB9_7
# %bb.5:                                #   in Loop: Header=BB9_4 Depth=1
	cmpl	%r8d, 8(%rbx)
	je	.LBB9_8
# %bb.6:                                #   in Loop: Header=BB9_4 Depth=1
	movq	16(%rbx), %rbx
	jmp	.LBB9_4
.LBB9_7:
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	movl	%r8d, %edx
	callq	printf
	jmp	.LBB9_9
.LBB9_8:
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	movq	(%rbx), %rcx
	movq	%rcx, (%rax)
	movq	%rbx, 16(%rax)
	movq	%rax, 16(%rcx)
	movq	%rax, (%rbx)
.LBB9_9:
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
	je	.LBB10_7
# %bb.1:
	movq	%rcx, %rsi
	movq	16(%rcx), %rdi
	movl	8(%rcx), %eax
	testq	%rdi, %rdi
	je	.LBB10_9
# %bb.2:
	cmpl	%edx, %eax
	jne	.LBB10_4
# %bb.3:
	andq	$0, (%rdi)
	movq	%rsi, %rcx
	callq	free
	movq	%rdi, %rsi
	jmp	.LBB10_15
.LBB10_4:                               # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	movq	16(%rdi), %rdi
	movl	8(%rcx), %eax
	testq	%rdi, %rdi
	je	.LBB10_11
# %bb.5:                                #   in Loop: Header=BB10_4 Depth=1
	cmpl	%edx, %eax
	jne	.LBB10_4
# %bb.6:
	movq	(%rcx), %rax
	movq	%rdi, 16(%rax)
	movq	(%rcx), %rax
	movq	16(%rcx), %rdx
	movq	%rax, (%rdx)
	jmp	.LBB10_13
.LBB10_7:
	leaq	.Lstr.13(%rip), %rcx
	callq	puts
	jmp	.LBB10_8
.LBB10_9:
	cmpl	%edx, %eax
	jne	.LBB10_14
# %bb.10:
	movq	%rsi, %rcx
	callq	free
.LBB10_8:
	xorl	%esi, %esi
	jmp	.LBB10_15
.LBB10_11:
	cmpl	%edx, %eax
	jne	.LBB10_14
# %bb.12:
	movq	(%rcx), %rax
	andq	$0, 16(%rax)
.LBB10_13:
	callq	free
	jmp	.LBB10_15
.LBB10_14:
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_15:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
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
reverseList:                            # @reverseList
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB11_1
# %bb.3:
	movq	%rcx, %rax
	movq	16(%rcx), %rcx
	andq	$0, 16(%rax)
	movq	%rcx, (%rax)
.LBB11_4:                               # =>This Inner Loop Header: Depth=1
	testq	%rcx, %rcx
	je	.LBB11_2
# %bb.5:                                #   in Loop: Header=BB11_4 Depth=1
	movq	16(%rcx), %rdx
	movq	%rdx, (%rcx)
	movq	%rax, 16(%rcx)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	jmp	.LBB11_4
.LBB11_1:
	xorl	%eax, %eax
.LBB11_2:
	retq
                                        # -- End function
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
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
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfprintf
	nop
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
	.def	_vfscanf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfscanf_l
	.globl	_vfscanf_l                      # -- Begin function _vfscanf_l
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfscanf
	nop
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
	.def	__local_stdio_scanf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_scanf_options
	.globl	__local_stdio_scanf_options     # -- Begin function __local_stdio_scanf_options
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
	.byte	0                               # Object name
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
	.addrsig
	.addrsig_sym __local_stdio_printf_options._OptionsStorage
	.addrsig_sym __local_stdio_scanf_options._OptionsStorage
