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
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	movl	$0, 244(%rsp)
	leaq	"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@"(%rip), %rcx
	callq	printf
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %r8
	leaq	144(%rsp), %rcx
	movl	$100, %edx
	callq	fgets
	cmpq	$0, %rax
	jne	.LBB0_2
# %bb.1:
	movl	$0, 244(%rsp)
	jmp	.LBB0_3
.LBB0_2:
	leaq	144(%rsp), %rcx
	leaq	"??_C@_02PCIJFNDE@?$AN?6?$AA@"(%rip), %rdx
	callq	strcspn
	movb	$0, 144(%rsp,%rax)
	leaq	144(%rsp), %rcx
	leaq	32(%rsp), %rdx
	callq	infixToPostfix
	leaq	"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	printf
	leaq	32(%rsp), %rcx
	callq	evaluatePostfix
	movl	%eax, %edx
	leaq	"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_3:
	movl	244(%rsp), %eax
	.seh_startepilogue
	addq	$248, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	movl	%eax, 60(%rsp)
	movl	60(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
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
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rdx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movl	$0, 80(%rsp)
	movl	$0, 84(%rsp)
.LBB2_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_16 Depth 2
                                        #     Child Loop BB2_20 Depth 2
	movl	84(%rsp), %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rcx
	callq	strlen
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB2_29
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movq	88(%rsp), %rax
	movl	84(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movb	(%rax,%rcx), %al
	movb	%al, 59(%rsp)                   # 1-byte Spill
	movb	%al, 78(%rsp)
	movsbl	%al, %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	cmpl	$32, %eax
	jne	.LBB2_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_6
.LBB2_4:                                #   in Loop: Header=BB2_1 Depth=1
	movl	60(%rsp), %eax                  # 4-byte Reload
	cmpl	$9, %eax
	jne	.LBB2_7
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_6
.LBB2_6:                                #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_28
.LBB2_7:                                #   in Loop: Header=BB2_1 Depth=1
	movl	60(%rsp), %eax                  # 4-byte Reload
	addl	$-37, %eax
	movl	%eax, %ecx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	subl	$57, %eax
	ja	.LBB2_26
# %bb.33:                               #   in Loop: Header=BB2_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI2_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB2_8:                                # %._crit_edge7
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_19
.LBB2_9:                                # %._crit_edge6
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_19
.LBB2_10:                               # %._crit_edge5
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_19
.LBB2_11:                               # %._crit_edge4
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_19
.LBB2_12:                               # %._crit_edge3
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_19
.LBB2_13:                               # %._crit_edge2
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_19
.LBB2_14:                               #   in Loop: Header=BB2_1 Depth=1
	movl	60(%rsp), %ecx                  # 4-byte Reload
	callq	push
	jmp	.LBB2_27
.LBB2_15:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_16
.LBB2_16:                               #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	pop
                                        # kill: def $al killed $al killed $eax
	movb	%al, 47(%rsp)                   # 1-byte Spill
	movb	%al, 79(%rsp)
	movsbl	%al, %eax
	cmpl	$40, %eax
	je	.LBB2_18
# %bb.17:                               #   in Loop: Header=BB2_16 Depth=2
	movb	47(%rsp), %dl                   # 1-byte Reload
	movq	96(%rsp), %rax
	movl	80(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 80(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB2_16
.LBB2_18:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_27
.LBB2_19:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_20
.LBB2_20:                               #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB2_22
# %bb.21:                               # %._crit_edge8
                                        #   in Loop: Header=BB2_20 Depth=2
	movb	$0, 76(%rsp)
	jmp	.LBB2_23
.LBB2_22:                               #   in Loop: Header=BB2_20 Depth=2
	movslq	top(%rip), %rcx
	leaq	stack(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movb	%al, %cl
	callq	precedence
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movb	78(%rsp), %cl
	callq	precedence
	movl	%eax, %ecx
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	%ecx, %eax
	setge	%al
	movb	%al, %cl
	andb	$1, %cl
	movb	%cl, 77(%rsp)
	andb	$1, %al
	movb	%al, 76(%rsp)
.LBB2_23:                               #   in Loop: Header=BB2_20 Depth=2
	testb	$1, 76(%rsp)
	jne	.LBB2_24
	jmp	.LBB2_25
.LBB2_24:                               #   in Loop: Header=BB2_20 Depth=2
	callq	pop
	movb	%al, %dl
	movq	96(%rsp), %rax
	movl	80(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 80(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB2_20
.LBB2_25:                               #   in Loop: Header=BB2_1 Depth=1
	movsbl	78(%rsp), %ecx
	callq	push
	jmp	.LBB2_27
.LBB2_26:                               #   in Loop: Header=BB2_1 Depth=1
	movb	59(%rsp), %dl                   # 1-byte Reload
	movq	96(%rsp), %rax
	movl	80(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 80(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
.LBB2_27:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_28
.LBB2_28:                               #   in Loop: Header=BB2_1 Depth=1
	movl	84(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 84(%rsp)
	jmp	.LBB2_1
.LBB2_29:
	jmp	.LBB2_30
.LBB2_30:                               # =>This Inner Loop Header: Depth=1
	callq	isEmpty
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	testb	$1, %al
	jne	.LBB2_31
	jmp	.LBB2_32
.LBB2_31:                               #   in Loop: Header=BB2_30 Depth=1
	callq	pop
	movb	%al, %dl
	movq	96(%rsp), %rax
	movl	80(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 80(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB2_30
.LBB2_32:
	movq	96(%rsp), %rax
	movl	80(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movb	$0, (%rax,%rcx)
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI2_0:
	.long	.LBB2_9-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_14-.LJTI2_0
	.long	.LBB2_15-.LJTI2_0
	.long	.LBB2_11-.LJTI2_0
	.long	.LBB2_13-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_12-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_10-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.text
	.seh_endproc
                                        # -- End function
	.def	evaluatePostfix;
	.scl	2;
	.type	32;
	.endef
	.globl	evaluatePostfix                 # -- Begin function evaluatePostfix
	.p2align	4
evaluatePostfix:                        # @evaluatePostfix
.seh_proc evaluatePostfix
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 80(%rsp)
	movl	$0, 64(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	64(%rsp), %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rcx
	callq	strlen
	movq	%rax, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB3_19
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	$57, %eax
	jle	.LBB3_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_7
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	cmpl	$48, %eax
	jge	.LBB3_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_7
.LBB3_6:                                #   in Loop: Header=BB3_1 Depth=1
	movl	52(%rsp), %ecx                  # 4-byte Reload
	subl	$48, %ecx
	callq	push
	jmp	.LBB3_17
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	callq	pop
	movl	%eax, 76(%rsp)
	callq	pop
	movl	%eax, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	%eax, 72(%rsp)
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	addl	$-37, %eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$57, %eax
	ja	.LBB3_8
# %bb.20:                               #   in Loop: Header=BB3_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI3_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB3_8:                                # %._crit_edge2
                                        #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_16
.LBB3_9:                                #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	76(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB3_15
.LBB3_10:                               #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	subl	76(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB3_15
.LBB3_11:                               #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	imull	76(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB3_15
.LBB3_12:                               #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cltd
	idivl	76(%rsp)
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB3_15
.LBB3_13:                               #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cltd
	idivl	76(%rsp)
	movl	%edx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB3_15
.LBB3_14:                               #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	76(%rsp), %edx
	callq	power
	movl	%eax, 32(%rsp)                  # 4-byte Spill
.LBB3_15:                               # %.gvnsink.split
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	32(%rsp), %ecx                  # 4-byte Reload
	callq	push
.LBB3_16:                               #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_17
.LBB3_17:                               #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_18
.LBB3_18:                               #   in Loop: Header=BB3_1 Depth=1
	movl	64(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 64(%rsp)
	jmp	.LBB3_1
.LBB3_19:
	callq	pop
	movl	%eax, 68(%rsp)
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI3_0:
	.long	.LBB3_13-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_11-.LJTI3_0
	.long	.LBB3_9-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_10-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_12-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_14-.LJTI3_0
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%ecx, 52(%rsp)
	movl	top(%rip), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cmpl	$100, %eax
	jle	.LBB4_2
# %bb.1:
	leaq	"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB4_2:
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movl	%edx, (%rax,%rcx,4)
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	precedence;
	.scl	2;
	.type	32;
	.endef
	.globl	precedence                      # -- Begin function precedence
	.p2align	4
precedence:                             # @precedence
.seh_proc precedence
# %bb.0:
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movb	%cl, 19(%rsp)
	movsbl	%cl, %eax
	addl	$-37, %eax
	movl	%eax, %ecx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	subl	$57, %eax
	ja	.LBB5_10
# %bb.12:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	leaq	.LJTI5_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB5_1:                                # %._crit_edge4
	jmp	.LBB5_8
.LBB5_2:                                # %._crit_edge3
	jmp	.LBB5_8
.LBB5_3:                                # %._crit_edge2
	jmp	.LBB5_8
.LBB5_4:                                # %._crit_edge1
	jmp	.LBB5_7
.LBB5_5:                                # %._crit_edge
	jmp	.LBB5_7
.LBB5_6:
	xorl	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB5_11
.LBB5_7:
	movl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB5_11
.LBB5_8:
	movl	$2, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB5_11
.LBB5_9:
	movl	$3, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB5_11
.LBB5_10:
	xorl	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB5_11
.LBB5_11:
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 20(%rsp)
	movl	20(%rsp), %eax
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI5_0:
	.long	.LBB5_1-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_6-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_3-.LJTI5_0
	.long	.LBB5_5-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_4-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_2-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_10-.LJTI5_0
	.long	.LBB5_9-.LJTI5_0
	.text
	.seh_endproc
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
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB6_2
# %bb.1:
	leaq	"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB6_2:
	movl	top(%rip), %eax
	movl	%eax, %ecx
	addl	$-1, %ecx
	movl	%ecx, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
.seh_proc isEmpty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpl	$-1, top(%rip)
	jne	.LBB7_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB7_3
.LBB7_2:
	movl	$0, 4(%rsp)
.LBB7_3:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	power;
	.scl	2;
	.type	32;
	.endef
	.globl	power                           # -- Begin function power
	.p2align	4
power:                                  # @power
.seh_proc power
# %bb.0:
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movl	%edx, 12(%rsp)
	movl	%ecx, 8(%rsp)
	movl	$1, (%rsp)
	movl	$1, 4(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %eax
	cmpl	12(%rsp), %eax
	jg	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movl	(%rsp), %eax
	imull	8(%rsp), %eax
	movl	%eax, (%rsp)
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movl	4(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 4(%rsp)
	jmp	.LBB8_1
.LBB8_4:
	movl	(%rsp), %eax
	.seh_startepilogue
	addq	$16, %rsp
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
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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

	.section	.rdata,"dr",discard,"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@"
	.globl	"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@" # @"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@"
"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@":
	.asciz	"Stack overflow\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@"
	.globl	"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@" # @"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@"
"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@":
	.asciz	"Stack underflow\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_bm8dd7sc\\opt.s" # Object name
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
