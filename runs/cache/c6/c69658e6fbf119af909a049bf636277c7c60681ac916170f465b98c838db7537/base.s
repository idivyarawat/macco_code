	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-iterative.c"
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
	subq	$848, %rsp                      # imm = 0x350
	.seh_stackalloc 848
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	cmpl	$0, 44(%rsp)
	jle	.LBB0_6
# %bb.1:                                # %.preheader3
	leaq	48(%rsp), %rdi
	xorl	%ebx, %ebx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %r14
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r15
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	incq	%rbx
	movq	%r14, %rcx
	movl	%ebx, %edx
	callq	printf
	movq	%r15, %rcx
	movq	%rdi, %rdx
	callq	scanf
	movslq	44(%rsp), %rsi
	addq	$4, %rdi
	cmpq	%rsi, %rbx
	jl	.LBB0_2
# %bb.3:
	cmpl	$2, %esi
	jl	.LBB0_6
# %bb.4:                                # %.preheader1
	movl	$1, %edi
	leaq	48(%rsp), %rbx
	leaq	448(%rsp), %r14
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rbx, %rcx
	movq	%r14, %rdx
	movl	%edi, %r8d
	movl	%esi, %r9d
	callq	sortPass
	addl	%edi, %edi
	cmpl	%esi, %edi
	jl	.LBB0_5
.LBB0_6:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_9
# %bb.7:                                # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jl	.LBB0_8
.LBB0_9:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$848, %rsp                      # imm = 0x350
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
	.def	mergeSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	mergeSort                       # -- Begin function mergeSort
	.p2align	4
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$440, %rsp                      # imm = 0x1B8
	.seh_stackalloc 440
	.seh_endprologue
	cmpl	$2, %edx
	jl	.LBB3_3
# %bb.1:                                # %.preheader
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$1, %ebx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	movq	%r14, %rdx
	movl	%ebx, %r8d
	movl	%esi, %r9d
	callq	sortPass
	addl	%ebx, %ebx
	cmpl	%esi, %ebx
	jl	.LBB3_2
.LBB3_3:
	.seh_startepilogue
	addq	$440, %rsp                      # imm = 0x1B8
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortPass;
	.scl	2;
	.type	32;
	.endef
	.globl	sortPass                        # -- Begin function sortPass
	.p2align	4
sortPass:                               # @sortPass
.seh_proc sortPass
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
                                        # kill: def $r8d killed $r8d def $r8
	xorl	%eax, %eax
	cmpl	%r9d, %r8d
	jge	.LBB4_7
# %bb.1:
	leaq	16(%rdx), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	leaq	16(%rcx), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	leaq	12(%rcx), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	leaq	12(%rdx), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	movl	%r8d, %r15d
	jmp	.LBB4_2
	.p2align	4
.LBB4_52:                               #   in Loop: Header=BB4_2 Depth=1
	leal	(%rax,%r8), %r15d
	cmpl	%r9d, %r15d
	jge	.LBB4_7
.LBB4_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_38 Depth 2
                                        #     Child Loop BB4_23 Depth 2
                                        #     Child Loop BB4_28 Depth 2
                                        #     Child Loop BB4_32 Depth 2
                                        #     Child Loop BB4_42 Depth 2
                                        #     Child Loop BB4_47 Depth 2
                                        #     Child Loop BB4_51 Depth 2
	movl	%eax, %r12d
	leal	(%r15,%r8), %eax
	cmpl	%r9d, %eax
	cmovgel	%r9d, %eax
	testl	%r8d, %r8d
	jle	.LBB4_3
# %bb.37:                               #   in Loop: Header=BB4_2 Depth=1
	movslq	%r12d, %r10
	leaq	(%rdx,%r10,4), %rbp
	movl	%r15d, %r14d
	movl	%r12d, %r13d
	.p2align	4
.LBB4_38:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%r13d, %r13
	movl	(%rcx,%r13,4), %r10d
	movslq	%r14d, %r14
	movl	(%rcx,%r14,4), %r11d
	xorl	%esi, %esi
	xorl	%edi, %edi
	cmpl	%r11d, %r10d
	setg	%sil
	setle	%dil
	cmovll	%r10d, %r11d
	addl	%edi, %r13d
	addl	%esi, %r14d
	movl	%r11d, (%rbp)
	incl	%r12d
	cmpl	%r15d, %r13d
	jge	.LBB4_4
# %bb.39:                               #   in Loop: Header=BB4_38 Depth=2
	addq	$4, %rbp
	cmpl	%eax, %r14d
	jl	.LBB4_38
.LBB4_4:                                #   in Loop: Header=BB4_2 Depth=1
	cmpl	%r15d, %r13d
	jl	.LBB4_5
	jmp	.LBB4_34
	.p2align	4
.LBB4_3:                                #   in Loop: Header=BB4_2 Depth=1
	movl	%r12d, %r13d
	movl	%r15d, %r14d
	cmpl	%r15d, %r13d
	jge	.LBB4_34
.LBB4_5:                                #   in Loop: Header=BB4_2 Depth=1
	movslq	%r12d, %r10
	movslq	%r13d, %rbp
	notl	%r13d
	addl	%r15d, %r13d
	cmpl	$7, %r13d
	jb	.LBB4_6
# %bb.21:                               #   in Loop: Header=BB4_2 Depth=1
	leaq	(%rdx,%r10,4), %r11
	leaq	(%rcx,%rbp,4), %rsi
	subq	%rsi, %r11
	cmpq	$32, %r11
	jae	.LBB4_22
.LBB4_6:                                #   in Loop: Header=BB4_2 Depth=1
	movq	%rbp, %r11
	movq	%r10, %r12
.LBB4_25:                               #   in Loop: Header=BB4_2 Depth=1
	movl	%r15d, %r10d
	subl	%r11d, %r10d
	testb	$3, %r10b
	je	.LBB4_26
# %bb.27:                               # %.preheader13
                                        #   in Loop: Header=BB4_2 Depth=1
	leaq	(%rcx,%r11,4), %r10
	leaq	(%rdx,%r12,4), %r13
	movl	%r15d, %esi
	subb	%r11b, %sil
	movzbl	%sil, %esi
	andl	$3, %esi
	shll	$2, %esi
	xorl	%ebp, %ebp
	xorl	%edi, %edi
	.p2align	4
.LBB4_28:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r10,%rdi), %ebx
	movl	%ebx, (%r13,%rdi)
	addq	$4, %rdi
	decq	%rbp
	cmpl	%edi, %esi
	jne	.LBB4_28
# %bb.29:                               # %.loopexit14
                                        #   in Loop: Header=BB4_2 Depth=1
	movq	%r11, %rsi
	subq	%rbp, %rsi
	subq	%rbp, %r12
	jmp	.LBB4_30
.LBB4_26:                               #   in Loop: Header=BB4_2 Depth=1
	movq	%r11, %rsi
.LBB4_30:                               #   in Loop: Header=BB4_2 Depth=1
	subl	%r15d, %r11d
	cmpl	$-4, %r11d
	ja	.LBB4_34
# %bb.31:                               # %.preheader11
                                        #   in Loop: Header=BB4_2 Depth=1
	movq	24(%rsp), %r10                  # 8-byte Reload
	leaq	(%r10,%rsi,4), %r10
	subl	%esi, %r15d
	movq	16(%rsp), %r11                  # 8-byte Reload
	leaq	(%r11,%r12,4), %r11
	xorl	%esi, %esi
	.p2align	4
.LBB4_32:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	-12(%r10,%rsi,4), %edi
	movl	%edi, -12(%r11,%rsi,4)
	movl	-8(%r10,%rsi,4), %edi
	movl	%edi, -8(%r11,%rsi,4)
	movl	-4(%r10,%rsi,4), %edi
	movl	%edi, -4(%r11,%rsi,4)
	movl	(%r10,%rsi,4), %edi
	movl	%edi, (%r11,%rsi,4)
	addq	$4, %rsi
	cmpl	%esi, %r15d
	jne	.LBB4_32
# %bb.33:                               # %.loopexit12
                                        #   in Loop: Header=BB4_2 Depth=1
	addq	%rsi, %r12
	jmp	.LBB4_34
.LBB4_22:                               #   in Loop: Header=BB4_2 Depth=1
	incq	%r13
	movq	%r13, %rsi
	movabsq	$8589934584, %r11               # imm = 0x1FFFFFFF8
	andq	%r11, %rsi
	leaq	(%rsi,%rbp), %r11
	shlq	$2, %rbp
	leaq	(%rsi,%r10), %r12
	shlq	$2, %r10
	addq	8(%rsp), %r10                   # 8-byte Folded Reload
	addq	(%rsp), %rbp                    # 8-byte Folded Reload
	xorl	%edi, %edi
	.p2align	4
.LBB4_23:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movups	-16(%rbp,%rdi,4), %xmm0
	movups	(%rbp,%rdi,4), %xmm1
	movups	%xmm0, -16(%r10,%rdi,4)
	movups	%xmm1, (%r10,%rdi,4)
	addq	$8, %rdi
	cmpq	%rdi, %rsi
	jne	.LBB4_23
# %bb.24:                               #   in Loop: Header=BB4_2 Depth=1
	cmpq	%rsi, %r13
	jne	.LBB4_25
	.p2align	4
.LBB4_34:                               #   in Loop: Header=BB4_2 Depth=1
	cmpl	%eax, %r14d
	jge	.LBB4_52
# %bb.35:                               #   in Loop: Header=BB4_2 Depth=1
	movslq	%r12d, %r10
	movslq	%r14d, %r11
	notl	%r14d
	addl	%eax, %r14d
	cmpl	$7, %r14d
	jb	.LBB4_36
# %bb.40:                               #   in Loop: Header=BB4_2 Depth=1
	leaq	(%rdx,%r10,4), %rsi
	leaq	(%rcx,%r11,4), %rdi
	subq	%rdi, %rsi
	cmpq	$32, %rsi
	jae	.LBB4_41
.LBB4_36:                               #   in Loop: Header=BB4_2 Depth=1
	movq	%r11, %r12
	movq	%r10, %r15
.LBB4_44:                               #   in Loop: Header=BB4_2 Depth=1
	movl	%eax, %r10d
	subl	%r12d, %r10d
	testb	$3, %r10b
	je	.LBB4_45
# %bb.46:                               # %.preheader9
                                        #   in Loop: Header=BB4_2 Depth=1
	leaq	(%rcx,%r12,4), %r10
	leaq	(%rdx,%r15,4), %r11
	movl	%eax, %ebx
	subb	%r12b, %bl
	movzbl	%bl, %esi
	andl	$3, %esi
	shll	$2, %esi
	xorl	%r14d, %r14d
	xorl	%edi, %edi
	.p2align	4
.LBB4_47:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r10,%rdi), %ebx
	movl	%ebx, (%r11,%rdi)
	addq	$4, %rdi
	decq	%r14
	cmpl	%edi, %esi
	jne	.LBB4_47
# %bb.48:                               # %.loopexit10
                                        #   in Loop: Header=BB4_2 Depth=1
	movq	%r12, %rsi
	subq	%r14, %rsi
	subq	%r14, %r15
	jmp	.LBB4_49
.LBB4_45:                               #   in Loop: Header=BB4_2 Depth=1
	movq	%r12, %rsi
.LBB4_49:                               #   in Loop: Header=BB4_2 Depth=1
	subl	%eax, %r12d
	cmpl	$-4, %r12d
	ja	.LBB4_52
# %bb.50:                               # %.preheader7
                                        #   in Loop: Header=BB4_2 Depth=1
	movq	24(%rsp), %r10                  # 8-byte Reload
	leaq	(%r10,%rsi,4), %r10
	movl	%eax, %r11d
	subl	%esi, %r11d
	movq	16(%rsp), %rsi                  # 8-byte Reload
	leaq	(%rsi,%r15,4), %rsi
	xorl	%r14d, %r14d
	.p2align	4
.LBB4_51:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	-12(%r10,%r14,4), %edi
	movl	%edi, -12(%rsi,%r14,4)
	movl	-8(%r10,%r14,4), %edi
	movl	%edi, -8(%rsi,%r14,4)
	movl	-4(%r10,%r14,4), %edi
	movl	%edi, -4(%rsi,%r14,4)
	movl	(%r10,%r14,4), %edi
	movl	%edi, (%rsi,%r14,4)
	addq	$4, %r14
	cmpl	%r14d, %r11d
	jne	.LBB4_51
	jmp	.LBB4_52
.LBB4_41:                               #   in Loop: Header=BB4_2 Depth=1
	incq	%r14
	movq	%r14, %rsi
	movabsq	$8589934584, %rdi               # imm = 0x1FFFFFFF8
	andq	%rdi, %rsi
	leaq	(%rsi,%r11), %r12
	shlq	$2, %r11
	leaq	(%rsi,%r10), %r15
	shlq	$2, %r10
	addq	8(%rsp), %r10                   # 8-byte Folded Reload
	addq	(%rsp), %r11                    # 8-byte Folded Reload
	xorl	%edi, %edi
	.p2align	4
.LBB4_42:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movups	-16(%r11,%rdi,4), %xmm0
	movups	(%r11,%rdi,4), %xmm1
	movups	%xmm0, -16(%r10,%rdi,4)
	movups	%xmm1, (%r10,%rdi,4)
	addq	$8, %rdi
	cmpq	%rdi, %rsi
	jne	.LBB4_42
# %bb.43:                               #   in Loop: Header=BB4_2 Depth=1
	cmpq	%rsi, %r14
	je	.LBB4_52
	jmp	.LBB4_44
.LBB4_7:
	cmpl	%r9d, %eax
	jge	.LBB4_18
# %bb.8:
	movslq	%eax, %rsi
	movslq	%r9d, %rax
	movq	%rax, %r10
	subq	%rsi, %r10
	cmpq	$8, %r10
	setb	%r8b
	movq	%rdx, %r11
	subq	%rcx, %r11
	cmpq	$32, %r11
	setb	%r11b
	orb	%r8b, %r11b
	je	.LBB4_10
# %bb.9:
	movq	%rsi, %r8
	jmp	.LBB4_13
.LBB4_10:
	movq	%r10, %r11
	andq	$-8, %r11
	leaq	(%r11,%rsi), %r8
	leaq	(%rdx,%rsi,4), %rdi
	addq	$16, %rdi
	leaq	(%rcx,%rsi,4), %rsi
	addq	$16, %rsi
	xorl	%ebx, %ebx
	.p2align	4
.LBB4_11:                               # =>This Inner Loop Header: Depth=1
	movups	-16(%rsi,%rbx,4), %xmm0
	movups	(%rsi,%rbx,4), %xmm1
	movups	%xmm0, -16(%rdi,%rbx,4)
	movups	%xmm1, (%rdi,%rbx,4)
	addq	$8, %rbx
	cmpq	%rbx, %r11
	jne	.LBB4_11
# %bb.12:
	cmpq	%r11, %r10
	je	.LBB4_18
.LBB4_13:
	movl	%r9d, %r11d
	subl	%r8d, %r11d
	movq	%r8, %r10
	andl	$3, %r11d
	je	.LBB4_16
# %bb.14:                               # %.preheader5
	movq	%r8, %r10
	.p2align	4
.LBB4_15:                               # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%r10,4), %esi
	movl	%esi, (%rdx,%r10,4)
	incq	%r10
	decq	%r11
	jne	.LBB4_15
.LBB4_16:
	subq	%rax, %r8
	cmpq	$-4, %r8
	ja	.LBB4_18
	.p2align	4
.LBB4_17:                               # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%r10,4), %r8d
	movl	%r8d, (%rdx,%r10,4)
	movl	4(%rcx,%r10,4), %r8d
	movl	%r8d, 4(%rdx,%r10,4)
	movl	8(%rcx,%r10,4), %r8d
	movl	%r8d, 8(%rdx,%r10,4)
	movl	12(%rcx,%r10,4), %r8d
	movl	%r8d, 12(%rdx,%r10,4)
	addq	$4, %r10
	cmpq	%r10, %rax
	jne	.LBB4_17
.LBB4_18:
	testl	%r9d, %r9d
	jle	.LBB4_61
# %bb.19:
	movl	%r9d, %eax
	cmpl	$8, %r9d
	setb	%r8b
	movq	%rcx, %r9
	subq	%rdx, %r9
	cmpq	$32, %r9
	setb	%r9b
	orb	%r8b, %r9b
	je	.LBB4_53
# %bb.20:
	xorl	%r8d, %r8d
	jmp	.LBB4_56
.LBB4_53:
	movl	%eax, %r8d
	andl	$2147483640, %r8d               # imm = 0x7FFFFFF8
	movl	%eax, %r9d
	shrl	$3, %r9d
	andl	$268435455, %r9d                # imm = 0xFFFFFFF
	shlq	$5, %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB4_54:                               # =>This Inner Loop Header: Depth=1
	movups	(%rdx,%r10), %xmm0
	movups	16(%rdx,%r10), %xmm1
	movups	%xmm0, (%rcx,%r10)
	movups	%xmm1, 16(%rcx,%r10)
	addq	$32, %r10
	cmpq	%r10, %r9
	jne	.LBB4_54
# %bb.55:
	cmpl	%eax, %r8d
	je	.LBB4_61
.LBB4_56:
	movq	%rax, %r10
	movq	%r8, %r9
	andq	$3, %r10
	je	.LBB4_59
# %bb.57:                               # %.preheader1
	movq	%r8, %r9
	.p2align	4
.LBB4_58:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r9,4), %r11d
	movl	%r11d, (%rcx,%r9,4)
	incq	%r9
	decq	%r10
	jne	.LBB4_58
.LBB4_59:
	subq	%rax, %r8
	cmpq	$-4, %r8
	ja	.LBB4_61
	.p2align	4
.LBB4_60:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r9,4), %r8d
	movl	%r8d, (%rcx,%r9,4)
	movl	4(%rdx,%r9,4), %r8d
	movl	%r8d, 4(%rcx,%r9,4)
	movl	8(%rdx,%r9,4), %r8d
	movl	%r8d, 8(%rcx,%r9,4)
	movl	12(%rdx,%r9,4), %r8d
	movl	%r8d, 12(%rcx,%r9,4)
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB4_60
.LBB4_61:
	.seh_startepilogue
	addq	$32, %rsp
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
	.seh_endproc
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
.seh_proc merge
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
	.seh_endprologue
                                        # kill: def $r9d killed $r9d def $r9
                                        # kill: def $r8d killed $r8d def $r8
	movl	104(%rsp), %eax
	movl	96(%rsp), %r10d
	cmpl	%r9d, %r8d
	setg	%r11b
	cmpl	%eax, %r10d
	setg	%bl
	orb	%r11b, %bl
	jne	.LBB5_1
# %bb.20:
	movslq	%r8d, %r11
	leaq	(%rdx,%r11,4), %rsi
	movl	%r8d, %r11d
	.p2align	4
.LBB5_21:                               # =>This Inner Loop Header: Depth=1
	movslq	%r11d, %r11
	movl	(%rcx,%r11,4), %edi
	movslq	%r10d, %r10
	movl	(%rcx,%r10,4), %ebx
	xorl	%ebp, %ebp
	xorl	%r14d, %r14d
	cmpl	%ebx, %edi
	setg	%bpl
	setle	%r14b
	cmovll	%edi, %ebx
	addl	%r14d, %r11d
	addl	%ebp, %r10d
	movl	%ebx, (%rsi)
	incl	%r8d
	cmpl	%r9d, %r11d
	jg	.LBB5_2
# %bb.22:                               #   in Loop: Header=BB5_21 Depth=1
	addq	$4, %rsi
	cmpl	%eax, %r10d
	jle	.LBB5_21
	jmp	.LBB5_2
.LBB5_1:
	movl	%r8d, %r11d
.LBB5_2:
	movl	%r9d, %esi
	subl	%r11d, %esi
	jl	.LBB5_17
# %bb.3:
	movslq	%r8d, %rdi
	movslq	%r11d, %r14
	cmpl	$11, %esi
	jb	.LBB5_4
# %bb.5:
	leaq	(%rdx,%rdi,4), %r8
	leaq	(%rcx,%r14,4), %r11
	subq	%r11, %r8
	cmpq	$32, %r8
	jae	.LBB5_6
.LBB5_4:
	movq	%r14, %r11
	movq	%rdi, %r8
.LBB5_9:
	movl	%r9d, %esi
	subl	%r11d, %esi
	leal	1(%rsi), %edi
	testb	$3, %dil
	je	.LBB5_13
# %bb.10:                               # %.preheader3
	leaq	(%rcx,%r11,4), %rdi
	leaq	(%rdx,%r8,4), %rbx
	movl	%r9d, %ebp
	subb	%r11b, %bpl
	incb	%bpl
	movzbl	%bpl, %r14d
	andl	$3, %r14d
	shll	$2, %r14d
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	.p2align	4
.LBB5_11:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdi,%r12), %ebp
	movl	%ebp, (%rbx,%r12)
	addq	$4, %r12
	decq	%r15
	cmpl	%r12d, %r14d
	jne	.LBB5_11
# %bb.12:                               # %.loopexit4
	subq	%r15, %r11
	subq	%r15, %r8
.LBB5_13:
	cmpl	$3, %esi
	jb	.LBB5_17
# %bb.14:
	leaq	(%rcx,%r11,4), %rsi
	addq	$12, %rsi
	subl	%r11d, %r9d
	incl	%r9d
	leaq	(%rdx,%r8,4), %rdi
	addq	$12, %rdi
	xorl	%r11d, %r11d
	.p2align	4
.LBB5_15:                               # =>This Inner Loop Header: Depth=1
	movl	-12(%rsi,%r11,4), %ebx
	movl	%ebx, -12(%rdi,%r11,4)
	movl	-8(%rsi,%r11,4), %ebx
	movl	%ebx, -8(%rdi,%r11,4)
	movl	-4(%rsi,%r11,4), %ebx
	movl	%ebx, -4(%rdi,%r11,4)
	movl	(%rsi,%r11,4), %ebx
	movl	%ebx, (%rdi,%r11,4)
	addq	$4, %r11
	cmpl	%r11d, %r9d
	jne	.LBB5_15
# %bb.16:                               # %.loopexit2
	addq	%r11, %r8
	jmp	.LBB5_17
.LBB5_6:
	incq	%rsi
	movq	%rsi, %rbx
	andq	$-8, %rbx
	leaq	(%rbx,%r14), %r11
	shlq	$2, %r14
	leaq	(%rbx,%rdi), %r8
	shlq	$2, %rdi
	addq	%rdx, %rdi
	addq	$16, %rdi
	addq	%rcx, %r14
	addq	$16, %r14
	xorl	%r15d, %r15d
	.p2align	4
.LBB5_7:                                # =>This Inner Loop Header: Depth=1
	movups	-16(%r14,%r15,4), %xmm0
	movups	(%r14,%r15,4), %xmm1
	movups	%xmm0, -16(%rdi,%r15,4)
	movups	%xmm1, (%rdi,%r15,4)
	addq	$8, %r15
	cmpq	%r15, %rbx
	jne	.LBB5_7
# %bb.8:
	cmpq	%rbx, %rsi
	jne	.LBB5_9
.LBB5_17:
	movl	%eax, %r11d
	subl	%r10d, %r11d
	jl	.LBB5_34
# %bb.18:
	movslq	%r8d, %rsi
	movslq	%r10d, %rdi
	cmpl	$11, %r11d
	jb	.LBB5_19
# %bb.23:
	leaq	(%rdx,%rsi,4), %r8
	leaq	(%rcx,%rdi,4), %r9
	subq	%r9, %r8
	cmpq	$32, %r8
	jae	.LBB5_24
.LBB5_19:
	movq	%rdi, %r8
	movq	%rsi, %r9
.LBB5_27:
	movl	%eax, %r10d
	subl	%r8d, %r10d
	leal	1(%r10), %r11d
	testb	$3, %r11b
	je	.LBB5_31
# %bb.28:                               # %.preheader
	leaq	(%rcx,%r8,4), %r11
	leaq	(%rdx,%r9,4), %rsi
	movl	%eax, %ebx
	subb	%r8b, %bl
	incb	%bl
	movzbl	%bl, %edi
	andl	$3, %edi
	shll	$2, %edi
	xorl	%ebx, %ebx
	xorl	%r14d, %r14d
	.p2align	4
.LBB5_29:                               # =>This Inner Loop Header: Depth=1
	movl	(%r11,%r14), %ebp
	movl	%ebp, (%rsi,%r14)
	addq	$4, %r14
	decq	%rbx
	cmpl	%r14d, %edi
	jne	.LBB5_29
# %bb.30:                               # %.loopexit1
	subq	%rbx, %r8
	subq	%rbx, %r9
.LBB5_31:
	cmpl	$3, %r10d
	jb	.LBB5_34
# %bb.32:
	leaq	(%rcx,%r8,4), %rcx
	addq	$12, %rcx
	subl	%r8d, %eax
	incl	%eax
	leaq	(%rdx,%r9,4), %rdx
	addq	$12, %rdx
	xorl	%r8d, %r8d
	.p2align	4
.LBB5_33:                               # =>This Inner Loop Header: Depth=1
	movl	-12(%rcx,%r8,4), %r9d
	movl	%r9d, -12(%rdx,%r8,4)
	movl	-8(%rcx,%r8,4), %r9d
	movl	%r9d, -8(%rdx,%r8,4)
	movl	-4(%rcx,%r8,4), %r9d
	movl	%r9d, -4(%rdx,%r8,4)
	movl	(%rcx,%r8,4), %r9d
	movl	%r9d, (%rdx,%r8,4)
	addq	$4, %r8
	cmpl	%r8d, %eax
	jne	.LBB5_33
	jmp	.LBB5_34
.LBB5_24:
	incq	%r11
	movq	%r11, %r10
	andq	$-8, %r10
	leaq	(%r10,%rdi), %r8
	shlq	$2, %rdi
	leaq	(%r10,%rsi), %r9
	shlq	$2, %rsi
	addq	%rdx, %rsi
	addq	$16, %rsi
	addq	%rcx, %rdi
	addq	$16, %rdi
	xorl	%ebx, %ebx
	.p2align	4
.LBB5_25:                               # =>This Inner Loop Header: Depth=1
	movups	-16(%rdi,%rbx,4), %xmm0
	movups	(%rdi,%rbx,4), %xmm1
	movups	%xmm0, -16(%rsi,%rbx,4)
	movups	%xmm1, (%rsi,%rbx,4)
	addq	$8, %rbx
	cmpq	%rbx, %r10
	jne	.LBB5_25
# %bb.26:
	cmpq	%r10, %r11
	jne	.LBB5_27
.LBB5_34:
	.seh_startepilogue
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
	.def	copy;
	.scl	2;
	.type	32;
	.endef
	.globl	copy                            # -- Begin function copy
	.p2align	4
copy:                                   # @copy
# %bb.0:
	testl	%r8d, %r8d
	jle	.LBB6_11
# %bb.1:
	movl	%r8d, %eax
	cmpl	$8, %r8d
	setb	%r8b
	movq	%rcx, %r9
	subq	%rdx, %r9
	cmpq	$32, %r9
	setb	%r9b
	orb	%r8b, %r9b
	je	.LBB6_3
# %bb.2:
	xorl	%r8d, %r8d
	jmp	.LBB6_6
.LBB6_3:
	movl	%eax, %r8d
	andl	$2147483640, %r8d               # imm = 0x7FFFFFF8
	movl	%eax, %r9d
	shrl	$3, %r9d
	andl	$268435455, %r9d                # imm = 0xFFFFFFF
	shlq	$5, %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB6_4:                                # =>This Inner Loop Header: Depth=1
	movups	(%rdx,%r10), %xmm0
	movups	16(%rdx,%r10), %xmm1
	movups	%xmm0, (%rcx,%r10)
	movups	%xmm1, 16(%rcx,%r10)
	addq	$32, %r10
	cmpq	%r10, %r9
	jne	.LBB6_4
# %bb.5:
	cmpl	%eax, %r8d
	je	.LBB6_11
.LBB6_6:
	movq	%rax, %r10
	movq	%r8, %r9
	andq	$3, %r10
	je	.LBB6_9
# %bb.7:                                # %.preheader1
	movq	%r8, %r9
	.p2align	4
.LBB6_8:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r9,4), %r11d
	movl	%r11d, (%rcx,%r9,4)
	incq	%r9
	decq	%r10
	jne	.LBB6_8
.LBB6_9:
	subq	%rax, %r8
	cmpq	$-4, %r8
	ja	.LBB6_11
	.p2align	4
.LBB6_10:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r9,4), %r8d
	movl	%r8d, (%rcx,%r9,4)
	movl	4(%rdx,%r9,4), %r8d
	movl	%r8d, 4(%rcx,%r9,4)
	movl	8(%rdx,%r9,4), %r8d
	movl	%r8d, 8(%rcx,%r9,4)
	movl	12(%rdx,%r9,4), %r8d
	movl	%r8d, 12(%rcx,%r9,4)
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB6_10
.LBB6_11:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_u1ywuvd1\\base.s" # Object name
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
