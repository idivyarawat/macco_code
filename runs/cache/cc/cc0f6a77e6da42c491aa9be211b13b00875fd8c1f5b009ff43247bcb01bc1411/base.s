	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap-sort.c"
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
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	leaq	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	testl	%edx, %edx
	jle	.LBB0_3
# %bb.1:                                # %.preheader1
	leaq	52(%rsp), %rsi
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
	movslq	44(%rsp), %rdx
	addq	$4, %rsi
	cmpq	%rdx, %rdi
	jl	.LBB0_2
.LBB0_3:
	leaq	48(%rsp), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	heapSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_6
# %bb.4:                                # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	movslq	44(%rsp), %rax
	incq	%rdi
	cmpq	%rax, %rdi
	jl	.LBB0_5
.LBB0_6:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$248, %rsp
	popq	%rbx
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
	.def	heapSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	heapSort                        # -- Begin function heapSort
	.p2align	4
heapSort:                               # @heapSort
.seh_proc heapSort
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
	.seh_endprologue
	cmpl	$2, %edx
	jl	.LBB3_25
# %bb.1:
	movl	%edx, %r8d
	shrl	%r8d
	movl	%edx, %eax
	jmp	.LBB3_4
	.p2align	4
.LBB3_2:                                #   in Loop: Header=BB3_4 Depth=1
	movl	%r10d, %esi
.LBB3_3:                                #   in Loop: Header=BB3_4 Depth=1
	movslq	%esi, %r10
	movl	%r9d, (%rcx,%r10,4)
	cmpq	$1, %r8
	leaq	-1(%r8), %r8
	jle	.LBB3_16
.LBB3_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_7 Depth 2
	movl	(%rcx,%r8,4), %r9d
	leal	(%r8,%r8), %r11d
	cmpl	%edx, %r11d
	jge	.LBB3_9
# %bb.5:                                # %.preheader2
                                        #   in Loop: Header=BB3_4 Depth=1
	movl	%r8d, %esi
	jmp	.LBB3_7
	.p2align	4
.LBB3_6:                                #   in Loop: Header=BB3_7 Depth=2
	cmpl	%ebx, %edi
	movslq	%esi, %rsi
	cmovgl	%edi, %ebx
	cmovgl	%r11d, %r10d
	movl	%ebx, (%rcx,%rsi,4)
	leal	(%r10,%r10), %r11d
	movl	%r10d, %esi
	cmpl	%edx, %r11d
	jge	.LBB3_10
.LBB3_7:                                #   Parent Loop BB3_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%r11d, %r10d
	orl	$1, %r10d
	movslq	%r11d, %rdi
	movl	(%rcx,%rdi,4), %edi
	movslq	%r10d, %rbx
	movl	(%rcx,%rbx,4), %ebx
	cmpl	%edi, %r9d
	jl	.LBB3_6
# %bb.8:                                #   in Loop: Header=BB3_7 Depth=2
	cmpl	%ebx, %r9d
	jl	.LBB3_6
	jmp	.LBB3_3
	.p2align	4
.LBB3_9:                                #   in Loop: Header=BB3_4 Depth=1
	movl	%r8d, %r10d
.LBB3_10:                               #   in Loop: Header=BB3_4 Depth=1
	cmpl	%edx, %r11d
	jne	.LBB3_2
# %bb.11:                               #   in Loop: Header=BB3_4 Depth=1
	movl	(%rcx,%rax,4), %r11d
	cmpl	%r11d, %r9d
	jge	.LBB3_2
# %bb.12:                               #   in Loop: Header=BB3_4 Depth=1
	movslq	%r10d, %r10
	movl	%r11d, (%rcx,%r10,4)
	movl	%edx, %esi
	jmp	.LBB3_3
	.p2align	4
.LBB3_14:                               #   in Loop: Header=BB3_16 Depth=1
	movl	%r10d, %r11d
.LBB3_15:                               #   in Loop: Header=BB3_16 Depth=1
	movslq	%r11d, %r10
	movl	%r9d, (%rcx,%r10,4)
	movl	%r8d, (%rcx,%rdx,4)
	cmpq	$2, %rdx
	jle	.LBB3_25
.LBB3_16:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_18 Depth 2
	movq	%rax, %rdx
	movl	4(%rcx), %r8d
	movl	(%rcx,%rax,4), %r9d
	movl	%r9d, 4(%rcx)
	decq	%rax
	cmpq	$4, %rdx
	jb	.LBB3_21
# %bb.17:                               # %.preheader
                                        #   in Loop: Header=BB3_16 Depth=1
	movl	$1, %r11d
	movl	$2, %esi
	.p2align	4
.LBB3_18:                               #   Parent Loop BB3_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%esi, %r10d
	orl	$1, %r10d
	movslq	%esi, %rdi
	movl	(%rcx,%rdi,4), %edi
	cmpl	%edi, %r9d
	setl	%bpl
	movslq	%r10d, %rbx
	movl	(%rcx,%rbx,4), %ebx
	cmpl	%ebx, %r9d
	setl	%r14b
	orb	%bpl, %r14b
	cmpb	$1, %r14b
	jne	.LBB3_15
# %bb.19:                               #   in Loop: Header=BB3_18 Depth=2
	cmpl	%ebx, %edi
	cmovgl	%edi, %ebx
	movslq	%r11d, %r11
	cmovgl	%esi, %r10d
	movl	%ebx, (%rcx,%r11,4)
	leal	(%r10,%r10), %esi
	movslq	%esi, %rdi
	movl	%r10d, %r11d
	cmpq	%rdi, %rax
	jg	.LBB3_18
# %bb.20:                               #   in Loop: Header=BB3_16 Depth=1
	movl	%esi, %r11d
	cmpq	%rax, %r11
	jne	.LBB3_14
	jmp	.LBB3_22
	.p2align	4
.LBB3_21:                               #   in Loop: Header=BB3_16 Depth=1
	movl	$2, %r11d
	movl	$1, %r10d
	cmpq	%rax, %r11
	jne	.LBB3_14
.LBB3_22:                               #   in Loop: Header=BB3_16 Depth=1
	movl	(%rcx,%rax,4), %r11d
	cmpl	%r11d, %r9d
	jge	.LBB3_14
# %bb.23:                               #   in Loop: Header=BB3_16 Depth=1
	movslq	%r10d, %r10
	movl	%r11d, (%rcx,%r10,4)
	movl	%eax, %r11d
	jmp	.LBB3_15
.LBB3_25:
	.seh_startepilogue
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_BottomUp;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_BottomUp              # -- Begin function buildHeap_BottomUp
	.p2align	4
buildHeap_BottomUp:                     # @buildHeap_BottomUp
.seh_proc buildHeap_BottomUp
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
	cmpl	$2, %edx
	jl	.LBB4_14
# %bb.1:
	movl	%edx, %eax
	shrl	%eax
	movl	%edx, %r8d
	jmp	.LBB4_4
	.p2align	4
.LBB4_2:                                #   in Loop: Header=BB4_4 Depth=1
	movl	%r10d, %esi
.LBB4_3:                                #   in Loop: Header=BB4_4 Depth=1
	movslq	%esi, %r10
	movl	%r9d, (%rcx,%r10,4)
	cmpq	$1, %rax
	leaq	-1(%rax), %rax
	jle	.LBB4_14
.LBB4_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_7 Depth 2
	movl	(%rcx,%rax,4), %r9d
	leal	(%rax,%rax), %r11d
	cmpl	%edx, %r11d
	jge	.LBB4_9
# %bb.5:                                # %.preheader
                                        #   in Loop: Header=BB4_4 Depth=1
	movl	%eax, %esi
	jmp	.LBB4_7
	.p2align	4
.LBB4_6:                                #   in Loop: Header=BB4_7 Depth=2
	cmpl	%ebx, %edi
	movslq	%esi, %rsi
	cmovgl	%edi, %ebx
	cmovgl	%r11d, %r10d
	movl	%ebx, (%rcx,%rsi,4)
	leal	(%r10,%r10), %r11d
	movl	%r10d, %esi
	cmpl	%edx, %r11d
	jge	.LBB4_10
.LBB4_7:                                #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%r11d, %r10d
	orl	$1, %r10d
	movslq	%r11d, %rdi
	movl	(%rcx,%rdi,4), %edi
	movslq	%r10d, %rbx
	movl	(%rcx,%rbx,4), %ebx
	cmpl	%edi, %r9d
	jl	.LBB4_6
# %bb.8:                                #   in Loop: Header=BB4_7 Depth=2
	cmpl	%ebx, %r9d
	jl	.LBB4_6
	jmp	.LBB4_3
	.p2align	4
.LBB4_9:                                #   in Loop: Header=BB4_4 Depth=1
	movl	%eax, %r10d
.LBB4_10:                               #   in Loop: Header=BB4_4 Depth=1
	cmpl	%edx, %r11d
	jne	.LBB4_2
# %bb.11:                               #   in Loop: Header=BB4_4 Depth=1
	movl	(%rcx,%r8,4), %r11d
	cmpl	%r11d, %r9d
	jge	.LBB4_2
# %bb.12:                               #   in Loop: Header=BB4_4 Depth=1
	movslq	%r10d, %r10
	movl	%r11d, (%rcx,%r10,4)
	movl	%edx, %esi
	jmp	.LBB4_3
.LBB4_14:
	.seh_startepilogue
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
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
	.seh_endprologue
	movl	4(%rcx), %eax
	movslq	(%rdx), %r8
	movl	(%rcx,%r8,4), %r8d
	movl	%r8d, 4(%rcx)
	movslq	(%rdx), %r9
	leal	-1(%r9), %r8d
	movl	%r8d, (%rdx)
	movl	4(%rcx), %edx
	cmpq	$4, %r9
	jl	.LBB5_7
# %bb.1:                                # %.preheader
	movl	$1, %esi
	movl	$2, %r11d
	.p2align	4
.LBB5_2:                                # =>This Inner Loop Header: Depth=1
	movl	%r11d, %r10d
	orl	$1, %r10d
	movslq	%r11d, %rdi
	movl	(%rcx,%rdi,4), %edi
	cmpl	%edi, %edx
	setl	%bpl
	movslq	%r10d, %rbx
	movl	(%rcx,%rbx,4), %ebx
	cmpl	%ebx, %edx
	setl	%r14b
	orb	%bpl, %r14b
	cmpb	$1, %r14b
	jne	.LBB5_9
# %bb.3:                                #   in Loop: Header=BB5_2 Depth=1
	cmpl	%ebx, %edi
	movslq	%esi, %rsi
	cmovgl	%edi, %ebx
	cmovgl	%r11d, %r10d
	movl	%ebx, (%rcx,%rsi,4)
	leal	(%r10,%r10), %r11d
	movl	%r10d, %esi
	cmpl	%r8d, %r11d
	jl	.LBB5_2
# %bb.4:
	cmpl	%r8d, %r11d
	jne	.LBB5_10
	jmp	.LBB5_5
.LBB5_7:
	movl	$2, %r11d
	movl	$1, %r10d
	cmpl	%r8d, %r11d
	jne	.LBB5_10
.LBB5_5:
	movl	-4(%rcx,%r9,4), %r9d
	cmpl	%r9d, %edx
	jge	.LBB5_10
# %bb.6:
	movslq	%r10d, %r10
	movl	%r9d, (%rcx,%r10,4)
	jmp	.LBB5_11
.LBB5_10:
	movl	%r10d, %r8d
	jmp	.LBB5_11
.LBB5_9:
	movl	%esi, %r8d
.LBB5_11:
	movslq	%r8d, %r8
	movl	%edx, (%rcx,%r8,4)
	.seh_startepilogue
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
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
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
	movslq	%edx, %r9
	movl	(%rcx,%r9,4), %eax
	addl	%r9d, %r9d
	cmpl	%r8d, %r9d
	jge	.LBB6_6
	.p2align	4
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movl	%r9d, %r10d
	orl	$1, %r10d
	movslq	%r9d, %r11
	movl	(%rcx,%r11,4), %r11d
	cmpl	%r11d, %eax
	setl	%bl
	movslq	%r10d, %rsi
	movl	(%rcx,%rsi,4), %esi
	cmpl	%esi, %eax
	setl	%dil
	orb	%bl, %dil
	cmpb	$1, %dil
	jne	.LBB6_8
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	cmpl	%esi, %r11d
	movslq	%edx, %rdx
	cmovgl	%r11d, %esi
	cmovgl	%r9d, %r10d
	movl	%esi, (%rcx,%rdx,4)
	leal	(%r10,%r10), %r9d
	movl	%r10d, %edx
	cmpl	%r8d, %r9d
	jl	.LBB6_1
# %bb.3:
	cmpl	%r8d, %r9d
	jne	.LBB6_9
	jmp	.LBB6_4
.LBB6_6:
	movl	%edx, %r10d
	cmpl	%r8d, %r9d
	jne	.LBB6_9
.LBB6_4:
	movslq	%r8d, %rdx
	movl	(%rcx,%rdx,4), %edx
	cmpl	%edx, %eax
	jge	.LBB6_9
# %bb.5:
	movslq	%r10d, %r9
	movl	%edx, (%rcx,%r9,4)
	jmp	.LBB6_10
.LBB6_9:
	movl	%r10d, %r8d
	jmp	.LBB6_10
.LBB6_8:
	movl	%edx, %r8d
.LBB6_10:
	movslq	%r8d, %rdx
	movl	%eax, (%rcx,%rdx,4)
	.seh_startepilogue
	popq	%rbx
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
	.section	.rdata,"dr",discard,"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted array is :"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_gvj3kgbq\\base.s" # Object name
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
