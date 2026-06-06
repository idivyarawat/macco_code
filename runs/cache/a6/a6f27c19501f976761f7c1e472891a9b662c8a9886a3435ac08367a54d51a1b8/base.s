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
	subq	$296, %rsp                      # imm = 0x128
	.seh_stackalloc 296
	.seh_endprologue
	leaq	.L__const.main.stu(%rip), %rdx
	leaq	80(%rsp), %rcx
	movl	$216, %r8d
	callq	memcpy
	leaq	.Lstr.1(%rip), %r15
	leaq	.Lstr.2(%rip), %r12
	leaq	.Lstr.3(%rip), %r13
	leaq	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"(%rip), %rbp
	leaq	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"(%rip), %rbx
	leaq	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"(%rip), %r14
	.p2align	4
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_24 Depth 2
                                        #       Child Loop BB0_25 Depth 3
                                        #     Child Loop BB0_13 Depth 2
                                        #       Child Loop BB0_14 Depth 3
                                        #     Child Loop BB0_5 Depth 2
                                        #       Child Loop BB0_6 Depth 3
                                        #     Child Loop BB0_32 Depth 2
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	movl	76(%rsp), %eax
	decl	%eax
	cmpl	$3, %eax
	ja	.LBB0_30
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$4, %ebp
	movl	$5, %edi
	.p2align	4
.LBB0_5:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_6 Depth 3
	xorl	%esi, %esi
	movq	%rdi, %r13
	leaq	80(%rsp), %r15
	jmp	.LBB0_6
	.p2align	4
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=3
	movq	%r12, %r15
	decq	%r13
	je	.LBB0_9
.LBB0_6:                                #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	leaq	36(%r15), %r12
	movq	%r15, %rcx
	movq	%r12, %rdx
	callq	strcmp
	testl	%eax, %eax
	jle	.LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=3
	movl	32(%r15), %eax
	movl	%eax, 64(%rsp)
	movups	(%r15), %xmm0
	movups	16(%r15), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	32(%r12), %eax
	movl	%eax, 32(%r15)
	movups	(%r12), %xmm0
	movups	16(%r12), %xmm1
	movups	%xmm1, 16(%r15)
	movups	%xmm0, (%r15)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r12)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 16(%r12)
	movups	%xmm0, (%r12)
	incl	%esi
	jmp	.LBB0_8
	.p2align	4
.LBB0_9:                                #   in Loop: Header=BB0_5 Depth=2
	testl	%esi, %esi
	je	.LBB0_10
# %bb.4:                                #   in Loop: Header=BB0_5 Depth=2
	decq	%rdi
	subl	$1, %ebp
	jae	.LBB0_5
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.1(%rip), %r15
	leaq	.Lstr.2(%rip), %r12
	leaq	.Lstr.3(%rip), %r13
	leaq	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"(%rip), %rbp
	jmp	.LBB0_31
	.p2align	4
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$4, %eax
	movl	$180, %ecx
	.p2align	4
.LBB0_24:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_25 Depth 3
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	jmp	.LBB0_25
	.p2align	4
.LBB0_27:                               #   in Loop: Header=BB0_25 Depth=3
	addq	$36, %rdx
	cmpq	%rdx, %rcx
	je	.LBB0_28
.LBB0_25:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_24 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	112(%rsp,%rdx), %r9d
	cmpl	148(%rsp,%rdx), %r9d
	jle	.LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=3
	leaq	(%rsp,%rdx), %r9
	addq	$80, %r9
	movl	32(%r9), %r10d
	movl	%r10d, 64(%rsp)
	movups	(%r9), %xmm0
	movups	16(%r9), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	68(%r9), %r10d
	movl	%r10d, 32(%r9)
	movups	36(%r9), %xmm0
	movups	52(%r9), %xmm1
	movups	%xmm1, 16(%r9)
	movups	%xmm0, (%r9)
	movl	64(%rsp), %r10d
	movl	%r10d, 68(%r9)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 52(%r9)
	movups	%xmm0, 36(%r9)
	incl	%r8d
	jmp	.LBB0_27
	.p2align	4
.LBB0_28:                               #   in Loop: Header=BB0_24 Depth=2
	testl	%r8d, %r8d
	je	.LBB0_31
# %bb.23:                               #   in Loop: Header=BB0_24 Depth=2
	addq	$-36, %rcx
	subl	$1, %eax
	jae	.LBB0_24
	jmp	.LBB0_31
	.p2align	4
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$4, %eax
	movl	$180, %ecx
	.p2align	4
.LBB0_13:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_14 Depth 3
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	jmp	.LBB0_14
	.p2align	4
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=3
	leaq	(%rsp,%rdx), %r9
	addq	$80, %r9
	movl	32(%r9), %r10d
	movl	%r10d, 64(%rsp)
	movups	(%r9), %xmm0
	movups	16(%r9), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	68(%r9), %r10d
	movl	%r10d, 32(%r9)
	movups	36(%r9), %xmm0
	movups	52(%r9), %xmm1
	movups	%xmm1, 16(%r9)
	movups	%xmm0, (%r9)
	movl	64(%rsp), %r10d
	movl	%r10d, 68(%r9)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm1, 52(%r9)
	movups	%xmm0, 36(%r9)
	incl	%r8d
.LBB0_20:                               #   in Loop: Header=BB0_14 Depth=3
	addq	$36, %rdx
	cmpq	%rdx, %rcx
	je	.LBB0_21
.LBB0_14:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	144(%rsp,%rdx), %r9d
	cmpl	%r9d, 108(%rsp,%rdx)
	jl	.LBB0_19
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=3
	jg	.LBB0_20
# %bb.16:                               #   in Loop: Header=BB0_14 Depth=3
	movl	140(%rsp,%rdx), %r9d
	cmpl	%r9d, 104(%rsp,%rdx)
	jl	.LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=3
	jg	.LBB0_20
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=3
	movl	136(%rsp,%rdx), %r9d
	cmpl	%r9d, 100(%rsp,%rdx)
	jl	.LBB0_19
	jmp	.LBB0_20
	.p2align	4
.LBB0_21:                               #   in Loop: Header=BB0_13 Depth=2
	testl	%r8d, %r8d
	je	.LBB0_31
# %bb.12:                               #   in Loop: Header=BB0_13 Depth=2
	addq	$-36, %rcx
	subl	$1, %eax
	jae	.LBB0_13
	jmp	.LBB0_31
	.p2align	4
.LBB0_30:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
.LBB0_31:                               #   in Loop: Header=BB0_1 Depth=1
	xorl	%esi, %esi
	leaq	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_32:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	leaq	(%rsp,%rsi), %rdx
	addq	$80, %rdx
	movq	%rdi, %rcx
	callq	printf
	movl	108(%rsp,%rsi), %r9d
	movl	100(%rsp,%rsi), %edx
	movl	104(%rsp,%rsi), %r8d
	movq	%rbx, %rcx
	callq	printf
	movl	112(%rsp,%rsi), %edx
	movq	%r14, %rcx
	callq	printf
	addq	$36, %rsi
	cmpq	$216, %rsi
	jne	.LBB0_32
# %bb.33:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_1
.LBB0_29:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$296, %rsp                      # imm = 0x128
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
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_22-.LJTI0_0
	.long	.LBB0_29-.LJTI0_0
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_oxaghvnv\\base.s" # Object name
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
