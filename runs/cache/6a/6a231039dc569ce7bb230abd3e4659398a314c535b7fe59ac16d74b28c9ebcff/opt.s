	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"balanced-parentheses.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, 72(%rsp)
	movq	%r8, 64(%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	.pseudoprobe	16268087026095011452 1 0 0 sprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	.pseudoprobe	12413222508044648726 1 0 0 vsprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, 72(%rsp)
	leaq	72(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	callq	_vsnprintf
	.pseudoprobe	1240600777177905098 1 0 0 _snprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rax
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	.pseudoprobe	5230459023540845933 1 0 0 _vsnprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	.pseudoprobe	15822663052811949562 1 0 0 main
	movl	$121, 44(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	.pseudoprobe	15822663052811949562 2 0 0 main
	cmpl	$121, %eax
	jne	.LBB4_10
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CI@DDLFPIMB@Enter?5an?5expression?5with?5parenth@"(%rip), %rcx
	callq	printf
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %r8
	leaq	48(%rsp), %rcx
	movl	$100, %edx
	callq	fgets
	.pseudoprobe	15822663052811949562 3 0 0 main
	cmpq	$0, %rax
	jne	.LBB4_4
# %bb.3:
	.pseudoprobe	15822663052811949562 7 0 0 main
	jmp	.LBB4_10
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	48(%rsp), %rcx
	leaq	"??_C@_02PCIJFNDE@?$AN?6?$AA@"(%rip), %rdx
	callq	strcspn
	movb	$0, 48(%rsp,%rax)
	callq	initializeStack
	leaq	48(%rsp), %rcx
	callq	isValid
	.pseudoprobe	15822663052811949562 8 0 0 main
	cmpl	$0, %eax
	je	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0BC@CBCFFKKM@Valid?5expression?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 12 0 0 main
	jmp	.LBB4_7
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0BE@CGBIHHBE@Invalid?5expression?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 14 0 0 main
	callq	printf
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0DI@EKKBILOF@Want?5to?5check?5another?5expression@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_03ONPDDLC@?5?$CFc?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	.pseudoprobe	15822663052811949562 16 0 0 main
	cmpl	$1, %eax
	je	.LBB4_9
# %bb.8:
	.pseudoprobe	15822663052811949562 19 0 0 main
	jmp	.LBB4_10
.LBB4_9:                                #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 20 0 0 main
	jmp	.LBB4_1
.LBB4_10:
	.pseudoprobe	15822663052811949562 21 0 0 main
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$152, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 88(%rsp)
	movq	%r8, 80(%rsp)
	movq	%rdx, 72(%rsp)
	leaq	72(%rsp), %rax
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	.pseudoprobe	11225505033791632590 1 0 0 isValid
	xorl	%eax, %eax
	movl	%eax, 84(%rsp)                  # 4-byte Spill
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	84(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	cltq
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	callq	strlen
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	11225505033791632590 2 0 0 isValid
	cmpq	%rcx, %rax
	jae	.LBB6_17
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movsbl	(%rax,%rcx), %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	.pseudoprobe	11225505033791632590 4 0 0 isValid
	cmpl	$40, %eax
	je	.LBB6_5
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	11225505033791632590 5 0 0 isValid
	cmpl	$123, %eax
	je	.LBB6_5
# %bb.4:                                #   in Loop: Header=BB6_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	11225505033791632590 6 0 0 isValid
	cmpl	$91, %eax
	jne	.LBB6_6
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movb	(%rax,%rcx), %cl
	.pseudoprobe	11225505033791632590 7 0 0 isValid
	callq	push
.LBB6_6:                                #   in Loop: Header=BB6_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movsbl	(%rax,%rcx), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	.pseudoprobe	11225505033791632590 9 0 0 isValid
	cmpl	$41, %eax
	je	.LBB6_9
# %bb.7:                                #   in Loop: Header=BB6_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	11225505033791632590 10 0 0 isValid
	cmpl	$125, %eax
	je	.LBB6_9
# %bb.8:                                #   in Loop: Header=BB6_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	11225505033791632590 11 0 0 isValid
	cmpl	$93, %eax
	jne	.LBB6_15
.LBB6_9:                                #   in Loop: Header=BB6_1 Depth=1
	callq	isEmpty
	.pseudoprobe	11225505033791632590 12 0 0 isValid
	cmpl	$0, %eax
	je	.LBB6_11
# %bb.10:
	leaq	"??_C@_0DC@MAMIMAAN@Right?5parentheses?5are?5more?5than?5@"(%rip), %rcx
	callq	printf
	.pseudoprobe	11225505033791632590 14 0 0 isValid
	xorl	%eax, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB6_20
.LBB6_11:                               #   in Loop: Header=BB6_1 Depth=1
	callq	pop
	movl	60(%rsp), %edx                  # 4-byte Reload
	movb	%al, %cl
	movq	72(%rsp), %rax                  # 8-byte Reload
	movb	%cl, 47(%rsp)                   # 1-byte Spill
	movslq	%edx, %rdx
	movb	(%rax,%rdx), %dl
	callq	matchParentheses
	.pseudoprobe	11225505033791632590 16 0 0 isValid
	cmpl	$0, %eax
	jne	.LBB6_13
# %bb.12:
	leaq	"??_C@_0BO@HCIBGFCK@Mismatched?5parentheses?5are?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	60(%rsp), %edx                  # 4-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $r8d killed $eax
	movb	47(%rsp), %al                   # 1-byte Reload
	movslq	%edx, %rdx
	movsbl	(%rcx,%rdx), %r8d
	movsbl	%al, %edx
	leaq	"??_C@_0L@GJGMGHHM@?$CFc?5and?5?$CFc?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	11225505033791632590 19 0 0 isValid
	xorl	%eax, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB6_20
.LBB6_13:                               #   in Loop: Header=BB6_1 Depth=1
# %bb.14:                               #   in Loop: Header=BB6_1 Depth=1
.LBB6_15:                               #   in Loop: Header=BB6_1 Depth=1
# %bb.16:                               #   in Loop: Header=BB6_1 Depth=1
	movl	60(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	.pseudoprobe	11225505033791632590 25 0 0 isValid
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jmp	.LBB6_1
.LBB6_17:
	callq	isEmpty
	.pseudoprobe	11225505033791632590 26 0 0 isValid
	cmpl	$0, %eax
	je	.LBB6_19
# %bb.18:
	leaq	"??_C@_0BG@PODEIPGN@Balanced?5Parentheses?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	11225505033791632590 28 0 0 isValid
	movl	$1, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB6_20
.LBB6_19:
	leaq	"??_C@_0DC@BBGGNHJJ@Left?5parentheses?5are?5more?5than?5r@"(%rip), %rcx
	callq	printf
	.pseudoprobe	11225505033791632590 30 0 0 isValid
	xorl	%eax, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
.LBB6_20:
	movl	48(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	11225505033791632590 32 0 0 isValid
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	nop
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
	.text
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movb	%cl, 35(%rsp)                   # 1-byte Spill
	movl	top(%rip), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	.pseudoprobe	17659527209664226081 1 0 0 push
	cmpl	$99, %eax
	jne	.LBB8_2
# %bb.1:
	leaq	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	17659527209664226081 2 0 0 push
	jmp	.LBB8_3
.LBB8_2:
	movb	35(%rsp), %dl                   # 1-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	.pseudoprobe	17659527209664226081 4 0 0 push
	movb	%dl, (%rax,%rcx)
.LBB8_3:
	.pseudoprobe	17659527209664226081 5 0 0 push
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
	movb	%dl, 6(%rsp)                    # 1-byte Spill
	movb	%cl, 7(%rsp)                    # 1-byte Spill
	movsbl	%cl, %eax
	.pseudoprobe	5155107280218939638 1 0 0 matchParentheses
	cmpl	$91, %eax
	jne	.LBB9_3
# %bb.1:
	movb	6(%rsp), %al                    # 1-byte Reload
	movsbl	%al, %eax
	.pseudoprobe	5155107280218939638 2 0 0 matchParentheses
	cmpl	$93, %eax
	jne	.LBB9_3
# %bb.2:
	.pseudoprobe	5155107280218939638 3 0 0 matchParentheses
	movl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB9_10
.LBB9_3:
	movb	7(%rsp), %al                    # 1-byte Reload
	movsbl	%al, %eax
	.pseudoprobe	5155107280218939638 4 0 0 matchParentheses
	cmpl	$123, %eax
	jne	.LBB9_6
# %bb.4:
	movb	6(%rsp), %al                    # 1-byte Reload
	movsbl	%al, %eax
	.pseudoprobe	5155107280218939638 5 0 0 matchParentheses
	cmpl	$125, %eax
	jne	.LBB9_6
# %bb.5:
	.pseudoprobe	5155107280218939638 6 0 0 matchParentheses
	movl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB9_10
.LBB9_6:
	movb	7(%rsp), %al                    # 1-byte Reload
	movsbl	%al, %eax
	.pseudoprobe	5155107280218939638 7 0 0 matchParentheses
	cmpl	$40, %eax
	jne	.LBB9_9
# %bb.7:
	movb	6(%rsp), %al                    # 1-byte Reload
	movsbl	%al, %eax
	.pseudoprobe	5155107280218939638 8 0 0 matchParentheses
	cmpl	$41, %eax
	jne	.LBB9_9
# %bb.8:
	.pseudoprobe	5155107280218939638 9 0 0 matchParentheses
	movl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB9_10
.LBB9_9:
	.pseudoprobe	5155107280218939638 10 0 0 matchParentheses
	xorl	%eax, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
.LBB9_10:
	movl	(%rsp), %eax                    # 4-byte Reload
	.pseudoprobe	5155107280218939638 11 0 0 matchParentheses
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
	movl	top(%rip), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	.pseudoprobe	6039688819580345010 1 0 0 pop
	cmpl	$-1, %eax
	jne	.LBB10_2
# %bb.1:
	leaq	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	.pseudoprobe	6039688819580345010 2 0 0 pop
	callq	exit
.LBB10_2:
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %ecx
	addl	$-1, %ecx
	movl	%ecx, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movb	(%rax,%rcx), %al
	.pseudoprobe	6039688819580345010 5 0 0 pop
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
	movl	top(%rip), %eax
	.pseudoprobe	17744216384328505911 1 0 0 isEmpty
	cmpl	$-1, %eax
	jne	.LBB11_2
# %bb.1:
	.pseudoprobe	17744216384328505911 2 0 0 isEmpty
	movl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB11_3
.LBB11_2:
	.pseudoprobe	17744216384328505911 3 0 0 isEmpty
	xorl	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
.LBB11_3:
	movl	4(%rsp), %eax                   # 4-byte Reload
	.pseudoprobe	17744216384328505911 4 0 0 isEmpty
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
	.pseudoprobe	13430613510083235083 1 0 0 initializeStack
	retq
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rax
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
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
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB14_2
# %bb.1:
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB14_3
.LBB14_2:
	movl	100(%rsp), %eax                 # 4-byte Reload
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB14_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
	.seh_startepilogue
	addq	$104, %rsp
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
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfprintf
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfscanf
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_z14qowck\\opt.s" # Object name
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
