	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-tree-sort.c"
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$448, %rsp                      # imm = 0x1C0
	.seh_stackalloc 448
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	cmpl	$0, 44(%rsp)
	jle	.LBB0_16
# %bb.1:                                # %.preheader6
	leaq	48(%rsp), %rsi
	xorl	%edi, %edi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rbx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	incq	%rdi
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	scanf
	movslq	44(%rsp), %r15
	addq	$4, %rsi
	cmpq	%r15, %rdi
	jl	.LBB0_2
# %bb.3:
	testl	%r15d, %r15d
	jle	.LBB0_16
# %bb.4:
	xorl	%edi, %edi
	xorl	%esi, %esi
	jmp	.LBB0_5
	.p2align	4
.LBB0_10:                               #   in Loop: Header=BB0_5 Depth=1
	movq	%rax, %rsi
.LBB0_14:                               #   in Loop: Header=BB0_5 Depth=1
	incq	%rdi
	cmpq	%r15, %rdi
	je	.LBB0_15
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
	movl	48(%rsp,%rdi,4), %ebx
	testq	%rsi, %rsi
	je	.LBB0_6
# %bb.7:                                # %.preheader4
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	%rsi, %rax
	.p2align	4
.LBB0_8:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rax, %r14
	xorl	%eax, %eax
	cmpl	8(%r14), %ebx
	setge	%al
	shll	$4, %eax
	movq	(%r14,%rax), %rax
	testq	%rax, %rax
	jne	.LBB0_8
	jmp	.LBB0_9
	.p2align	4
.LBB0_6:                                #   in Loop: Header=BB0_5 Depth=1
	xorl	%r14d, %r14d
.LBB0_9:                                #   in Loop: Header=BB0_5 Depth=1
	movl	$24, %ecx
	callq	malloc
	movl	%ebx, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	testq	%r14, %r14
	je	.LBB0_10
# %bb.11:                               #   in Loop: Header=BB0_5 Depth=1
	cmpl	8(%r14), %ebx
	jge	.LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_5 Depth=1
	movq	%rax, (%r14)
	jmp	.LBB0_14
	.p2align	4
.LBB0_13:                               #   in Loop: Header=BB0_5 Depth=1
	movq	%rax, 16(%r14)
	jmp	.LBB0_14
.LBB0_15:
	testq	%rsi, %rsi
	je	.LBB0_16
# %bb.21:
	movl	$-1, top(%rip)
	xorl	%ebx, %ebx
	movl	$-1, %eax
	leaq	stack(%rip), %r14
	leaq	.Lstr.2(%rip), %rdi
	movq	%rsi, %r15
	jmp	.LBB0_22
	.p2align	4
.LBB0_30:                               #   in Loop: Header=BB0_22 Depth=1
	movq	%rdi, %rcx
	callq	puts
	movl	top(%rip), %eax
	movq	(%r15), %r15
.LBB0_22:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_25 Depth 2
	cmpq	$0, (%r15)
	je	.LBB0_23
# %bb.29:                               #   in Loop: Header=BB0_22 Depth=1
	cmpl	$99, %eax
	je	.LBB0_30
# %bb.31:                               #   in Loop: Header=BB0_22 Depth=1
	movslq	%eax, %rcx
	incl	%eax
	movl	%eax, top(%rip)
	movq	%r15, 8(%r14,%rcx,8)
                                        # kill: def $eax killed $eax def $rax
	movq	(%r15), %r15
	jmp	.LBB0_22
.LBB0_23:                               #   in Loop: Header=BB0_22 Depth=1
	cmpq	$0, 16(%r15)
	jne	.LBB0_28
# %bb.24:                               #   in Loop: Header=BB0_22 Depth=1
	movslq	%ebx, %r8
	movslq	%eax, %rcx
	leaq	(%r14,%rcx,8), %rdx
	incq	%rcx
	leaq	(%rsp,%r8,4), %r9
	addq	$48, %r9
	xorl	%r8d, %r8d
	.p2align	4
.LBB0_25:                               #   Parent Loop BB0_22 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	8(%r15), %r10d
	movl	%r10d, (%r9,%r8,4)
	cmpq	%r8, %rcx
	je	.LBB0_17
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	decl	%eax
	movl	%eax, top(%rip)
	movq	(%rdx), %r15
	addq	$-8, %rdx
	incq	%r8
	cmpq	$0, 16(%r15)
	je	.LBB0_25
# %bb.27:                               #   in Loop: Header=BB0_22 Depth=1
	addl	%r8d, %ebx
.LBB0_28:                               #   in Loop: Header=BB0_22 Depth=1
	movl	8(%r15), %ecx
	movslq	%ebx, %rdx
	incl	%ebx
	movl	%ecx, 48(%rsp,%rdx,4)
	movq	16(%r15), %r15
	jmp	.LBB0_22
.LBB0_16:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	xorl	%esi, %esi
.LBB0_17:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_20
# %bb.18:                               # %.preheader
	xorl	%ebx, %ebx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rbx,4), %edx
	movq	%rdi, %rcx
	callq	printf
	incq	%rbx
	movslq	44(%rsp), %rax
	cmpq	%rax, %rbx
	jl	.LBB0_19
.LBB0_20:
	movl	$10, %ecx
	callq	putchar
	movq	%rsi, %rcx
	callq	Destroy
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$448, %rsp                      # imm = 0x1C0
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
	.def	insertNode;
	.scl	2;
	.type	32;
	.endef
	.text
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
	je	.LBB3_1
# %bb.2:                                # %.preheader
	movq	%rsi, %rax
	.p2align	4
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movq	%rax, %rbx
	xorl	%eax, %eax
	cmpl	8(%rbx), %edi
	setge	%al
	shll	$4, %eax
	movq	(%rbx,%rax), %rax
	testq	%rax, %rax
	jne	.LBB3_3
	jmp	.LBB3_4
.LBB3_1:
	xorl	%ebx, %ebx
.LBB3_4:
	movl	$24, %ecx
	callq	malloc
	movl	%edi, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	testq	%rbx, %rbx
	je	.LBB3_5
# %bb.6:
	cmpl	8(%rbx), %edi
	jge	.LBB3_8
# %bb.7:
	movq	%rax, (%rbx)
	jmp	.LBB3_9
.LBB3_5:
	movq	%rax, %rsi
	jmp	.LBB3_9
.LBB3_8:
	movq	%rax, 16(%rbx)
.LBB3_9:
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
	.def	inorder;
	.scl	2;
	.type	32;
	.endef
	.globl	inorder                         # -- Begin function inorder
	.p2align	4
inorder:                                # @inorder
.seh_proc inorder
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
	je	.LBB4_14
# %bb.1:
	movq	%rdx, %rsi
	movq	%rcx, %rbx
	movl	$-1, top(%rip)
	xorl	%ebp, %ebp
	leaq	stack(%rip), %r14
	leaq	.Lstr.2(%rip), %rdi
	jmp	.LBB4_2
	.p2align	4
.LBB4_6:                                #   in Loop: Header=BB4_2 Depth=1
	cmpq	$0, 16(%rbx)
	je	.LBB4_7
.LBB4_10:                               #   in Loop: Header=BB4_2 Depth=1
	movl	8(%rbx), %eax
	movslq	%ebp, %rcx
	incl	%ebp
	movl	%eax, (%rsi,%rcx,4)
	movq	16(%rbx), %rbx
.LBB4_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_4 Depth 2
                                        #     Child Loop BB4_8 Depth 2
	cmpq	$0, (%rbx)
	je	.LBB4_6
# %bb.3:                                #   in Loop: Header=BB4_2 Depth=1
	movl	top(%rip), %eax
	jmp	.LBB4_4
	.p2align	4
.LBB4_11:                               #   in Loop: Header=BB4_4 Depth=2
	movslq	%eax, %rcx
	incl	%eax
	movl	%eax, top(%rip)
	movq	%rbx, 8(%r14,%rcx,8)
                                        # kill: def $eax killed $eax def $rax
	movq	(%rbx), %rbx
	cmpq	$0, (%rbx)
	je	.LBB4_6
.LBB4_4:                                #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	$99, %eax
	jne	.LBB4_11
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=2
	movq	%rdi, %rcx
	callq	puts
	movl	top(%rip), %eax
	movq	(%rbx), %rbx
	cmpq	$0, (%rbx)
	jne	.LBB4_4
	jmp	.LBB4_6
	.p2align	4
.LBB4_7:                                #   in Loop: Header=BB4_2 Depth=1
	movslq	%ebp, %rax
	leaq	(%rsi,%rax,4), %rax
	.p2align	4
.LBB4_8:                                #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	8(%rbx), %ecx
	movl	%ecx, (%rax)
	movslq	top(%rip), %rcx
	cmpq	$-1, %rcx
	je	.LBB4_13
# %bb.9:                                #   in Loop: Header=BB4_8 Depth=2
	leal	-1(%rcx), %edx
	movl	%edx, top(%rip)
	movq	(%r14,%rcx,8), %rbx
	incl	%ebp
	addq	$4, %rax
	cmpq	$0, 16(%rbx)
	je	.LBB4_8
	jmp	.LBB4_10
.LBB4_13:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
.LBB4_14:
	leaq	.Lstr.1(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	Destroy;
	.scl	2;
	.type	32;
	.endef
	.globl	Destroy                         # -- Begin function Destroy
	.p2align	4
Destroy:                                # @Destroy
.seh_proc Destroy
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB5_2
# %bb.1:
	movq	(%rcx), %rax
	movq	%rcx, %rsi
	movq	%rax, %rcx
	callq	Destroy
	movq	16(%rsi), %rcx
	callq	Destroy
	movq	%rsi, %rcx
	callq	free
.LBB5_2:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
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
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
# %bb.0:
	movslq	top(%rip), %rax
	cmpq	$99, %rax
	jne	.LBB7_1
# %bb.2:
	leaq	.Lstr.2(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB7_1:
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	stack(%rip), %rdx
	movq	%rcx, 8(%rdx,%rax,8)
	retq
                                        # -- End function
	.def	initializeStack;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeStack                 # -- Begin function initializeStack
	.p2align	4
initializeStack:                        # @initializeStack
# %bb.0:
	movl	$-1, top(%rip)
	retq
                                        # -- End function
	.def	pop;
	.scl	2;
	.type	32;
	.endef
	.globl	pop                             # -- Begin function pop
	.p2align	4
pop:                                    # @pop
.seh_proc pop
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB9_2
# %bb.1:
	leal	-1(%rax), %ecx
	movl	%ecx, top(%rip)
	leaq	stack(%rip), %rcx
	movq	(%rcx,%rax,8), %rax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB9_2:
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	empty;
	.scl	2;
	.type	32;
	.endef
	.globl	empty                           # -- Begin function empty
	.p2align	4
empty:                                  # @empty
# %bb.0:
	xorl	%eax, %eax
	cmpl	$-1, top(%rip)
	sete	%al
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
	.section	.rdata,"dr",discard,"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter the number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	800

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"\nSorted list is :"

.Lstr.1:                                # @str.1
	.asciz	"Tree is empty"

.Lstr.2:                                # @str.2
	.asciz	"Stack Overflow"

.Lstr.3:                                # @str.3
	.asciz	"Stack Underflow"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_fx07qcbm\\base.s" # Object name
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
