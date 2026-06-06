	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap.c"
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
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	movl	$99999, 48(%rsp)                # imm = 0x1869F
	xorl	%esi, %esi
	leaq	.Lstr(%rip), %r14
	leaq	.Lstr.1(%rip), %r15
	leaq	.Lstr.2(%rip), %r13
	leaq	.Lstr.3(%rip), %r12
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rbx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbp
	jmp	.LBB0_2
	.p2align	4
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	movslq	%edx, %rcx
	movl	%eax, 48(%rsp,%rcx,4)
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
                                        #       Child Loop BB0_11 Depth 3
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_16 Depth 2
	movl	%esi, %edi
	leal	1(%rdi), %esi
	jmp	.LBB0_4
	.p2align	4
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=2
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
.LBB0_4:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %eax
	decl	%eax
	cmpl	$3, %eax
	ja	.LBB0_3
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=2
	testl	%edi, %edi
	jne	.LBB0_17
# %bb.7:                                #   in Loop: Header=BB0_4 Depth=2
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	jmp	.LBB0_4
	.p2align	4
.LBB0_8:                                #   in Loop: Header=BB0_4 Depth=2
	testl	%edi, %edi
	je	.LBB0_13
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=2
	movq	%r12, %rbx
	movq	%r13, %r12
	movq	%r15, %r13
	movq	%r14, %r15
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	testl	%edi, %edi
	jle	.LBB0_12
# %bb.10:                               # %.preheader
                                        #   in Loop: Header=BB0_4 Depth=2
	movl	$1, %r14d
	.p2align	4
.LBB0_11:                               #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_4 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	48(%rsp,%r14,4), %edx
	movq	%rbp, %rcx
	callq	printf
	incq	%r14
	cmpq	%r14, %rsi
	jne	.LBB0_11
.LBB0_12:                               #   in Loop: Header=BB0_4 Depth=2
	movl	$10, %ecx
	callq	putchar
	movq	%r15, %r14
	movq	%r13, %r15
	movq	%r12, %r13
	movq	%rbx, %r12
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rbx
	jmp	.LBB0_4
.LBB0_13:                               #   in Loop: Header=BB0_4 Depth=2
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	jmp	.LBB0_4
	.p2align	4
.LBB0_14:                               #   in Loop: Header=BB0_2 Depth=1
	leaq	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %eax
	movslq	%edi, %rcx
	movl	%eax, 52(%rsp,%rcx,4)
	movl	%esi, %ecx
	shrl	$31, %ecx
	addl	%edi, %ecx
	incl	%ecx
	sarl	%ecx
	movslq	%ecx, %rdx
	movl	48(%rsp,%rdx,4), %r8d
	movl	%esi, %edx
	cmpl	%eax, %r8d
	jge	.LBB0_1
# %bb.15:                               # %.preheader1
                                        #   in Loop: Header=BB0_2 Depth=1
	movl	%esi, %r9d
	.p2align	4
.LBB0_16:                               #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%ecx, %edx
	movslq	%r9d, %r9
	movl	%r8d, 48(%rsp,%r9,4)
	shrl	$31, %ecx
	addl	%edx, %ecx
	sarl	%ecx
	movslq	%ecx, %r8
	movl	48(%rsp,%r8,4), %r8d
	movl	%edx, %r9d
	cmpl	%eax, %r8d
	jl	.LBB0_16
	jmp	.LBB0_1
	.p2align	4
.LBB0_17:                               #   in Loop: Header=BB0_2 Depth=1
	movl	52(%rsp), %edx
	movslq	%edi, %rax
	movl	48(%rsp,%rax,4), %eax
	movl	%eax, 52(%rsp)
	leal	-1(%rdi), %esi
	cmpl	$4, %edi
	jl	.LBB0_23
# %bb.18:                               # %.preheader3
                                        #   in Loop: Header=BB0_2 Depth=1
	movl	$1, %r9d
	movl	$2, %ecx
	jmp	.LBB0_20
	.p2align	4
.LBB0_19:                               #   in Loop: Header=BB0_20 Depth=2
	movl	48(%rsp,%r8,4), %r11d
	cmpl	%r11d, %r10d
	movslq	%r9d, %r9
	cmovgl	%r10d, %r11d
	cmovgl	%ecx, %r8d
	movl	%r11d, 48(%rsp,%r9,4)
	leal	(%r8,%r8), %ecx
	movl	%r8d, %r9d
	cmpl	%esi, %ecx
	jge	.LBB0_24
.LBB0_20:                               #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%ecx, %r8d
	orl	$1, %r8d
	movslq	%ecx, %r10
	movl	48(%rsp,%r10,4), %r10d
	movslq	%r8d, %r8
	cmpl	%r10d, %eax
	jl	.LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	cmpl	48(%rsp,%r8,4), %eax
	jl	.LBB0_19
# %bb.22:                               #   in Loop: Header=BB0_2 Depth=1
	movl	%r9d, %ecx
	jmp	.LBB0_29
.LBB0_23:                               #   in Loop: Header=BB0_2 Depth=1
	movl	$2, %ecx
	movl	$1, %r8d
.LBB0_24:                               #   in Loop: Header=BB0_2 Depth=1
	cmpl	%esi, %ecx
	jne	.LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_2 Depth=1
	movslq	%ecx, %r9
	movl	48(%rsp,%r9,4), %r9d
	cmpl	%r9d, %eax
	jge	.LBB0_28
# %bb.26:                               #   in Loop: Header=BB0_2 Depth=1
	movslq	%r8d, %r8
	movl	%r9d, 48(%rsp,%r8,4)
	jmp	.LBB0_29
	.p2align	4
.LBB0_28:                               #   in Loop: Header=BB0_2 Depth=1
	movl	%r8d, %ecx
.LBB0_29:                               #   in Loop: Header=BB0_2 Depth=1
	movslq	%ecx, %rcx
	movl	%eax, 48(%rsp,%rcx,4)
	movl	%edx, 40(%rsp)
	leaq	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_2
.LBB0_30:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$248, %rsp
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
	.long	.LBB0_14-.LJTI0_0
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_30-.LJTI0_0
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
# %bb.0:
	movslq	(%r8), %rax
	leaq	1(%rax), %r9
	movl	%r9d, (%r8)
	movl	%ecx, 4(%rdx,%rax,4)
	movslq	(%r8), %r8
	movl	(%rdx,%r8,4), %eax
	movl	%r8d, %ecx
	shrl	$31, %ecx
	addl	%r8d, %ecx
	sarl	%ecx
	movslq	%ecx, %r9
	movl	(%rdx,%r9,4), %r10d
	cmpl	%eax, %r10d
	jge	.LBB3_1
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	%ecx, %r9d
	movslq	%r8d, %r8
	movl	%r10d, (%rdx,%r8,4)
	shrl	$31, %ecx
	addl	%r9d, %ecx
	sarl	%ecx
	movslq	%ecx, %r8
	movl	(%rdx,%r8,4), %r10d
	movl	%r9d, %r8d
	cmpl	%eax, %r10d
	jl	.LBB3_2
	jmp	.LBB3_3
.LBB3_1:
	movl	%r8d, %r9d
.LBB3_3:
	movslq	%r9d, %rcx
	movl	%eax, (%rdx,%rcx,4)
	retq
                                        # -- End function
	.def	deleteRoot;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRoot                      # -- Begin function deleteRoot
	.p2align	4
deleteRoot:                             # @deleteRoot
.seh_proc deleteRoot
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	.seh_endprologue
	movl	4(%rcx), %eax
	movslq	(%rdx), %r8
	movl	(%rcx,%r8,4), %r8d
	movl	%r8d, 4(%rcx)
	movl	(%rdx), %r8d
	leal	-1(%r8), %r9d
	movl	%r9d, (%rdx)
	movl	4(%rcx), %edx
	cmpl	$4, %r8d
	jl	.LBB4_6
# %bb.1:                                # %.preheader
	movl	$1, %r11d
	movl	$2, %r8d
	jmp	.LBB4_3
	.p2align	4
.LBB4_2:                                #   in Loop: Header=BB4_3 Depth=1
	movl	(%rcx,%r10,4), %edi
	cmpl	%edi, %esi
	movslq	%r11d, %r11
	cmovgl	%esi, %edi
	cmovgl	%r8d, %r10d
	movl	%edi, (%rcx,%r11,4)
	leal	(%r10,%r10), %r8d
	movl	%r10d, %r11d
	cmpl	%r9d, %r8d
	jge	.LBB4_7
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	movl	%r8d, %r10d
	orl	$1, %r10d
	movslq	%r8d, %rsi
	movl	(%rcx,%rsi,4), %esi
	movslq	%r10d, %r10
	cmpl	%esi, %edx
	jl	.LBB4_2
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	cmpl	(%rcx,%r10,4), %edx
	jl	.LBB4_2
# %bb.5:
	movl	%r11d, %r8d
	jmp	.LBB4_12
.LBB4_6:
	movl	$2, %r8d
	movl	$1, %r10d
.LBB4_7:
	cmpl	%r9d, %r8d
	jne	.LBB4_11
# %bb.8:
	movslq	%r8d, %r9
	movl	(%rcx,%r9,4), %r9d
	cmpl	%r9d, %edx
	jge	.LBB4_11
# %bb.9:
	movslq	%r10d, %r10
	movl	%r9d, (%rcx,%r10,4)
	jmp	.LBB4_12
.LBB4_11:
	movl	%r10d, %r8d
.LBB4_12:
	movslq	%r8d, %r8
	movl	%edx, (%rcx,%r8,4)
	.seh_startepilogue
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testl	%edx, %edx
	je	.LBB5_5
# %bb.1:
	movl	%edx, %esi
	movq	%rcx, %rdi
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	testl	%esi, %esi
	jle	.LBB5_4
# %bb.2:
	incl	%esi
	movl	$1, %r14d
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	.p2align	4
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdi,%r14,4), %edx
	movq	%rbx, %rcx
	callq	printf
	incq	%r14
	cmpq	%r14, %rsi
	jne	.LBB5_3
.LBB5_4:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB5_5:
	leaq	.Lstr.6(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	restoreUp;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreUp                       # -- Begin function restoreUp
	.p2align	4
restoreUp:                              # @restoreUp
# %bb.0:
	movslq	%edx, %r9
	movl	(%rcx,%r9,4), %eax
	movl	%r9d, %r8d
	shrl	$31, %r8d
	addl	%r9d, %r8d
	sarl	%r8d
	movslq	%r8d, %r9
	movl	(%rcx,%r9,4), %r10d
	cmpl	%eax, %r10d
	jge	.LBB6_1
	.p2align	4
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	movl	%r8d, %r9d
	movslq	%edx, %rdx
	movl	%r10d, (%rcx,%rdx,4)
	shrl	$31, %r8d
	addl	%r9d, %r8d
	sarl	%r8d
	movslq	%r8d, %rdx
	movl	(%rcx,%rdx,4), %r10d
	movl	%r9d, %edx
	cmpl	%eax, %r10d
	jl	.LBB6_2
	jmp	.LBB6_3
.LBB6_1:
	movl	%edx, %r9d
.LBB6_3:
	movslq	%r9d, %rdx
	movl	%eax, (%rcx,%rdx,4)
	retq
                                        # -- End function
	.def	restoreDown;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreDown                     # -- Begin function restoreDown
	.p2align	4
restoreDown:                            # @restoreDown
.seh_proc restoreDown
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
	movslq	%edx, %r9
	movl	(%rcx,%r9,4), %eax
	addl	%r9d, %r9d
	cmpl	%r8d, %r9d
	jl	.LBB7_6
# %bb.1:
	movl	%edx, %r10d
.LBB7_2:
	cmpl	%r8d, %r9d
	jne	.LBB7_10
# %bb.3:
	movslq	%r9d, %rdx
	movl	(%rcx,%rdx,4), %edx
	cmpl	%edx, %eax
	jge	.LBB7_10
# %bb.4:
	movslq	%r10d, %r8
	movl	%edx, (%rcx,%r8,4)
	jmp	.LBB7_11
	.p2align	4
.LBB7_5:                                #   in Loop: Header=BB7_6 Depth=1
	movl	(%rcx,%r10,4), %esi
	cmpl	%esi, %r11d
	movslq	%edx, %rdx
	cmovgl	%r11d, %esi
	cmovgl	%r9d, %r10d
	movl	%esi, (%rcx,%rdx,4)
	leal	(%r10,%r10), %r9d
	movl	%r10d, %edx
	cmpl	%r8d, %r9d
	jge	.LBB7_2
.LBB7_6:                                # =>This Inner Loop Header: Depth=1
	movl	%r9d, %r10d
	orl	$1, %r10d
	movslq	%r9d, %r11
	movl	(%rcx,%r11,4), %r11d
	movslq	%r10d, %r10
	cmpl	%r11d, %eax
	jl	.LBB7_5
# %bb.7:                                #   in Loop: Header=BB7_6 Depth=1
	cmpl	(%rcx,%r10,4), %eax
	jl	.LBB7_5
# %bb.8:
	movl	%edx, %r9d
	jmp	.LBB7_11
.LBB7_10:
	movl	%r10d, %r9d
.LBB7_11:
	movslq	%r9d, %rdx
	movl	%eax, (%rcx,%rdx,4)
	.seh_startepilogue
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

	.section	.rdata,"dr",discard,"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"
	.globl	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" # @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"
"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@":
	.asciz	"Enter the value to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" # @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"
"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@":
	.asciz	"Maximum value is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Heap size = %d\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Insert"

.Lstr.1:                                # @str.1
	.asciz	"2.Delete root"

.Lstr.2:                                # @str.2
	.asciz	"3.Display"

.Lstr.3:                                # @str.3
	.asciz	"4.Exit"

.Lstr.4:                                # @str.4
	.asciz	"Heap is empty "

.Lstr.5:                                # @str.5
	.asciz	"Wrong choice"

.Lstr.6:                                # @str.6
	.asciz	"Heap is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_56ftf32p\\base.s" # Object name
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
