	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"radix-sort.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	cmpl	$0, 32(%rsp)
	jle	.LBB0_7
# %bb.1:                                # %.preheader2
	xorl	%esi, %esi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	36(%rsp), %r14
	jmp	.LBB0_2
	.p2align	4
.LBB0_3:                                #   in Loop: Header=BB0_2 Depth=1
	movq	%rax, start(%rip)
	cmpl	32(%rsp), %esi
	jge	.LBB0_7
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	incl	%esi
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movl	36(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	$0, 8(%rax)
	movq	start(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB0_3
	.p2align	4
.LBB0_4:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB0_4
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	movq	%rax, 8(%rdx)
	cmpl	32(%rsp), %esi
	jl	.LBB0_2
.LBB0_7:
	callq	radixSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movq	start(%rip), %rdi
	testq	%rdi, %rdi
	je	.LBB0_10
# %bb.8:                                # %.preheader
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdi), %edx
	movq	%rsi, %rcx
	callq	printf
	movq	8(%rdi), %rdi
	testq	%rdi, %rdi
	jne	.LBB0_9
.LBB0_10:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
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
	.def	radixSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	radixSort                       # -- Begin function radixSort
	.p2align	4
radixSort:                              # @radixSort
.seh_proc radixSort
# %bb.0:
	subq	$168, %rsp
	.seh_stackalloc 168
	.seh_endprologue
	movq	start(%rip), %rdx
	xorl	%eax, %eax
	movl	$0, %ecx
	testq	%rdx, %rdx
	je	.LBB3_3
# %bb.1:                                # %.preheader6
	xorl	%ecx, %ecx
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdx), %r8d
	cmpl	%ecx, %r8d
	cmovgl	%r8d, %ecx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB3_2
.LBB3_3:
	testl	%ecx, %ecx
	je	.LBB3_6
# %bb.4:                                # %.preheader4
	xorl	%eax, %eax
	movl	$3435973837, %edx               # imm = 0xCCCCCCCD
	.p2align	4
.LBB3_5:                                # =>This Inner Loop Header: Depth=1
	incl	%eax
	movl	%ecx, %r8d
	imulq	%rdx, %r8
	shrq	$35, %r8
	cmpl	$9, %ecx
	movl	%r8d, %ecx
	ja	.LBB3_5
.LBB3_6:
	testl	%eax, %eax
	jle	.LBB3_24
# %bb.7:
	movl	$1, %ecx
	movq	start(%rip), %rdx
	xorps	%xmm0, %xmm0
	jmp	.LBB3_8
	.p2align	4
.LBB3_23:                               #   in Loop: Header=BB3_8 Depth=1
	movq	72(%rsp), %r8
	movq	$0, 8(%r8)
	cmpl	%eax, %ecx
	leal	1(%rcx), %ecx
                                        # kill: def $ecx killed $ecx def $rcx
	je	.LBB3_24
.LBB3_8:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_9 Depth 2
                                        #       Child Loop BB3_11 Depth 3
                                        #     Child Loop BB3_17 Depth 2
                                        #     Child Loop BB3_19 Depth 2
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	jmp	.LBB3_9
	.p2align	4
.LBB3_14:                               #   in Loop: Header=BB3_9 Depth=2
	movq	(%rsp,%r8,8), %r9
	movq	%rdx, 8(%r9)
.LBB3_15:                               #   in Loop: Header=BB3_9 Depth=2
	movq	%rdx, (%rsp,%r8,8)
	movq	8(%rdx), %rdx
.LBB3_9:                                #   Parent Loop BB3_8 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB3_11 Depth 3
	testq	%rdx, %rdx
	je	.LBB3_16
# %bb.10:                               #   in Loop: Header=BB3_9 Depth=2
	movl	(%rdx), %r9d
	movl	%ecx, %r10d
	.p2align	4
.LBB3_11:                               #   Parent Loop BB3_8 Depth=1
                                        #     Parent Loop BB3_9 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	%r9d, %r8d
	movslq	%r9d, %r9
	imulq	$1717986919, %r9, %r9           # imm = 0x66666667
	movq	%r9, %r11
	shrq	$63, %r11
	sarq	$34, %r9
	addl	%r11d, %r9d
	decl	%r10d
	jne	.LBB3_11
# %bb.12:                               #   in Loop: Header=BB3_9 Depth=2
	addl	%r9d, %r9d
	leal	(%r9,%r9,4), %r9d
	subl	%r9d, %r8d
	movslq	%r8d, %r8
	cmpq	$0, 80(%rsp,%r8,8)
	jne	.LBB3_14
# %bb.13:                               #   in Loop: Header=BB3_9 Depth=2
	movq	%rdx, 80(%rsp,%r8,8)
	jmp	.LBB3_15
	.p2align	4
.LBB3_16:                               #   in Loop: Header=BB3_8 Depth=1
	movq	$-1, %r9
	movl	$1, %r10d
	.p2align	4
.LBB3_17:                               #   Parent Loop BB3_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%r10, %r8
	movq	88(%rsp,%r9,8), %rdx
	incq	%r9
	incq	%r10
	testq	%rdx, %rdx
	je	.LBB3_17
# %bb.18:                               #   in Loop: Header=BB3_8 Depth=1
	movq	%rdx, start(%rip)
	cmpq	$8, %r9
	jbe	.LBB3_19
	jmp	.LBB3_23
	.p2align	4
.LBB3_21:                               #   in Loop: Header=BB3_19 Depth=2
	movq	-8(%rsp,%r8,8), %r9
	movq	%r9, (%rsp,%r8,8)
.LBB3_22:                               #   in Loop: Header=BB3_19 Depth=2
	incq	%r8
	cmpq	$10, %r8
	je	.LBB3_23
.LBB3_19:                               #   Parent Loop BB3_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpq	$0, (%rsp,%r8,8)
	je	.LBB3_21
# %bb.20:                               #   in Loop: Header=BB3_19 Depth=2
	movq	80(%rsp,%r8,8), %r9
	movq	-8(%rsp,%r8,8), %r10
	movq	%r9, 8(%r10)
	jmp	.LBB3_22
.LBB3_24:
	.seh_startepilogue
	addq	$168, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digit;
	.scl	2;
	.type	32;
	.endef
	.globl	digit                           # -- Begin function digit
	.p2align	4
digit:                                  # @digit
# %bb.0:
                                        # kill: def $ecx killed $ecx def $rcx
	testl	%edx, %edx
	jle	.LBB4_1
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	%ecx, %eax
	movslq	%ecx, %rcx
	imulq	$1717986919, %rcx, %rcx         # imm = 0x66666667
	movq	%rcx, %r8
	shrq	$63, %r8
	sarq	$34, %rcx
	addl	%r8d, %ecx
	decl	%edx
	jne	.LBB4_2
# %bb.3:
	addl	%ecx, %ecx
	leal	(%rcx,%rcx,4), %ecx
	subl	%ecx, %eax
	retq
.LBB4_1:
                                        # implicit-def: $eax
	retq
                                        # -- End function
	.def	digitsInLargest;
	.scl	2;
	.type	32;
	.endef
	.globl	digitsInLargest                 # -- Begin function digitsInLargest
	.p2align	4
digitsInLargest:                        # @digitsInLargest
# %bb.0:
	movq	start(%rip), %rdx
	xorl	%eax, %eax
	movl	$0, %ecx
	testq	%rdx, %rdx
	je	.LBB5_3
# %bb.1:                                # %.preheader1
	xorl	%ecx, %ecx
	.p2align	4
.LBB5_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdx), %r8d
	cmpl	%ecx, %r8d
	cmovgl	%r8d, %ecx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB5_2
.LBB5_3:
	testl	%ecx, %ecx
	je	.LBB5_6
# %bb.4:                                # %.preheader
	xorl	%eax, %eax
	movl	$3435973837, %edx               # imm = 0xCCCCCCCD
	.p2align	4
.LBB5_5:                                # =>This Inner Loop Header: Depth=1
	incl	%eax
	movl	%ecx, %r8d
	imulq	%rdx, %r8
	shrq	$35, %r8
	cmpl	$9, %ecx
	movl	%r8d, %ecx
	ja	.LBB5_5
.LBB5_6:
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
	.bss
	.globl	start                           # @start
	.p2align	3, 0x0
start:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"
	.globl	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" # @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"
"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@":
	.asciz	"Enter number of elements in the list : "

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

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted list is :"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_et1hse8_\\base.s" # Object name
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
