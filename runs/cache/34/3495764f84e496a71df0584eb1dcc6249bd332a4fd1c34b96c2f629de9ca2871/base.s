	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"build-heap.c"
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$160, %rsp
	.seh_stackalloc 160
	.seh_endprologue
	movaps	.L__const.main.a2+32(%rip), %xmm0
	movaps	%xmm0, 64(%rsp)
	movaps	.L__const.main.a2+16(%rip), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	.L__const.main.a2(%rip), %xmm2
	movaps	%xmm2, 32(%rsp)
	movl	$12, 80(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm1, 112(%rsp)
	movaps	%xmm2, 96(%rsp)
	movl	$12, 144(%rsp)
	movl	$20, 40(%rsp)
	movl	32(%rsp), %ecx
	movl	$1, %eax
	cmpl	$32, %ecx
	jg	.LBB0_3
# %bb.1:
	movl	%ecx, 36(%rsp)
	movl	32(%rsp), %eax
	cmpl	$32, %eax
	jg	.LBB0_2
# %bb.7:
	movl	%eax, 32(%rsp)
	.p2align	4
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	jmp	.LBB0_8
.LBB0_2:
	xorl	%eax, %eax
.LBB0_3:
	movl	$33, 32(%rsp,%rax,4)
	movl	36(%rsp), %edx
	movl	44(%rsp), %eax
	movl	$3, %ecx
	cmpl	%eax, %edx
	jge	.LBB0_11
# %bb.4:
	movl	%edx, 44(%rsp)
	movl	32(%rsp), %edx
	movl	$1, %ecx
	cmpl	%eax, %edx
	jge	.LBB0_11
# %bb.5:
	movl	%edx, 36(%rsp)
	movl	32(%rsp), %edx
	cmpl	%eax, %edx
	jge	.LBB0_6
# %bb.9:
	movl	%edx, 32(%rsp)
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	cmpl	%eax, %edx
	jl	.LBB0_10
	jmp	.LBB0_11
.LBB0_6:
	xorl	%ecx, %ecx
.LBB0_11:
	movl	%eax, 32(%rsp,%rcx,4)
	movl	40(%rsp), %ecx
	movl	48(%rsp), %eax
	movl	$4, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_15
# %bb.12:                               # %.preheader9
	movl	$4, %edx
	movl	$2, %r8d
	.p2align	4
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_13
# %bb.14:
	movl	%edx, %edx
.LBB0_15:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	40(%rsp), %ecx
	movl	52(%rsp), %eax
	movl	$5, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_19
# %bb.16:                               # %.preheader8
	movl	$5, %edx
	movl	$2, %r8d
	.p2align	4
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_17
# %bb.18:
	movl	%edx, %edx
.LBB0_19:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	44(%rsp), %ecx
	movl	56(%rsp), %eax
	movl	$6, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_23
# %bb.20:                               # %.preheader7
	movl	$6, %edx
	movl	$3, %r8d
	.p2align	4
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_21
# %bb.22:
	movl	%edx, %edx
.LBB0_23:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	44(%rsp), %ecx
	movl	60(%rsp), %eax
	movl	$7, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_27
# %bb.24:                               # %.preheader6
	movl	$7, %edx
	movl	$3, %r8d
	.p2align	4
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_25
# %bb.26:
	movl	%edx, %edx
.LBB0_27:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	48(%rsp), %ecx
	movl	64(%rsp), %eax
	movl	$8, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_31
# %bb.28:                               # %.preheader5
	movl	$8, %edx
	movl	$4, %r8d
	.p2align	4
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_29
# %bb.30:
	movl	%edx, %edx
.LBB0_31:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	48(%rsp), %ecx
	movl	68(%rsp), %eax
	movl	$9, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_35
# %bb.32:                               # %.preheader4
	movl	$9, %edx
	movl	$4, %r8d
	.p2align	4
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_33
# %bb.34:
	movl	%edx, %edx
.LBB0_35:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	52(%rsp), %ecx
	movl	72(%rsp), %eax
	movl	$10, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_39
# %bb.36:                               # %.preheader3
	movl	$10, %edx
	movl	$5, %r8d
	.p2align	4
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_37
# %bb.38:
	movl	%edx, %edx
.LBB0_39:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	52(%rsp), %ecx
	movl	76(%rsp), %eax
	movl	$11, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_43
# %bb.40:                               # %.preheader2
	movl	$11, %edx
	movl	$5, %r8d
	.p2align	4
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_41
# %bb.42:
	movl	%edx, %edx
.LBB0_43:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	56(%rsp), %ecx
	movl	80(%rsp), %eax
	movl	$12, %edx
	cmpl	%eax, %ecx
	jge	.LBB0_47
# %bb.44:                               # %.preheader
	movl	$12, %edx
	movl	$6, %r8d
	.p2align	4
.LBB0_45:                               # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	movl	%r8d, %edx
	movl	%ecx, 32(%rsp,%r9,4)
	shrl	%r8d
	movl	32(%rsp,%r8,4), %ecx
	cmpl	%eax, %ecx
	jl	.LBB0_45
# %bb.46:
	movl	%edx, %edx
.LBB0_47:
	movl	%eax, 32(%rsp,%rdx,4)
	movl	$60, 120(%rsp)
	movl	136(%rsp), %edx
	movl	140(%rsp), %eax
	cmpl	$41, %edx
	setge	%cl
	cmpl	$41, %eax
	setge	%r8b
	orb	%cl, %r8b
	movl	$5, %ecx
	cmpb	$1, %r8b
	jne	.LBB0_49
# %bb.48:
	xorl	%ecx, %ecx
	cmpl	%eax, %edx
	setg	%cl
	cmovgl	%edx, %eax
	xorq	$11, %rcx
	movl	%eax, 116(%rsp)
.LBB0_49:
	movl	$40, 96(%rsp,%rcx,4)
	movl	112(%rsp), %eax
	movl	128(%rsp), %edx
	cmpl	%edx, %eax
	setl	%r8b
	movl	132(%rsp), %ecx
	cmpl	%ecx, %eax
	setl	%r9b
	orb	%r8b, %r9b
	movl	$4, %r8d
	cmpb	$1, %r9b
	jne	.LBB0_51
# %bb.50:
	xorl	%r8d, %r8d
	cmpl	%ecx, %edx
	setg	%r8b
	cmovgl	%edx, %ecx
	xorq	$9, %r8
	movl	%ecx, 112(%rsp)
.LBB0_51:
	movl	%eax, 96(%rsp,%r8,4)
	movl	108(%rsp), %eax
	movl	120(%rsp), %ecx
	cmpl	%ecx, %eax
	setl	%r8b
	movl	124(%rsp), %edx
	cmpl	%edx, %eax
	setl	%r9b
	orb	%r8b, %r9b
	cmpb	$1, %r9b
	jne	.LBB0_52
# %bb.53:
	cmpl	%edx, %ecx
	cmovgl	%ecx, %edx
	movl	%edx, 108(%rsp)
	jle	.LBB0_54
# %bb.55:
	movl	144(%rsp), %edx
	cmpl	%edx, %eax
	jge	.LBB0_56
# %bb.57:
	leaq	144(%rsp), %rcx
	movl	%edx, 120(%rsp)
	jmp	.LBB0_58
.LBB0_52:
	leaq	108(%rsp), %rcx
	jmp	.LBB0_58
.LBB0_54:
	leaq	124(%rsp), %rcx
	jmp	.LBB0_58
.LBB0_56:
	leaq	120(%rsp), %rcx
.LBB0_58:
	movl	%eax, (%rcx)
	movl	$2, %ecx
	movl	$4, %r8d
	movl	104(%rsp), %eax
	.p2align	4
.LBB0_59:                               # =>This Inner Loop Header: Depth=1
	movl	%r8d, %edx
	orl	$1, %edx
	movslq	%r8d, %r9
	movl	96(%rsp,%r9,4), %r9d
	cmpl	%r9d, %eax
	setl	%r11b
	movslq	%edx, %r10
	movl	96(%rsp,%r10,4), %r10d
	cmpl	%r10d, %eax
	setl	%bl
	orb	%r11b, %bl
	cmpb	$1, %bl
	jne	.LBB0_65
# %bb.60:                               #   in Loop: Header=BB0_59 Depth=1
	cmpl	%r10d, %r9d
	movslq	%ecx, %rcx
	cmovgl	%r9d, %r10d
	cmovgl	%r8d, %edx
	movl	%r10d, 96(%rsp,%rcx,4)
	leal	(%rdx,%rdx), %r8d
	movl	%edx, %ecx
	cmpl	$6, %edx
	jl	.LBB0_59
# %bb.61:
	jne	.LBB0_62
# %bb.63:
	movl	144(%rsp), %r8d
	movl	$6, %ecx
	cmpl	%r8d, %eax
	jge	.LBB0_65
# %bb.64:
	movl	%edx, %ecx
	movl	%r8d, 96(%rsp,%rcx,4)
	movl	$12, %ecx
	jmp	.LBB0_65
.LBB0_62:
	movl	%edx, %ecx
.LBB0_65:
	movslq	%ecx, %rcx
	movl	%eax, 96(%rsp,%rcx,4)
	movl	$1, %ecx
	movl	$2, %r8d
	movl	100(%rsp), %eax
	.p2align	4
.LBB0_66:                               # =>This Inner Loop Header: Depth=1
	movl	%r8d, %edx
	orl	$1, %edx
	movslq	%r8d, %r9
	movl	96(%rsp,%r9,4), %r9d
	cmpl	%r9d, %eax
	setl	%r11b
	movslq	%edx, %r10
	movl	96(%rsp,%r10,4), %r10d
	cmpl	%r10d, %eax
	setl	%bl
	orb	%r11b, %bl
	cmpb	$1, %bl
	jne	.LBB0_72
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=1
	cmpl	%r10d, %r9d
	movslq	%ecx, %rcx
	cmovgl	%r9d, %r10d
	cmovgl	%r8d, %edx
	movl	%r10d, 96(%rsp,%rcx,4)
	leal	(%rdx,%rdx), %r8d
	movl	%edx, %ecx
	cmpl	$6, %edx
	jl	.LBB0_66
# %bb.68:
	jne	.LBB0_69
# %bb.70:
	movl	144(%rsp), %r8d
	movl	$6, %ecx
	cmpl	%r8d, %eax
	jge	.LBB0_72
# %bb.71:
	movl	%edx, %ecx
	movl	%r8d, 96(%rsp,%rcx,4)
	movl	$12, %ecx
	jmp	.LBB0_72
.LBB0_69:
	movl	%edx, %ecx
.LBB0_72:
	movslq	%ecx, %rcx
	movl	%eax, 96(%rsp,%rcx,4)
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rdi
	movq	%rdi, %rcx
	movl	$12, %edx
	callq	printf
	movl	36(%rsp), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	movq	%rsi, %rcx
	callq	printf
	movl	40(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	44(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	48(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	52(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	56(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	60(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	64(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	68(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	72(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	76(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	80(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	$10, %ecx
	callq	putchar
	movq	%rdi, %rcx
	movl	$12, %edx
	callq	printf
	movl	100(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	104(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	108(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	112(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	116(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	120(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	124(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	128(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	132(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	136(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	140(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	144(%rsp), %edx
	movq	%rsi, %rcx
	callq	printf
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_TopDown;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_TopDown               # -- Begin function buildHeap_TopDown
	.p2align	4
buildHeap_TopDown:                      # @buildHeap_TopDown
.seh_proc buildHeap_TopDown
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
                                        # kill: def $edx killed $edx def $rdx
	cmpl	$2, %edx
	jge	.LBB1_1
.LBB1_7:
	.seh_startepilogue
	popq	%rsi
	.seh_endepilogue
	retq
.LBB1_1:
	incl	%edx
	movl	$2, %eax
	jmp	.LBB1_2
	.p2align	4
.LBB1_6:                                #   in Loop: Header=BB1_2 Depth=1
	movl	%r8d, (%rcx,%r11,4)
	incq	%rax
	cmpq	%rdx, %rax
	je	.LBB1_7
.LBB1_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_4 Depth 2
	movl	(%rcx,%rax,4), %r8d
	movl	%eax, %r9d
	shrl	%r9d
	movl	(%rcx,%r9,4), %r10d
	movq	%rax, %r11
	cmpl	%r8d, %r10d
	jge	.LBB1_6
# %bb.3:                                # %.preheader
                                        #   in Loop: Header=BB1_2 Depth=1
	movl	%eax, %r11d
	.p2align	4
.LBB1_4:                                #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%r11d, %rsi
	movl	%r9d, %r11d
	movl	%r10d, (%rcx,%rsi,4)
	shrl	%r9d
	movl	(%rcx,%r9,4), %r10d
	cmpl	%r8d, %r10d
	jl	.LBB1_4
# %bb.5:                                #   in Loop: Header=BB1_2 Depth=1
	movl	%r11d, %r11d
	jmp	.LBB1_6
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
	jl	.LBB2_14
# %bb.1:
	movl	%edx, %eax
	shrl	%eax
	movl	%edx, %r8d
	jmp	.LBB2_4
	.p2align	4
.LBB2_2:                                #   in Loop: Header=BB2_4 Depth=1
	movl	%r10d, %esi
.LBB2_3:                                #   in Loop: Header=BB2_4 Depth=1
	movslq	%esi, %r10
	movl	%r9d, (%rcx,%r10,4)
	cmpq	$1, %rax
	leaq	-1(%rax), %rax
	jle	.LBB2_14
.LBB2_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_7 Depth 2
	movl	(%rcx,%rax,4), %r9d
	leal	(%rax,%rax), %r11d
	cmpl	%edx, %r11d
	jge	.LBB2_9
# %bb.5:                                # %.preheader
                                        #   in Loop: Header=BB2_4 Depth=1
	movl	%eax, %esi
	jmp	.LBB2_7
	.p2align	4
.LBB2_6:                                #   in Loop: Header=BB2_7 Depth=2
	cmpl	%ebx, %edi
	movslq	%esi, %rsi
	cmovgl	%edi, %ebx
	cmovgl	%r11d, %r10d
	movl	%ebx, (%rcx,%rsi,4)
	leal	(%r10,%r10), %r11d
	movl	%r10d, %esi
	cmpl	%edx, %r11d
	jge	.LBB2_10
.LBB2_7:                                #   Parent Loop BB2_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%r11d, %r10d
	orl	$1, %r10d
	movslq	%r11d, %rdi
	movl	(%rcx,%rdi,4), %edi
	movslq	%r10d, %rbx
	movl	(%rcx,%rbx,4), %ebx
	cmpl	%edi, %r9d
	jl	.LBB2_6
# %bb.8:                                #   in Loop: Header=BB2_7 Depth=2
	cmpl	%ebx, %r9d
	jl	.LBB2_6
	jmp	.LBB2_3
	.p2align	4
.LBB2_9:                                #   in Loop: Header=BB2_4 Depth=1
	movl	%eax, %r10d
.LBB2_10:                               #   in Loop: Header=BB2_4 Depth=1
	cmpl	%edx, %r11d
	jne	.LBB2_2
# %bb.11:                               #   in Loop: Header=BB2_4 Depth=1
	movl	(%rcx,%r8,4), %r11d
	cmpl	%r11d, %r9d
	jge	.LBB2_2
# %bb.12:                               #   in Loop: Header=BB2_4 Depth=1
	movslq	%r10d, %r10
	movl	%r11d, (%rcx,%r10,4)
	movl	%edx, %esi
	jmp	.LBB2_3
.LBB2_14:
	.seh_startepilogue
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
	je	.LBB3_5
# %bb.1:
	movl	%edx, %esi
	movq	%rcx, %rdi
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	testl	%esi, %esi
	jle	.LBB3_4
# %bb.2:
	incl	%esi
	movl	$1, %r14d
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	.p2align	4
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdi,%r14,4), %edx
	movq	%rbx, %rcx
	callq	printf
	incq	%r14
	cmpq	%r14, %rsi
	jne	.LBB3_3
.LBB3_4:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB3_5:
	leaq	.Lstr(%rip), %rcx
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
	movslq	%edx, %r10
	movl	(%rcx,%r10,4), %eax
	movl	%r10d, %r8d
	shrl	$31, %r8d
	addl	%r10d, %r8d
	sarl	%r8d
	movslq	%r8d, %r9
	movl	(%rcx,%r9,4), %r9d
	cmpl	%eax, %r9d
	jge	.LBB4_3
	.p2align	4
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movslq	%edx, %r10
	movl	%r8d, %edx
	movl	%r9d, (%rcx,%r10,4)
	shrl	$31, %r8d
	addl	%edx, %r8d
	sarl	%r8d
	movslq	%r8d, %r9
	movl	(%rcx,%r9,4), %r9d
	cmpl	%eax, %r9d
	jl	.LBB4_1
# %bb.2:
	movslq	%edx, %r10
.LBB4_3:
	movl	%eax, (%rcx,%r10,4)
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
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
	movslq	%edx, %r9
	movl	(%rcx,%r9,4), %eax
	addl	%r9d, %r9d
	cmpl	%r8d, %r9d
	jge	.LBB5_6
	.p2align	4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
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
	jne	.LBB5_8
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	cmpl	%esi, %r11d
	movslq	%edx, %rdx
	cmovgl	%r11d, %esi
	cmovgl	%r9d, %r10d
	movl	%esi, (%rcx,%rdx,4)
	leal	(%r10,%r10), %r9d
	movl	%r10d, %edx
	cmpl	%r8d, %r9d
	jl	.LBB5_1
# %bb.3:
	cmpl	%r8d, %r9d
	jne	.LBB5_9
	jmp	.LBB5_4
.LBB5_6:
	movl	%edx, %r10d
	cmpl	%r8d, %r9d
	jne	.LBB5_9
.LBB5_4:
	movslq	%r8d, %rdx
	movl	(%rcx,%rdx,4), %edx
	cmpl	%edx, %eax
	jge	.LBB5_9
# %bb.5:
	movslq	%r10d, %r9
	movl	%edx, (%rcx,%r9,4)
	jmp	.LBB5_10
.LBB5_9:
	movl	%r10d, %r8d
	jmp	.LBB5_10
.LBB5_8:
	movl	%edx, %r8d
.LBB5_10:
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
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.a2
.L__const.main.a2:
	.long	99999                           # 0x1869f
	.long	20                              # 0x14
	.long	33                              # 0x21
	.long	15                              # 0xf
	.long	6                               # 0x6
	.long	40                              # 0x28
	.long	60                              # 0x3c
	.long	45                              # 0x2d
	.long	16                              # 0x10
	.long	75                              # 0x4b
	.long	10                              # 0xa
	.long	80                              # 0x50
	.long	12                              # 0xc

	.section	.rdata,"dr",discard,"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Heap size = %d\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_tyr48uzr\\base.s" # Object name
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
