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
	leaq	.Lstr(%rip), %r14
	leaq	.Lstr.1(%rip), %r15
	leaq	.Lstr.2(%rip), %rsi
	leaq	.Lstr.3(%rip), %rbx
	leaq	.Lstr.4(%rip), %r12
	jmp	.LBB0_1
	.p2align	4
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$32, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movaps	48(%rsp), %xmm0
	movups	%xmm0, 4(%rax)
	movl	64(%rsp), %ecx
	movl	%ecx, 20(%rax)
	movq	%r12, 24(%rax)
	movq	%rax, 80(%rsp,%r15,8)
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r13, %r14
	movq	%rsi, %r15
	movq	%rbx, %rsi
	leaq	.Lstr.3(%rip), %rbx
	movq	%rbp, %r12
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #       Child Loop BB0_23 Depth 3
                                        #       Child Loop BB0_14 Depth 3
                                        #     Child Loop BB0_6 Depth 2
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r13
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	leaq	40(%rsp), %rbp
.LBB0_2:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_23 Depth 3
                                        #       Child Loop BB0_14 Depth 3
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	movq	%rbx, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	printf
	movq	%rdi, %rcx
	movq	%rbp, %rdx
	callq	scanf
	movl	40(%rsp), %eax
	decl	%eax
	cmpl	$4, %eax
	ja	.LBB0_2
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=2
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_12:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rdi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movslq	44(%rsp), %rdx
	imulq	$-1840700269, %rdx, %rdi        # imm = 0x92492493
	shrq	$32, %rdi
	addl	%edx, %edi
	movl	%edi, %eax
	shrl	$31, %eax
	sarl	$2, %edi
	addl	%eax, %edi
	leal	(,%rdi,8), %eax
	subl	%eax, %edi
	addl	%edx, %edi
	movslq	%edi, %rax
	movq	80(%rsp,%rax,8), %r8
	testq	%r8, %r8
	je	.LBB0_17
	.p2align	4
.LBB0_14:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	cmpl	%edx, (%r8)
	je	.LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=3
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB0_14
.LBB0_17:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	jmp	.LBB0_2
.LBB0_19:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	movq	%rdi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movslq	44(%rsp), %rdx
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
	je	.LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_2 Depth=2
	cmpl	%edx, (%rcx)
	jne	.LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_2 Depth=2
	movq	24(%rcx), %rdx
	movq	%rdx, 80(%rsp,%rax,8)
	callq	free
	jmp	.LBB0_2
	.p2align	4
.LBB0_23:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movq	%rcx, %rax
	movq	24(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_20
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=3
	cmpl	%edx, (%rcx)
	jne	.LBB0_23
# %bb.25:                               #   in Loop: Header=BB0_2 Depth=2
	movq	24(%rcx), %rdx
	movq	%rdx, 24(%rax)
	callq	free
	jmp	.LBB0_2
.LBB0_26:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	80(%rsp), %rcx
	callq	displayTable
	jmp	.LBB0_2
.LBB0_20:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	jmp	.LBB0_2
.LBB0_16:                               #   in Loop: Header=BB0_2 Depth=2
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	cmpl	$-1, %edi
	je	.LBB0_17
# %bb.18:                               #   in Loop: Header=BB0_2 Depth=2
	leaq	"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	jmp	.LBB0_2
	.p2align	4
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %rbp
	movq	%rsi, %rbx
	movq	%r15, %rsi
	movq	%r14, %r13
	leaq	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rdi, %rcx
	leaq	144(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DKCKIIND@?$CFs?$AA@"(%rip), %rcx
	leaq	148(%rsp), %r14
	movq	%r14, %rdx
	callq	scanf
	movslq	144(%rsp), %rdi
	movups	(%r14), %xmm0
	movaps	%xmm0, 48(%rsp)
	movl	16(%r14), %eax
	movl	%eax, 64(%rsp)
	imulq	$-1840700269, %rdi, %r14        # imm = 0x92492493
	shrq	$32, %r14
	addl	%edi, %r14d
	movl	%r14d, %eax
	shrl	$31, %eax
	sarl	$2, %r14d
	addl	%eax, %r14d
	leal	(,%r14,8), %eax
	subl	%eax, %r14d
	addl	%edi, %r14d
	movslq	%r14d, %r15
	movq	80(%rsp,%r15,8), %r12
	testq	%r12, %r12
	je	.LBB0_8
# %bb.5:                                # %.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%r12, %r8
	.p2align	4
.LBB0_6:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	%edi, (%r8)
	je	.LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB0_6
	jmp	.LBB0_8
	.p2align	4
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	cmpl	$-1, %r14d
	je	.LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	jmp	.LBB0_11
.LBB0_27:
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
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_12-.LJTI0_0
	.long	.LBB0_19-.LJTI0_0
	.long	.LBB0_26-.LJTI0_0
	.long	.LBB0_27-.LJTI0_0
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
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	movslq	(%rcx), %rdx
	imulq	$-1840700269, %rdx, %r14        # imm = 0x92492493
	shrq	$32, %r14
	addl	%edx, %r14d
	movl	%r14d, %eax
	shrl	$31, %eax
	sarl	$2, %r14d
	addl	%eax, %r14d
	leal	(,%r14,8), %eax
	subl	%eax, %r14d
	addl	%edx, %r14d
	movslq	%r14d, %rbx
	movq	(%rsi,%rbx,8), %r15
	testq	%r15, %r15
	je	.LBB3_1
# %bb.2:                                # %.preheader
	movq	%r15, %r8
	.p2align	4
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	cmpl	%edx, (%r8)
	je	.LBB3_5
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB3_3
	jmp	.LBB3_7
.LBB3_1:
	xorl	%r15d, %r15d
	jmp	.LBB3_7
.LBB3_5:
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	cmpl	$-1, %r14d
	je	.LBB3_6
# %bb.8:
	leaq	.Lstr.7(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB3_6:
	movq	(%rsi,%rbx,8), %r15
.LBB3_7:
	movl	$32, %ecx
	callq	malloc
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rax)
	movq	16(%rdi), %rcx
	movq	%rcx, 16(%rax)
	movq	%r15, 24(%rax)
	movq	%rax, (%rsi,%rbx,8)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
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
	je	.LBB4_3
	.p2align	4
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	%ecx, (%r8)
	je	.LBB4_5
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movq	24(%r8), %r8
	testq	%r8, %r8
	jne	.LBB4_1
.LBB4_3:
	movl	$-1, %esi
	movl	%esi, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB4_5:
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rax
	movl	%ecx, %edx
	movq	%rax, %rcx
	callq	printf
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
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	xorl	%edx, %edx
	callq	printf
	movq	(%rsi), %rbx
	testq	%rbx, %rbx
	je	.LBB6_3
# %bb.1:                                # %.preheader11
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	leaq	4(%rbx), %r8
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB6_2
.LBB6_3:
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	movl	$1, %edx
	callq	printf
	movq	8(%rsi), %rbx
	testq	%rbx, %rbx
	je	.LBB6_6
# %bb.4:                                # %.preheader9
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB6_5:                                # =>This Inner Loop Header: Depth=1
	leaq	4(%rbx), %r8
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB6_5
.LBB6_6:
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	movl	$2, %edx
	callq	printf
	movq	16(%rsi), %rbx
	testq	%rbx, %rbx
	je	.LBB6_9
# %bb.7:                                # %.preheader7
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB6_8:                                # =>This Inner Loop Header: Depth=1
	leaq	4(%rbx), %r8
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB6_8
.LBB6_9:
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	movl	$3, %edx
	callq	printf
	movq	24(%rsi), %rbx
	testq	%rbx, %rbx
	je	.LBB6_12
# %bb.10:                               # %.preheader5
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB6_11:                               # =>This Inner Loop Header: Depth=1
	leaq	4(%rbx), %r8
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB6_11
.LBB6_12:
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	movl	$4, %edx
	callq	printf
	movq	32(%rsi), %rbx
	testq	%rbx, %rbx
	je	.LBB6_15
# %bb.13:                               # %.preheader3
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB6_14:                               # =>This Inner Loop Header: Depth=1
	leaq	4(%rbx), %r8
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB6_14
.LBB6_15:
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	movl	$5, %edx
	callq	printf
	movq	40(%rsi), %rbx
	testq	%rbx, %rbx
	je	.LBB6_18
# %bb.16:                               # %.preheader1
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rdi
	.p2align	4
.LBB6_17:                               # =>This Inner Loop Header: Depth=1
	leaq	4(%rbx), %r8
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB6_17
.LBB6_18:
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	movl	$6, %edx
	callq	printf
	movq	48(%rsi), %rdi
	testq	%rdi, %rdi
	je	.LBB6_21
# %bb.19:                               # %.preheader
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rsi
	.p2align	4
.LBB6_20:                               # =>This Inner Loop Header: Depth=1
	leaq	4(%rdi), %r8
	movl	(%rdi), %edx
	movq	%rsi, %rcx
	callq	printf
	movq	24(%rdi), %rdi
	testq	%rdi, %rdi
	jne	.LBB6_20
.LBB6_21:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_jtun49n5\\base.s" # Object name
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
