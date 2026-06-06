	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sorting-records.c"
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
	subq	$312, %rsp                      # imm = 0x138
	.seh_stackalloc 312
	.seh_endprologue
	leaq	.L__const.main.stu(%rip), %rdx
	leaq	80(%rsp), %rcx
	movl	$216, %r8d
	movq	%rcx, %r15
	callq	memcpy
	leaq	116(%rsp), %rdi
	leaq	152(%rsp), %rbx
	leaq	188(%rsp), %r14
	leaq	260(%rsp), %rbp
	jmp	.LBB0_1
	.p2align	4
.LBB0_110:                              #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	movq	%r15, %r12
.LBB0_111:                              #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"(%rip), %r13
	movq	%r13, %rcx
	movq	%r12, %r15
	movq	%r12, %rdx
	callq	printf
	movl	108(%rsp), %r9d
	movl	100(%rsp), %edx
	movl	104(%rsp), %r8d
	leaq	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"(%rip), %rsi
	movq	%rsi, %rcx
	callq	printf
	movl	112(%rsp), %edx
	leaq	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"(%rip), %r12
	movq	%r12, %rcx
	callq	printf
	movq	%r13, %rcx
	movq	%rdi, %rdx
	callq	printf
	movl	144(%rsp), %r9d
	movl	136(%rsp), %edx
	movl	140(%rsp), %r8d
	movq	%rsi, %rcx
	callq	printf
	movl	148(%rsp), %edx
	movq	%r12, %rcx
	callq	printf
	movq	%r13, %rcx
	movq	%rbx, %rdx
	callq	printf
	movl	180(%rsp), %r9d
	movl	172(%rsp), %edx
	movl	176(%rsp), %r8d
	movq	%rsi, %rcx
	callq	printf
	movl	184(%rsp), %edx
	movq	%r12, %rcx
	callq	printf
	movq	%r13, %rcx
	movq	%r14, %rdx
	callq	printf
	movl	216(%rsp), %r9d
	movl	208(%rsp), %edx
	movl	212(%rsp), %r8d
	movq	%rsi, %rcx
	callq	printf
	movl	220(%rsp), %edx
	movq	%r12, %rcx
	callq	printf
	movq	%r13, %rcx
	leaq	224(%rsp), %rdx
	callq	printf
	movl	252(%rsp), %r9d
	movl	244(%rsp), %edx
	movl	248(%rsp), %r8d
	movq	%rsi, %rcx
	callq	printf
	movl	256(%rsp), %edx
	movq	%r12, %rcx
	callq	printf
	movq	%r13, %rcx
	movq	%rbp, %rdx
	callq	printf
	movl	288(%rsp), %r9d
	movl	280(%rsp), %edx
	movl	284(%rsp), %r8d
	movq	%rsi, %rcx
	callq	printf
	movl	292(%rsp), %edx
	movq	%r12, %rcx
	callq	printf
	movl	$10, %ecx
	callq	putchar
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_40 Depth 2
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	308(%rsp), %rdx
	callq	scanf
	movl	308(%rsp), %eax
	decl	%eax
	cmpl	$3, %eax
	ja	.LBB0_110
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	movq	%r15, %r12
	jmpq	*%rax
.LBB0_26:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %rcx
	movq	%rdi, %rdx
	callq	strcmp
	xorl	%r12d, %r12d
	testl	%eax, %eax
	jle	.LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %r12d
.LBB0_28:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	strcmp
	testl	%eax, %eax
	leaq	224(%rsp), %rsi
	jle	.LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	incl	%r12d
.LBB0_30:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rbx), %eax
	movl	%eax, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %eax
	movl	%eax, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	incl	%r12d
.LBB0_32:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%r14), %eax
	movl	%eax, 64(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rsi), %eax
	movl	%eax, 32(%r14)
	movups	(%rsi), %xmm0
	movups	16(%rsi), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rsi)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rsi)
	movups	%xmm0, (%rsi)
	movl	$1, %r12d
.LBB0_34:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %rcx
	leaq	260(%rsp), %rbp
	movq	%rbp, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rsi), %xmm0
	movups	16(%rsi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbp), %eax
	movl	%eax, 32(%rsi)
	movups	(%rbp), %xmm0
	movups	16(%rbp), %xmm1
	movups	%xmm1, 16(%rsi)
	movups	%xmm0, (%rsi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbp)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbp)
	movups	%xmm0, (%rbp)
	leaq	80(%rsp), %r12
	jmp	.LBB0_3
	.p2align	4
.LBB0_99:                               #   in Loop: Header=BB0_1 Depth=1
	movl	148(%rsp), %ecx
	xorl	%eax, %eax
	cmpl	%ecx, 112(%rsp)
	jle	.LBB0_101
# %bb.100:                              #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %eax
	movl	148(%rsp), %ecx
.LBB0_101:                              #   in Loop: Header=BB0_1 Depth=1
	movl	184(%rsp), %edx
	cmpl	%edx, %ecx
	jle	.LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %ecx
	movl	%ecx, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %ecx
	movl	%ecx, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %ecx
	movl	%ecx, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	incl	%eax
	movl	184(%rsp), %edx
.LBB0_103:                              #   in Loop: Header=BB0_1 Depth=1
	leaq	224(%rsp), %r8
	movl	220(%rsp), %ecx
	cmpl	%ecx, %edx
	jle	.LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rbx), %ecx
	movl	%ecx, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %ecx
	movl	%ecx, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %ecx
	movl	%ecx, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	incl	%eax
	movl	220(%rsp), %ecx
.LBB0_105:                              #   in Loop: Header=BB0_1 Depth=1
	movl	256(%rsp), %edx
	cmpl	%edx, %ecx
	jle	.LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_1 Depth=1
	movl	32(%r14), %eax
	movl	%eax, 64(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r8), %eax
	movl	%eax, 32(%r14)
	movups	(%r8), %xmm0
	movups	16(%r8), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r8)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r8)
	movups	%xmm0, (%r8)
	movl	$1, %eax
	movl	256(%rsp), %edx
.LBB0_107:                              #   in Loop: Header=BB0_1 Depth=1
	cmpl	292(%rsp), %edx
	jle	.LBB0_75
# %bb.108:                              #   in Loop: Header=BB0_1 Depth=1
	movl	32(%r8), %eax
	movl	%eax, 64(%rsp)
	movups	(%r8), %xmm0
	movups	16(%r8), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbp), %eax
	movl	%eax, 32(%r8)
	movups	(%rbp), %xmm0
	movups	16(%rbp), %xmm1
	movups	%xmm1, 16(%r8)
	movups	%xmm0, (%r8)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbp)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbp)
	movups	%xmm0, (%rbp)
	jmp	.LBB0_76
	.p2align	4
.LBB0_38:                               #   in Loop: Header=BB0_1 Depth=1
	movq	$-2, %rax
	leaq	224(%rsp), %r9
	.p2align	4
.LBB0_40:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	108(%rsp), %edx
	movl	144(%rsp), %r8d
	cmpl	%r8d, %edx
	jge	.LBB0_41
.LBB0_45:                               #   in Loop: Header=BB0_40 Depth=2
	movl	112(%rsp), %ecx
	movl	%ecx, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %edx
	movl	%edx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%ecx, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %ecx
	jmp	.LBB0_46
	.p2align	4
.LBB0_41:                               #   in Loop: Header=BB0_40 Depth=2
	xorl	%ecx, %ecx
	cmpl	%r8d, %edx
	jle	.LBB0_42
.LBB0_46:                               #   in Loop: Header=BB0_40 Depth=2
	cmpq	$2, %rax
	je	.LBB0_74
# %bb.47:                               #   in Loop: Header=BB0_40 Depth=2
	movl	180(%rsp), %edx
	cmpl	%edx, 144(%rsp)
	jge	.LBB0_48
.LBB0_52:                               #   in Loop: Header=BB0_40 Depth=2
	movl	32(%rdi), %edx
	movl	%edx, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %edx
	movl	%edx, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %edx
	movl	%edx, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	incl	%ecx
	jmp	.LBB0_53
	.p2align	4
.LBB0_42:                               #   in Loop: Header=BB0_40 Depth=2
	movl	140(%rsp), %edx
	cmpl	%edx, 104(%rsp)
	jl	.LBB0_45
# %bb.43:                               #   in Loop: Header=BB0_40 Depth=2
	jg	.LBB0_46
# %bb.44:                               #   in Loop: Header=BB0_40 Depth=2
	movl	136(%rsp), %edx
	cmpl	%edx, 100(%rsp)
	jl	.LBB0_45
	jmp	.LBB0_46
	.p2align	4
.LBB0_48:                               #   in Loop: Header=BB0_40 Depth=2
	jle	.LBB0_49
.LBB0_53:                               #   in Loop: Header=BB0_40 Depth=2
	cmpq	$1, %rax
	je	.LBB0_74
# %bb.54:                               #   in Loop: Header=BB0_40 Depth=2
	movl	216(%rsp), %edx
	cmpl	%edx, 180(%rsp)
	jge	.LBB0_55
.LBB0_59:                               #   in Loop: Header=BB0_40 Depth=2
	movl	32(%rbx), %edx
	movl	%edx, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %edx
	movl	%edx, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %edx
	movl	%edx, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	incl	%ecx
	jmp	.LBB0_60
.LBB0_49:                               #   in Loop: Header=BB0_40 Depth=2
	movl	176(%rsp), %edx
	cmpl	%edx, 140(%rsp)
	jl	.LBB0_52
# %bb.50:                               #   in Loop: Header=BB0_40 Depth=2
	jg	.LBB0_53
# %bb.51:                               #   in Loop: Header=BB0_40 Depth=2
	movl	172(%rsp), %edx
	cmpl	%edx, 136(%rsp)
	jl	.LBB0_52
	jmp	.LBB0_53
.LBB0_55:                               #   in Loop: Header=BB0_40 Depth=2
	jle	.LBB0_56
.LBB0_60:                               #   in Loop: Header=BB0_40 Depth=2
	testq	%rax, %rax
	je	.LBB0_74
# %bb.61:                               #   in Loop: Header=BB0_40 Depth=2
	movl	252(%rsp), %edx
	cmpl	%edx, 216(%rsp)
	jge	.LBB0_62
.LBB0_66:                               #   in Loop: Header=BB0_40 Depth=2
	movl	32(%r14), %edx
	movl	%edx, 64(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r9), %edx
	movl	%edx, 32(%r14)
	movups	(%r9), %xmm0
	movups	16(%r9), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	64(%rsp), %edx
	movl	%edx, 32(%r9)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r9)
	movups	%xmm0, (%r9)
	incl	%ecx
	jmp	.LBB0_67
.LBB0_62:                               #   in Loop: Header=BB0_40 Depth=2
	jle	.LBB0_63
.LBB0_67:                               #   in Loop: Header=BB0_40 Depth=2
	cmpq	$-1, %rax
	je	.LBB0_74
# %bb.68:                               #   in Loop: Header=BB0_40 Depth=2
	movl	288(%rsp), %edx
	cmpl	%edx, 252(%rsp)
	jge	.LBB0_69
.LBB0_73:                               #   in Loop: Header=BB0_40 Depth=2
	movl	32(%r9), %edx
	movl	%edx, 64(%rsp)
	movups	(%r9), %xmm0
	movups	16(%r9), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbp), %edx
	movl	%edx, 32(%r9)
	movups	(%rbp), %xmm0
	movups	16(%rbp), %xmm1
	movups	%xmm1, 16(%r9)
	movups	%xmm0, (%r9)
	movl	64(%rsp), %edx
	movl	%edx, 32(%rbp)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbp)
	movups	%xmm0, (%rbp)
	incl	%ecx
	jmp	.LBB0_74
.LBB0_56:                               #   in Loop: Header=BB0_40 Depth=2
	movl	212(%rsp), %edx
	cmpl	%edx, 176(%rsp)
	jl	.LBB0_59
# %bb.57:                               #   in Loop: Header=BB0_40 Depth=2
	jg	.LBB0_60
# %bb.58:                               #   in Loop: Header=BB0_40 Depth=2
	movl	208(%rsp), %edx
	cmpl	%edx, 172(%rsp)
	jl	.LBB0_59
	jmp	.LBB0_60
.LBB0_69:                               #   in Loop: Header=BB0_40 Depth=2
	jle	.LBB0_70
	.p2align	4
.LBB0_74:                               #   in Loop: Header=BB0_40 Depth=2
	testl	%ecx, %ecx
	je	.LBB0_111
# %bb.39:                               #   in Loop: Header=BB0_40 Depth=2
	incq	%rax
	cmpl	$3, %eax
	jne	.LBB0_40
	jmp	.LBB0_111
.LBB0_63:                               #   in Loop: Header=BB0_40 Depth=2
	movl	248(%rsp), %edx
	cmpl	%edx, 212(%rsp)
	jl	.LBB0_66
# %bb.64:                               #   in Loop: Header=BB0_40 Depth=2
	jg	.LBB0_67
# %bb.65:                               #   in Loop: Header=BB0_40 Depth=2
	movl	244(%rsp), %edx
	cmpl	%edx, 208(%rsp)
	jl	.LBB0_66
	jmp	.LBB0_67
.LBB0_70:                               #   in Loop: Header=BB0_40 Depth=2
	movl	284(%rsp), %edx
	cmpl	%edx, 248(%rsp)
	jl	.LBB0_73
# %bb.71:                               #   in Loop: Header=BB0_40 Depth=2
	jg	.LBB0_74
# %bb.72:                               #   in Loop: Header=BB0_40 Depth=2
	movl	280(%rsp), %edx
	cmpl	%edx, 244(%rsp)
	jl	.LBB0_73
	jmp	.LBB0_74
.LBB0_75:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%eax, %eax
	je	.LBB0_111
.LBB0_76:                               #   in Loop: Header=BB0_1 Depth=1
	movl	148(%rsp), %ecx
	xorl	%eax, %eax
	cmpl	%ecx, 112(%rsp)
	jle	.LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %eax
	movl	148(%rsp), %ecx
.LBB0_78:                               #   in Loop: Header=BB0_1 Depth=1
	movl	184(%rsp), %edx
	cmpl	%edx, %ecx
	jle	.LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %ecx
	movl	%ecx, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %ecx
	movl	%ecx, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %ecx
	movl	%ecx, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	incl	%eax
	movl	184(%rsp), %edx
.LBB0_80:                               #   in Loop: Header=BB0_1 Depth=1
	movl	220(%rsp), %ecx
	cmpl	%ecx, %edx
	jle	.LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rbx), %eax
	movl	%eax, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %eax
	movl	%eax, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	$1, %eax
	movl	220(%rsp), %ecx
.LBB0_82:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	256(%rsp), %ecx
	jle	.LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%r14), %eax
	movl	%eax, 64(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r8), %eax
	movl	%eax, 32(%r14)
	movups	(%r8), %xmm0
	movups	16(%r8), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r8)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r8)
	movups	%xmm0, (%r8)
	jmp	.LBB0_85
.LBB0_36:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%r12d, %r12d
	leaq	80(%rsp), %r12
	je	.LBB0_37
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %rcx
	movq	%rdi, %rdx
	callq	strcmp
	xorl	%r12d, %r12d
	testl	%eax, %eax
	jle	.LBB0_5
# %bb.4:                                #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %r12d
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	incl	%r12d
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rbx), %eax
	movl	%eax, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %eax
	movl	%eax, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	$1, %r12d
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%r14), %eax
	movl	%eax, 64(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rsi), %eax
	movl	%eax, 32(%r14)
	movups	(%rsi), %xmm0
	movups	16(%rsi), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rsi)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rsi)
	movups	%xmm0, (%rsi)
	leaq	80(%rsp), %r12
	jmp	.LBB0_12
.LBB0_84:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%eax, %eax
	je	.LBB0_111
.LBB0_85:                               #   in Loop: Header=BB0_1 Depth=1
	movl	148(%rsp), %ecx
	xorl	%eax, %eax
	cmpl	%ecx, 112(%rsp)
	jle	.LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %eax
	movl	148(%rsp), %ecx
.LBB0_87:                               #   in Loop: Header=BB0_1 Depth=1
	movl	184(%rsp), %edx
	cmpl	%edx, %ecx
	jle	.LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	$1, %eax
	movl	184(%rsp), %edx
.LBB0_89:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	220(%rsp), %edx
	jle	.LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rbx), %eax
	movl	%eax, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %eax
	movl	%eax, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	jmp	.LBB0_92
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%r12d, %r12d
	leaq	80(%rsp), %r12
	je	.LBB0_37
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %rcx
	movq	%rdi, %rdx
	callq	strcmp
	xorl	%r12d, %r12d
	testl	%eax, %eax
	jle	.LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$1, %r12d
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	$1, %r12d
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rbx), %eax
	movl	%eax, 64(%rsp)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r14), %eax
	movl	%eax, 32(%rbx)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r14)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	leaq	80(%rsp), %r12
	jmp	.LBB0_19
.LBB0_91:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%eax, %eax
	je	.LBB0_111
.LBB0_92:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	148(%rsp), %ecx
	movl	%ecx, %edx
	cmpl	%ecx, %eax
	jle	.LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %edx
	movl	%edx, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %r8d
	movl	%r8d, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%edx, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	148(%rsp), %edx
.LBB0_94:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	184(%rsp), %edx
	jle	.LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	jmp	.LBB0_97
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%r12d, %r12d
	leaq	80(%rsp), %r12
	je	.LBB0_37
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %rcx
	movq	%rdi, %rdx
	callq	strcmp
	movl	%eax, %r12d
	testl	%eax, %eax
	jle	.LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rdi), %eax
	movl	%eax, 64(%rsp)
	movups	(%rdi), %xmm0
	movups	16(%rdi), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%rdi)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	leaq	80(%rsp), %r12
	jmp	.LBB0_24
.LBB0_96:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	%ecx, %eax
	jle	.LBB0_111
.LBB0_97:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	cmpl	148(%rsp), %eax
	jle	.LBB0_111
# %bb.98:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	jmp	.LBB0_111
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	testl	%r12d, %r12d
	leaq	80(%rsp), %r12
	jle	.LBB0_37
.LBB0_24:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %rcx
	movq	%rdi, %rdx
	callq	strcmp
	testl	%eax, %eax
	jg	.LBB0_25
.LBB0_37:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	260(%rsp), %rbp
	jmp	.LBB0_111
.LBB0_25:                               #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %eax
	movl	%eax, 64(%rsp)
	movaps	80(%rsp), %xmm0
	movaps	96(%rsp), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rdi), %ecx
	movl	%ecx, 112(%rsp)
	movups	(%rdi), %xmm2
	movups	16(%rdi), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm2, 80(%rsp)
	movl	%eax, 32(%rdi)
	movups	%xmm1, 16(%rdi)
	movups	%xmm0, (%rdi)
	leaq	260(%rsp), %rbp
	jmp	.LBB0_111
.LBB0_109:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$312, %rsp                      # imm = 0x138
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
	.long	.LBB0_26-.LJTI0_0
	.long	.LBB0_38-.LJTI0_0
	.long	.LBB0_99-.LJTI0_0
	.long	.LBB0_109-.LJTI0_0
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
	.def	sortName;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	sortName                        # -- Begin function sortName
	.p2align	4
sortName:                               # @sortName
.seh_proc sortName
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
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
	subq	$80, %rsp
	.seh_stackalloc 80
	.seh_endprologue
	cmpl	$2, %edx
	jl	.LBB3_8
# %bb.1:
	movl	%edx, %esi
	movq	%rcx, %rdi
	leal	-2(%rsi), %r15d
	decl	%esi
	.p2align	4
.LBB3_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_4 Depth 2
	xorl	%r12d, %r12d
	movq	%rdi, %r14
	xorl	%ebp, %ebp
	jmp	.LBB3_4
	.p2align	4
.LBB3_6:                                #   in Loop: Header=BB3_4 Depth=2
	incq	%r12
	movq	%rbx, %r14
	cmpq	%r12, %rsi
	je	.LBB3_7
.LBB3_4:                                #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	leaq	36(%r14), %rbx
	movq	%r14, %rcx
	movq	%rbx, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB3_6
# %bb.5:                                #   in Loop: Header=BB3_4 Depth=2
	movl	32(%r14), %eax
	movl	%eax, 64(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%rbx), %eax
	movl	%eax, 32(%r14)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	%xmm1, 16(%r14)
	movups	%xmm0, (%r14)
	movl	64(%rsp), %eax
	movl	%eax, 32(%rbx)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%rbx)
	movups	%xmm0, (%rbx)
	incl	%ebp
	jmp	.LBB3_6
	.p2align	4
.LBB3_7:                                #   in Loop: Header=BB3_3 Depth=1
	testl	%ebp, %ebp
	je	.LBB3_8
# %bb.2:                                #   in Loop: Header=BB3_3 Depth=1
	decq	%rsi
	testl	%r15d, %r15d
	leal	-1(%r15), %eax
	movl	%eax, %r15d
	jg	.LBB3_3
.LBB3_8:
	.seh_startepilogue
	addq	$80, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortDob;
	.scl	2;
	.type	32;
	.endef
	.globl	sortDob                         # -- Begin function sortDob
	.p2align	4
sortDob:                                # @sortDob
.seh_proc sortDob
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
                                        # kill: def $edx killed $edx def $rdx
	cmpl	$2, %edx
	jl	.LBB4_12
# %bb.1:
	leal	-2(%rdx), %eax
	decl	%edx
	.p2align	4
.LBB4_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_4 Depth 2
	xorl	%r8d, %r8d
	movq	%rcx, %r10
	xorl	%r9d, %r9d
	jmp	.LBB4_4
	.p2align	4
.LBB4_9:                                #   in Loop: Header=BB4_4 Depth=2
	movl	32(%r11), %esi
	movl	%esi, 32(%rsp)
	movups	(%r11), %xmm0
	movups	16(%r11), %xmm1
	movaps	%xmm1, 16(%rsp)
	movaps	%xmm0, (%rsp)
	movl	32(%r10), %esi
	movl	%esi, 32(%r11)
	movups	(%r10), %xmm0
	movups	16(%r10), %xmm1
	movups	%xmm1, 16(%r11)
	movups	%xmm0, (%r11)
	movl	32(%rsp), %r11d
	movl	%r11d, 32(%r10)
	movaps	(%rsp), %xmm0
	movaps	16(%rsp), %xmm1
	movups	%xmm1, 16(%r10)
	movups	%xmm0, (%r10)
	incl	%r9d
.LBB4_10:                               #   in Loop: Header=BB4_4 Depth=2
	incq	%r8
	cmpq	%r8, %rdx
	je	.LBB4_11
.LBB4_4:                                #   Parent Loop BB4_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%r10, %r11
	addq	$36, %r10
	movl	64(%r11), %esi
	cmpl	%esi, 28(%r11)
	jl	.LBB4_9
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=2
	jg	.LBB4_10
# %bb.6:                                #   in Loop: Header=BB4_4 Depth=2
	movl	60(%r11), %esi
	cmpl	%esi, 24(%r11)
	jl	.LBB4_9
# %bb.7:                                #   in Loop: Header=BB4_4 Depth=2
	jg	.LBB4_10
# %bb.8:                                #   in Loop: Header=BB4_4 Depth=2
	movl	56(%r11), %esi
	cmpl	%esi, 20(%r11)
	jl	.LBB4_9
	jmp	.LBB4_10
	.p2align	4
.LBB4_11:                               #   in Loop: Header=BB4_3 Depth=1
	testl	%r9d, %r9d
	je	.LBB4_12
# %bb.2:                                #   in Loop: Header=BB4_3 Depth=1
	decq	%rdx
	testl	%eax, %eax
	leal	-1(%rax), %eax
                                        # kill: def $eax killed $eax def $rax
	jg	.LBB4_3
.LBB4_12:
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortGrade;
	.scl	2;
	.type	32;
	.endef
	.globl	sortGrade                       # -- Begin function sortGrade
	.p2align	4
sortGrade:                              # @sortGrade
.seh_proc sortGrade
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
                                        # kill: def $edx killed $edx def $rdx
	cmpl	$2, %edx
	jl	.LBB5_8
# %bb.1:
	leal	-2(%rdx), %eax
	decl	%edx
	.p2align	4
.LBB5_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_4 Depth 2
	xorl	%r8d, %r8d
	movq	%rcx, %r11
	xorl	%r9d, %r9d
	jmp	.LBB5_4
	.p2align	4
.LBB5_6:                                #   in Loop: Header=BB5_4 Depth=2
	incq	%r8
	movq	%r10, %r11
	cmpq	%r8, %rdx
	je	.LBB5_7
.LBB5_4:                                #   Parent Loop BB5_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	32(%r11), %esi
	leaq	36(%r11), %r10
	cmpl	68(%r11), %esi
	jle	.LBB5_6
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=2
	movl	32(%r11), %esi
	movl	%esi, 32(%rsp)
	movups	(%r11), %xmm0
	movups	16(%r11), %xmm1
	movaps	%xmm1, 16(%rsp)
	movaps	%xmm0, (%rsp)
	movl	32(%r10), %esi
	movl	%esi, 32(%r11)
	movups	(%r10), %xmm0
	movups	16(%r10), %xmm1
	movups	%xmm1, 16(%r11)
	movups	%xmm0, (%r11)
	movl	32(%rsp), %r11d
	movl	%r11d, 32(%r10)
	movaps	(%rsp), %xmm0
	movaps	16(%rsp), %xmm1
	movups	%xmm1, 16(%r10)
	movups	%xmm0, (%r10)
	incl	%r9d
	jmp	.LBB5_6
	.p2align	4
.LBB5_7:                                #   in Loop: Header=BB5_3 Depth=1
	testl	%r9d, %r9d
	je	.LBB5_8
# %bb.2:                                #   in Loop: Header=BB5_3 Depth=1
	decq	%rdx
	testl	%eax, %eax
	leal	-1(%rax), %eax
                                        # kill: def $eax killed $eax def $rax
	jg	.LBB5_3
.LBB5_8:
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	dateCmp;
	.scl	2;
	.type	32;
	.endef
	.globl	dateCmp                         # -- Begin function dateCmp
	.p2align	4
dateCmp:                                # @dateCmp
# %bb.0:
	movl	8(%rdx), %eax
	cmpl	%eax, 8(%rcx)
	jge	.LBB6_2
# %bb.1:
	movl	$1, %eax
	retq
.LBB6_2:
	movl	$-1, %eax
	jle	.LBB6_3
.LBB6_8:
	retq
.LBB6_3:
	movl	4(%rdx), %r8d
	cmpl	%r8d, 4(%rcx)
	jge	.LBB6_5
# %bb.4:
	movl	$1, %eax
	retq
.LBB6_5:
	jg	.LBB6_8
# %bb.6:
	movl	(%rdx), %edx
	movl	$1, %eax
	cmpl	%edx, (%rcx)
	jl	.LBB6_8
# %bb.7:
	setg	%al
	movzbl	%al, %eax
	negl	%eax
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
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.stu
.L__const.main.stu:
	.asciz	"Sam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	12                              # 0xc
	.long	1                               # 0x1
	.long	1993                            # 0x7c9
	.long	2                               # 0x2
	.asciz	"Pam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	24                              # 0x18
	.long	1                               # 0x1
	.long	1993                            # 0x7c9
	.long	3                               # 0x3
	.asciz	"Adam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	14                              # 0xe
	.long	3                               # 0x3
	.long	1992                            # 0x7c8
	.long	4                               # 0x4
	.asciz	"Tom\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	23                              # 0x17
	.long	1                               # 0x1
	.long	1994                            # 0x7ca
	.long	4                               # 0x4
	.asciz	"Chris\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	2                               # 0x2
	.long	1                               # 0x1
	.long	1992                            # 0x7c8
	.long	3                               # 0x3
	.asciz	"John\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	23                              # 0x17
	.long	2                               # 0x2
	.long	1993                            # 0x7c9
	.long	2                               # 0x2

	.section	.rdata,"dr",discard,"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"
	.globl	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" # @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"
"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@":
	.asciz	"Enter your choice :"

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"
	.globl	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" # @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"
"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@":
	.asciz	"%s\t\t"

	.section	.rdata,"dr",discard,"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"
	.globl	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" # @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"
"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@":
	.asciz	"%d/%d/%d\t\t"

	.section	.rdata,"dr",discard,"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"
	.globl	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" # @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"
"??_C@_03PMGGPEJJ@?$CFd?6?$AA@":
	.asciz	"%d\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Sort by name alphabetically"

.Lstr.1:                                # @str.1
	.asciz	"2.Sort by date of birth, in descending order"

.Lstr.2:                                # @str.2
	.asciz	"3.Sort by grade in ascending order"

.Lstr.3:                                # @str.3
	.asciz	"4.Exit"

.Lstr.4:                                # @str.4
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_yh8kukls\\base.s" # Object name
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
