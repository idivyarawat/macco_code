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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$160, %rsp
	.seh_stackalloc 160
	.seh_endprologue
	movq	start(%rip), %rax
	testq	%rax, %rax
	je	.LBB3_38
# %bb.1:                                # %.preheader7
	xorl	%edx, %edx
	movq	%rax, %rcx
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rcx), %r8d
	cmpl	%edx, %r8d
	cmovgl	%r8d, %edx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB3_2
# %bb.3:
	testl	%edx, %edx
	je	.LBB3_38
# %bb.4:                                # %.preheader6
	xorl	%ecx, %ecx
	movl	$3435973837, %r8d               # imm = 0xCCCCCCCD
	.p2align	4
.LBB3_5:                                # =>This Inner Loop Header: Depth=1
	incl	%ecx
	movl	%edx, %r9d
	imulq	%r8, %r9
	shrq	$35, %r9
	cmpl	$9, %edx
	movl	%r9d, %edx
	ja	.LBB3_5
# %bb.6:
	movl	$1, %r8d
	xorl	%edx, %edx
	xorps	%xmm0, %xmm0
	jmp	.LBB3_7
	.p2align	4
.LBB3_37:                               #   in Loop: Header=BB3_7 Depth=1
	movq	72(%rsp), %r9
	movq	$0, 8(%r9)
	incl	%edx
	cmpl	%r8d, %ecx
	leal	1(%r8), %r8d
                                        # kill: def $r8d killed $r8d def $r8
	je	.LBB3_38
.LBB3_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_8 Depth 2
                                        #       Child Loop BB3_11 Depth 3
                                        #       Child Loop BB3_15 Depth 3
                                        #     Child Loop BB3_21 Depth 2
                                        #     Child Loop BB3_30 Depth 2
	movl	%r8d, %r9d
	andl	$3, %r9d
	movl	%r8d, %r10d
	andl	$-4, %r10d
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
	jmp	.LBB3_8
	.p2align	4
.LBB3_18:                               #   in Loop: Header=BB3_8 Depth=2
	movq	(%rsp,%r11,8), %rsi
	movq	%rax, 8(%rsi)
.LBB3_19:                               #   in Loop: Header=BB3_8 Depth=2
	movq	%rax, (%rsp,%r11,8)
	movq	8(%rax), %rax
	testq	%rax, %rax
	je	.LBB3_20
.LBB3_8:                                #   Parent Loop BB3_7 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB3_11 Depth 3
                                        #       Child Loop BB3_15 Depth 3
	movl	(%rax), %r11d
	cmpl	$3, %edx
	jae	.LBB3_10
# %bb.9:                                #   in Loop: Header=BB3_8 Depth=2
                                        # implicit-def: $esi
	testb	$3, %r8b
	jne	.LBB3_14
	jmp	.LBB3_16
	.p2align	4
.LBB3_10:                               # %.preheader1
                                        #   in Loop: Header=BB3_8 Depth=2
	movl	%r10d, %esi
	.p2align	4
.LBB3_11:                               #   Parent Loop BB3_7 Depth=1
                                        #     Parent Loop BB3_8 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movslq	%r11d, %rdi
	imulq	$1759218605, %rdi, %r11         # imm = 0x68DB8BAD
	movq	%r11, %rbx
	shrq	$63, %rbx
	sarq	$44, %r11
	addl	%ebx, %r11d
	addl	$-4, %esi
	jne	.LBB3_11
# %bb.12:                               #   in Loop: Header=BB3_8 Depth=2
	imulq	$274877907, %rdi, %rsi          # imm = 0x10624DD3
	movq	%rsi, %rdi
	shrq	$63, %rdi
	sarq	$38, %rsi
	addl	%edi, %esi
	testb	$3, %r8b
	je	.LBB3_16
.LBB3_14:                               # %.preheader
                                        #   in Loop: Header=BB3_8 Depth=2
	movl	%r9d, %edi
	.p2align	4
.LBB3_15:                               #   Parent Loop BB3_7 Depth=1
                                        #     Parent Loop BB3_8 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	%r11d, %esi
	movslq	%r11d, %r11
	imulq	$1717986919, %r11, %r11         # imm = 0x66666667
	movq	%r11, %rbx
	shrq	$63, %rbx
	sarq	$34, %r11
	addl	%ebx, %r11d
	decl	%edi
	jne	.LBB3_15
.LBB3_16:                               #   in Loop: Header=BB3_8 Depth=2
	movslq	%esi, %r11
	imulq	$1717986919, %r11, %rsi         # imm = 0x66666667
	movq	%rsi, %rdi
	shrq	$63, %rdi
	sarq	$34, %rsi
	addl	%edi, %esi
	addl	%esi, %esi
	leal	(%rsi,%rsi,4), %esi
	subl	%esi, %r11d
	movslq	%r11d, %r11
	cmpq	$0, 80(%rsp,%r11,8)
	jne	.LBB3_18
# %bb.17:                               #   in Loop: Header=BB3_8 Depth=2
	movq	%rax, 80(%rsp,%r11,8)
	jmp	.LBB3_19
	.p2align	4
.LBB3_20:                               # %.preheader4
                                        #   in Loop: Header=BB3_7 Depth=1
	xorl	%r10d, %r10d
	.p2align	4
.LBB3_21:                               #   Parent Loop BB3_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	80(%rsp,%r10,8), %rax
	incq	%r10
	testq	%rax, %rax
	je	.LBB3_21
# %bb.22:                               #   in Loop: Header=BB3_7 Depth=1
	movq	%rax, start(%rip)
	leaq	-1(%r10), %r9
	cmpq	$8, %r9
	ja	.LBB3_37
# %bb.23:                               #   in Loop: Header=BB3_7 Depth=1
	testb	$1, %r9b
	jne	.LBB3_28
# %bb.24:                               #   in Loop: Header=BB3_7 Depth=1
	cmpq	$0, (%rsp,%r10,8)
	je	.LBB3_26
# %bb.25:                               #   in Loop: Header=BB3_7 Depth=1
	movq	80(%rsp,%r10,8), %r9
	movq	-8(%rsp,%r10,8), %r11
	movq	%r9, 8(%r11)
	jmp	.LBB3_27
.LBB3_26:                               #   in Loop: Header=BB3_7 Depth=1
	movq	-8(%rsp,%r10,8), %r9
	movq	%r9, (%rsp,%r10,8)
.LBB3_27:                               #   in Loop: Header=BB3_7 Depth=1
	movq	%r10, %r9
.LBB3_28:                               #   in Loop: Header=BB3_7 Depth=1
	cmpq	$9, %r10
	je	.LBB3_37
# %bb.29:                               # %.preheader2
                                        #   in Loop: Header=BB3_7 Depth=1
	addq	$2, %r9
	jmp	.LBB3_30
	.p2align	4
.LBB3_34:                               #   in Loop: Header=BB3_30 Depth=2
	movq	80(%rsp,%r9,8), %r10
	movq	-8(%rsp,%r9,8), %r11
	movq	%r10, 8(%r11)
.LBB3_36:                               #   in Loop: Header=BB3_30 Depth=2
	addq	$2, %r9
	cmpq	$11, %r9
	je	.LBB3_37
.LBB3_30:                               #   Parent Loop BB3_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpq	$0, -8(%rsp,%r9,8)
	je	.LBB3_32
# %bb.31:                               #   in Loop: Header=BB3_30 Depth=2
	movq	72(%rsp,%r9,8), %r10
	movq	-16(%rsp,%r9,8), %r11
	movq	%r10, 8(%r11)
	cmpq	$0, (%rsp,%r9,8)
	jne	.LBB3_34
	jmp	.LBB3_35
	.p2align	4
.LBB3_32:                               #   in Loop: Header=BB3_30 Depth=2
	movq	-16(%rsp,%r9,8), %r10
	movq	%r10, -8(%rsp,%r9,8)
	cmpq	$0, (%rsp,%r9,8)
	jne	.LBB3_34
.LBB3_35:                               #   in Loop: Header=BB3_30 Depth=2
	movq	-8(%rsp,%r9,8), %r10
	movq	%r10, (%rsp,%r9,8)
	jmp	.LBB3_36
.LBB3_38:
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
# %bb.2:
	movl	%edx, %eax
	andl	$3, %eax
	cmpl	$4, %edx
	jae	.LBB4_4
# %bb.3:
                                        # implicit-def: $edx
	testl	%eax, %eax
	jne	.LBB4_8
	jmp	.LBB4_9
.LBB4_1:
                                        # implicit-def: $eax
                                        # kill: def $eax killed $eax killed $rax
	retq
.LBB4_4:
	andl	$2147483644, %edx               # imm = 0x7FFFFFFC
	.p2align	4
.LBB4_5:                                # =>This Inner Loop Header: Depth=1
	movslq	%ecx, %r8
	imulq	$1759218605, %r8, %rcx          # imm = 0x68DB8BAD
	movq	%rcx, %r9
	shrq	$63, %r9
	sarq	$44, %rcx
	addl	%r9d, %ecx
	addl	$-4, %edx
	jne	.LBB4_5
# %bb.6:
	imulq	$274877907, %r8, %rdx           # imm = 0x10624DD3
	movq	%rdx, %r8
	shrq	$63, %r8
	sarq	$38, %rdx
	addl	%r8d, %edx
	testl	%eax, %eax
	je	.LBB4_9
	.p2align	4
.LBB4_8:                                # =>This Inner Loop Header: Depth=1
	movl	%ecx, %edx
	movslq	%ecx, %rcx
	imulq	$1717986919, %rcx, %rcx         # imm = 0x66666667
	movq	%rcx, %r8
	shrq	$63, %r8
	sarq	$34, %rcx
	addl	%r8d, %ecx
	decl	%eax
	jne	.LBB4_8
.LBB4_9:
	movslq	%edx, %rax
	imulq	$1717986919, %rax, %rcx         # imm = 0x66666667
	movq	%rcx, %rdx
	shrq	$63, %rdx
	sarq	$34, %rcx
	addl	%edx, %ecx
	addl	%ecx, %ecx
	leal	(%rcx,%rcx,4), %ecx
	subl	%ecx, %eax
                                        # kill: def $eax killed $eax killed $rax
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
	movq	start(%rip), %rax
	testq	%rax, %rax
	je	.LBB5_1
# %bb.6:                                # %.preheader1
	xorl	%ecx, %ecx
	.p2align	4
.LBB5_7:                                # =>This Inner Loop Header: Depth=1
	movl	(%rax), %edx
	cmpl	%ecx, %edx
	cmovgl	%edx, %ecx
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.LBB5_7
# %bb.2:
	xorl	%eax, %eax
	testl	%ecx, %ecx
	je	.LBB5_5
# %bb.3:                                # %.preheader
	movl	$3435973837, %edx               # imm = 0xCCCCCCCD
	.p2align	4
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	incl	%eax
	movl	%ecx, %r8d
	imulq	%rdx, %r8
	shrq	$35, %r8
	cmpl	$9, %ecx
	movl	%r8d, %ecx
	ja	.LBB5_4
.LBB5_5:
	retq
.LBB5_1:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_4zeg3ir6\\base.s" # Object name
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
