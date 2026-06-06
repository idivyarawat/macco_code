	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"infix-to-postfix.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.seh_proc sprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %r9
	movq	64(%rsp), %rdx
	movq	56(%rsp), %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	vsprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,vsprintf
	.globl	vsprintf                        # -- Begin function vsprintf
	.p2align	4
vsprintf:                               # @vsprintf
.seh_proc vsprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rcx
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_snprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_snprintf
	.globl	_snprintf                       # -- Begin function _snprintf
	.p2align	4
_snprintf:                              # @_snprintf
.seh_proc _snprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	movq	64(%rsp), %r8
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vsnprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsnprintf
	.globl	_vsnprintf                      # -- Begin function _vsnprintf
	.p2align	4
_vsnprintf:                             # @_vsnprintf
.seh_proc _vsnprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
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
	jne	.LBB4_2
# %bb.1:
	movl	$0, 244(%rsp)
	jmp	.LBB4_3
.LBB4_2:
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
.LBB4_3:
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
.LBB6_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_28 Depth 2
                                        #     Child Loop BB6_32 Depth 2
	movl	68(%rsp), %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rcx
	callq	strlen
	movq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB6_41
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movq	72(%rsp), %rax
	movl	68(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movb	(%rax,%rcx), %al
	movb	%al, 62(%rsp)
	movsbl	62(%rsp), %eax
	cmpl	$32, %eax
	jne	.LBB6_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_6
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	movsbl	62(%rsp), %eax
	cmpl	$9, %eax
	jne	.LBB6_7
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_6
.LBB6_6:                                #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_40
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
	movsbl	62(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
# %bb.8:                                # %NodeBlock29
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	jl	.LBB6_16
# %bb.9:                                # %NodeBlock27
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	jl	.LBB6_13
# %bb.10:                               # %NodeBlock25
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	jl	.LBB6_12
# %bb.11:                               # %LeafBlock23
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	je	.LBB6_20
	jmp	.LBB6_38
.LBB6_12:                               # %LeafBlock21
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	je	.LBB6_22
	jmp	.LBB6_38
.LBB6_13:                               # %NodeBlock19
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	jl	.LBB6_15
# %bb.14:                               # %LeafBlock17
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	je	.LBB6_24
	jmp	.LBB6_38
.LBB6_15:                               # %LeafBlock15
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	je	.LBB6_25
	jmp	.LBB6_38
.LBB6_16:                               # %NodeBlock13
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$41, %eax
	jl	.LBB6_18
# %bb.17:                               # %NodeBlock11
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$42, %eax
	jl	.LBB6_27
	jmp	.LBB6_23
.LBB6_18:                               # %NodeBlock
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$40, %eax
	jge	.LBB6_26
# %bb.19:                               # %LeafBlock
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$37, %eax
	je	.LBB6_21
	jmp	.LBB6_38
.LBB6_20:                               # %._crit_edge7
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_31
.LBB6_21:                               # %._crit_edge6
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_31
.LBB6_22:                               # %._crit_edge5
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_31
.LBB6_23:                               # %._crit_edge4
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_31
.LBB6_24:                               # %._crit_edge3
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_31
.LBB6_25:                               # %._crit_edge2
                                        #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_31
.LBB6_26:                               #   in Loop: Header=BB6_1 Depth=1
	movsbl	62(%rsp), %ecx
	callq	push
	jmp	.LBB6_39
.LBB6_27:                               #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_28
.LBB6_28:                               #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	pop
                                        # kill: def $al killed $al killed $eax
	movb	%al, 63(%rsp)
	movsbl	%al, %eax
	cmpl	$40, %eax
	je	.LBB6_30
# %bb.29:                               #   in Loop: Header=BB6_28 Depth=2
	movb	63(%rsp), %dl
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 64(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB6_28
.LBB6_30:                               #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_39
.LBB6_31:                               #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_32
.LBB6_32:                               #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB6_34
# %bb.33:                               # %._crit_edge8
                                        #   in Loop: Header=BB6_32 Depth=2
	movb	$0, 60(%rsp)
	jmp	.LBB6_35
.LBB6_34:                               #   in Loop: Header=BB6_32 Depth=2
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
.LBB6_35:                               #   in Loop: Header=BB6_32 Depth=2
	testb	$1, 60(%rsp)
	jne	.LBB6_36
	jmp	.LBB6_37
.LBB6_36:                               #   in Loop: Header=BB6_32 Depth=2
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
	jmp	.LBB6_32
.LBB6_37:                               #   in Loop: Header=BB6_1 Depth=1
	movsbl	62(%rsp), %ecx
	callq	push
	jmp	.LBB6_39
.LBB6_38:                               #   in Loop: Header=BB6_1 Depth=1
	movb	62(%rsp), %dl
	movq	80(%rsp), %rax
	movl	64(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 64(%rsp)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
.LBB6_39:                               #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_40
.LBB6_40:                               #   in Loop: Header=BB6_1 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB6_1
.LBB6_41:
	jmp	.LBB6_42
.LBB6_42:                               # =>This Inner Loop Header: Depth=1
	callq	isEmpty
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	testb	$1, %al
	jne	.LBB6_43
	jmp	.LBB6_44
.LBB6_43:                               #   in Loop: Header=BB6_42 Depth=1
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
	jmp	.LBB6_42
.LBB6_44:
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
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rcx
	callq	strlen
	movq	%rax, %rcx
	movq	40(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB7_28
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	cmpl	$57, %eax
	jle	.LBB7_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_7
.LBB7_4:                                #   in Loop: Header=BB7_1 Depth=1
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %eax
	cmpl	$48, %eax
	jge	.LBB7_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_7
.LBB7_6:                                #   in Loop: Header=BB7_1 Depth=1
	movq	64(%rsp), %rax
	movl	48(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movsbl	(%rax,%rcx), %ecx
	subl	$48, %ecx
	callq	push
	jmp	.LBB7_26
.LBB7_7:                                #   in Loop: Header=BB7_1 Depth=1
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
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	jl	.LBB7_14
# %bb.9:                                # %NodeBlock15
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	jl	.LBB7_13
# %bb.10:                               # %NodeBlock13
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	jl	.LBB7_12
# %bb.11:                               # %LeafBlock11
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$94, %eax
	je	.LBB7_24
	jmp	.LBB7_18
.LBB7_12:                               # %LeafBlock9
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$47, %eax
	je	.LBB7_22
	jmp	.LBB7_18
.LBB7_13:                               # %LeafBlock7
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$45, %eax
	je	.LBB7_20
	jmp	.LBB7_18
.LBB7_14:                               # %NodeBlock5
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$42, %eax
	jl	.LBB7_17
# %bb.15:                               # %NodeBlock
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	jl	.LBB7_21
# %bb.16:                               # %LeafBlock3
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$43, %eax
	je	.LBB7_19
	jmp	.LBB7_18
.LBB7_17:                               # %LeafBlock
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$37, %eax
	je	.LBB7_23
.LBB7_18:                               # %._crit_edge2
                                        #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_25
.LBB7_19:                               #   in Loop: Header=BB7_1 Depth=1
	movl	56(%rsp), %ecx
	addl	60(%rsp), %ecx
	callq	push
	jmp	.LBB7_25
.LBB7_20:                               #   in Loop: Header=BB7_1 Depth=1
	movl	56(%rsp), %ecx
	subl	60(%rsp), %ecx
	callq	push
	jmp	.LBB7_25
.LBB7_21:                               #   in Loop: Header=BB7_1 Depth=1
	movl	56(%rsp), %ecx
	imull	60(%rsp), %ecx
	callq	push
	jmp	.LBB7_25
.LBB7_22:                               #   in Loop: Header=BB7_1 Depth=1
	movl	56(%rsp), %eax
	cltd
	idivl	60(%rsp)
	movl	%eax, %ecx
	callq	push
	jmp	.LBB7_25
.LBB7_23:                               #   in Loop: Header=BB7_1 Depth=1
	movl	56(%rsp), %eax
	cltd
	idivl	60(%rsp)
	movl	%edx, %ecx
	callq	push
	jmp	.LBB7_25
.LBB7_24:                               #   in Loop: Header=BB7_1 Depth=1
	movl	60(%rsp), %edx
	movl	56(%rsp), %ecx
	callq	power
	movl	%eax, %ecx
	callq	push
.LBB7_25:                               #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_26
.LBB7_26:                               #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_27
.LBB7_27:                               #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB7_1
.LBB7_28:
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
	jle	.LBB8_2
# %bb.1:
	leaq	"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB8_2:
	movl	36(%rsp), %edx
	movl	top(%rip), %eax
	addl	$1, %eax
	movl	%eax, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movl	%edx, (%rax,%rcx,4)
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
	jl	.LBB9_9
# %bb.2:                                # %NodeBlock21
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$47, %eax
	jl	.LBB9_6
# %bb.3:                                # %NodeBlock19
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$94, %eax
	jl	.LBB9_5
# %bb.4:                                # %LeafBlock17
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$94, %eax
	je	.LBB9_21
	jmp	.LBB9_22
.LBB9_5:                                # %LeafBlock15
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$47, %eax
	je	.LBB9_14
	jmp	.LBB9_22
.LBB9_6:                                # %NodeBlock13
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$45, %eax
	jl	.LBB9_8
# %bb.7:                                # %LeafBlock11
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$45, %eax
	je	.LBB9_16
	jmp	.LBB9_22
.LBB9_8:                                # %LeafBlock9
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$43, %eax
	je	.LBB9_17
	jmp	.LBB9_22
.LBB9_9:                                # %NodeBlock7
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$40, %eax
	jl	.LBB9_12
# %bb.10:                               # %NodeBlock
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$42, %eax
	jge	.LBB9_15
# %bb.11:                               # %LeafBlock5
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$40, %eax
	je	.LBB9_18
	jmp	.LBB9_22
.LBB9_12:                               # %LeafBlock
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$37, %eax
	jne	.LBB9_22
# %bb.13:                               # %._crit_edge4
	jmp	.LBB9_20
.LBB9_14:                               # %._crit_edge3
	jmp	.LBB9_20
.LBB9_15:                               # %._crit_edge2
	jmp	.LBB9_20
.LBB9_16:                               # %._crit_edge1
	jmp	.LBB9_19
.LBB9_17:                               # %._crit_edge
	jmp	.LBB9_19
.LBB9_18:
	movl	$0, 12(%rsp)
	jmp	.LBB9_23
.LBB9_19:
	movl	$1, 12(%rsp)
	jmp	.LBB9_23
.LBB9_20:
	movl	$2, 12(%rsp)
	jmp	.LBB9_23
.LBB9_21:
	movl	$3, 12(%rsp)
	jmp	.LBB9_23
.LBB9_22:
	movl	$0, 12(%rsp)
.LBB9_23:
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
	je	.LBB10_2
# %bb.1:
	leaq	"??_C@_0BB@DGOLKOCL@Stack?5underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB10_2:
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
	jne	.LBB11_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB11_3
.LBB11_2:
	movl	$0, 4(%rsp)
.LBB11_3:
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
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %eax
	cmpl	12(%rsp), %eax
	jg	.LBB12_4
# %bb.2:                                #   in Loop: Header=BB12_1 Depth=1
	movl	(%rsp), %eax
	imull	8(%rsp), %eax
	movl	%eax, (%rsp)
# %bb.3:                                #   in Loop: Header=BB12_1 Depth=1
	movl	4(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 4(%rsp)
	jmp	.LBB12_1
.LBB12_4:
	movl	(%rsp), %eax
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vsprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsprintf_l
	.globl	_vsprintf_l                     # -- Begin function _vsprintf_l
	.p2align	4
_vsprintf_l:                            # @_vsprintf_l
.seh_proc _vsprintf_l
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r9
	movq	48(%rsp), %r8
	movq	40(%rsp), %rcx
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vsnprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsnprintf_l
	.globl	_vsnprintf_l                    # -- Begin function _vsnprintf_l
	.p2align	4
_vsnprintf_l:                           # @_vsnprintf_l
.seh_proc _vsnprintf_l
# %bb.0:
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	176(%rsp), %rax
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	movq	176(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 100(%rsp)
	cmpl	$0, 100(%rsp)
	jge	.LBB14_2
# %bb.1:
	movl	$-1, 92(%rsp)
	jmp	.LBB14_3
.LBB14_2:
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	movl	%eax, 92(%rsp)
.LBB14_3:
	movl	92(%rsp), %eax
	.seh_startepilogue
	addq	$136, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ek6gefu3\\opt.s" # Object name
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
