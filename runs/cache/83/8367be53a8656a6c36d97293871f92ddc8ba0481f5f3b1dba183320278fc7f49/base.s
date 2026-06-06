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
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	leaq	"??_C@_0BJ@GIHJCOCM@Enter?5infix?5expression?3?5?$AA@"(%rip), %rcx
	callq	printf
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	leaq	32(%rsp), %rcx
	movl	$100, %edx
	movq	%rax, %r8
	callq	fgets
	testq	%rax, %rax
	je	.LBB0_2
# %bb.1:
	leaq	"??_C@_02PCIJFNDE@?$AN?6?$AA@"(%rip), %rdx
	leaq	32(%rsp), %rsi
	movq	%rsi, %rcx
	callq	strcspn
	movb	$0, 32(%rsp,%rax)
	leaq	144(%rsp), %rdi
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	infixToPostfix
	leaq	"??_C@_0BM@JPDBPHCJ@Postfix?5expression?5is?5?3?5?$CFs?6?$AA@"(%rip), %rcx
	movq	%rdi, %rdx
	callq	printf
	movq	%rdi, %rcx
	callq	evaluatePostfix
	leaq	"??_C@_0BL@CAKODMBN@Value?5of?5expression?5?3?5?$CFld?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
.LBB0_2:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$248, %rsp
	popq	%rdi
	popq	%rsi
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
	.def	infixToPostfix;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	infixToPostfix                  # -- Begin function infixToPostfix
infixToPostfix:                         # @infixToPostfix
.seh_proc infixToPostfix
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	xorl	%ebp, %ebp
	leaq	stack(%rip), %r14
	movl	$1057, %r15d                    # imm = 0x421
	movl	$320, %r12d                     # imm = 0x140
	xorl	%r13d, %r13d
.LBB2_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_13 Depth 2
                                        #     Child Loop BB2_5 Depth 2
	movl	%r13d, %r13d
	movq	%rdi, %rcx
	callq	strlen
	cmpq	%r13, %rax
	jbe	.LBB2_29
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movq	%rdi, %rbx
	movb	(%rdi,%r13), %al
	movzbl	%al, %edi
	movsbl	%dil, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	leal	-32(%rdi), %ecx
	cmpl	$15, %ecx
	ja	.LBB2_3
# %bb.11:                               #   in Loop: Header=BB2_1 Depth=1
	leaq	.LJTI2_0(%rip), %rdx
	movslq	(%rdx,%rcx,4), %rcx
	addq	%rdx, %rcx
	jmpq	*%rcx
.LBB2_5:                                #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB2_25
# %bb.6:                                #   in Loop: Header=BB2_5 Depth=2
	movzbl	(%r14,%rax,4), %ecx
	addl	$-37, %ecx
	cmpl	$57, %ecx
	ja	.LBB2_16
# %bb.7:                                #   in Loop: Header=BB2_5 Depth=2
	btq	%rcx, %r15
	jb	.LBB2_15
# %bb.8:                                #   in Loop: Header=BB2_5 Depth=2
	movl	$1, %eax
	btq	%rcx, %r12
	jb	.LBB2_17
# %bb.9:                                #   in Loop: Header=BB2_5 Depth=2
	cmpq	$57, %rcx
	jne	.LBB2_16
# %bb.10:                               #   in Loop: Header=BB2_5 Depth=2
	movl	$3, %eax
	jmp	.LBB2_17
.LBB2_15:                               #   in Loop: Header=BB2_5 Depth=2
	movl	$2, %eax
	jmp	.LBB2_17
.LBB2_16:                               #   in Loop: Header=BB2_5 Depth=2
	xorl	%eax, %eax
.LBB2_17:                               #   in Loop: Header=BB2_5 Depth=2
	leal	-37(%rdi), %edx
	cmpl	$57, %edx
	ja	.LBB2_22
# %bb.18:                               #   in Loop: Header=BB2_5 Depth=2
	btq	%rdx, %r15
	jb	.LBB2_32
# %bb.19:                               #   in Loop: Header=BB2_5 Depth=2
	movl	$1, %ecx
	btq	%rdx, %r12
	jb	.LBB2_23
# %bb.20:                               #   in Loop: Header=BB2_5 Depth=2
	cmpq	$57, %rdx
	jne	.LBB2_22
# %bb.21:                               #   in Loop: Header=BB2_5 Depth=2
	movl	$3, %ecx
	jmp	.LBB2_23
.LBB2_32:                               #   in Loop: Header=BB2_5 Depth=2
	movl	$2, %ecx
	jmp	.LBB2_23
.LBB2_22:                               #   in Loop: Header=BB2_5 Depth=2
	xorl	%ecx, %ecx
.LBB2_23:                               #   in Loop: Header=BB2_5 Depth=2
	cmpl	%ecx, %eax
	jb	.LBB2_25
# %bb.24:                               #   in Loop: Header=BB2_5 Depth=2
	callq	pop
	movl	%ebp, %ecx
	incl	%ebp
	movb	%al, (%rsi,%rcx)
	jmp	.LBB2_5
.LBB2_25:                               #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	callq	push
.LBB2_27:                               #   in Loop: Header=BB2_1 Depth=1
	movq	%rbx, %rdi
.LBB2_28:                               #   in Loop: Header=BB2_1 Depth=1
	incl	%r13d
	jmp	.LBB2_1
.LBB2_3:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	$9, %edi
	je	.LBB2_27
# %bb.4:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	$94, %edi
	je	.LBB2_5
.LBB2_26:                               #   in Loop: Header=BB2_1 Depth=1
	movl	%ebp, %ecx
	incl	%ebp
	movb	%al, (%rsi,%rcx)
	jmp	.LBB2_27
.LBB2_12:                               #   in Loop: Header=BB2_1 Depth=1
	movq	%rbx, %rdi
.LBB2_13:                               #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	pop
	cmpb	$40, %al
	je	.LBB2_28
# %bb.14:                               #   in Loop: Header=BB2_13 Depth=2
	movl	%ebp, %ecx
	incl	%ebp
	movb	%al, (%rsi,%rcx)
	jmp	.LBB2_13
.LBB2_30:                               #   in Loop: Header=BB2_29 Depth=1
	callq	pop
	incl	%ebp
	movb	%al, (%rsi,%rdi)
.LBB2_29:                               # =>This Inner Loop Header: Depth=1
	cmpl	$-1, top(%rip)
	movl	%ebp, %edi
	jne	.LBB2_30
# %bb.31:
	movb	$0, (%rsi,%rdi)
	.seh_startepilogue
	addq	$40, %rsp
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
.LJTI2_0:
	.long	.LBB2_27-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_25-.LJTI2_0
	.long	.LBB2_12-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_26-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.text
	.seh_endproc
                                        # -- End function
	.def	evaluatePostfix;
	.scl	2;
	.type	32;
	.endef
	.globl	evaluatePostfix                 # -- Begin function evaluatePostfix
evaluatePostfix:                        # @evaluatePostfix
.seh_proc evaluatePostfix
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
	movq	%rcx, %rsi
	xorl	%ebx, %ebx
	leaq	.LJTI3_0(%rip), %r14
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	%ebx, %ebx
	movq	%rsi, %rcx
	callq	strlen
	cmpq	%rbx, %rax
	jbe	.LBB3_16
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movb	(%rsi,%rbx), %al
	addb	$-48, %al
	cmpb	$9, %al
	ja	.LBB3_4
# %bb.3:                                #   in Loop: Header=BB3_1 Depth=1
	movzbl	%al, %ecx
	jmp	.LBB3_14
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	callq	pop
	movl	%eax, %edi
	callq	pop
	movl	%eax, %ecx
	movzbl	(%rsi,%rbx), %eax
	leal	-37(%rax), %edx
	cmpl	$10, %edx
	ja	.LBB3_5
# %bb.8:                                #   in Loop: Header=BB3_1 Depth=1
	movslq	(%r14,%rdx,4), %rax
	addq	%r14, %rax
	jmpq	*%rax
.LBB3_13:                               #   in Loop: Header=BB3_1 Depth=1
	movl	%ecx, %eax
	cltd
	idivl	%edi
	movl	%edx, %ecx
	jmp	.LBB3_14
.LBB3_5:                                #   in Loop: Header=BB3_1 Depth=1
	cmpl	$94, %eax
	jne	.LBB3_15
# %bb.6:                                #   in Loop: Header=BB3_1 Depth=1
	movl	%edi, %edx
	callq	power
	jmp	.LBB3_7
.LBB3_12:                               #   in Loop: Header=BB3_1 Depth=1
	movl	%ecx, %eax
	cltd
	idivl	%edi
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	movl	%eax, %ecx
	jmp	.LBB3_14
.LBB3_9:                                #   in Loop: Header=BB3_1 Depth=1
	addl	%edi, %ecx
	jmp	.LBB3_14
.LBB3_11:                               #   in Loop: Header=BB3_1 Depth=1
	imull	%edi, %ecx
	jmp	.LBB3_14
.LBB3_10:                               #   in Loop: Header=BB3_1 Depth=1
	subl	%edi, %ecx
.LBB3_14:                               #   in Loop: Header=BB3_1 Depth=1
	callq	push
.LBB3_15:                               #   in Loop: Header=BB3_1 Depth=1
	incl	%ebx
	jmp	.LBB3_1
.LBB3_16:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	pop                             # TAILCALL
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI3_0:
	.long	.LBB3_13-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_11-.LJTI3_0
	.long	.LBB3_9-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_10-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_12-.LJTI3_0
	.text
	.seh_endproc
                                        # -- End function
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	top(%rip), %rax
	cmpq	$101, %rax
	jge	.LBB4_2
# %bb.1:
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	stack(%rip), %rdx
	movl	%ecx, 4(%rdx,%rax,4)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB4_2:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	precedence;
	.scl	2;
	.type	32;
	.endef
	.globl	precedence                      # -- Begin function precedence
precedence:                             # @precedence
# %bb.0:
	movzbl	%cl, %ecx
	addl	$-37, %ecx
	cmpl	$57, %ecx
	ja	.LBB5_5
# %bb.1:
	movl	$1057, %eax                     # imm = 0x421
	btq	%rcx, %rax
	jb	.LBB5_7
# %bb.2:
	movl	$1, %eax
	movl	$320, %edx                      # imm = 0x140
	btq	%rcx, %rdx
	jae	.LBB5_3
# %bb.6:
	retq
.LBB5_7:
	movl	$2, %eax
	retq
.LBB5_3:
	cmpq	$57, %rcx
	jne	.LBB5_5
# %bb.4:
	movl	$3, %eax
	retq
.LBB5_5:
	xorl	%eax, %eax
	retq
                                        # -- End function
	.def	pop;
	.scl	2;
	.type	32;
	.endef
	.globl	pop                             # -- Begin function pop
pop:                                    # @pop
.seh_proc pop
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB6_2
# %bb.1:
	leal	-1(%rax), %ecx
	movl	%ecx, top(%rip)
	leaq	stack(%rip), %rcx
	movl	(%rcx,%rax,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_2:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
isEmpty:                                # @isEmpty
# %bb.0:
	xorl	%eax, %eax
	cmpl	$-1, top(%rip)
	sete	%al
	retq
                                        # -- End function
	.def	power;
	.scl	2;
	.type	32;
	.endef
	.globl	power                           # -- Begin function power
power:                                  # @power
# %bb.0:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	movl	$1, %eax
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	subl	$1, %r8d
	jb	.LBB8_3
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	imull	%ecx, %eax
	jmp	.LBB8_1
.LBB8_3:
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

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Stack overflow"

.Lstr.1:                                # @str.1
	.asciz	"Stack underflow"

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
