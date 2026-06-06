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
	subq	$600, %rsp                      # imm = 0x258
	.seh_stackalloc 600
	.seh_endprologue
	movl	$0, 88(%rsp)
	movl	$0, 116(%rsp)
	movl	$0, 144(%rsp)
	movl	$0, 172(%rsp)
	movl	$0, 200(%rsp)
	movl	$0, 228(%rsp)
	movl	$0, 256(%rsp)
	movl	$0, 284(%rsp)
	movl	$0, 312(%rsp)
	movl	$0, 340(%rsp)
	movl	$0, 368(%rsp)
	movl	$0, 396(%rsp)
	movl	$0, 424(%rsp)
	movl	$0, 452(%rsp)
	movl	$0, 480(%rsp)
	movl	$0, 508(%rsp)
	movl	$0, 536(%rsp)
	movl	$0, 564(%rsp)
	movl	$0, 592(%rsp)
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
	leaq	.LJTI0_0(%rip), %r13
	leaq	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"(%rip), %rdi
	leaq	.Lstr.13(%rip), %rbx
	leaq	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"(%rip), %r14
	leaq	.Lstr.12(%rip), %r15
	jmp	.LBB0_1
	.p2align	4
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.11(%rip), %rcx
	callq	puts
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_4 Depth 2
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
	movslq	40(%rsp), %rax
	imulq	$1808407283, %rax, %rcx         # imm = 0x6BCA1AF3
	movq	%rcx, %rdx
	shrq	$63, %rdx
	sarq	$35, %rcx
	addl	%edx, %ecx
	leal	(%rcx,%rcx,8), %edx
	leal	(%rcx,%rdx,2), %edx
	movl	%eax, %ecx
	subl	%edx, %ecx
	movl	$1, %edx
	movl	%ecx, %r8d
	.p2align	4
.LBB0_4:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%r8d, %r8
	leaq	(%r8,%r8,8), %r9
	leaq	(%r9,%r9,2), %r9
	addq	%r8, %r9
	leaq	(%rsp,%r9), %r8
	addq	$64, %r8
	cmpl	$1, 88(%rsp,%r9)
	jbe	.LBB0_5
# %bb.6:                                #   in Loop: Header=BB0_4 Depth=2
	cmpl	%eax, (%r8)
	je	.LBB0_7
# %bb.8:                                #   in Loop: Header=BB0_4 Depth=2
	leal	(%rcx,%rdx), %r8d
	movslq	%r8d, %r8
	imulq	$1808407283, %r8, %r9           # imm = 0x6BCA1AF3
	movq	%r9, %r10
	shrq	$63, %r10
	sarq	$35, %r9
	addl	%r10d, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r9,%r10,2), %r9d
	subl	%r9d, %r8d
	incl	%edx
	cmpl	$19, %edx
	jne	.LBB0_4
# %bb.9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movslq	32(%rsp), %rax
	imulq	$1808407283, %rax, %rcx         # imm = 0x6BCA1AF3
	movq	%rcx, %rdx
	shrq	$63, %rdx
	sarq	$35, %rcx
	addl	%edx, %ecx
	leal	(%rcx,%rcx,8), %edx
	leal	(%rcx,%rdx,2), %edx
	movl	%eax, %ecx
	subl	%edx, %ecx
	movl	$1, %edx
	movl	%ecx, %r8d
	.p2align	4
.LBB0_19:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%r8d, %r10
	leaq	(%r10,%r10,8), %r9
	leaq	(%r9,%r9,2), %r9
	addq	%r10, %r9
	cmpl	$0, 88(%rsp,%r9)
	je	.LBB0_16
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=2
	leaq	(%rsp,%r9), %r10
	addq	$64, %r10
	cmpl	%eax, (%r10)
	je	.LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_19 Depth=2
	leal	(%rcx,%rdx), %r8d
	movslq	%r8d, %r8
	imulq	$1808407283, %r8, %r9           # imm = 0x6BCA1AF3
	movq	%r9, %r10
	shrq	$63, %r10
	sarq	$35, %r9
	addl	%r10d, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r9,%r10,2), %r9d
	subl	%r9d, %r8d
	incl	%edx
	cmpl	$19, %edx
	jne	.LBB0_19
	jmp	.LBB0_16
.LBB0_24:                               # %.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
	leaq	64(%rsp), %rsi
	xorl	%r12d, %r12d
	jmp	.LBB0_25
	.p2align	4
.LBB0_28:                               #   in Loop: Header=BB0_25 Depth=2
	movq	%rbx, %rcx
.LBB0_30:                               #   in Loop: Header=BB0_25 Depth=2
	callq	puts
.LBB0_31:                               #   in Loop: Header=BB0_25 Depth=2
	incq	%r12
	addq	$28, %rsi
	cmpq	$19, %r12
	je	.LBB0_1
.LBB0_25:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdi, %rcx
	movl	%r12d, %edx
	callq	printf
	movl	24(%rsi), %eax
	cmpl	$1, %eax
	je	.LBB0_28
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	cmpl	$2, %eax
	jne	.LBB0_29
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	leaq	4(%rsi), %r8
	movl	(%rsi), %edx
	movq	%r14, %rcx
	callq	printf
	jmp	.LBB0_31
	.p2align	4
.LBB0_29:                               #   in Loop: Header=BB0_25 Depth=2
	movq	%r15, %rcx
	jmp	.LBB0_30
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movslq	32(%rsp), %rax
	imulq	$1808407283, %rax, %rcx         # imm = 0x6BCA1AF3
	movq	%rcx, %rdx
	shrq	$63, %rdx
	sarq	$35, %rcx
	addl	%edx, %ecx
	leal	(%rcx,%rcx,8), %edx
	leal	(%rcx,%rdx,2), %edx
	movl	%eax, %ecx
	subl	%edx, %ecx
	movl	$1, %r8d
	movl	%ecx, %edx
	.p2align	4
.LBB0_12:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%edx, %r10
	leaq	(%r10,%r10,8), %r9
	leaq	(%r9,%r9,2), %r9
	addq	%r10, %r9
	cmpl	$0, 88(%rsp,%r9)
	je	.LBB0_16
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	leaq	(%rsp,%r9), %r12
	addq	$64, %r12
	cmpl	%eax, (%r12)
	je	.LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_12 Depth=2
	leal	(%rcx,%r8), %edx
	movslq	%edx, %rdx
	imulq	$1808407283, %rdx, %r9          # imm = 0x6BCA1AF3
	movq	%r9, %r10
	shrq	$63, %r10
	sarq	$35, %r9
	addl	%r10d, %r9d
	leal	(%r9,%r9,8), %r10d
	leal	(%r9,%r10,2), %r9d
	subl	%r9d, %edx
	incl	%r8d
	cmpl	$19, %r8d
	jne	.LBB0_12
	jmp	.LBB0_16
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	movl	%eax, (%r8)
	leaq	44(%rsp), %rax
	movups	(%rax), %xmm0
	movups	%xmm0, 4(%r8)
	movl	16(%rax), %eax
	movl	%eax, 20(%r8)
	movl	$2, 24(%r8)
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	$-1, %r8d
	je	.LBB0_16
# %bb.23:                               #   in Loop: Header=BB0_1 Depth=1
	movl	$1, 88(%rsp,%r9)
	jmp	.LBB0_1
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	cmpl	$-1, %edx
	je	.LBB0_16
# %bb.17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	printf
	movl	(%r12), %edx
	addq	$4, %r12
	leaq	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"(%rip), %rcx
	movq	%r12, %r8
	callq	printf
	jmp	.LBB0_1
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_32:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$600, %rsp                      # imm = 0x258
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
	.long	.LBB0_18-.LJTI0_0
	.long	.LBB0_24-.LJTI0_0
	.long	.LBB0_32-.LJTI0_0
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
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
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
	movl	$1, %r10d
	leaq	.Lstr.9(%rip), %rax
	leaq	.Lstr.8(%rip), %r11
	movl	%r9d, %esi
	.p2align	4
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movslq	%esi, %rsi
	leaq	(%rsi,%rsi,8), %rdi
	leaq	(%rdi,%rdi,2), %rdi
	addq	%rsi, %rdi
	leaq	(%rdx,%rdi), %rsi
	cmpl	$1, 24(%rdx,%rdi)
	jbe	.LBB3_2
# %bb.3:                                #   in Loop: Header=BB3_1 Depth=1
	cmpl	%r8d, (%rsi)
	je	.LBB3_6
# %bb.4:                                #   in Loop: Header=BB3_1 Depth=1
	leal	(%r9,%r10), %esi
	movslq	%esi, %rsi
	imulq	$1808407283, %rsi, %rdi         # imm = 0x6BCA1AF3
	movq	%rdi, %rbx
	shrq	$63, %rbx
	sarq	$35, %rdi
	addl	%ebx, %edi
	leal	(%rdi,%rdi,8), %ebx
	leal	(%rdi,%rbx,2), %edi
	subl	%edi, %esi
	incl	%r10d
	cmpl	$19, %r10d
	jne	.LBB3_1
# %bb.5:
	movq	%r11, %rax
	jmp	.LBB3_6
.LBB3_2:
	movq	16(%rcx), %rax
	movq	%rax, 16(%rsi)
	movups	(%rcx), %xmm0
	movups	%xmm0, (%rsi)
	movl	$2, 24(%rsi)
	leaq	.Lstr.10(%rip), %rax
.LBB3_6:
	movq	%rax, %rcx
	.seh_startepilogue
	popq	%rbx
	popq	%rdi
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
	movl	$1, %r9d
	movl	%r8d, %r10d
	.p2align	4
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movslq	%r10d, %rax
	leaq	(%rax,%rax,8), %r11
	leaq	(%r11,%r11,2), %r11
	addq	%rax, %r11
	movl	$-1, %eax
	cmpl	$0, 24(%rdx,%r11)
	je	.LBB4_4
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	addq	%rdx, %r11
	movl	%r10d, %eax
	cmpl	%ecx, (%r11)
	je	.LBB4_4
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	leal	(%r8,%r9), %eax
	movslq	%eax, %r10
	imulq	$1808407283, %r10, %rax         # imm = 0x6BCA1AF3
	movq	%rax, %r11
	shrq	$63, %r11
	sarq	$35, %rax
	addl	%r11d, %eax
	leal	(%rax,%rax,8), %r11d
	leal	(%rax,%r11,2), %eax
	subl	%eax, %r10d
	incl	%r9d
	movl	$-1, %eax
	cmpl	$19, %r9d
	jne	.LBB4_1
.LBB4_4:
	retq
                                        # -- End function
	.def	del;
	.scl	2;
	.type	32;
	.endef
	.globl	del                             # -- Begin function del
	.p2align	4
del:                                    # @del
# %bb.0:
	movslq	%ecx, %rax
	imulq	$1808407283, %rax, %r8          # imm = 0x6BCA1AF3
	movq	%r8, %r9
	shrq	$63, %r9
	sarq	$35, %r8
	addl	%r9d, %r8d
	leal	(%r8,%r8,8), %r9d
	leal	(%r8,%r9,2), %r8d
	subl	%r8d, %eax
	movl	$1, %r8d
	movl	%eax, %r9d
	.p2align	4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movslq	%r9d, %r11
	leaq	(%r11,%r11,8), %r10
	leaq	(%r10,%r10,2), %r10
	addq	%r11, %r10
	cmpl	$0, 24(%rdx,%r10)
	je	.LBB5_4
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	leaq	(%rdx,%r10), %r11
	cmpl	%ecx, (%r11)
	je	.LBB5_5
# %bb.3:                                #   in Loop: Header=BB5_1 Depth=1
	leal	(%rax,%r8), %r9d
	movslq	%r9d, %r9
	imulq	$1808407283, %r9, %r10          # imm = 0x6BCA1AF3
	movq	%r10, %r11
	shrq	$63, %r11
	sarq	$35, %r10
	addl	%r11d, %r10d
	leal	(%r10,%r10,8), %r11d
	leal	(%r10,%r11,2), %r10d
	subl	%r10d, %r9d
	incl	%r8d
	cmpl	$19, %r8d
	jne	.LBB5_1
	jmp	.LBB5_4
.LBB5_5:
	cmpl	$-1, %r9d
	je	.LBB5_4
# %bb.6:
	movl	$1, 24(%rdx,%r10)
	retq
.LBB5_4:
	leaq	.Lstr.11(%rip), %rcx
	jmp	puts                            # TAILCALL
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
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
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
	jmp	.LBB6_7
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_wpw8mv7k\\base.s" # Object name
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
