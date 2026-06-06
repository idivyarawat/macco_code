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
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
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
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	%rax, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rcx, 48(%rsp)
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
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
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
	movq	%r9, %rax
	movq	%rax, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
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
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	movl	%eax, 60(%rsp)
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
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	%rdx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movl	$0, 80(%rsp)
	movl	$0, 84(%rsp)
# %bb.1:                                # %codeRepl1
	movq	56(%rsp), %r10                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	leaq	84(%rsp), %rcx
	leaq	78(%rsp), %r8
	leaq	80(%rsp), %r9
	leaq	79(%rsp), %rax
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	infixToPostfix.extracted.1
# %bb.2:
	jmp	.LBB6_3
.LBB6_3:                                # %codeRepl
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	80(%rsp), %rcx
	callq	infixToPostfix.extracted
# %bb.4:
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	80(%rsp), %ecx
                                        # kill: def $rcx killed $ecx
	movb	$0, (%rax,%rcx)
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 112(%rsp)
	movl	$0, 96(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	96(%rsp), %eax
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	movl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	callq	strlen
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB7_16
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, %rdx
	addq	%rcx, %rdx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movsbl	(%rax,%rcx), %eax
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	cmpl	$57, %eax
	jg	.LBB7_5
# %bb.3:                                #   in Loop: Header=BB7_1 Depth=1
	movl	72(%rsp), %eax                  # 4-byte Reload
	cmpl	$48, %eax
	jl	.LBB7_5
# %bb.4:                                #   in Loop: Header=BB7_1 Depth=1
	movl	72(%rsp), %ecx                  # 4-byte Reload
	subl	$48, %ecx
	callq	push
	jmp	.LBB7_14
.LBB7_5:                                #   in Loop: Header=BB7_1 Depth=1
	callq	pop
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 108(%rsp)
	callq	pop
	movl	%eax, %ecx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	%ecx, %edx
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	movl	%ecx, 104(%rsp)
	movsbl	(%rax), %eax
	addl	$-37, %eax
	movl	%eax, %ecx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	subl	$57, %eax
	ja	.LBB7_13
# %bb.17:                               #   in Loop: Header=BB7_1 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI7_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB7_6:                                #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jmp	.LBB7_12
.LBB7_7:                                #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jmp	.LBB7_12
.LBB7_8:                                #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	imull	%ecx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jmp	.LBB7_12
.LBB7_9:                                #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	cltd
	idivl	%ecx
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jmp	.LBB7_12
.LBB7_10:                               #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	cltd
	idivl	%ecx
	movl	%edx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jmp	.LBB7_12
.LBB7_11:                               #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	callq	power
	movl	%eax, 44(%rsp)                  # 4-byte Spill
.LBB7_12:                               # %.gvnsink.split
                                        #   in Loop: Header=BB7_1 Depth=1
	movl	44(%rsp), %ecx                  # 4-byte Reload
	callq	push
.LBB7_13:                               #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_14
.LBB7_14:                               #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_15
.LBB7_15:                               #   in Loop: Header=BB7_1 Depth=1
	movl	76(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 96(%rsp)
	jmp	.LBB7_1
.LBB7_16:
	callq	pop
	movl	%eax, 100(%rsp)
	.seh_startepilogue
	addq	$120, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI7_0:
	.long	.LBB7_10-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_8-.LJTI7_0
	.long	.LBB7_6-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_7-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_9-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_13-.LJTI7_0
	.long	.LBB7_11-.LJTI7_0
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
	jle	.LBB8_2
# %bb.1:
	leaq	"??_C@_0BA@JJAGFJD@Stack?5overflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB8_2:
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	addl	$1, %edx
	movl	%edx, top(%rip)
	movslq	%eax, %rdx
	shlq	$2, %rdx
	leaq	stack(%rip), %rax
	addq	%rdx, %rax
	movl	%ecx, 4(%rax)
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
	ja	.LBB9_5
# %bb.7:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	leaq	.LJTI9_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB9_1:
	xorl	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB9_6
.LBB9_2:
	movl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB9_6
.LBB9_3:
	movl	$2, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB9_6
.LBB9_4:
	movl	$3, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB9_6
.LBB9_5:
	xorl	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB9_6
.LBB9_6:
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 20(%rsp)
	movl	20(%rsp), %eax
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI9_0:
	.long	.LBB9_3-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_1-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_3-.LJTI9_0
	.long	.LBB9_2-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_2-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_3-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_5-.LJTI9_0
	.long	.LBB9_4-.LJTI9_0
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%edx, 28(%rsp)
	movl	%ecx, 24(%rsp)
	movl	$1, 16(%rsp)
	movl	$1, 20(%rsp)
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	20(%rsp), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB12_4
# %bb.2:                                #   in Loop: Header=BB12_1 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	imull	16(%rsp), %eax
	movl	%eax, 16(%rsp)
# %bb.3:                                #   in Loop: Header=BB12_1 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 20(%rsp)
	jmp	.LBB12_1
.LBB12_4:
	movl	16(%rsp), %eax
	.seh_startepilogue
	addq	$32, %rsp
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
	movq	%r9, %rax
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	%rax, 64(%rsp)
	movq	%r9, 56(%rsp)
	movq	%r8, 48(%rsp)
	movq	%rcx, 40(%rsp)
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
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	callq	__local_stdio_printf_options
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %r8                   # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	movq	80(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	cmpl	$0, %eax
	jge	.LBB14_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB14_3
.LBB14_2:
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB14_3
.LBB14_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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
	.def	infixToPostfix.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function infixToPostfix.extracted
infixToPostfix.extracted:               # @infixToPostfix.extracted
.seh_proc infixToPostfix.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB17_1
.LBB17_1:                               # =>This Inner Loop Header: Depth=1
	callq	isEmpty
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	testb	$1, %al
	jne	.LBB17_2
	jmp	.LBB17_3
.LBB17_2:                               #   in Loop: Header=BB17_1 Depth=1
	callq	pop
	movq	48(%rsp), %r8                   # 8-byte Reload
	movl	%eax, %ecx
	movq	40(%rsp), %rax                  # 8-byte Reload
	movb	%cl, %dl
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB17_1
.LBB17_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	infixToPostfix.extracted.1;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function infixToPostfix.extracted.1
infixToPostfix.extracted.1:             # @infixToPostfix.extracted.1
.seh_proc infixToPostfix.extracted.1
# %bb.0:                                # %newFuncRoot
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movq	168(%rsp), %rax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	160(%rsp), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB18_1
.LBB18_1:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_12 Depth 2
                                        #     Child Loop BB18_6 Depth 2
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	callq	strlen
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	cmpq	%rcx, %rax
	jae	.LBB18_20
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movb	(%rax,%rdx), %al
	movb	%al, 55(%rsp)                   # 1-byte Spill
	movb	%al, (%rcx)
	movsbl	%al, %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	cmpl	$32, %eax
	je	.LBB18_18
# %bb.3:                                #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	cmpl	$9, %eax
	je	.LBB18_18
# %bb.4:                                #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$37, %eax
	je	.LBB18_5
	jmp	.LBB18_21
.LBB18_21:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$40, %eax
	je	.LBB18_15
	jmp	.LBB18_22
.LBB18_22:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$41, %eax
	je	.LBB18_11
	jmp	.LBB18_23
.LBB18_23:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	addl	$-42, %eax
	subl	$2, %eax
	jb	.LBB18_5
	jmp	.LBB18_24
.LBB18_24:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$45, %eax
	je	.LBB18_5
	jmp	.LBB18_25
.LBB18_25:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$47, %eax
	je	.LBB18_5
	jmp	.LBB18_26
.LBB18_26:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$94, %eax
	jne	.LBB18_16
	jmp	.LBB18_5
.LBB18_5:                               #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_6
.LBB18_6:                               #   Parent Loop BB18_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	isEmpty
	movl	%eax, %ecx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	$0, %ecx
	movb	%al, 54(%rsp)                   # 1-byte Spill
	jne	.LBB18_8
# %bb.7:                                #   in Loop: Header=BB18_6 Depth=2
	movslq	top(%rip), %rcx
	leaq	stack(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movb	%al, %cl
	callq	precedence
	movb	55(%rsp), %cl                   # 1-byte Reload
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	callq	precedence
	movl	%eax, %ecx
	movl	48(%rsp), %eax                  # 4-byte Reload
	cmpl	%ecx, %eax
	setge	%al
	movb	%al, 54(%rsp)                   # 1-byte Spill
.LBB18_8:                               #   in Loop: Header=BB18_6 Depth=2
	movb	54(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB18_10
# %bb.9:                                #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	callq	push
	jmp	.LBB18_17
.LBB18_10:                              #   in Loop: Header=BB18_6 Depth=2
	callq	pop
	movq	72(%rsp), %r8                   # 8-byte Reload
	movl	%eax, %ecx
	movq	112(%rsp), %rax                 # 8-byte Reload
	movb	%cl, %dl
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB18_6
.LBB18_11:                              #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_12
.LBB18_12:                              #   Parent Loop BB18_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	pop
	movq	104(%rsp), %rcx                 # 8-byte Reload
                                        # kill: def $al killed $al killed $eax
	movb	%al, 47(%rsp)                   # 1-byte Spill
	movb	%al, (%rcx)
	movsbl	%al, %eax
	cmpl	$40, %eax
	jne	.LBB18_14
# %bb.13:                               #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_17
.LBB18_14:                              #   in Loop: Header=BB18_12 Depth=2
	movq	112(%rsp), %rax                 # 8-byte Reload
	movb	47(%rsp), %dl                   # 1-byte Reload
	movq	72(%rsp), %r8                   # 8-byte Reload
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
	jmp	.LBB18_12
.LBB18_15:                              #   in Loop: Header=BB18_1 Depth=1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	callq	push
	jmp	.LBB18_17
.LBB18_16:                              #   in Loop: Header=BB18_1 Depth=1
	movq	112(%rsp), %rax                 # 8-byte Reload
	movb	55(%rsp), %dl                   # 1-byte Reload
	movq	72(%rsp), %r8                   # 8-byte Reload
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movb	%dl, (%rax,%rcx)
.LBB18_17:                              #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_19
.LBB18_18:                              #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_19
.LBB18_19:                              #   in Loop: Header=BB18_1 Depth=1
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB18_1
.LBB18_20:                              # %.exitStub
	.seh_startepilogue
	addq	$120, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_2h_rifba\\opt.s" # Object name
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
