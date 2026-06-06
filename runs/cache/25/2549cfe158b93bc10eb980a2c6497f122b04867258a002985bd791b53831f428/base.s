	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"linear-probing.c"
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
	subq	$632, %rsp                      # imm = 0x278
	.seh_stackalloc 632
	.seh_endprologue
	movl	$0, 120(%rsp)
	movl	$0, 148(%rsp)
	movl	$0, 176(%rsp)
	movl	$0, 204(%rsp)
	movl	$0, 232(%rsp)
	movl	$0, 260(%rsp)
	movl	$0, 288(%rsp)
	movl	$0, 316(%rsp)
	movl	$0, 344(%rsp)
	movl	$0, 372(%rsp)
	movl	$0, 400(%rsp)
	movl	$0, 428(%rsp)
	movl	$0, 456(%rsp)
	movl	$0, 484(%rsp)
	movl	$0, 512(%rsp)
	movl	$0, 540(%rsp)
	movl	$0, 568(%rsp)
	movl	$0, 596(%rsp)
	movl	$0, 624(%rsp)
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
	leaq	.LJTI0_0(%rip), %r13
	leaq	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"(%rip), %rdi
	leaq	.Lstr.13(%rip), %rbx
	leaq	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"(%rip), %r14
	leaq	.Lstr.12(%rip), %r15
	jmp	.LBB0_1
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DKCKIIND@?$CFs?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rax
	movq	%rax, 80(%rsp)
	movups	40(%rsp), %xmm0
	movaps	%xmm0, 64(%rsp)
	leaq	64(%rsp), %rcx
	leaq	96(%rsp), %rdx
	callq	insert
	.p2align	4
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
	movq	%rbp, %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$4, %eax
	ja	.LBB0_1
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%r13,%rax,4), %rax
	addq	%r13, %rax
	jmpq	*%rax
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %ecx
	leaq	96(%rsp), %rdx
	callq	search
	cmpl	$-1, %eax
	je	.LBB0_5
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	movl	%eax, %esi
	callq	printf
	movslq	%esi, %rax
	leaq	(%rax,%rax,8), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	addq	%rax, %rcx
	leaq	(%rsp,%rcx), %r8
	addq	$100, %r8
	movl	96(%rsp,%rcx), %edx
	leaq	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %ecx
	leaq	96(%rsp), %rdx
	callq	search
	cmpl	$-1, %eax
	je	.LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_1 Depth=1
	cltq
	leaq	(%rax,%rax,8), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	addq	%rax, %rcx
	movl	$1, 120(%rsp,%rcx)
	jmp	.LBB0_1
.LBB0_9:                                # %.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
	leaq	96(%rsp), %rsi
	xorl	%r12d, %r12d
	jmp	.LBB0_10
	.p2align	4
.LBB0_13:                               #   in Loop: Header=BB0_10 Depth=2
	movq	%rbx, %rcx
.LBB0_15:                               #   in Loop: Header=BB0_10 Depth=2
	callq	puts
.LBB0_16:                               #   in Loop: Header=BB0_10 Depth=2
	incq	%r12
	addq	$28, %rsi
	cmpq	$19, %r12
	je	.LBB0_1
.LBB0_10:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdi, %rcx
	movl	%r12d, %edx
	callq	printf
	movl	24(%rsi), %eax
	cmpl	$1, %eax
	je	.LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=2
	cmpl	$2, %eax
	jne	.LBB0_14
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=2
	leaq	4(%rsi), %r8
	movl	(%rsi), %edx
	movq	%r14, %rcx
	callq	printf
	jmp	.LBB0_16
	.p2align	4
.LBB0_14:                               #   in Loop: Header=BB0_10 Depth=2
	movq	%r15, %rcx
	jmp	.LBB0_15
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.11(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_17:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$632, %rsp                      # imm = 0x278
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
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_17-.LJTI0_0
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
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
	movslq	(%rcx), %r8
	imulq	$1808407283, %r8, %rax          # imm = 0x6BCA1AF3
	movq	%rax, %r9
	shrq	$63, %r9
	sarq	$35, %rax
	addl	%r9d, %eax
	leal	(%rax,%rax,8), %r9d
	leal	(%rax,%r9,2), %eax
	movl	%r8d, %r9d
	subl	%eax, %r9d
	movslq	%r9d, %rax
	leaq	(%rax,%rax,8), %r10
	leaq	(%r10,%r10,2), %r11
	addq	%rax, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$1, 24(%rdx,%r11)
	ja	.LBB3_3
.LBB3_1:
	movq	16(%rcx), %rax
	movq	%rax, 16(%r10)
	movups	(%rcx), %xmm0
	movups	%xmm0, (%r10)
	movl	$2, 24(%r10)
	leaq	.Lstr.10(%rip), %rax
.LBB3_2:
	movq	%rax, %rcx
	.seh_startepilogue
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB3_3:
	leaq	.Lstr.9(%rip), %rax
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.4:
	leal	1(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.5:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.6:
	leal	2(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.7:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.8:
	leal	3(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.9:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.10:
	leal	4(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.11:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.12:
	leal	5(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.13:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.14:
	leal	6(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.15:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.16:
	leal	7(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.17:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.18:
	leal	8(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %esi
	shrl	$8, %r11d
	sarb	%r11b
	shrl	$15, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.19:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.20:
	leal	9(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.21:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.22:
	leal	10(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.23:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.24:
	leal	11(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.25:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.26:
	leal	12(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.27:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.28:
	leal	13(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.29:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.30:
	leal	14(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.31:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.32:
	leal	15(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.33:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.34:
	leal	16(%r9), %r10d
	movsbl	%r10b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r11,%r11,2), %r11d
	movzwl	%r11w, %r11d
	movswl	%r11w, %esi
	shrl	$15, %r11d
	shrl	$9, %esi
	addb	%r11b, %sil
	movzbl	%sil, %r11d
	leal	(%r11,%r11,8), %esi
	leal	(%r11,%rsi,2), %r11d
	subb	%r11b, %r10b
	movsbq	%r10b, %r10
	leaq	(%r10,%r10,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%r10, %r11
	leaq	(%rdx,%r11), %r10
	cmpl	$2, 24(%rdx,%r11)
	jb	.LBB3_1
# %bb.35:
	cmpl	%r8d, (%r10)
	je	.LBB3_2
# %bb.36:
	addb	$17, %r9b
	movsbl	%r9b, %eax
	leal	(%rax,%rax,8), %r9d
	leal	(%r9,%r9,2), %r9d
	movzwl	%r9w, %r9d
	movswl	%r9w, %r10d
	shrl	$15, %r9d
	shrl	$9, %r10d
	addb	%r9b, %r10b
	movzbl	%r10b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r9,%r10,2), %r9d
	subb	%r9b, %al
	movsbq	%al, %rax
	leaq	(%rax,%rax,8), %r9
	leaq	(%r9,%r9,2), %r9
	addq	%rax, %r9
	leaq	(%rdx,%r9), %r10
	cmpl	$2, 24(%rdx,%r9)
	jb	.LBB3_1
# %bb.37:
	cmpl	%r8d, (%r10)
	leaq	.Lstr.9(%rip), %rcx
	leaq	.Lstr.8(%rip), %rax
	cmoveq	%rcx, %rax
	movq	%rax, %rcx
	.seh_startepilogue
	popq	%rsi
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
# %bb.0:
	movslq	%ecx, %r8
	imulq	$1808407283, %r8, %rax          # imm = 0x6BCA1AF3
	movq	%rax, %r9
	shrq	$63, %r9
	sarq	$35, %rax
	addl	%r9d, %eax
	leal	(%rax,%rax,8), %r9d
	leal	(%rax,%r9,2), %eax
	subl	%eax, %r8d
	movslq	%r8d, %rax
	leaq	(%rax,%rax,8), %r9
	leaq	(%r9,%r9,2), %r9
	addq	%rax, %r9
	movl	$-1, %eax
	cmpl	$0, 24(%rdx,%r9)
	je	.LBB4_53
# %bb.1:
	addq	%rdx, %r9
	cmpl	%ecx, (%r9)
	jne	.LBB4_3
# %bb.2:
	movl	%r8d, %eax
	retq
.LBB4_3:
	leal	1(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.4:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_6
# %bb.5:
	movsbl	%r9b, %eax
	retq
.LBB4_6:
	leal	2(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.7:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_9
# %bb.8:
	movsbl	%r9b, %eax
	retq
.LBB4_9:
	leal	3(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.10:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_12
# %bb.11:
	movsbl	%r9b, %eax
	retq
.LBB4_12:
	leal	4(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.13:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_15
# %bb.14:
	movsbl	%r9b, %eax
	retq
.LBB4_15:
	leal	5(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.16:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_18
# %bb.17:
	movsbl	%r9b, %eax
	retq
.LBB4_18:
	leal	6(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.19:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_21
# %bb.20:
	movsbl	%r9b, %eax
	retq
.LBB4_21:
	leal	7(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.22:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_24
# %bb.23:
	movsbl	%r9b, %eax
	retq
.LBB4_24:
	leal	8(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r11d
	shrl	$8, %r10d
	sarb	%r10b
	shrl	$15, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.25:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_27
# %bb.26:
	movsbl	%r9b, %eax
	retq
.LBB4_27:
	leal	9(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.28:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_30
# %bb.29:
	movsbl	%r9b, %eax
	retq
.LBB4_30:
	leal	10(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.31:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_33
# %bb.32:
	movsbl	%r9b, %eax
	retq
.LBB4_33:
	leal	11(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.34:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_36
# %bb.35:
	movsbl	%r9b, %eax
	retq
.LBB4_36:
	leal	12(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.37:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_39
# %bb.38:
	movsbl	%r9b, %eax
	retq
.LBB4_39:
	leal	13(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.40:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_42
# %bb.41:
	movsbl	%r9b, %eax
	retq
.LBB4_42:
	leal	14(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.43:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_45
# %bb.44:
	movsbl	%r9b, %eax
	retq
.LBB4_45:
	leal	15(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.46:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_48
# %bb.47:
	movsbl	%r9b, %eax
	retq
.LBB4_48:
	leal	16(%r8), %r9d
	movsbl	%r9b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r10,%r10,2), %r10d
	movzwl	%r10w, %r10d
	movswl	%r10w, %r11d
	shrl	$15, %r10d
	shrl	$9, %r11d
	addb	%r10b, %r11b
	movzbl	%r11b, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subb	%r10b, %r9b
	movsbq	%r9b, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB4_53
# %bb.49:
	addq	%rdx, %r10
	cmpl	%ecx, (%r10)
	jne	.LBB4_51
# %bb.50:
	movsbl	%r9b, %eax
	retq
.LBB4_51:
	addb	$17, %r8b
	movsbl	%r8b, %r8d
	leal	(%r8,%r8,8), %r9d
	leal	(%r9,%r9,2), %r9d
	movzwl	%r9w, %r9d
	movswl	%r9w, %r10d
	shrl	$15, %r9d
	shrl	$9, %r10d
	addb	%r9b, %r10b
	movzbl	%r10b, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r9,%r10,2), %r9d
	subb	%r9b, %r8b
	movsbq	%r8b, %r10
	leaq	(%r10,%r10,8), %r9
	leaq	(%r9,%r9,2), %r9
	addq	%r10, %r9
	cmpl	$0, 24(%rdx,%r9)
	je	.LBB4_53
# %bb.52:
	addq	%r9, %rdx
	cmpl	%ecx, (%rdx)
	movsbl	%r8b, %ecx
	cmovel	%ecx, %eax
.LBB4_53:
	retq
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
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, %rsi
	callq	search
	cmpl	$-1, %eax
	je	.LBB5_2
# %bb.1:
	cltq
	leaq	(%rax,%rax,8), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	addq	%rax, %rcx
	movl	$1, 24(%rsi,%rcx)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB5_2:
	leaq	.Lstr.11(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	xorl	%edi, %edi
	leaq	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"(%rip), %rbx
	leaq	.Lstr.13(%rip), %r14
	leaq	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"(%rip), %r15
	leaq	.Lstr.12(%rip), %r12
	jmp	.LBB6_1
	.p2align	4
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	movq	%r14, %rcx
.LBB6_6:                                #   in Loop: Header=BB6_1 Depth=1
	callq	puts
	incq	%rdi
	addq	$28, %rsi
	cmpq	$19, %rdi
	je	.LBB6_8
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movl	24(%rsi), %eax
	cmpl	$1, %eax
	je	.LBB6_4
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	cmpl	$2, %eax
	jne	.LBB6_5
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	leaq	4(%rsi), %r8
	movl	(%rsi), %edx
	movq	%r15, %rcx
	callq	printf
	incq	%rdi
	addq	$28, %rsi
	cmpq	$19, %rdi
	jne	.LBB6_1
	jmp	.LBB6_8
	.p2align	4
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	movq	%r12, %rcx
	jmp	.LBB6_6
.LBB6_8:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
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
	movslq	%ecx, %rax
	imulq	$1808407283, %rax, %rcx         # imm = 0x6BCA1AF3
	movq	%rcx, %rdx
	shrq	$63, %rdx
	sarq	$35, %rcx
	addl	%edx, %ecx
	leal	(%rcx,%rcx,8), %edx
	leal	(%rcx,%rdx,2), %ecx
	subl	%ecx, %eax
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

	.section	.rdata,"dr",discard,"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" # @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"
"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@":
	.asciz	"Key found at index %d\n"

	.section	.rdata,"dr",discard,"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"
	.globl	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" # @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"
"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@":
	.asciz	"%d %s"

	.section	.rdata,"dr",discard,"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"
	.globl	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" # @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"
"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@":
	.asciz	"[%d]  : "

	.section	.rdata,"dr",discard,"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"
	.globl	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" # @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"
"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@":
	.asciz	"Occupied : %d   %s\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1. Insert a record"

.Lstr.1:                                # @str.1
	.asciz	"2. Search a record"

.Lstr.2:                                # @str.2
	.asciz	"3. Delete a record"

.Lstr.3:                                # @str.3
	.asciz	"4. Display table"

.Lstr.4:                                # @str.4
	.asciz	"5. Exit"

.Lstr.5:                                # @str.5
	.asciz	"Enter your choice"

.Lstr.6:                                # @str.6
	.asciz	"Enter a key to be deleted"

.Lstr.8:                                # @str.8
	.asciz	"Record can't be inserted : Table overFlow\n"

.Lstr.9:                                # @str.9
	.asciz	"Duplicate key\n"

.Lstr.10:                               # @str.10
	.asciz	"Record inserted\n"

.Lstr.11:                               # @str.11
	.asciz	"Key not found"

.Lstr.12:                               # @str.12
	.asciz	"Empty"

.Lstr.13:                               # @str.13
	.asciz	"Deleted"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_qzxj6uzs\\base.s" # Object name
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
