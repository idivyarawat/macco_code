	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-search-tree-non-recursive-op.c"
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
	xorl	%ebx, %ebx
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rbp
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	36(%rsp), %rdi
	leaq	.LJTI0_0(%rip), %r12
	jmp	.LBB0_1
.LBB0_31:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
.LBB0_32:                               #   in Loop: Header=BB0_1 Depth=1
	callq	printf
	movq	%r14, %rbx
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_51 Depth 2
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_36 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_6 Depth 2
	movq	%rbx, %r14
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
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	printf
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$6, %eax
	ja	.LBB0_1
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%r12,%rax,4), %rax
	addq	%r12, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rcx
	xorl	%edx, %edx
	callq	display
	movq	%r14, %rbx
	jmp	.LBB0_1
.LBB0_45:                               #   in Loop: Header=BB0_1 Depth=1
	testq	%r14, %r14
	je	.LBB0_55
# %bb.46:                               # %.preheader7
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rcx
	.p2align	4
.LBB0_47:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rax
	movq	(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB0_47
# %bb.48:                               #   in Loop: Header=BB0_1 Depth=1
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_32
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %r15d
	testq	%r14, %r14
	je	.LBB0_14
# %bb.15:                               # %.preheader1
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rax
	jmp	.LBB0_16
	.p2align	4
.LBB0_19:                               #   in Loop: Header=BB0_16 Depth=2
	movq	(%rax), %rax
	testq	%rax, %rax
	je	.LBB0_20
.LBB0_16:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rax, %r13
	cmpl	8(%rax), %r15d
	jl	.LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	jle	.LBB0_54
# %bb.18:                               #   in Loop: Header=BB0_16 Depth=2
	leaq	16(%r13), %rax
	jmp	.LBB0_19
.LBB0_24:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edx
	testq	%r14, %r14
	je	.LBB0_31
# %bb.25:                               #   in Loop: Header=BB0_1 Depth=1
	movl	8(%r14), %ecx
	movq	%r14, %r8
	cmpl	%ecx, %edx
	jne	.LBB0_30
# %bb.26:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %r8
	xorl	%eax, %eax
	jmp	.LBB0_27
	.p2align	4
.LBB0_30:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%r8, %rax
	xorl	%r8d, %r8d
	cmpl	%ecx, %edx
	setge	%r8b
	shll	$4, %r8d
	movq	(%rax,%r8), %r8
	testq	%r8, %r8
	je	.LBB0_31
# %bb.29:                               #   in Loop: Header=BB0_30 Depth=2
	movl	8(%r8), %ecx
	cmpl	%ecx, %edx
	jne	.LBB0_30
.LBB0_27:                               #   in Loop: Header=BB0_1 Depth=1
	movq	(%r8), %rbx
	testq	%rbx, %rbx
	je	.LBB0_28
# %bb.33:                               #   in Loop: Header=BB0_1 Depth=1
	movq	16(%r8), %rdx
	testq	%rdx, %rdx
	je	.LBB0_34
# %bb.35:                               # %.preheader3
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%r8, %rcx
	.p2align	4
.LBB0_36:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB0_36
# %bb.37:                               #   in Loop: Header=BB0_1 Depth=1
	movl	8(%rcx), %edx
	movl	%edx, 8(%r8)
	movq	(%rcx), %rbx
	testq	%rbx, %rbx
	jne	.LBB0_40
	jmp	.LBB0_38
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	testq	%r14, %r14
	je	.LBB0_10
# %bb.5:                                # %.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %eax
	movq	%r14, %rcx
	jmp	.LBB0_6
	.p2align	4
.LBB0_9:                                #   in Loop: Header=BB0_6 Depth=2
	movq	(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_10
.LBB0_6:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	8(%rcx), %eax
	jl	.LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	jle	.LBB0_12
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=2
	addq	$16, %rcx
	jmp	.LBB0_9
.LBB0_49:                               #   in Loop: Header=BB0_1 Depth=1
	testq	%r14, %r14
	je	.LBB0_55
# %bb.50:                               # %.preheader8
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rcx
	.p2align	4
.LBB0_51:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rax
	movq	16(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB0_51
# %bb.52:                               #   in Loop: Header=BB0_1 Depth=1
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_32
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.10(%rip), %rcx
	jmp	.LBB0_11
.LBB0_55:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	xorl	%ebx, %ebx
	jmp	.LBB0_1
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	xorl	%r13d, %r13d
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$24, %ecx
	callq	malloc
	movq	%rax, %rbx
	movl	%r15d, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	testq	%r13, %r13
	je	.LBB0_1
# %bb.21:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	8(%r13), %r15d
	jge	.LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, (%r13)
	movq	%r14, %rbx
	jmp	.LBB0_1
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, 16(%r13)
	movq	%r14, %rbx
	jmp	.LBB0_1
.LBB0_54:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"(%rip), %rcx
	movl	%r15d, %edx
	jmp	.LBB0_32
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.9(%rip), %rcx
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	callq	puts
	movq	%r14, %rbx
	jmp	.LBB0_1
.LBB0_28:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r8, %rcx
.LBB0_38:                               #   in Loop: Header=BB0_1 Depth=1
	movq	16(%rcx), %rbx
	testq	%rax, %rax
	jne	.LBB0_40
	jmp	.LBB0_44
.LBB0_34:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r8, %rcx
	testq	%rax, %rax
	je	.LBB0_44
.LBB0_40:                               #   in Loop: Header=BB0_1 Depth=1
	cmpq	(%rax), %rcx
	je	.LBB0_41
# %bb.42:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, 16(%rax)
	jmp	.LBB0_43
.LBB0_41:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, (%rax)
.LBB0_43:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rbx
.LBB0_44:                               #   in Loop: Header=BB0_1 Depth=1
	callq	free
	jmp	.LBB0_1
.LBB0_53:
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
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
	.long	.LBB0_24-.LJTI0_0
	.long	.LBB0_45-.LJTI0_0
	.long	.LBB0_49-.LJTI0_0
	.long	.LBB0_53-.LJTI0_0
	.text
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
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.seh_proc display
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB3_5
# %bb.1:                                # %.preheader1
	movl	%edx, %r14d
	movq	%rcx, %rsi
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	jmp	.LBB3_2
	.p2align	4
.LBB3_4:                                #   in Loop: Header=BB3_2 Depth=1
	movl	8(%rsi), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	(%rsi), %rsi
	movl	%ebp, %r14d
	testq	%rsi, %rsi
	je	.LBB3_5
.LBB3_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_3 Depth 2
	leal	1(%r14), %ebp
	movq	16(%rsi), %rcx
	movl	%ebp, %edx
	callq	display
	movl	$10, %ecx
	callq	putchar
	testl	%r14d, %r14d
	jle	.LBB3_4
	.p2align	4
.LBB3_3:                                #   Parent Loop BB3_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdi, %rcx
	callq	printf
	decl	%r14d
	jne	.LBB3_3
	jmp	.LBB3_4
.LBB3_5:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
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
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB4_6
# %bb.1:                                # %.preheader
	movq	%rcx, %rax
	jmp	.LBB4_2
	.p2align	4
.LBB4_5:                                #   in Loop: Header=BB4_2 Depth=1
	movq	(%rax), %rax
	testq	%rax, %rax
	je	.LBB4_6
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	cmpl	8(%rax), %edx
	jl	.LBB4_5
# %bb.3:                                #   in Loop: Header=BB4_2 Depth=1
	jle	.LBB4_7
# %bb.4:                                #   in Loop: Header=BB4_2 Depth=1
	addq	$16, %rax
	jmp	.LBB4_5
.LBB4_6:
	xorl	%eax, %eax
.LBB4_7:
	retq
                                        # -- End function
	.def	insertNode;
	.scl	2;
	.type	32;
	.endef
	.globl	insertNode                      # -- Begin function insertNode
	.p2align	4
insertNode:                             # @insertNode
.seh_proc insertNode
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
	testq	%rcx, %rcx
	je	.LBB5_1
# %bb.2:                                # %.preheader
	movq	%rsi, %rax
	jmp	.LBB5_3
	.p2align	4
.LBB5_6:                                #   in Loop: Header=BB5_3 Depth=1
	movq	(%rax), %rax
	testq	%rax, %rax
	je	.LBB5_7
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movq	%rax, %rbx
	cmpl	8(%rax), %edi
	jl	.LBB5_6
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	jle	.LBB5_13
# %bb.5:                                #   in Loop: Header=BB5_3 Depth=1
	leaq	16(%rbx), %rax
	jmp	.LBB5_6
.LBB5_1:
	xorl	%ebx, %ebx
.LBB5_7:
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	testq	%rbx, %rbx
	je	.LBB5_8
# %bb.9:
	cmpl	8(%rbx), %edi
	jge	.LBB5_11
# %bb.10:
	movq	%rax, (%rbx)
	jmp	.LBB5_12
.LBB5_8:
	movq	%rax, %rsi
	jmp	.LBB5_12
.LBB5_11:
	movq	%rax, 16(%rbx)
	jmp	.LBB5_12
.LBB5_13:
	leaq	"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
.LBB5_12:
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
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	testq	%rcx, %rcx
	je	.LBB6_8
# %bb.1:
	movl	8(%rsi), %ecx
	cmpl	%ecx, %edx
	jne	.LBB6_5
# %bb.2:
	xorl	%eax, %eax
	movq	%rsi, %r8
	jmp	.LBB6_3
.LBB6_5:
	movq	%rsi, %r8
	.p2align	4
.LBB6_7:                                # =>This Inner Loop Header: Depth=1
	movq	%r8, %rax
	xorl	%r8d, %r8d
	cmpl	%ecx, %edx
	setge	%r8b
	shll	$4, %r8d
	movq	(%rax,%r8), %r8
	testq	%r8, %r8
	je	.LBB6_8
# %bb.6:                                #   in Loop: Header=BB6_7 Depth=1
	movl	8(%r8), %ecx
	cmpl	%ecx, %edx
	jne	.LBB6_7
.LBB6_3:
	movq	(%r8), %rdi
	testq	%rdi, %rdi
	je	.LBB6_4
# %bb.9:
	movq	16(%r8), %rdx
	testq	%rdx, %rdx
	je	.LBB6_10
# %bb.11:                               # %.preheader
	movq	%r8, %rcx
	.p2align	4
.LBB6_12:                               # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB6_12
# %bb.13:
	movl	8(%rcx), %edx
	movl	%edx, 8(%r8)
	movq	(%rcx), %rdi
	testq	%rdi, %rdi
	jne	.LBB6_16
	jmp	.LBB6_14
.LBB6_8:
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB6_21
.LBB6_4:
	movq	%r8, %rcx
.LBB6_14:
	movq	16(%rcx), %rdi
	testq	%rax, %rax
	jne	.LBB6_16
	jmp	.LBB6_20
.LBB6_10:
	movq	%r8, %rcx
	testq	%rax, %rax
	je	.LBB6_20
.LBB6_16:
	cmpq	(%rax), %rcx
	je	.LBB6_17
# %bb.18:
	movq	%rdi, 16(%rax)
	jmp	.LBB6_19
.LBB6_17:
	movq	%rdi, (%rax)
.LBB6_19:
	movq	%rsi, %rdi
.LBB6_20:
	callq	free
	movq	%rdi, %rsi
.LBB6_21:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Min;
	.scl	2;
	.type	32;
	.endef
	.globl	Min                             # -- Begin function Min
	.p2align	4
Min:                                    # @Min
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB7_1
	.p2align	4
.LBB7_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	movq	(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB7_2
# %bb.3:
	retq
.LBB7_1:
	xorl	%eax, %eax
	retq
                                        # -- End function
	.def	Max;
	.scl	2;
	.type	32;
	.endef
	.globl	Max                             # -- Begin function Max
	.p2align	4
Max:                                    # @Max
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB8_1
	.p2align	4
.LBB8_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	movq	16(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB8_2
# %bb.3:
	retq
.LBB8_1:
	xorl	%eax, %eax
	retq
                                        # -- End function
	.def	getnode;
	.scl	2;
	.type	32;
	.endef
	.globl	getnode                         # -- Begin function getnode
	.p2align	4
getnode:                                # @getnode
.seh_proc getnode
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%ecx, %esi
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

	.section	.rdata,"dr",discard,"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"
	.globl	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" # @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"
"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@":
	.asciz	"Enter the key to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"
	.globl	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" # @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"
"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@":
	.asciz	"Enter the key to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"
	.globl	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" # @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"
"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@":
	.asciz	"Enter the key to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" # @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"
"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@":
	.asciz	"Minimum key is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" # @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"
"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@":
	.asciz	"Maximum key is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"
	.globl	"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" # @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"
"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@":
	.asciz	"%d already present in the tree\n"

	.section	.rdata,"dr",discard,"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" # @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@":
	.asciz	"%d not found\n"

	.section	.rdata,"dr",discard,"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
	.globl	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" # @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
"??_C@_04PFOHOKJK@?5?5?5?5?$AA@":
	.asciz	"    "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display Tree"

.Lstr.1:                                # @str.1
	.asciz	"2.Search"

.Lstr.2:                                # @str.2
	.asciz	"3.Insert a new node"

.Lstr.3:                                # @str.3
	.asciz	"4.Delete a node"

.Lstr.4:                                # @str.4
	.asciz	"5.Find minimum"

.Lstr.5:                                # @str.5
	.asciz	"6.Find maximum"

.Lstr.6:                                # @str.6
	.asciz	"7.Quit"

.Lstr.8:                                # @str.8
	.asciz	"Tree is empty"

.Lstr.9:                                # @str.9
	.asciz	"Key found"

.Lstr.10:                               # @str.10
	.asciz	"Key not found"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_zn6ti98u\\base.s" # Object name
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
