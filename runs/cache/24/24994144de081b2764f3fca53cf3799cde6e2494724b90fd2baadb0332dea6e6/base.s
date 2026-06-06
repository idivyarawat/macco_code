	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"linked-list.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	xorl	%ecx, %ecx
	callq	createList
	movq	%rax, %r13
	leaq	.Lstr(%rip), %r15
	leaq	.Lstr.1(%rip), %rbp
	leaq	.Lstr.2(%rip), %rsi
	leaq	.Lstr.3(%rip), %rdi
	leaq	.Lstr.4(%rip), %r14
	leaq	.Lstr.5(%rip), %rbx
	jmp	.LBB0_1
	.p2align	4
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"(%rip), %rcx
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movl	%r15d, %edx
	callq	printf
	movq	%rbp, %r15
	movq	%rsi, %rbp
	movq	%rdi, %rsi
	movq	%rbx, %rdi
	movq	%r12, %rbx
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	leaq	.Lstr.6(%rip), %r12
	.p2align	4
.LBB0_2:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%r15, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	movq	%rdi, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	cmpl	$8, 36(%rsp)
	je	.LBB0_18
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=2
	movl	$10, %ecx
	callq	putchar
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$6, %eax
	ja	.LBB0_17
# %bb.4:                                #   in Loop: Header=BB0_2 Depth=2
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_5:                                #   in Loop: Header=BB0_2 Depth=2
	movq	%r13, %rcx
	callq	displayList
	jmp	.LBB0_6
.LBB0_8:                                #   in Loop: Header=BB0_2 Depth=2
	movq	%r13, %rcx
	callq	countNodes
	leaq	"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"(%rip), %rcx
	jmp	.LBB0_9
.LBB0_10:                               #   in Loop: Header=BB0_2 Depth=2
	movq	%r13, %rcx
	callq	sum
	leaq	"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"(%rip), %rcx
.LBB0_9:                                #   in Loop: Header=BB0_2 Depth=2
	movl	%eax, %edx
	callq	printf
	jmp	.LBB0_2
.LBB0_17:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	.Lstr.11(%rip), %rcx
	callq	puts
	jmp	.LBB0_2
.LBB0_7:                                #   in Loop: Header=BB0_2 Depth=2
	movq	%r13, %rcx
	callq	displayListR
.LBB0_6:                                #   in Loop: Header=BB0_2 Depth=2
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	jmp	.LBB0_2
.LBB0_15:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edx
	movq	%r13, %rcx
	callq	insertLast
	movq	%rax, %r13
	jmp	.LBB0_2
.LBB0_16:                               #   in Loop: Header=BB0_2 Depth=2
	movq	%r13, %rcx
	callq	delLast
	movq	%rax, %r13
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	jmp	.LBB0_2
	.p2align	4
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, %r12
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	movq	%rbp, %rsi
	movq	%r15, %rbp
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %r15d
	movq	%r13, %rcx
	movl	%r15d, %edx
	callq	search
	testl	%eax, %eax
	je	.LBB0_14
# %bb.12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"(%rip), %rcx
	jmp	.LBB0_13
.LBB0_18:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	.long	.LBB0_5-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_15-.LJTI0_0
	.long	.LBB0_16-.LJTI0_0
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	cmpl	$0, 40(%rsp)
	jle	.LBB1_8
# %bb.1:                                # %.preheader1
	movl	$1, %r15d
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	44(%rsp), %r14
	jmp	.LBB1_2
	.p2align	4
.LBB1_3:                                #   in Loop: Header=BB1_2 Depth=1
	movq	%rax, %rsi
.LBB1_7:                                #   in Loop: Header=BB1_2 Depth=1
	cmpl	40(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jge	.LBB1_8
.LBB1_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_5 Depth 2
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movl	44(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	$0, 8(%rax)
	testq	%rsi, %rsi
	je	.LBB1_3
# %bb.4:                                # %.preheader
                                        #   in Loop: Header=BB1_2 Depth=1
	movq	%rsi, %rdx
	.p2align	4
.LBB1_5:                                #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB1_5
# %bb.6:                                #   in Loop: Header=BB1_2 Depth=1
	movq	%rax, 8(%rcx)
	jmp	.LBB1_7
.LBB1_8:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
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
	movq	%rcx, %rsi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	testq	%rsi, %rsi
	je	.LBB4_3
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB4_2
.LBB4_3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayListR;
	.scl	2;
	.type	32;
	.endef
	.globl	displayListR                    # -- Begin function displayListR
	.p2align	4
displayListR:                           # @displayListR
.seh_proc displayListR
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB5_2
# %bb.1:
	movq	8(%rcx), %rax
	movq	%rcx, %rsi
	movq	%rax, %rcx
	callq	displayListR
	movl	(%rsi), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
.LBB5_2:
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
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
# %bb.0:
	xorl	%eax, %eax
	testq	%rcx, %rcx
	je	.LBB6_3
	.p2align	4
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	movq	8(%rcx), %rcx
	incl	%eax
	testq	%rcx, %rcx
	jne	.LBB6_2
.LBB6_3:
	retq
                                        # -- End function
	.def	sum;
	.scl	2;
	.type	32;
	.endef
	.globl	sum                             # -- Begin function sum
	.p2align	4
sum:                                    # @sum
# %bb.0:
	xorl	%eax, %eax
	testq	%rcx, %rcx
	je	.LBB7_3
	.p2align	4
.LBB7_2:                                # =>This Inner Loop Header: Depth=1
	addl	(%rcx), %eax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB7_2
.LBB7_3:
	retq
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB8_2
	.p2align	4
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	cmpl	%edx, (%rcx)
	je	.LBB8_4
# %bb.6:                                #   in Loop: Header=BB8_3 Depth=1
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB8_3
.LBB8_2:
	xorl	%eax, %eax
	retq
.LBB8_4:
	movl	$1, %eax
	retq
                                        # -- End function
	.def	insertLast;
	.scl	2;
	.type	32;
	.endef
	.globl	insertLast                      # -- Begin function insertLast
	.p2align	4
insertLast:                             # @insertLast
.seh_proc insertLast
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
# %bb.3:
	movq	%rcx, %rsi
	movq	8(%rcx), %rcx
	callq	insertLast
	movq	%rax, 8(%rsi)
	jmp	.LBB9_2
.LBB9_1:
	movl	$16, %ecx
	movl	%edx, %edi
	callq	malloc
	movq	%rax, %rsi
	movl	%edi, (%rax)
	movq	$0, 8(%rax)
.LBB9_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	delLast;
	.scl	2;
	.type	32;
	.endef
	.globl	delLast                         # -- Begin function delLast
	.p2align	4
delLast:                                # @delLast
.seh_proc delLast
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, %rsi
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB10_1
# %bb.3:
	callq	delLast
	movq	%rax, 8(%rsi)
	jmp	.LBB10_2
.LBB10_1:
	movq	%rsi, %rcx
	callq	free
	xorl	%esi, %esi
.LBB10_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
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

	.section	.rdata,"dr",discard,"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"
	.globl	"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@" # @"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"
"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@":
	.asciz	"Number of nodes=%d\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"
	.globl	"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@" # @"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"
"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@":
	.asciz	"Sum of elements = %d\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
	.globl	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" # @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@":
	.asciz	"Enter the element to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"
	.globl	"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@" # @"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"
"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@":
	.asciz	"%d present in list\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"
	.globl	"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@" # @"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"
"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@":
	.asciz	"%d not present in the list\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display List"

.Lstr.1:                                # @str.1
	.asciz	"2.Display List in reverse order"

.Lstr.2:                                # @str.2
	.asciz	"3.Count nodes"

.Lstr.3:                                # @str.3
	.asciz	"4.Sum of elements of the list"

.Lstr.4:                                # @str.4
	.asciz	"5.Search for an element"

.Lstr.5:                                # @str.5
	.asciz	"6.Insert at the end of the list"

.Lstr.6:                                # @str.6
	.asciz	"7.Delete the last node of the list"

.Lstr.7:                                # @str.7
	.asciz	"8.Quit"

.Lstr.8:                                # @str.8
	.asciz	"Last node deleted......"

.Lstr.10:                               # @str.10
	.asciz	"\n"

.Lstr.11:                               # @str.11
	.asciz	"Wrong choice"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_ytvrhxq9\\base.s" # Object name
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
