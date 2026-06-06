	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"infix-to-postfix.c"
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
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	leaq	"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@"(%rip), %rcx
	callq	printf
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	leaq	32(%rsp), %rcx
	movl	$100, %edx
	movq	%rax, %r8
	callq	fgets
	testq	%rax, %rax
	je	.LBB0_2
# %bb.1:
	leaq	"??_C@_02PCIJFNDE@?$AN?6?$AA@"(%rip), %rdx
	leaq	32(%rsp), %rsi
	movq	%rsi, %rcx
	callq	strcspn
	movb	$0, 32(%rsp,%rax)
	leaq	144(%rsp), %rdi
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	infixToPostfix
	leaq	"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@"(%rip), %rcx
	movq	%rdi, %rdx
	callq	printf
	movq	%rdi, %rcx
	callq	evaluatePostfix
	leaq	"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
.LBB0_2:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$248, %rsp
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
	.def	infixToPostfix;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	infixToPostfix                  # -- Begin function infixToPostfix
	.p2align	4
infixToPostfix:                         # @infixToPostfix
.seh_proc infixToPostfix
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
	movq	%rdx, %rsi
	cmpb	$0, (%rcx)
	je	.LBB2_34
# %bb.1:                                # %.preheader6
	movq	%rcx, %rdi
	xorl	%r14d, %r14d
	leaq	.LJTI2_0(%rip), %r15
	leaq	stack(%rip), %r12
	movl	$1057, %r13d                    # imm = 0x421
	movl	$320, %ebp                      # imm = 0x140
	xorl	%ebx, %ebx
	jmp	.LBB2_6
.LBB2_31:                               #   in Loop: Header=BB2_6 Depth=1
	movl	%ebx, %eax
	incl	%ebx
	movb	%dl, (%rsi,%rax)
	.p2align	4
.LBB2_5:                                #   in Loop: Header=BB2_6 Depth=1
	incl	%r14d
	movq	%rdi, %rcx
	callq	strlen
	cmpq	%r14, %rax
	jbe	.LBB2_35
.LBB2_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_28 Depth 2
                                        #     Child Loop BB2_10 Depth 2
	movzbl	(%rdi,%r14), %edx
	movzbl	%dl, %ecx
	leal	-9(%rcx), %r8d
	cmpl	$85, %r8d
	ja	.LBB2_31
# %bb.7:                                #   in Loop: Header=BB2_6 Depth=1
	movsbl	%dl, %eax
	movslq	(%r15,%r8,4), %r8
	addq	%r15, %r8
	jmpq	*%r8
.LBB2_8:                                #   in Loop: Header=BB2_6 Depth=1
	movl	top(%rip), %edx
	cmpl	$-1, %edx
	je	.LBB2_2
# %bb.9:                                # %.preheader4
                                        #   in Loop: Header=BB2_6 Depth=1
	addl	$-37, %ecx
	.p2align	4
.LBB2_10:                               #   Parent Loop BB2_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%edx, %r8
	movzbl	(%r12,%r8,4), %r8d
	leal	-37(%r8), %r10d
	cmpl	$57, %r10d
	ja	.LBB2_24
# %bb.11:                               #   in Loop: Header=BB2_10 Depth=2
	btq	%r10, %r13
	jb	.LBB2_15
# %bb.12:                               #   in Loop: Header=BB2_10 Depth=2
	movl	$1, %r9d
	btq	%r10, %rbp
	jb	.LBB2_16
# %bb.13:                               #   in Loop: Header=BB2_10 Depth=2
	cmpq	$57, %r10
	jne	.LBB2_24
# %bb.14:                               #   in Loop: Header=BB2_10 Depth=2
	movl	$3, %r9d
	cmpl	$57, %ecx
	jbe	.LBB2_17
	jmp	.LBB2_25
	.p2align	4
.LBB2_15:                               #   in Loop: Header=BB2_10 Depth=2
	movl	$2, %r9d
.LBB2_16:                               #   in Loop: Header=BB2_10 Depth=2
	cmpl	$57, %ecx
	ja	.LBB2_25
.LBB2_17:                               #   in Loop: Header=BB2_10 Depth=2
	btq	%rcx, %r13
	jb	.LBB2_21
# %bb.18:                               #   in Loop: Header=BB2_10 Depth=2
	movl	$1, %r10d
	btq	%rcx, %rbp
	jb	.LBB2_22
# %bb.19:                               #   in Loop: Header=BB2_10 Depth=2
	cmpq	$57, %rcx
	jne	.LBB2_25
# %bb.20:                               #   in Loop: Header=BB2_10 Depth=2
	movl	$3, %r10d
	cmpl	%r10d, %r9d
	jae	.LBB2_23
	jmp	.LBB2_26
	.p2align	4
.LBB2_21:                               #   in Loop: Header=BB2_10 Depth=2
	movl	$2, %r10d
.LBB2_22:                               #   in Loop: Header=BB2_10 Depth=2
	cmpl	%r10d, %r9d
	jb	.LBB2_26
.LBB2_23:                               #   in Loop: Header=BB2_10 Depth=2
	decl	%edx
	movl	%edx, top(%rip)
	movl	%ebx, %edx
	incl	%ebx
	movb	%r8b, (%rsi,%rdx)
	movl	top(%rip), %edx
	cmpl	$-1, %edx
	jne	.LBB2_10
	jmp	.LBB2_2
.LBB2_24:                               #   in Loop: Header=BB2_10 Depth=2
	xorl	%r9d, %r9d
	cmpl	$57, %ecx
	jbe	.LBB2_17
.LBB2_25:                               #   in Loop: Header=BB2_10 Depth=2
	xorl	%r10d, %r10d
	cmpl	%r10d, %r9d
	jae	.LBB2_23
.LBB2_26:                               #   in Loop: Header=BB2_6 Depth=1
	cmpl	$101, %edx
	jl	.LBB2_3
	jmp	.LBB2_40
	.p2align	4
.LBB2_27:                               #   in Loop: Header=BB2_28 Depth=2
	movl	%ebx, %ecx
	incl	%ebx
	movb	%al, (%rsi,%rcx)
.LBB2_28:                               #   Parent Loop BB2_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	top(%rip), %eax
	cmpl	$-1, %eax
	je	.LBB2_39
# %bb.29:                               #   in Loop: Header=BB2_28 Depth=2
	leal	-1(%rax), %ecx
	movl	%ecx, top(%rip)
	cltq
	movzbl	(%r12,%rax,4), %eax
	cmpl	$40, %eax
	jne	.LBB2_27
	jmp	.LBB2_5
	.p2align	4
.LBB2_2:                                #   in Loop: Header=BB2_6 Depth=1
	movl	$-1, %edx
.LBB2_3:                                #   in Loop: Header=BB2_6 Depth=1
	leal	1(%rdx), %ecx
	movl	%ecx, top(%rip)
	movslq	%edx, %rcx
.LBB2_4:                                #   in Loop: Header=BB2_6 Depth=1
	movl	%eax, 4(%r12,%rcx,4)
	jmp	.LBB2_5
.LBB2_32:                               #   in Loop: Header=BB2_6 Depth=1
	movslq	top(%rip), %rcx
	cmpq	$101, %rcx
	jge	.LBB2_40
# %bb.33:                               #   in Loop: Header=BB2_6 Depth=1
	leaq	1(%rcx), %rdx
	movl	%edx, top(%rip)
	jmp	.LBB2_4
.LBB2_34:
	xorl	%ebx, %ebx
.LBB2_35:
	movl	top(%rip), %ecx
	cmpl	$-1, %ecx
	je	.LBB2_38
# %bb.36:
	leaq	stack(%rip), %rax
	.p2align	4
.LBB2_37:                               # =>This Inner Loop Header: Depth=1
	leal	-1(%rcx), %edx
	movl	%edx, top(%rip)
	movslq	%ecx, %rcx
	movzbl	(%rax,%rcx,4), %ecx
	movl	%ebx, %edx
	incl	%ebx
	movb	%cl, (%rsi,%rdx)
	movl	top(%rip), %ecx
	cmpl	$-1, %ecx
	jne	.LBB2_37
.LBB2_38:
	movl	%ebx, %eax
	movb	$0, (%rsi,%rax)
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
.LBB2_39:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
.LBB2_40:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI2_0:
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_32-.LJTI2_0
	.long	.LBB2_28-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_31-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.text
	.seh_endproc
                                        # -- End function
	.def	evaluatePostfix;
	.scl	2;
	.type	32;
	.endef
	.globl	__xmm@00000001000000010000000100000001 # -- Begin function evaluatePostfix
	.section	.rdata,"dr",discard,__xmm@00000001000000010000000100000001
	.p2align	4, 0x0
__xmm@00000001000000010000000100000001:
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.text
	.globl	evaluatePostfix
	.p2align	4
evaluatePostfix:                        # @evaluatePostfix
.seh_proc evaluatePostfix
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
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
	subq	$56, %rsp
	.seh_stackalloc 56
	movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 32
	.seh_endprologue
	movl	top(%rip), %edx
	cmpb	$0, (%rcx)
	je	.LBB3_1
# %bb.2:                                # %.preheader
	movq	%rcx, %rsi
	xorl	%edi, %edi
	leaq	stack(%rip), %rbx
	leaq	.LJTI3_0(%rip), %r14
	movdqa	__xmm@00000001000000010000000100000001(%rip), %xmm6 # xmm6 = [1,1,1,1]
	jmp	.LBB3_3
.LBB3_20:                               #   in Loop: Header=BB3_3 Depth=1
	cmpl	$103, %edx
	jge	.LBB3_5
# %bb.21:                               #   in Loop: Header=BB3_3 Depth=1
	cltd
	idivl	%r9d
.LBB3_15:                               #   in Loop: Header=BB3_3 Depth=1
	movl	%ecx, top(%rip)
	movl	%eax, (%rbx,%r8,4)
.LBB3_33:                               #   in Loop: Header=BB3_3 Depth=1
	movl	%ecx, %r15d
.LBB3_34:                               #   in Loop: Header=BB3_3 Depth=1
	incl	%edi
	movq	%rsi, %rcx
	callq	strlen
	movl	%r15d, %edx
	cmpq	%rdi, %rax
	jbe	.LBB3_35
.LBB3_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_27 Depth 2
                                        #     Child Loop BB3_30 Depth 2
	movzbl	(%rsi,%rdi), %eax
	addb	$-48, %al
	cmpb	$9, %al
	ja	.LBB3_8
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	cmpl	$101, %edx
	jge	.LBB3_5
# %bb.7:                                #   in Loop: Header=BB3_3 Depth=1
	movzbl	%al, %eax
	leal	1(%rdx), %r15d
	movl	%r15d, top(%rip)
	movslq	%edx, %rcx
	movl	%eax, 4(%rbx,%rcx,4)
	jmp	.LBB3_34
	.p2align	4
.LBB3_8:                                #   in Loop: Header=BB3_3 Depth=1
	cmpl	$-1, %edx
	je	.LBB3_9
# %bb.10:                               #   in Loop: Header=BB3_3 Depth=1
	movl	%edx, %ecx
	subl	$1, %ecx
	movl	%ecx, top(%rip)
	jb	.LBB3_9
# %bb.11:                               #   in Loop: Header=BB3_3 Depth=1
	movslq	%edx, %rax
	movl	(%rbx,%rax,4), %r9d
	leal	-2(%rdx), %r15d
	movl	%r15d, top(%rip)
	movzbl	(%rsi,%rdi), %r10d
	addl	$-37, %r10d
	cmpl	$57, %r10d
	ja	.LBB3_34
# %bb.12:                               #   in Loop: Header=BB3_3 Depth=1
	movslq	%ecx, %r8
	movl	(%rbx,%r8,4), %eax
	movslq	(%r14,%r10,4), %r10
	addq	%r14, %r10
	jmpq	*%r10
.LBB3_22:                               #   in Loop: Header=BB3_3 Depth=1
	cmpl	$103, %edx
	jge	.LBB3_5
# %bb.23:                               #   in Loop: Header=BB3_3 Depth=1
	cltd
	idivl	%r9d
	movl	%ecx, top(%rip)
	movl	%edx, (%rbx,%r8,4)
	jmp	.LBB3_33
.LBB3_13:                               #   in Loop: Header=BB3_3 Depth=1
	cmpl	$103, %edx
	jge	.LBB3_5
# %bb.14:                               #   in Loop: Header=BB3_3 Depth=1
	addl	%r9d, %eax
	jmp	.LBB3_15
.LBB3_24:                               #   in Loop: Header=BB3_3 Depth=1
	movl	$1, %ebp
	testl	%r9d, %r9d
	jle	.LBB3_31
# %bb.25:                               #   in Loop: Header=BB3_3 Depth=1
	movl	$1, %r10d
	cmpl	$8, %r9d
	jb	.LBB3_29
# %bb.26:                               #   in Loop: Header=BB3_3 Depth=1
	movl	%r9d, %r11d
	andl	$2147483640, %r11d              # imm = 0x7FFFFFF8
	leal	1(%r11), %r10d
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm2                # xmm2 = xmm0[0,0,0,0]
	pshufd	$245, %xmm2, %xmm3              # xmm3 = xmm2[1,1,3,3]
	movl	%r11d, %ebp
	movdqa	%xmm6, %xmm1
	movdqa	%xmm6, %xmm0
	.p2align	4
.LBB3_27:                               #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	pshufd	$245, %xmm1, %xmm4              # xmm4 = xmm1[1,1,3,3]
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
	punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
	pshufd	$245, %xmm0, %xmm4              # xmm4 = xmm0[1,1,3,3]
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
	punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
	addl	$-8, %ebp
	jne	.LBB3_27
# %bb.28:                               #   in Loop: Header=BB3_3 Depth=1
	pshufd	$245, %xmm1, %xmm2              # xmm2 = xmm1[1,1,3,3]
	pshufd	$245, %xmm0, %xmm3              # xmm3 = xmm0[1,1,3,3]
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	pmuludq	%xmm0, %xmm1
	pshufd	$170, %xmm3, %xmm0              # xmm0 = xmm3[2,2,2,2]
	pmuludq	%xmm3, %xmm0
	pmuludq	%xmm1, %xmm0
	movd	%xmm0, %ebp
	cmpl	%r11d, %r9d
	je	.LBB3_31
.LBB3_29:                               #   in Loop: Header=BB3_3 Depth=1
	subl	%r10d, %r9d
	incl	%r9d
	.p2align	4
.LBB3_30:                               #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	imull	%eax, %ebp
	decl	%r9d
	jne	.LBB3_30
.LBB3_31:                               #   in Loop: Header=BB3_3 Depth=1
	cmpl	$103, %edx
	jge	.LBB3_5
# %bb.32:                               #   in Loop: Header=BB3_3 Depth=1
	movl	%ecx, top(%rip)
	movl	%ebp, (%rbx,%r8,4)
	jmp	.LBB3_33
.LBB3_18:                               #   in Loop: Header=BB3_3 Depth=1
	cmpl	$103, %edx
	jge	.LBB3_5
# %bb.19:                               #   in Loop: Header=BB3_3 Depth=1
	imull	%r9d, %eax
	jmp	.LBB3_15
.LBB3_16:                               #   in Loop: Header=BB3_3 Depth=1
	cmpl	$103, %edx
	jge	.LBB3_5
# %bb.17:                               #   in Loop: Header=BB3_3 Depth=1
	subl	%r9d, %eax
	jmp	.LBB3_15
.LBB3_1:
	movl	%edx, %r15d
.LBB3_35:
	cmpl	$-1, %r15d
	je	.LBB3_9
# %bb.36:
	leal	-1(%r15), %eax
	movl	%eax, top(%rip)
	movslq	%r15d, %rax
	leaq	stack(%rip), %rcx
	movl	(%rcx,%rax,4), %eax
	movaps	32(%rsp), %xmm6                 # 16-byte Reload
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB3_9:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
.LBB3_5:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI3_0:
	.long	.LBB3_22-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_18-.LJTI3_0
	.long	.LBB3_13-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_16-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_20-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_34-.LJTI3_0
	.long	.LBB3_24-.LJTI3_0
	.text
	.seh_endproc
                                        # -- End function
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	top(%rip), %rax
	cmpq	$101, %rax
	jge	.LBB4_2
# %bb.1:
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	stack(%rip), %rdx
	movl	%ecx, 4(%rdx,%rax,4)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB4_2:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	precedence;
	.scl	2;
	.type	32;
	.endef
	.globl	precedence                      # -- Begin function precedence
	.p2align	4
precedence:                             # @precedence
# %bb.0:
	movzbl	%cl, %ecx
	addl	$-37, %ecx
	cmpl	$57, %ecx
	ja	.LBB5_5
# %bb.1:
	movl	$1057, %eax                     # imm = 0x421
	btq	%rcx, %rax
	jb	.LBB5_7
# %bb.2:
	movl	$1, %eax
	movl	$320, %edx                      # imm = 0x140
	btq	%rcx, %rdx
	jae	.LBB5_3
# %bb.6:
	retq
.LBB5_7:
	movl	$2, %eax
	retq
.LBB5_3:
	cmpq	$57, %rcx
	jne	.LBB5_5
# %bb.4:
	movl	$3, %eax
	retq
.LBB5_5:
	xorl	%eax, %eax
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
	je	.LBB6_2
# %bb.1:
	leal	-1(%rax), %ecx
	movl	%ecx, top(%rip)
	leaq	stack(%rip), %rcx
	movl	(%rcx,%rax,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_2:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
# %bb.0:
	xorl	%eax, %eax
	cmpl	$-1, top(%rip)
	sete	%al
	retq
                                        # -- End function
	.def	power;
	.scl	2;
	.type	32;
	.endef
	.globl	power                           # -- Begin function power
	.p2align	4
power:                                  # @power
# %bb.0:
	movl	$1, %eax
	testl	%edx, %edx
	jle	.LBB8_7
# %bb.1:
	movl	$1, %r8d
	cmpl	$8, %edx
	jb	.LBB8_5
# %bb.2:
	movl	%edx, %r9d
	andl	$2147483640, %r9d               # imm = 0x7FFFFFF8
	leal	1(%r9), %r8d
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm2                # xmm2 = xmm0[0,0,0,0]
	movdqa	__xmm@00000001000000010000000100000001(%rip), %xmm0 # xmm0 = [1,1,1,1]
	pshufd	$245, %xmm2, %xmm3              # xmm3 = xmm2[1,1,3,3]
	movl	%r9d, %eax
	movdqa	%xmm0, %xmm1
	.p2align	4
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	pshufd	$245, %xmm0, %xmm4              # xmm4 = xmm0[1,1,3,3]
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
	punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
	pshufd	$245, %xmm1, %xmm4              # xmm4 = xmm1[1,1,3,3]
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
	punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
	addl	$-8, %eax
	jne	.LBB8_3
# %bb.4:
	pshufd	$245, %xmm0, %xmm2              # xmm2 = xmm0[1,1,3,3]
	pshufd	$245, %xmm1, %xmm3              # xmm3 = xmm1[1,1,3,3]
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0              # xmm0 = xmm1[2,3,2,3]
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1              # xmm1 = xmm3[2,2,2,2]
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r9d, %edx
	je	.LBB8_7
.LBB8_5:
	subl	%r8d, %edx
	incl	%edx
	.p2align	4
.LBB8_6:                                # =>This Inner Loop Header: Depth=1
	imull	%ecx, %eax
	decl	%edx
	jne	.LBB8_6
.LBB8_7:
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
	.data
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	4294967295                      # 0xffffffff

	.section	.rdata,"dr",discard,"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@"
	.globl	"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@" # @"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@"
"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@":
	.asciz	"Enter infix expression: "

	.section	.rdata,"dr",discard,"??_C@_02PCIJFNDE@?$AN?6?$AA@"
	.globl	"??_C@_02PCIJFNDE@?$AN?6?$AA@"  # @"??_C@_02PCIJFNDE@?$AN?6?$AA@"
"??_C@_02PCIJFNDE@?$AN?6?$AA@":
	.asciz	"\r\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@"
	.globl	"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@" # @"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@"
"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@":
	.asciz	"Postfix expression is : %s\n"

	.section	.rdata,"dr",discard,"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@"
	.globl	"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@" # @"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@"
"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@":
	.asciz	"Value of expression : %ld\n"

	.bss
	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	400

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Stack overflow"

.Lstr.1:                                # @str.1
	.asciz	"Stack underflow"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_orr2guvx\\base.s" # Object name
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
