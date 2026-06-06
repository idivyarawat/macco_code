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
	leaq	32(%rsp), %rdx
	leaq	144(%rsp), %rcx
	callq	infixToPostfix
	leaq	32(%rsp), %rdx
	leaq	"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@"(%rip), %rcx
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movl	$0, 64(%rsp)
	movl	$0, 68(%rsp)
.LBB2_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_28 Depth 2
                                        #     Child Loop BB2_32 Depth 2
	movl	68(%rsp), %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rcx
	callq	strlen
	movq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB2_41
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movq	72(%rsp), %rax
	movl	68(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movb	(%rax,%rcx), %al
	movb	%al, 62(%rsp)
	movsbl	62(%rsp), %eax
	cmpl	$32, %eax
	jne	.LBB2_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_6
.LBB2_4:                                #   in Loop: Header=BB2_1 Depth=1
	movsbl	62(%rsp), %eax
	cmpl	$9, %eax
	jne	.LBB2_7
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_6
.LBB2_6:                                #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_40
.LBB2_7:                                #   in Loop: Header=BB2_1 Depth=1
	movsbl	62(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
# %bb.8:                                # %NodeBlock29
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	jl	.LBB2_16
# %bb.9:                                # %NodeBlock27
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	jl	.LBB2_13
# %bb.10:                               # %NodeBlock25
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	jl	.LBB2_12
# %bb.11:                               # %LeafBlock23
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	je	.LBB2_20
	jmp	.LBB2_38
.LBB2_12:                               # %LeafBlock21
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	je	.LBB2_22
	jmp	.LBB2_38
.LBB2_13:                               # %NodeBlock19
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	jl	.LBB2_15
# %bb.14:                               # %LeafBlock17
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	je	.LBB2_24
	jmp	.LBB2_38
.LBB2_15:                               # %LeafBlock15
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	je	.LBB2_25
	jmp	.LBB2_38
.LBB2_16:                               # %NodeBlock13
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$41, %eax
	jl	.LBB2_18
# %bb.17:                               # %NodeBlock11
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$42, %eax
	jl	.LBB2_27
	jmp	.LBB2_23
.LBB2_18:                               # %NodeBlock
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$40, %eax
	jge	.LBB2_26
# %bb.19:                               # %LeafBlock
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$37, %eax
	je	.LBB2_21
	jmp	.LBB2_38
.LBB2_20:                               # %._crit_edge7
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_31
.LBB2_21:                               # %._crit_edge6
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_31
.LBB2_22:                               # %._crit_edge5
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_31
.LBB2_23:                               # %._crit_edge4
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_31
.LBB2_24:                               # %._crit_edge3
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_31
.LBB2_25:                               # %._crit_edge2
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_31
.LBB2_26:                               #   in Loop: Header=BB2_1 Depth=1
	movsbl	62(%rsp), %ecx
	callq	push
	jmp	.LBB2_39
.LBB2_27:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_28
.LBB2_28:                               #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	pop
                                        # kill: def $al killed $al killed $eax
	movb	%al, 63(%rsp)
	movsbl	%al, %eax
	cmpl	$40, %eax
	je	.LBB2_30
# %bb.29:                               #   in Loop: Header=BB2_28 Depth=2
	movb	63(%rsp), %dl
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 64(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB2_28
.LBB2_30:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_39
.LBB2_31:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_32
.LBB2_32:                               #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB2_34
# %bb.33:                               # %._crit_edge8
                                        #   in Loop: Header=BB2_32 Depth=2
	movb	$0, 60(%rsp)
	jmp	.LBB2_35
.LBB2_34:                               #   in Loop: Header=BB2_32 Depth=2
	movslq	top(%rip), %rcx
	leaq	stack(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movb	%al, %cl
	callq	precedence
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movb	62(%rsp), %cl
	callq	precedence
	movl	%eax, %ecx
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	%ecx, %eax
	setge	%al
	andb	$1, %al
	movb	%al, 61(%rsp)
	movb	61(%rsp), %al
	andb	$1, %al
	movb	%al, 60(%rsp)
.LBB2_35:                               #   in Loop: Header=BB2_32 Depth=2
	testb	$1, 60(%rsp)
	jne	.LBB2_36
	jmp	.LBB2_37
.LBB2_36:                               #   in Loop: Header=BB2_32 Depth=2
	callq	pop
	movb	%al, %dl
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 64(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB2_32
.LBB2_37:                               #   in Loop: Header=BB2_1 Depth=1
	movsbl	62(%rsp), %ecx
	callq	push
	jmp	.LBB2_39
.LBB2_38:                               #   in Loop: Header=BB2_1 Depth=1
	movb	62(%rsp), %dl
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 64(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
.LBB2_39:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_40
.LBB2_40:                               #   in Loop: Header=BB2_1 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB2_1
.LBB2_41:
	jmp	.LBB2_42
.LBB2_42:                               # =>This Inner Loop Header: Depth=1
	callq	isEmpty
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	testb	$1, %al
	jne	.LBB2_43
	jmp	.LBB2_44
.LBB2_43:                               #   in Loop: Header=BB2_42 Depth=1
	callq	pop
	movb	%al, %dl
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 64(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB2_42
.LBB2_44:
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movb	$0, (%rax,%rcx)
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 64(%rsp)
	movl	$0, 48(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rcx
	callq	strlen
	movq	%rax, %rcx
	movq	40(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB3_28
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	cmpl	$57, %eax
	jle	.LBB3_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_7
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	cmpl	$48, %eax
	jge	.LBB3_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_7
.LBB3_6:                                #   in Loop: Header=BB3_1 Depth=1
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %ecx
	subl	$48, %ecx
	callq	push
	jmp	.LBB3_26
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	callq	pop
	movl	%eax, 60(%rsp)
	callq	pop
	movl	%eax, 56(%rsp)
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
# %bb.8:                                # %NodeBlock17
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	jl	.LBB3_14
# %bb.9:                                # %NodeBlock15
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	jl	.LBB3_13
# %bb.10:                               # %NodeBlock13
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	jl	.LBB3_12
# %bb.11:                               # %LeafBlock11
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	je	.LBB3_24
	jmp	.LBB3_18
.LBB3_12:                               # %LeafBlock9
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	je	.LBB3_22
	jmp	.LBB3_18
.LBB3_13:                               # %LeafBlock7
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	je	.LBB3_20
	jmp	.LBB3_18
.LBB3_14:                               # %NodeBlock5
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$42, %eax
	jl	.LBB3_17
# %bb.15:                               # %NodeBlock
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	jl	.LBB3_21
# %bb.16:                               # %LeafBlock3
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	je	.LBB3_19
	jmp	.LBB3_18
.LBB3_17:                               # %LeafBlock
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$37, %eax
	je	.LBB3_23
.LBB3_18:                               # %._crit_edge2
                                        #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_25
.LBB3_19:                               #   in Loop: Header=BB3_1 Depth=1
	movl	56(%rsp), %ecx
	addl	60(%rsp), %ecx
	callq	push
	jmp	.LBB3_25
.LBB3_20:                               #   in Loop: Header=BB3_1 Depth=1
	movl	56(%rsp), %ecx
	subl	60(%rsp), %ecx
	callq	push
	jmp	.LBB3_25
.LBB3_21:                               #   in Loop: Header=BB3_1 Depth=1
	movl	56(%rsp), %ecx
	imull	60(%rsp), %ecx
	callq	push
	jmp	.LBB3_25
.LBB3_22:                               #   in Loop: Header=BB3_1 Depth=1
	movl	56(%rsp), %eax
	cltd
	idivl	60(%rsp)
	movl	%eax, %ecx
	callq	push
	jmp	.LBB3_25
.LBB3_23:                               #   in Loop: Header=BB3_1 Depth=1
	movl	56(%rsp), %eax
	cltd
	idivl	60(%rsp)
	movl	%edx, %ecx
	callq	push
	jmp	.LBB3_25
.LBB3_24:                               #   in Loop: Header=BB3_1 Depth=1
	movl	60(%rsp), %edx
	movl	56(%rsp), %ecx
	callq	power
	movl	%eax, %ecx
	callq	push
.LBB3_25:                               #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_26
.LBB3_26:                               #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_27
.LBB3_27:                               #   in Loop: Header=BB3_1 Depth=1
	movl	48(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB3_1
.LBB3_28:
	callq	pop
	movl	%eax, 52(%rsp)
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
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
	movl	%ecx, 36(%rsp)
	cmpl	$100, top(%rip)
	jle	.LBB4_2
# %bb.1:
	leaq	"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB4_2:
	movl	36(%rsp), %ecx
	movl	top(%rip), %eax
	movl	%eax, %edx
	addl	$1, %edx
	movl	%edx, top(%rip)
	movslq	%eax, %rdx
	shlq	$2, %rdx
	leaq	stack(%rip), %rax
	addq	%rdx, %rax
	movl	%ecx, 4(%rax)
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movb	%cl, 11(%rsp)
	movsbl	11(%rsp), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
# %bb.1:                                # %NodeBlock23
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$43, %eax
	jl	.LBB5_9
# %bb.2:                                # %NodeBlock21
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$47, %eax
	jl	.LBB5_6
# %bb.3:                                # %NodeBlock19
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$94, %eax
	jl	.LBB5_5
# %bb.4:                                # %LeafBlock17
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$94, %eax
	je	.LBB5_21
	jmp	.LBB5_22
.LBB5_5:                                # %LeafBlock15
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$47, %eax
	je	.LBB5_14
	jmp	.LBB5_22
.LBB5_6:                                # %NodeBlock13
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$45, %eax
	jl	.LBB5_8
# %bb.7:                                # %LeafBlock11
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$45, %eax
	je	.LBB5_16
	jmp	.LBB5_22
.LBB5_8:                                # %LeafBlock9
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$43, %eax
	je	.LBB5_17
	jmp	.LBB5_22
.LBB5_9:                                # %NodeBlock7
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$40, %eax
	jl	.LBB5_12
# %bb.10:                               # %NodeBlock
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$42, %eax
	jge	.LBB5_15
# %bb.11:                               # %LeafBlock5
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$40, %eax
	je	.LBB5_18
	jmp	.LBB5_22
.LBB5_12:                               # %LeafBlock
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$37, %eax
	jne	.LBB5_22
# %bb.13:                               # %._crit_edge4
	jmp	.LBB5_20
.LBB5_14:                               # %._crit_edge3
	jmp	.LBB5_20
.LBB5_15:                               # %._crit_edge2
	jmp	.LBB5_20
.LBB5_16:                               # %._crit_edge1
	jmp	.LBB5_19
.LBB5_17:                               # %._crit_edge
	jmp	.LBB5_19
.LBB5_18:
	movl	$0, 12(%rsp)
	jmp	.LBB5_23
.LBB5_19:
	movl	$1, 12(%rsp)
	jmp	.LBB5_23
.LBB5_20:
	movl	$2, 12(%rsp)
	jmp	.LBB5_23
.LBB5_21:
	movl	$3, 12(%rsp)
	jmp	.LBB5_23
.LBB5_22:
	movl	$0, 12(%rsp)
.LBB5_23:
	movl	12(%rsp), %eax
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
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
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movl	%edx, 20(%rsp)
	movl	%ecx, 16(%rsp)
	movl	$1, 8(%rsp)
	movl	$1, 12(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movl	12(%rsp), %eax
	movl	20(%rsp), %ecx
	movl	8(%rsp), %edx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	imull	16(%rsp), %eax
	movl	%eax, 8(%rsp)
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movl	12(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 12(%rsp)
	jmp	.LBB8_1
.LBB8_4:
	movl	4(%rsp), %eax                   # 4-byte Reload
	.seh_startepilogue
	addq	$24, %rsp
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
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_srzffms9\\opt.s" # Object name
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
