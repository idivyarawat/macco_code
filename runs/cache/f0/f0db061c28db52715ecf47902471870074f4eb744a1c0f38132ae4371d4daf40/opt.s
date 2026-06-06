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
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movl	$0, 148(%rsp)
	movl	$121, 44(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movb	$1, %cl
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	$121, 44(%rsp)
	movb	%cl, 42(%rsp)                   # 1-byte Spill
	movb	%al, 43(%rsp)                   # 1-byte Spill
	je	.LBB0_3
	jmp	.LBB0_12
.LBB0_2:                                # %._crit_edge
	jmp	.LBB0_11
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@"(%rip), %rcx
	callq	printf
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %r8
	leaq	48(%rsp), %rcx
	movl	$100, %edx
	callq	fgets
	movq	%rax, %rdx
	xorl	%eax, %eax
	movb	%al, %cl
	movb	$1, %al
	cmpq	$0, %rdx
	movb	%cl, 42(%rsp)                   # 1-byte Spill
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_12
.LBB0_4:
	jmp	.LBB0_11
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	48(%rsp), %rcx
	leaq	"??_C@_02PCIJFNDE@?$AN?6?$AA@"(%rip), %rdx
	callq	strcspn
	movb	$0, 48(%rsp,%rax)
	callq	initializeStack
	leaq	48(%rsp), %rcx
	callq	isValid
	cmpl	$0, %eax
	je	.LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_03ONPDDLC@?5?$CFc?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	%eax, %ecx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	$1, %ecx
	movb	%al, %cl
	movb	%cl, 42(%rsp)                   # 1-byte Spill
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB0_12
	jmp	.LBB0_10
.LBB0_9:
	jmp	.LBB0_11
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_11:
	movl	148(%rsp), %eax
	.seh_startepilogue
	addq	$152, %rsp
	.seh_endepilogue
	retq
.LBB0_12:                               # %loop.exit.guard
	movb	42(%rsp), %al                   # 1-byte Reload
	movb	43(%rsp), %cl                   # 1-byte Reload
	movb	%cl, 41(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB0_2
# %bb.13:                               # %loop.exit.guard1
	movb	41(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_4
	jmp	.LBB0_9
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
	.def	isValid;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	isValid                         # -- Begin function isValid
	.p2align	4
isValid:                                # @isValid
.seh_proc isValid
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)
	movl	$0, 52(%rsp)
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	movslq	52(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	56(%rsp), %rcx
	callq	strlen
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rax, %r8
	movb	$1, %cl
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	%r8, %rdx
	movb	%cl, 49(%rsp)                   # 1-byte Spill
	movb	%al, 50(%rsp)                   # 1-byte Spill
	jae	.LBB2_29
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$40, %eax
	jne	.LBB2_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_9
.LBB2_4:                                #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$123, %eax
	jne	.LBB2_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_9
.LBB2_6:                                #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$91, %eax
	je	.LBB2_8
# %bb.7:                                # %._crit_edge3
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_10
.LBB2_8:                                # %._crit_edge2
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_9
.LBB2_9:                                #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movb	(%rax,%rcx), %cl
	callq	push
.LBB2_10:                               #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$41, %eax
	jne	.LBB2_12
# %bb.11:                               # %._crit_edge4
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_17
.LBB2_12:                               #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$125, %eax
	jne	.LBB2_14
# %bb.13:                               # %._crit_edge5
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_17
.LBB2_14:                               #   in Loop: Header=BB2_1 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$93, %eax
	je	.LBB2_16
# %bb.15:                               # %._crit_edge7
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_23
.LBB2_16:                               # %._crit_edge6
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_17
.LBB2_17:                               #   in Loop: Header=BB2_1 Depth=1
	callq	isEmpty
	movl	%eax, %edx
	xorl	%eax, %eax
	movb	%al, %cl
	movb	$1, %al
	cmpl	$0, %edx
	movb	%cl, 49(%rsp)                   # 1-byte Spill
	movb	%al, 50(%rsp)                   # 1-byte Spill
	jne	.LBB2_29
	jmp	.LBB2_19
.LBB2_18:
	leaq	"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@"(%rip), %rcx
	callq	printf
	movl	$0, 68(%rsp)
	jmp	.LBB2_28
.LBB2_19:                               #   in Loop: Header=BB2_1 Depth=1
	callq	pop
	movb	%al, 51(%rsp)
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movb	(%rax,%rcx), %dl
	movb	51(%rsp), %cl
	callq	matchParentheses
	movl	%eax, %ecx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	$0, %ecx
	movb	%al, %cl
	movb	%cl, 49(%rsp)                   # 1-byte Spill
	movb	%al, 50(%rsp)                   # 1-byte Spill
	jne	.LBB2_21
	jmp	.LBB2_29
.LBB2_20:
	leaq	"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movsbl	(%rax,%rcx), %r8d
	movsbl	51(%rsp), %edx
	leaq	"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 68(%rsp)
	jmp	.LBB2_28
.LBB2_21:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_22
.LBB2_22:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_23
.LBB2_23:                               #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_24
.LBB2_24:                               #   in Loop: Header=BB2_1 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB2_1
.LBB2_25:
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB2_27
# %bb.26:
	leaq	"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, 68(%rsp)
	jmp	.LBB2_28
.LBB2_27:
	leaq	"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@"(%rip), %rcx
	callq	printf
	movl	$0, 68(%rsp)
.LBB2_28:
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB2_29:                               # %loop.exit.guard
	movb	49(%rsp), %al                   # 1-byte Reload
	movb	50(%rsp), %cl                   # 1-byte Reload
	movb	%cl, 39(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB2_25
# %bb.30:                               # %loop.exit.guard8
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB2_18
	jmp	.LBB2_20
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 80(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	movl	%eax, 76(%rsp)
	movl	76(%rsp), %eax
	.seh_startepilogue
	addq	$88, %rsp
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
	.p2align	4
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movb	%cl, 39(%rsp)
	cmpl	$99, top(%rip)
	jne	.LBB4_2
# %bb.1:
	leaq	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_3
.LBB4_2:
	movl	top(%rip), %eax
	addl	$1, %eax
	movl	%eax, top(%rip)
	movb	39(%rsp), %dl
	movslq	top(%rip), %rcx
	leaq	stack(%rip), %rax
	movb	%dl, (%rax,%rcx)
.LBB4_3:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	matchParentheses;
	.scl	2;
	.type	32;
	.endef
	.globl	matchParentheses                # -- Begin function matchParentheses
	.p2align	4
matchParentheses:                       # @matchParentheses
.seh_proc matchParentheses
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movb	%dl, 3(%rsp)
	movb	%cl, 2(%rsp)
	movsbl	2(%rsp), %eax
	cmpl	$91, %eax
	je	.LBB5_2
# %bb.1:                                # %._crit_edge
	jmp	.LBB5_5
.LBB5_2:
	movsbl	3(%rsp), %eax
	cmpl	$93, %eax
	je	.LBB5_4
# %bb.3:                                # %._crit_edge1
	jmp	.LBB5_5
.LBB5_4:
	movl	$1, 4(%rsp)
	jmp	.LBB5_16
.LBB5_5:
	movsbl	2(%rsp), %eax
	cmpl	$123, %eax
	je	.LBB5_7
# %bb.6:                                # %._crit_edge2
	jmp	.LBB5_10
.LBB5_7:
	movsbl	3(%rsp), %eax
	cmpl	$125, %eax
	je	.LBB5_9
# %bb.8:                                # %._crit_edge3
	jmp	.LBB5_10
.LBB5_9:
	movl	$1, 4(%rsp)
	jmp	.LBB5_16
.LBB5_10:
	movsbl	2(%rsp), %eax
	cmpl	$40, %eax
	je	.LBB5_12
# %bb.11:                               # %._crit_edge4
	jmp	.LBB5_15
.LBB5_12:
	movsbl	3(%rsp), %eax
	cmpl	$41, %eax
	je	.LBB5_14
# %bb.13:                               # %._crit_edge5
	jmp	.LBB5_15
.LBB5_14:
	movl	$1, 4(%rsp)
	jmp	.LBB5_16
.LBB5_15:
	movl	$0, 4(%rsp)
.LBB5_16:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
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
	cmpl	$-1, top(%rip)
	jne	.LBB6_2
# %bb.1:
	leaq	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"(%rip), %rcx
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
	movb	(%rax,%rcx), %al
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
	.def	initializeStack;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeStack                 # -- Begin function initializeStack
	.p2align	4
initializeStack:                        # @initializeStack
# %bb.0:
	movl	$-1, top(%rip)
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
	.def	_vfscanf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfscanf_l
	.globl	_vfscanf_l                      # -- Begin function _vfscanf_l
	.p2align	4
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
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
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$104, %rsp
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
	.p2align	4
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

	.section	.rdata,"dr",discard,"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@"
	.globl	"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@" # @"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@"
"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@":
	.asciz	"Valid expression\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@"
	.globl	"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@" # @"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@"
"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@":
	.asciz	"Invalid expression\n"

	.section	.rdata,"dr",discard,"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"
	.globl	"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@" # @"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"
"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@":
	.asciz	"Want to check another expression (Enter 'y' for yes) : "

	.section	.rdata,"dr",discard,"??_C@_03ONPDDLC@?5?$CFc?$AA@"
	.globl	"??_C@_03ONPDDLC@?5?$CFc?$AA@"  # @"??_C@_03ONPDDLC@?5?$CFc?$AA@"
"??_C@_03ONPDDLC@?5?$CFc?$AA@":
	.asciz	" %c"

	.section	.rdata,"dr",discard,"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@"
	.globl	"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@" # @"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@"
"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@":
	.asciz	"Right parentheses are more than left parentheses\n"

	.section	.rdata,"dr",discard,"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"
	.globl	"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@" # @"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"
"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@":
	.asciz	"Mismatched parentheses are : "

	.section	.rdata,"dr",discard,"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"
	.globl	"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@" # @"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"
"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@":
	.asciz	"%c and %c\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@"
	.globl	"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@" # @"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@"
"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@":
	.asciz	"Balanced Parentheses\n"

	.section	.rdata,"dr",discard,"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@"
	.globl	"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@" # @"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@"
"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@":
	.asciz	"Left parentheses are more than right parentheses\n"

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"
	.globl	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@" # @"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"
"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@":
	.asciz	"Stack Overflow\n"

	.bss
	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	100

	.section	.rdata,"dr",discard,"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" # @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"
"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@":
	.asciz	"Stack Underflow\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_wptrapv7\\opt.s" # Object name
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
