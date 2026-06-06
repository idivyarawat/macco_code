	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-recursive.c"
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
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r8d
	testl	%r8d, %r8d
	jle	.LBB0_3
# %bb.1:                                # %.preheader1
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
	movslq	44(%rsp), %r8
	addq	$4, %rsi
	cmpq	%r8, %rdi
	jl	.LBB0_2
.LBB0_3:
	decl	%r8d
	leaq	48(%rsp), %rcx
	xorl	%edx, %edx
                                        # kill: def $r8d killed $r8d killed $r8
	callq	mergeSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_6
# %bb.4:                                # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jl	.LBB0_5
.LBB0_6:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$432, %rsp                      # imm = 0x1B0
	.seh_stackalloc 432
	.seh_endprologue
	cmpl	%edx, %r8d
	je	.LBB3_9
# %bb.1:
	movl	%r8d, %esi
	movl	%edx, %ebx
	movq	%rcx, %rdi
	leal	(%rsi,%rbx), %eax
	movl	%eax, %r15d
	shrl	$31, %r15d
	addl	%eax, %r15d
	sarl	%r15d
	movl	%r15d, %r8d
	callq	mergeSort
	leal	1(%r15), %r14d
	movq	%rdi, %rcx
	movl	%r14d, %edx
	movl	%esi, %r8d
	callq	mergeSort
	cmpl	%r15d, %ebx
	setg	%al
	cmpl	%esi, %r15d
	setge	%cl
	orb	%al, %cl
	movslq	%ebx, %r12
	jne	.LBB3_2
# %bb.10:
	leaq	(%rsp,%r12,4), %rdx
	addq	$32, %rdx
	movl	%ebx, %eax
	movl	%ebx, %ecx
	.p2align	4
.LBB3_11:                               # =>This Inner Loop Header: Depth=1
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %r8d
	movslq	%r14d, %r14
	movl	(%rdi,%r14,4), %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	cmpl	%r9d, %r8d
	setg	%r10b
	setle	%r11b
	cmovll	%r8d, %r9d
	addl	%r11d, %ecx
	addl	%r10d, %r14d
	movl	%r9d, (%rdx)
	incl	%eax
	cmpl	%r15d, %ecx
	jg	.LBB3_3
# %bb.12:                               #   in Loop: Header=BB3_11 Depth=1
	addq	$4, %rdx
	cmpl	%esi, %r14d
	jle	.LBB3_11
	jmp	.LBB3_3
.LBB3_2:
	movl	%ebx, %ecx
	movl	%ebx, %eax
.LBB3_3:
	subl	%ecx, %r15d
	jge	.LBB3_4
# %bb.5:
	movl	%esi, %r8d
	subl	%r14d, %r8d
	jge	.LBB3_6
.LBB3_7:
	subl	%ebx, %esi
	jl	.LBB3_9
.LBB3_8:
	leaq	(%rdi,%r12,4), %rcx
	leaq	(%rsp,%r12,4), %rdx
	addq	$32, %rdx
	leaq	4(,%rsi,4), %r8
	callq	memcpy
.LBB3_9:
	nop
	.seh_startepilogue
	addq	$432, %rsp                      # imm = 0x1B0
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB3_4:
	movslq	%eax, %r13
	movslq	%ecx, %rax
	leaq	(%rsp,%r13,4), %rcx
	addq	$32, %rcx
	leaq	(%rdi,%rax,4), %rdx
	leaq	4(,%r15,4), %r8
	callq	memcpy
	leal	(%r15,%r13), %eax
	incl	%eax
	movl	%esi, %r8d
	subl	%r14d, %r8d
	jl	.LBB3_7
.LBB3_6:
	cltq
	movslq	%r14d, %rdx
	leaq	(%rsp,%rax,4), %rcx
	addq	$32, %rcx
	leaq	(%rdi,%rdx,4), %rdx
	leaq	4(,%r8,4), %r8
	callq	memcpy
	subl	%ebx, %esi
	jge	.LBB3_8
	jmp	.LBB3_9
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
	jne	.LBB4_1
# %bb.20:
	movslq	%r8d, %r11
	leaq	(%rdx,%r11,4), %rsi
	movl	%r8d, %r11d
	.p2align	4
.LBB4_21:                               # =>This Inner Loop Header: Depth=1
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
	jg	.LBB4_2
# %bb.22:                               #   in Loop: Header=BB4_21 Depth=1
	addq	$4, %rsi
	cmpl	%eax, %r10d
	jle	.LBB4_21
	jmp	.LBB4_2
.LBB4_1:
	movl	%r8d, %r11d
.LBB4_2:
	movl	%r9d, %esi
	subl	%r11d, %esi
	jl	.LBB4_17
# %bb.3:
	movslq	%r8d, %rdi
	movslq	%r11d, %r14
	cmpl	$11, %esi
	jb	.LBB4_4
# %bb.5:
	leaq	(%rdx,%rdi,4), %r8
	leaq	(%rcx,%r14,4), %r11
	subq	%r11, %r8
	cmpq	$32, %r8
	jae	.LBB4_6
.LBB4_4:
	movq	%r14, %r11
	movq	%rdi, %r8
.LBB4_9:
	movl	%r9d, %esi
	subl	%r11d, %esi
	leal	1(%rsi), %edi
	testb	$3, %dil
	je	.LBB4_13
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
.LBB4_11:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdi,%r12), %ebp
	movl	%ebp, (%rbx,%r12)
	addq	$4, %r12
	decq	%r15
	cmpl	%r12d, %r14d
	jne	.LBB4_11
# %bb.12:                               # %.loopexit4
	subq	%r15, %r11
	subq	%r15, %r8
.LBB4_13:
	cmpl	$3, %esi
	jb	.LBB4_17
# %bb.14:
	leaq	(%rcx,%r11,4), %rsi
	addq	$12, %rsi
	subl	%r11d, %r9d
	incl	%r9d
	leaq	(%rdx,%r8,4), %rdi
	addq	$12, %rdi
	xorl	%r11d, %r11d
	.p2align	4
.LBB4_15:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB4_15
# %bb.16:                               # %.loopexit2
	addq	%r11, %r8
	jmp	.LBB4_17
.LBB4_6:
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
.LBB4_7:                                # =>This Inner Loop Header: Depth=1
	movups	-16(%r14,%r15,4), %xmm0
	movups	(%r14,%r15,4), %xmm1
	movups	%xmm0, -16(%rdi,%r15,4)
	movups	%xmm1, (%rdi,%r15,4)
	addq	$8, %r15
	cmpq	%r15, %rbx
	jne	.LBB4_7
# %bb.8:
	cmpq	%rbx, %rsi
	jne	.LBB4_9
.LBB4_17:
	movl	%eax, %r11d
	subl	%r10d, %r11d
	jl	.LBB4_34
# %bb.18:
	movslq	%r8d, %rsi
	movslq	%r10d, %rdi
	cmpl	$11, %r11d
	jb	.LBB4_19
# %bb.23:
	leaq	(%rdx,%rsi,4), %r8
	leaq	(%rcx,%rdi,4), %r9
	subq	%r9, %r8
	cmpq	$32, %r8
	jae	.LBB4_24
.LBB4_19:
	movq	%rdi, %r8
	movq	%rsi, %r9
.LBB4_27:
	movl	%eax, %r10d
	subl	%r8d, %r10d
	leal	1(%r10), %r11d
	testb	$3, %r11b
	je	.LBB4_31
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
.LBB4_29:                               # =>This Inner Loop Header: Depth=1
	movl	(%r11,%r14), %ebp
	movl	%ebp, (%rsi,%r14)
	addq	$4, %r14
	decq	%rbx
	cmpl	%r14d, %edi
	jne	.LBB4_29
# %bb.30:                               # %.loopexit1
	subq	%rbx, %r8
	subq	%rbx, %r9
.LBB4_31:
	cmpl	$3, %r10d
	jb	.LBB4_34
# %bb.32:
	leaq	(%rcx,%r8,4), %rcx
	addq	$12, %rcx
	subl	%r8d, %eax
	incl	%eax
	leaq	(%rdx,%r9,4), %rdx
	addq	$12, %rdx
	xorl	%r8d, %r8d
	.p2align	4
.LBB4_33:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB4_33
	jmp	.LBB4_34
.LBB4_24:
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
.LBB4_25:                               # =>This Inner Loop Header: Depth=1
	movups	-16(%rdi,%rbx,4), %xmm0
	movups	(%rdi,%rbx,4), %xmm1
	movups	%xmm0, -16(%rsi,%rbx,4)
	movups	%xmm1, (%rsi,%rbx,4)
	addq	$8, %rbx
	cmpq	%rbx, %r10
	jne	.LBB4_25
# %bb.26:
	cmpq	%r10, %r11
	jne	.LBB4_27
.LBB4_34:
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
.seh_proc copy
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	.seh_endprologue
                                        # kill: def $r9d killed $r9d def $r9
	movl	%r9d, %r10d
	subl	%r8d, %r10d
	jl	.LBB5_11
# %bb.1:
	movslq	%r8d, %r11
	cmpl	$7, %r10d
	setb	%al
	movq	%rcx, %r8
	subq	%rdx, %r8
	cmpq	$32, %r8
	setb	%r8b
	orb	%al, %r8b
	je	.LBB5_3
# %bb.2:
	movq	%r11, %rax
	jmp	.LBB5_6
.LBB5_3:
	incq	%r10
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	(%r8,%r11), %rax
	leaq	(%rcx,%r11,4), %rsi
	addq	$16, %rsi
	leaq	(%rdx,%r11,4), %r11
	addq	$16, %r11
	xorl	%edi, %edi
	.p2align	4
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	movups	-16(%r11,%rdi,4), %xmm0
	movups	(%r11,%rdi,4), %xmm1
	movups	%xmm0, -16(%rsi,%rdi,4)
	movups	%xmm1, (%rsi,%rdi,4)
	addq	$8, %rdi
	cmpq	%rdi, %r8
	jne	.LBB5_4
# %bb.5:
	cmpq	%r8, %r10
	je	.LBB5_11
.LBB5_6:
	movl	%r9d, %r8d
	subl	%eax, %r8d
	leal	1(%r8), %r10d
	andl	$3, %r10d
	je	.LBB5_8
	.p2align	4
.LBB5_7:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%rax,4), %r11d
	movl	%r11d, (%rcx,%rax,4)
	incq	%rax
	decl	%r10d
	jne	.LBB5_7
.LBB5_8:
	cmpl	$3, %r8d
	jb	.LBB5_11
# %bb.9:                                # %.preheader
	subl	%eax, %r9d
	incl	%r9d
	leaq	(%rcx,%rax,4), %rcx
	addq	$12, %rcx
	leaq	(%rdx,%rax,4), %rax
	addq	$12, %rax
	xorl	%edx, %edx
	.p2align	4
.LBB5_10:                               # =>This Inner Loop Header: Depth=1
	movl	-12(%rax,%rdx,4), %r8d
	movl	%r8d, -12(%rcx,%rdx,4)
	movl	-8(%rax,%rdx,4), %r8d
	movl	%r8d, -8(%rcx,%rdx,4)
	movl	-4(%rax,%rdx,4), %r8d
	movl	%r8d, -4(%rcx,%rdx,4)
	movl	(%rax,%rdx,4), %r8d
	movl	%r8d, (%rcx,%rdx,4)
	addq	$4, %rdx
	cmpl	%edx, %r9d
	jne	.LBB5_10
.LBB5_11:
	.seh_startepilogue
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_tr1sj22_\\base.s" # Object name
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
