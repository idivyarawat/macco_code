	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"balanced-parentheses.c"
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
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	leaq	44(%rsp), %rsi
	movl	$121, (%rsi)
	leaq	"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@"(%rip), %rdi
	leaq	48(%rsp), %rbx
	leaq	"??_C@_02PCIJFNDE@?$AN?6?$AA@"(%rip), %r14
	leaq	.Lstr(%rip), %r13
	leaq	.Lstr.1(%rip), %rbp
	leaq	"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"(%rip), %r15
	leaq	"??_C@_03ONPDDLC@?5?$CFc?$AA@"(%rip), %r12
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	callq	printf
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rbx, %rcx
	movl	$100, %edx
	movq	%rax, %r8
	callq	fgets
	testq	%rax, %rax
	je	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	strcspn
	movb	$0, 48(%rsp,%rax)
	orl	$-1, top(%rip)
	movq	%rbx, %rcx
	callq	isValid
	testl	%eax, %eax
	movq	%rbp, %rcx
	cmoveq	%r13, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	printf
	movq	%r12, %rcx
	movq	%rsi, %rdx
	callq	scanf
	cmpl	$1, %eax
	jne	.LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	cmpl	$121, 44(%rsp)
	je	.LBB0_1
.LBB0_4:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$152, %rsp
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
	.def	isValid;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	isValid                         # -- Begin function isValid
isValid:                                # @isValid
.seh_proc isValid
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
	xorl	%edi, %edi
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	callq	strlen
	cmpq	%rdi, %rax
	jbe	.LBB2_14
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movzbl	(%rsi,%rdi), %ecx
	cmpl	$40, %ecx
	je	.LBB2_5
# %bb.3:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	$123, %ecx
	je	.LBB2_5
# %bb.4:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	$91, %ecx
	jne	.LBB2_6
.LBB2_5:                                #   in Loop: Header=BB2_1 Depth=1
                                        # kill: def $cl killed $cl killed $ecx
	callq	push
	movb	(%rsi,%rdi), %cl
.LBB2_6:                                #   in Loop: Header=BB2_1 Depth=1
	cmpb	$41, %cl
	je	.LBB2_9
# %bb.7:                                #   in Loop: Header=BB2_1 Depth=1
	movzbl	%cl, %eax
	cmpl	$125, %eax
	je	.LBB2_9
# %bb.8:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	$93, %eax
	jne	.LBB2_13
.LBB2_9:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	$-1, top(%rip)
	je	.LBB2_10
# %bb.11:                               #   in Loop: Header=BB2_1 Depth=1
	callq	pop
	movl	%eax, %ebx
	movb	(%rsi,%rdi), %dl
	movl	%eax, %ecx
	callq	matchParentheses
	testl	%eax, %eax
	je	.LBB2_12
.LBB2_13:                               #   in Loop: Header=BB2_1 Depth=1
	incq	%rdi
	jmp	.LBB2_1
.LBB2_14:
	cmpl	$-1, top(%rip)
	je	.LBB2_15
# %bb.16:
	leaq	.Lstr.2(%rip), %rcx
	jmp	.LBB2_17
.LBB2_10:
	leaq	.Lstr.4(%rip), %rcx
.LBB2_17:
	callq	puts
	jmp	.LBB2_18
.LBB2_12:
	leaq	"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movsbl	(%rsi,%rdi), %r8d
	movsbl	%bl, %edx
	leaq	"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"(%rip), %rcx
	callq	printf
.LBB2_18:
	xorl	%eax, %eax
.LBB2_19:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB2_15:
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	movl	$1, %eax
	jmp	.LBB2_19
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
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	push                            # -- Begin function push
push:                                   # @push
# %bb.0:
	movslq	top(%rip), %rax
	cmpq	$99, %rax
	jne	.LBB4_1
# %bb.2:
	leaq	.Lstr.5(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB4_1:
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	stack(%rip), %rdx
	movb	%cl, 1(%rax,%rdx)
	retq
                                        # -- End function
	.def	matchParentheses;
	.scl	2;
	.type	32;
	.endef
	.globl	matchParentheses                # -- Begin function matchParentheses
matchParentheses:                       # @matchParentheses
# %bb.0:
	movl	%ecx, %r8d
	xorb	$91, %r8b
	movl	%edx, %r9d
	xorb	$93, %r9b
	movl	$1, %eax
	orb	%r8b, %r9b
	je	.LBB5_3
# %bb.1:
	movl	%ecx, %r8d
	xorb	$123, %r8b
	movl	%edx, %r9d
	xorb	$125, %r9b
	orb	%r8b, %r9b
	je	.LBB5_3
# %bb.2:
	xorb	$40, %cl
	xorb	$41, %dl
	xorl	%eax, %eax
	orb	%cl, %dl
	sete	%al
.LBB5_3:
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
	movb	(%rax,%rcx), %al
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB6_2:
	leaq	.Lstr.6(%rip), %rcx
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
	.def	initializeStack;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeStack                 # -- Begin function initializeStack
initializeStack:                        # @initializeStack
# %bb.0:
	orl	$-1, top(%rip)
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
	.section	.rdata,"dr",discard,"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@"
	.globl	"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@" # @"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@"
"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@":
	.asciz	"Enter an expression with parentheses : "

	.section	.rdata,"dr",discard,"??_C@_02PCIJFNDE@?$AN?6?$AA@"
	.globl	"??_C@_02PCIJFNDE@?$AN?6?$AA@"  # @"??_C@_02PCIJFNDE@?$AN?6?$AA@"
"??_C@_02PCIJFNDE@?$AN?6?$AA@":
	.asciz	"\r\n"

	.section	.rdata,"dr",discard,"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"
	.globl	"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@" # @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"
"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@":
	.asciz	"Want to check another expression (Enter 'y' for yes) : "

	.section	.rdata,"dr",discard,"??_C@_03ONPDDLC@?5?$CFc?$AA@"
	.globl	"??_C@_03ONPDDLC@?5?$CFc?$AA@"  # @"??_C@_03ONPDDLC@?5?$CFc?$AA@"
"??_C@_03ONPDDLC@?5?$CFc?$AA@":
	.asciz	" %c"

	.section	.rdata,"dr",discard,"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"
	.globl	"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@" # @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"
"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@":
	.asciz	"Mismatched parentheses are : "

	.section	.rdata,"dr",discard,"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"
	.globl	"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@" # @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"
"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@":
	.asciz	"%c and %c\n"

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	100

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Invalid expression"

.Lstr.1:                                # @str.1
	.asciz	"Valid expression"

.Lstr.2:                                # @str.2
	.asciz	"Left parentheses are more than right parentheses"

.Lstr.3:                                # @str.3
	.asciz	"Balanced Parentheses"

.Lstr.4:                                # @str.4
	.asciz	"Right parentheses are more than left parentheses"

.Lstr.5:                                # @str.5
	.asciz	"Stack Overflow"

.Lstr.6:                                # @str.6
	.asciz	"Stack Underflow"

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
