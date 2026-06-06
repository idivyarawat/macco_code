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
	subq	$264, %rsp                      # imm = 0x108
	.seh_stackalloc 264
	.seh_endprologue
	leaq	.L__const.main.stu(%rip), %rsi
	leaq	48(%rsp), %rdi
	movl	$216, %ecx
	rep;movsb (%rsi), %es:(%rdi)
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r13
	leaq	44(%rsp), %rbp
	leaq	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"(%rip), %rbx
	leaq	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"(%rip), %rsi
	leaq	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"(%rip), %rdi
	leaq	.LJTI0_0(%rip), %r15
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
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
	movq	%r13, %rcx
	movq	%rbp, %rdx
	callq	scanf
	movl	44(%rsp), %eax
	decl	%eax
	cmpl	$3, %eax
	ja	.LBB0_7
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%r15,%rax,4), %rax
	addq	%r15, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	48(%rsp), %rcx
	movl	$6, %edx
	callq	sortName
	jmp	.LBB0_8
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	48(%rsp), %rcx
	movl	$6, %edx
	callq	sortGrade
	jmp	.LBB0_8
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	48(%rsp), %rcx
	movl	$6, %edx
	callq	sortDob
	jmp	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	xorl	%r12d, %r12d
.LBB0_9:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpq	$216, %r12
	je	.LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	leaq	(%rsp,%r12), %r14
	addq	$48, %r14
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	printf
	movl	28(%r14), %r9d
	movl	20(%r14), %edx
	movl	24(%r14), %r8d
	movq	%rsi, %rcx
	callq	printf
	movl	32(%r14), %edx
	movq	%rdi, %rcx
	callq	printf
	addq	$36, %r12
	jmp	.LBB0_9
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_1
.LBB0_6:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$264, %rsp                      # imm = 0x108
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
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_5-.LJTI0_0
	.long	.LBB0_6-.LJTI0_0
	.text
	.seh_endproc
                                        # -- End function
	.def	printf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,printf
	.globl	printf                          # -- Begin function printf
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfscanf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	movl	%edx, %esi
	movq	%rcx, %rdi
	leal	-2(%rsi), %ebx
	decl	%esi
.LBB3_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_3 Depth 2
                                        #       Child Loop BB3_4 Depth 3
	testl	%ebx, %ebx
	js	.LBB3_8
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	leaq	1(%rsi), %r14
	xorl	%r15d, %r15d
	xorl	%ebp, %ebp
.LBB3_3:                                #   Parent Loop BB3_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB3_4 Depth 3
	imulq	$36, %r15, %rcx
	addq	%rdi, %rcx
.LBB3_4:                                #   Parent Loop BB3_1 Depth=1
                                        #     Parent Loop BB3_3 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	incq	%r15
	cmpq	%r15, %r14
	je	.LBB3_7
# %bb.5:                                #   in Loop: Header=BB3_4 Depth=3
	leaq	36(%rcx), %r12
	leaq	36(%rcx), %rdx
	callq	strcmp
	movq	%r12, %rcx
	testl	%eax, %eax
	jle	.LBB3_4
# %bb.6:                                #   in Loop: Header=BB3_3 Depth=2
	movl	-4(%r12), %eax
	movl	%eax, 64(%rsp)
	movups	-36(%r12), %xmm0
	movups	-20(%r12), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movups	(%r12), %xmm0
	movups	16(%r12), %xmm1
	movups	%xmm0, -36(%r12)
	movups	%xmm1, -20(%r12)
	movl	32(%r12), %eax
	movl	%eax, -4(%r12)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm0, (%r12)
	movups	%xmm1, 16(%r12)
	movl	64(%rsp), %eax
	movl	%eax, 32(%r12)
	incl	%ebp
	jmp	.LBB3_3
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	decl	%ebx
	decq	%rsi
	testl	%ebp, %ebp
	jne	.LBB3_1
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
sortDob:                                # @sortDob
.seh_proc sortDob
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
	movl	%edx, %esi
	movq	%rcx, %rdi
	leal	-2(%rsi), %ebx
	decl	%esi
	addq	$20, %rdi
.LBB4_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_3 Depth 2
                                        #       Child Loop BB4_4 Depth 3
	testl	%ebx, %ebx
	js	.LBB4_8
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	1(%rsi), %r14
	xorl	%r15d, %r15d
	xorl	%ebp, %ebp
.LBB4_3:                                #   Parent Loop BB4_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_4 Depth 3
	imulq	$36, %r15, %rcx
	addq	%rdi, %rcx
.LBB4_4:                                #   Parent Loop BB4_1 Depth=1
                                        #     Parent Loop BB4_3 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	incq	%r15
	cmpq	%r15, %r14
	je	.LBB4_7
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=3
	leaq	36(%rcx), %r12
	leaq	36(%rcx), %rdx
	callq	dateCmp
	movq	%r12, %rcx
	testl	%eax, %eax
	jle	.LBB4_4
# %bb.6:                                #   in Loop: Header=BB4_3 Depth=2
	movl	-24(%r12), %eax
	movl	%eax, 64(%rsp)
	movups	-56(%r12), %xmm0
	movups	-40(%r12), %xmm1
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	movups	-20(%r12), %xmm0
	movups	-4(%r12), %xmm1
	movups	%xmm0, -56(%r12)
	movups	%xmm1, -40(%r12)
	movl	12(%r12), %eax
	movl	%eax, -24(%r12)
	movaps	32(%rsp), %xmm0
	movaps	48(%rsp), %xmm1
	movups	%xmm0, -20(%r12)
	movups	%xmm1, -4(%r12)
	movl	64(%rsp), %eax
	movl	%eax, 12(%r12)
	incl	%ebp
	jmp	.LBB4_3
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	decl	%ebx
	decq	%rsi
	testl	%ebp, %ebp
	jne	.LBB4_1
.LBB4_8:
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
	.def	sortGrade;
	.scl	2;
	.type	32;
	.endef
	.globl	sortGrade                       # -- Begin function sortGrade
sortGrade:                              # @sortGrade
.seh_proc sortGrade
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
                                        # kill: def $edx killed $edx def $rdx
	leal	-2(%rdx), %eax
	decl	%edx
.LBB5_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_3 Depth 2
                                        #       Child Loop BB5_4 Depth 3
	testl	%eax, %eax
	js	.LBB5_8
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	leaq	1(%rdx), %r9
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
.LBB5_3:                                #   Parent Loop BB5_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB5_4 Depth 3
	imulq	$36, %r10, %rsi
	addq	%rcx, %rsi
.LBB5_4:                                #   Parent Loop BB5_1 Depth=1
                                        #     Parent Loop BB5_3 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	incq	%r10
	cmpq	%r10, %r9
	je	.LBB5_7
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=3
	leaq	36(%rsi), %r11
	movl	32(%rsi), %edi
	cmpl	68(%rsi), %edi
	movq	%r11, %rsi
	jle	.LBB5_4
# %bb.6:                                #   in Loop: Header=BB5_3 Depth=2
	movl	-4(%r11), %esi
	movl	%esi, 32(%rsp)
	movups	-36(%r11), %xmm0
	movups	-20(%r11), %xmm1
	movaps	%xmm1, 16(%rsp)
	movaps	%xmm0, (%rsp)
	movups	(%r11), %xmm0
	movups	16(%r11), %xmm1
	movups	%xmm0, -36(%r11)
	movups	%xmm1, -20(%r11)
	movl	32(%r11), %esi
	movl	%esi, -4(%r11)
	movaps	(%rsp), %xmm0
	movaps	16(%rsp), %xmm1
	movups	%xmm0, (%r11)
	movups	%xmm1, 16(%r11)
	movl	32(%rsp), %esi
	movl	%esi, 32(%r11)
	incl	%r8d
	jmp	.LBB5_3
.LBB5_7:                                #   in Loop: Header=BB5_1 Depth=1
	decl	%eax
	decq	%rdx
	testl	%r8d, %r8d
	jne	.LBB5_1
.LBB5_8:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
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
dateCmp:                                # @dateCmp
# %bb.0:
	movl	8(%rdx), %eax
	cmpl	%eax, 8(%rcx)
	jge	.LBB6_2
.LBB6_1:
	movl	$1, %eax
	retq
.LBB6_2:
	movl	$-1, %eax
	jle	.LBB6_3
.LBB6_7:
	retq
.LBB6_3:
	movl	4(%rdx), %r8d
	cmpl	%r8d, 4(%rcx)
	jl	.LBB6_1
# %bb.4:
	jg	.LBB6_7
# %bb.5:
	movl	(%rdx), %edx
	movl	$1, %eax
	cmpl	%edx, (%rcx)
	jl	.LBB6_7
# %bb.6:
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
__local_stdio_printf_options:           # @__local_stdio_printf_options
# %bb.0:
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfprintf
	nop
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
	.def	_vfscanf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfscanf_l
	.globl	_vfscanf_l                      # -- Begin function _vfscanf_l
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfscanf
	nop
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
	.def	__local_stdio_scanf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_scanf_options
	.globl	__local_stdio_scanf_options     # -- Begin function __local_stdio_scanf_options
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
	.byte	0                               # Object name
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
	.addrsig
	.addrsig_sym __local_stdio_printf_options._OptionsStorage
	.addrsig_sym __local_stdio_scanf_options._OptionsStorage
