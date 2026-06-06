	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"priority-queue.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.Lfunc_begin0:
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
	.pseudoprobe	16268087026095011452 1 0 0 sprintf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end0:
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
.Lfunc_begin1:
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
	.pseudoprobe	12413222508044648726 1 0 0 vsprintf
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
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
.Lfunc_begin2:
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
	.pseudoprobe	1240600777177905098 1 0 0 _snprintf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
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
.Lfunc_begin3:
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
	.pseudoprobe	5230459023540845933 1 0 0 _vsnprintf
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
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
.Lfunc_begin4:
.seh_proc main
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 52(%rsp)
	.pseudoprobe	15822663052811949562 1 0 0 main
	callq	initializeQueue
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BI@KLMILEMM@1?4Insert?5a?5new?5element?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@JBODOFMH@2?4Delete?5an?5element?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@LBBNGBON@3?4Display?5the?5queue?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07BNABBLLC@4?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %eax
	.pseudoprobe	15822663052811949562 3 0 0 main
	cmpl	$4, %eax
	jne	.LBB4_3
# %bb.2:
	.pseudoprobe	15822663052811949562 10 0 0 main
	jmp	.LBB4_9
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	48(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	.pseudoprobe	15822663052811949562 11 0 0 main
	subl	$1, %eax
	je	.LBB4_4
	jmp	.LBB4_10
.LBB4_10:                               #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	subl	$2, %eax
	je	.LBB4_5
	jmp	.LBB4_11
.LBB4_11:                               #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	je	.LBB4_6
	jmp	.LBB4_7
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movl	44(%rsp), %ecx
	callq	insert
	.pseudoprobe	15822663052811949562 12 0 0 main
	jmp	.LBB4_8
.LBB4_5:                                #   in Loop: Header=BB4_1 Depth=1
	callq	Delete
	movl	%eax, %edx
	leaq	"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 18 0 0 main
	jmp	.LBB4_8
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	callq	display
	.pseudoprobe	15822663052811949562 21 0 0 main
	jmp	.LBB4_8
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 23 0 0 main
	callq	printf
.LBB4_8:                                #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 25 0 0 main
	jmp	.LBB4_1
.LBB4_9:
	movl	52(%rsp), %eax
	.pseudoprobe	15822663052811949562 26 0 0 main
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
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
.Lfunc_begin5:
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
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
.Lfunc_begin6:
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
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
.Lfunc_begin7:
.seh_proc insert
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movl	%ecx, 64(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rax
	.pseudoprobe	12560582229834588128 1 0 0 insert
	cmpq	$0, %rax
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	12560582229834588128 3 0 0 insert
	jmp	.LBB7_11
.LBB7_2:
	movl	64(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, 4(%rax)
	movl	68(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, (%rax)
	callq	isEmpty
	.pseudoprobe	12560582229834588128 5 0 0 insert
	cmpl	$0, %eax
	jne	.LBB7_4
# %bb.3:
	movl	68(%rsp), %eax
	movq	front(%rip), %rcx
	movl	(%rcx), %ecx
	.pseudoprobe	12560582229834588128 7 0 0 insert
	cmpl	%ecx, %eax
	jge	.LBB7_5
.LBB7_4:
	movq	front(%rip), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, front(%rip)
	.pseudoprobe	12560582229834588128 8 0 0 insert
	jmp	.LBB7_11
.LBB7_5:
	movq	front(%rip), %rax
	.pseudoprobe	12560582229834588128 9 0 0 insert
	movq	%rax, 48(%rsp)
.LBB7_6:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	.pseudoprobe	12560582229834588128 10 0 0 insert
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB7_8
# %bb.7:                                #   in Loop: Header=BB7_6 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	setle	%al
	.pseudoprobe	12560582229834588128 11 0 0 insert
	movb	%al, 47(%rsp)                   # 1-byte Spill
.LBB7_8:                                #   in Loop: Header=BB7_6 Depth=1
	movb	47(%rsp), %al                   # 1-byte Reload
	.pseudoprobe	12560582229834588128 12 0 0 insert
	testb	$1, %al
	jne	.LBB7_9
	jmp	.LBB7_10
.LBB7_9:                                #   in Loop: Header=BB7_6 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	12560582229834588128 13 0 0 insert
	jmp	.LBB7_6
.LBB7_10:
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	.pseudoprobe	12560582229834588128 14 0 0 insert
	movq	%rcx, 8(%rax)
.LBB7_11:
	.pseudoprobe	12560582229834588128 15 0 0 insert
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
.Lfunc_begin8:
# %bb.0:
	movq	$0, front(%rip)
	.pseudoprobe	3299605067396721534 1 0 0 initializeQueue
	retq
.Lfunc_end8:
                                        # -- End function
	.def	Delete;
	.scl	2;
	.type	32;
	.endef
	.globl	Delete                          # -- Begin function Delete
	.p2align	4
Delete:                                 # @Delete
.Lfunc_begin9:
.seh_proc Delete
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	callq	isEmpty
	.pseudoprobe	3814145344703604466 1 0 0 Delete
	cmpl	$0, %eax
	je	.LBB9_2
# %bb.1:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	.pseudoprobe	3814145344703604466 3 0 0 Delete
	callq	exit
.LBB9_2:
	movq	front(%rip), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 44(%rsp)
	movq	front(%rip), %rax
	movq	8(%rax), %rax
	movq	%rax, front(%rip)
	movq	48(%rsp), %rcx
	.pseudoprobe	3814145344703604466 6 0 0 Delete
	callq	free
# %bb.3:
	movl	44(%rsp), %eax
	.pseudoprobe	3814145344703604466 8 0 0 Delete
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
.Lfunc_begin10:
.seh_proc isEmpty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movq	front(%rip), %rax
	.pseudoprobe	17744216384328505911 1 0 0 isEmpty
	cmpq	$0, %rax
	jne	.LBB10_2
# %bb.1:
	movl	$1, 4(%rsp)
	.pseudoprobe	17744216384328505911 2 0 0 isEmpty
	jmp	.LBB10_3
.LBB10_2:
	.pseudoprobe	17744216384328505911 3 0 0 isEmpty
	movl	$0, 4(%rsp)
.LBB10_3:
	movl	4(%rsp), %eax
	.pseudoprobe	17744216384328505911 4 0 0 isEmpty
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
.Lfunc_end10:
	.seh_endproc
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.Lfunc_begin11:
.seh_proc display
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	front(%rip), %rax
	movq	%rax, 32(%rsp)
	callq	isEmpty
	.pseudoprobe	5619966915797317611 1 0 0 display
	cmpl	$0, %eax
	je	.LBB11_2
# %bb.1:
	leaq	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 3 0 0 display
	jmp	.LBB11_6
.LBB11_2:
	leaq	"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BI@LFLNLIMP@Priority?5?5?5?5?5?5?5element?6?$AA@"(%rip), %rcx
	.pseudoprobe	5619966915797317611 5 0 0 display
	callq	printf
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	.pseudoprobe	5619966915797317611 8 0 0 display
	cmpq	$0, %rax
	je	.LBB11_5
# %bb.4:                                #   in Loop: Header=BB11_3 Depth=1
	movq	32(%rsp), %rax
	movl	4(%rax), %r8d
	movq	32(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	.pseudoprobe	5619966915797317611 9 0 0 display
	jmp	.LBB11_3
.LBB11_5:
.LBB11_6:
	.pseudoprobe	5619966915797317611 12 0 0 display
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end11:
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
.Lfunc_begin12:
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
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end12:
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
.Lfunc_begin13:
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
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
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
	movl	%eax, 100(%rsp)
	movl	100(%rsp), %eax
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB13_2
# %bb.1:
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB13_3
.LBB13_2:
	movl	100(%rsp), %eax
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB13_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
	.seh_startepilogue
	addq	$136, %rsp
	.seh_endepilogue
	retq
.Lfunc_end13:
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
.Lfunc_begin14:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end14:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin15:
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
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end15:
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
.Lfunc_begin16:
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
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end16:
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
.Lfunc_begin17:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end17:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BI@KLMILEMM@1?4Insert?5a?5new?5element?6?$AA@"
	.globl	"??_C@_0BI@KLMILEMM@1?4Insert?5a?5new?5element?6?$AA@" # @"??_C@_0BI@KLMILEMM@1?4Insert?5a?5new?5element?6?$AA@"
"??_C@_0BI@KLMILEMM@1?4Insert?5a?5new?5element?6?$AA@":
	.asciz	"1.Insert a new element\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@JBODOFMH@2?4Delete?5an?5element?6?$AA@"
	.globl	"??_C@_0BF@JBODOFMH@2?4Delete?5an?5element?6?$AA@" # @"??_C@_0BF@JBODOFMH@2?4Delete?5an?5element?6?$AA@"
"??_C@_0BF@JBODOFMH@2?4Delete?5an?5element?6?$AA@":
	.asciz	"2.Delete an element\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@LBBNGBON@3?4Display?5the?5queue?6?$AA@"
	.globl	"??_C@_0BF@LBBNGBON@3?4Display?5the?5queue?6?$AA@" # @"??_C@_0BF@LBBNGBON@3?4Display?5the?5queue?6?$AA@"
"??_C@_0BF@LBBNGBON@3?4Display?5the?5queue?6?$AA@":
	.asciz	"3.Display the queue\n"

	.section	.rdata,"dr",discard,"??_C@_07BNABBLLC@4?4Quit?6?$AA@"
	.globl	"??_C@_07BNABBLLC@4?4Quit?6?$AA@" # @"??_C@_07BNABBLLC@4?4Quit?6?$AA@"
"??_C@_07BNABBLLC@4?4Quit?6?$AA@":
	.asciz	"4.Quit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@"
	.globl	"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@" # @"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@"
"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@":
	.asciz	"Enter its priority : "

	.section	.rdata,"dr",discard,"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@" # @"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@"
"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@":
	.asciz	"Deleted element is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.bss
	.globl	front                           # @front
	.p2align	3, 0x0
front:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"
	.globl	"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@" # @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"
"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@":
	.asciz	"Memory not available\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" # @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@":
	.asciz	"Queue Underflow\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
	.globl	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" # @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@":
	.asciz	"Queue is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"
	.globl	"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@" # @"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"
"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@":
	.asciz	"Queue is :\n"

	.section	.rdata,"dr",discard,"??_C@_0BI@LFLNLIMP@Priority?5?5?5?5?5?5?5element?6?$AA@"
	.globl	"??_C@_0BI@LFLNLIMP@Priority?5?5?5?5?5?5?5element?6?$AA@" # @"??_C@_0BI@LFLNLIMP@Priority?5?5?5?5?5?5?5element?6?$AA@"
"??_C@_0BI@LFLNLIMP@Priority?5?5?5?5?5?5?5element?6?$AA@":
	.asciz	"Priority       element\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"
	.globl	"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@" # @"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"
"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@":
	.asciz	"%5d        %5d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_gy206ns3\\opt.s" # Object name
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
