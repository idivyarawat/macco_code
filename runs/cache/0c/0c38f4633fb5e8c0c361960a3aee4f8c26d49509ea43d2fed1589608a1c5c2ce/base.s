	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"separate-chaining.c"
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
	subq	$168, %rsp
	.seh_stackalloc 168
	.seh_endprologue
	xorps	%xmm0, %xmm0
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movq	$0, 128(%rsp)
	leaq	.Lstr(%rip), %r12
	leaq	.Lstr.1(%rip), %r15
	leaq	.Lstr.2(%rip), %r13
	leaq	.Lstr.3(%rip), %rbp
	leaq	.Lstr.4(%rip), %rsi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rdi
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rbx
	jmp	.LBB0_1
.LBB0_33:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$10, %ecx
	callq	putchar
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.4(%rip), %rsi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_29 Depth 2
                                        #       Child Loop BB0_30 Depth 3
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_5 Depth 2
	movq	%r12, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%r14, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %eax
	decl	%eax
	cmpl	$4, %eax
	ja	.LBB0_1
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r15, %rbp
	movq	%r12, %r15
	leaq	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%r14, %rcx
	leaq	144(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DKCKIIND@?$CFs?$AA@"(%rip), %rcx
	leaq	148(%rsp), %rsi
	movq	%rsi, %rdx
	callq	scanf
	movslq	144(%rsp), %r14
	movups	(%rsi), %xmm0
	movaps	%xmm0, 48(%rsp)
	movl	16(%rsi), %eax
	movl	%eax, 64(%rsp)
	imulq	$-1840700269, %r14, %r12        # imm = 0x92492493
	shrq	$32, %r12
	addl	%r14d, %r12d
	movl	%r12d, %eax
	shrl	$31, %eax
	sarl	$2, %r12d
	addl	%eax, %r12d
	leal	(,%r12,8), %eax
	subl	%eax, %r12d
	addl	%r14d, %r12d
	movslq	%r12d, %r13
	movq	80(%rsp,%r13,8), %rsi
	testq	%rsi, %rsi
	je	.LBB0_11
# %bb.4:                                # %.preheader1
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %r8
	.p2align	4
.LBB0_5:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r8), %edx
	cmpl	%r14d, %edx
	je	.LBB0_6
# %bb.10:                               #   in Loop: Header=BB0_5 Depth=2
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB0_5
	jmp	.LBB0_11
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	movq	%r14, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movslq	40(%rsp), %rdx
	imulq	$-1840700269, %rdx, %rax        # imm = 0x92492493
	shrq	$32, %rax
	addl	%edx, %eax
	movl	%eax, %ecx
	shrl	$31, %ecx
	sarl	$2, %eax
	addl	%ecx, %eax
	leal	(,%rax,8), %ecx
	subl	%ecx, %eax
	addl	%edx, %eax
	cltq
	movq	80(%rsp,%rax,8), %rcx
	testq	%rcx, %rcx
	je	.LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	%edx, (%rcx)
	jne	.LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_1 Depth=1
	movq	24(%rcx), %rdx
	movq	%rdx, 80(%rsp,%rax,8)
	callq	free
	jmp	.LBB0_1
	.p2align	4
.LBB0_25:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rax
	movq	24(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_22
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	cmpl	%edx, (%rcx)
	jne	.LBB0_25
# %bb.27:                               #   in Loop: Header=BB0_1 Depth=1
	movq	24(%rcx), %rdx
	movq	%rdx, 24(%rax)
	callq	free
	jmp	.LBB0_1
.LBB0_28:                               # %.preheader6
                                        #   in Loop: Header=BB0_1 Depth=1
	xorl	%r14d, %r14d
	jmp	.LBB0_29
	.p2align	4
.LBB0_32:                               #   in Loop: Header=BB0_29 Depth=2
	incq	%r14
	cmpq	$7, %r14
	je	.LBB0_33
.LBB0_29:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_30 Depth 3
	movq	%rdi, %rcx
	movl	%r14d, %edx
	callq	printf
	movq	80(%rsp,%r14,8), %rsi
	testq	%rsi, %rsi
	je	.LBB0_32
	.p2align	4
.LBB0_30:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_29 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	leaq	4(%rsi), %r8
	movl	(%rsi), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	24(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_30
	jmp	.LBB0_32
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%r14, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movslq	40(%rsp), %rax
	imulq	$-1840700269, %rax, %r14        # imm = 0x92492493
	shrq	$32, %r14
	addl	%eax, %r14d
	movl	%r14d, %ecx
	shrl	$31, %ecx
	sarl	$2, %r14d
	addl	%ecx, %r14d
	leal	(,%r14,8), %ecx
	subl	%ecx, %r14d
	addl	%eax, %r14d
	movslq	%r14d, %rcx
	movq	80(%rsp,%rcx,8), %r8
	testq	%r8, %r8
	je	.LBB0_17
	.p2align	4
.LBB0_14:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r8), %edx
	cmpl	%eax, %edx
	je	.LBB0_15
# %bb.16:                               #   in Loop: Header=BB0_14 Depth=2
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB0_14
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$-1, %r14d
	cmpl	$-1, %r14d
	je	.LBB0_19
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%r14d, %edx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	jmp	.LBB0_1
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	jmp	.LBB0_1
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	callq	printf
	cmpl	$-1, %r14d
	jne	.LBB0_20
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	jmp	.LBB0_1
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	callq	printf
	cmpl	$-1, %r12d
	je	.LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	jmp	.LBB0_8
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$32, %ecx
	callq	malloc
	movl	%r14d, (%rax)
	movaps	48(%rsp), %xmm0
	movups	%xmm0, 4(%rax)
	movl	64(%rsp), %ecx
	movl	%ecx, 20(%rax)
	movq	%rsi, 24(%rax)
	movq	%rax, 80(%rsp,%r13,8)
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r15, %r12
	movq	%rbp, %r15
	leaq	.Lstr.2(%rip), %r13
	leaq	.Lstr.3(%rip), %rbp
	jmp	.LBB0_9
.LBB0_34:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$168, %rsp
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
	.long	.LBB0_12-.LJTI0_0
	.long	.LBB0_21-.LJTI0_0
	.long	.LBB0_28-.LJTI0_0
	.long	.LBB0_34-.LJTI0_0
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
.seh_proc insert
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
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	movslq	(%rcx), %rax
	imulq	$-1840700269, %rax, %rbx        # imm = 0x92492493
	shrq	$32, %rbx
	addl	%eax, %ebx
	movl	%ebx, %ecx
	shrl	$31, %ecx
	sarl	$2, %ebx
	addl	%ecx, %ebx
	leal	(,%rbx,8), %ecx
	subl	%ecx, %ebx
	addl	%eax, %ebx
	movslq	%ebx, %r14
	movq	(%rdx,%r14,8), %r8
	testq	%r8, %r8
	je	.LBB3_6
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%r8), %edx
	cmpl	%eax, %edx
	je	.LBB3_3
# %bb.5:                                #   in Loop: Header=BB3_2 Depth=1
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB3_2
.LBB3_6:
	movl	$32, %ecx
	callq	malloc
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rax)
	movq	16(%rdi), %rcx
	movq	%rcx, 16(%rax)
	movq	(%rsi,%r14,8), %rcx
	movq	%rcx, 24(%rax)
	movq	%rax, (%rsi,%r14,8)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
.LBB3_3:
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	callq	printf
	cmpl	$-1, %ebx
	je	.LBB3_6
# %bb.4:
	leaq	.Lstr.7(%rip), %rcx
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
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
.seh_proc search
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movslq	%ecx, %rax
	imulq	$-1840700269, %rax, %rsi        # imm = 0x92492493
	shrq	$32, %rsi
	addl	%ecx, %esi
	movl	%esi, %eax
	shrl	$31, %eax
	sarl	$2, %esi
	addl	%eax, %esi
	leal	(,%rsi,8), %eax
	subl	%eax, %esi
	addl	%ecx, %esi
	movslq	%esi, %rax
	movq	(%rdx,%rax,8), %r8
	testq	%r8, %r8
	je	.LBB4_5
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%r8), %edx
	cmpl	%ecx, %edx
	je	.LBB4_3
# %bb.4:                                #   in Loop: Header=BB4_2 Depth=1
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB4_2
.LBB4_5:
	movl	$-1, %esi
	jmp	.LBB4_6
.LBB4_3:
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_6:
	movl	%esi, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	del;
	.scl	2;
	.type	32;
	.endef
	.globl	del                             # -- Begin function del
	.p2align	4
del:                                    # @del
.seh_proc del
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, %eax
	movslq	%ecx, %rcx
	imulq	$-1840700269, %rcx, %rcx        # imm = 0x92492493
	shrq	$32, %rcx
	addl	%eax, %ecx
	movl	%ecx, %r8d
	shrl	$31, %r8d
	sarl	$2, %ecx
	addl	%r8d, %ecx
	leal	(,%rcx,8), %r8d
	subl	%r8d, %ecx
	addl	%eax, %ecx
	movslq	%ecx, %r8
	movq	(%rdx,%r8,8), %rcx
	testq	%rcx, %rcx
	je	.LBB5_7
# %bb.1:
	cmpl	%eax, (%rcx)
	jne	.LBB5_4
# %bb.2:
	movq	24(%rcx), %rax
	movq	%rax, (%rdx,%r8,8)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	jmp	free                            # TAILCALL
	.p2align	4
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rdx
	movq	24(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB5_7
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=1
	cmpl	%eax, (%rcx)
	jne	.LBB5_4
# %bb.6:
	movq	24(%rcx), %rax
	movq	%rax, 24(%rdx)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	jmp	free                            # TAILCALL
.LBB5_7:
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayTable;
	.scl	2;
	.type	32;
	.endef
	.globl	displayTable                    # -- Begin function displayTable
	.p2align	4
displayTable:                           # @displayTable
.seh_proc displayTable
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, %rsi
	xorl	%edi, %edi
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rbx
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %r14
	jmp	.LBB6_1
	.p2align	4
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	incq	%rdi
	cmpq	$7, %rdi
	je	.LBB6_5
.LBB6_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_2 Depth 2
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movq	(%rsi,%rdi,8), %r15
	testq	%r15, %r15
	je	.LBB6_4
	.p2align	4
.LBB6_2:                                #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	leaq	4(%r15), %r8
	movl	(%r15), %edx
	movq	%r14, %rcx
	callq	printf
	movq	24(%r15), %r15
	testq	%r15, %r15
	jne	.LBB6_2
	jmp	.LBB6_4
.LBB6_5:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	hash;
	.scl	2;
	.type	32;
	.endef
	.globl	hash                            # -- Begin function hash
	.p2align	4
hash:                                   # @hash
# %bb.0:
	movslq	%ecx, %rcx
	imulq	$-1840700269, %rcx, %rax        # imm = 0x92492493
	shrq	$32, %rax
	addl	%ecx, %eax
	movl	%eax, %edx
	shrl	$31, %edx
	sarl	$2, %eax
	addl	%edx, %eax
	leal	(,%rax,8), %edx
	subl	%edx, %eax
	addl	%ecx, %eax
                                        # kill: def $eax killed $eax killed $rax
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
	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"
	.globl	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" # @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"
"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@":
	.asciz	"Enter studentId  : "

	.section	.rdata,"dr",discard,"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"
	.globl	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" # @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"
"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@":
	.asciz	"Enter student name : "

	.section	.rdata,"dr",discard,"??_C@_02DKCKIIND@?$CFs?$AA@"
	.globl	"??_C@_02DKCKIIND@?$CFs?$AA@"   # @"??_C@_02DKCKIIND@?$CFs?$AA@"
"??_C@_02DKCKIIND@?$CFs?$AA@":
	.asciz	"%s"

	.section	.rdata,"dr",discard,"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"
	.globl	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" # @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"
"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@":
	.asciz	"Enter a key to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@" # @"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"
"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@":
	.asciz	"Key found in chain %d\n"

	.section	.rdata,"dr",discard,"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"
	.globl	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@" # @"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"
"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@":
	.asciz	"%d %s \n"

	.section	.rdata,"dr",discard,"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"
	.globl	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@" # @"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"
"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@":
	.asciz	"\n[%d]  "

	.section	.rdata,"dr",discard,"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"
	.globl	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@" # @"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"
"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@":
	.asciz	"%d %s\t"

	.section	.rdata,"dr",discard,"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@" # @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"
"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@":
	.asciz	"Key %d not found\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Insert a record"

.Lstr.1:                                # @str.1
	.asciz	"2.Search a record"

.Lstr.2:                                # @str.2
	.asciz	"3.Delete a record"

.Lstr.3:                                # @str.3
	.asciz	"4.Display table"

.Lstr.4:                                # @str.4
	.asciz	"5.Exit"

.Lstr.5:                                # @str.5
	.asciz	"Enter a key to be deleted"

.Lstr.6:                                # @str.6
	.asciz	"Key not found"

.Lstr.7:                                # @str.7
	.asciz	"Duplicate key"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_jm28cn1e\\base.s" # Object name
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
