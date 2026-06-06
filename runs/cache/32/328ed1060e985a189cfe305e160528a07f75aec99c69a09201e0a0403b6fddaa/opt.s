	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"deque.c"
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
	.pseudoprobe	16268087026095011452 1 0 0 sprintf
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
	.pseudoprobe	1240600777177905098 1 0 0 _snprintf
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 52(%rsp)
	.pseudoprobe	15822663052811949562 1 0 0 main
	callq	initializeQueue
# %bb.1:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	44(%rsp), %rdx
	callq	main.extracted
# %bb.2:
# %bb.3:
	movl	52(%rsp), %eax
	.pseudoprobe	15822663052811949562 33 0 0 main
	.seh_startepilogue
	addq	$56, %rsp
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	.seh_startepilogue
	addq	$72, %rsp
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
	.seh_endproc
                                        # -- End function
	.def	insertFront;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertFront                     # -- Begin function insertFront
	.p2align	4
insertFront:                            # @insertFront
.seh_proc insertFront
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, 36(%rsp)
	callq	isFull
	.pseudoprobe	683435724535365663 1 0 0 insertFront
	cmpl	$0, %eax
	je	.LBB7_2
# %bb.1:
	leaq	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	683435724535365663 3 0 0 insertFront
	jmp	.LBB7_9
.LBB7_2:
	movl	front(%rip), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	.pseudoprobe	683435724535365663 5 0 0 insertFront
	cmpl	$-1, %eax
	jne	.LBB7_4
# %bb.3:
	movl	$0, front(%rip)
	movl	$0, rear(%rip)
	.pseudoprobe	683435724535365663 6 0 0 insertFront
	jmp	.LBB7_8
.LBB7_4:
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	683435724535365663 7 0 0 insertFront
	cmpl	$0, %eax
	jne	.LBB7_6
# %bb.5:
	movl	$9, front(%rip)
	.pseudoprobe	683435724535365663 8 0 0 insertFront
	jmp	.LBB7_7
.LBB7_6:
	movl	32(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	.pseudoprobe	683435724535365663 9 0 0 insertFront
	movl	%eax, front(%rip)
.LBB7_7:
.LBB7_8:
	movl	36(%rsp), %edx
	movslq	front(%rip), %rcx
	leaq	a(%rip), %rax
	.pseudoprobe	683435724535365663 11 0 0 insertFront
	movl	%edx, (%rax,%rcx,4)
.LBB7_9:
	.pseudoprobe	683435724535365663 12 0 0 insertFront
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertRear;
	.scl	2;
	.type	32;
	.endef
	.globl	insertRear                      # -- Begin function insertRear
	.p2align	4
insertRear:                             # @insertRear
.seh_proc insertRear
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, 36(%rsp)
	callq	isFull
	.pseudoprobe	12392579701275743559 1 0 0 insertRear
	cmpl	$0, %eax
	je	.LBB8_2
# %bb.1:
	leaq	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	12392579701275743559 3 0 0 insertRear
	jmp	.LBB8_9
.LBB8_2:
	movl	front(%rip), %eax
	.pseudoprobe	12392579701275743559 5 0 0 insertRear
	cmpl	$-1, %eax
	je	.LBB8_4
# %bb.3:                                # %._crit_edge
	.pseudoprobe	12392579701275743559 6 0 0 insertRear
	jmp	.LBB8_5
.LBB8_4:
	.pseudoprobe	12392579701275743559 7 0 0 insertRear
	movl	$0, front(%rip)
.LBB8_5:
	movl	rear(%rip), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	.pseudoprobe	12392579701275743559 8 0 0 insertRear
	cmpl	$9, %eax
	jne	.LBB8_7
# %bb.6:
	movl	$0, rear(%rip)
	.pseudoprobe	12392579701275743559 9 0 0 insertRear
	jmp	.LBB8_8
.LBB8_7:
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	.pseudoprobe	12392579701275743559 10 0 0 insertRear
	movl	%eax, rear(%rip)
.LBB8_8:
	movl	36(%rsp), %edx
	movslq	rear(%rip), %rcx
	leaq	a(%rip), %rax
	.pseudoprobe	12392579701275743559 11 0 0 insertRear
	movl	%edx, (%rax,%rcx,4)
.LBB8_9:
	.pseudoprobe	12392579701275743559 12 0 0 insertRear
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
# %bb.0:
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	.pseudoprobe	3299605067396721534 1 0 0 initializeQueue
	retq
                                        # -- End function
	.def	deleteFront;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteFront                     # -- Begin function deleteFront
	.p2align	4
deleteFront:                            # @deleteFront
.seh_proc deleteFront
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	.pseudoprobe	7461797368796251411 1 0 0 deleteFront
	cmpl	$0, %eax
	je	.LBB10_2
# %bb.1:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	.pseudoprobe	7461797368796251411 3 0 0 deleteFront
	callq	exit
.LBB10_2:
	movslq	front(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 36(%rsp)
	movl	front(%rip), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	movl	rear(%rip), %ecx
	.pseudoprobe	7461797368796251411 6 0 0 deleteFront
	cmpl	%ecx, %eax
	jne	.LBB10_4
# %bb.3:
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	.pseudoprobe	7461797368796251411 7 0 0 deleteFront
	jmp	.LBB10_8
.LBB10_4:
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	7461797368796251411 8 0 0 deleteFront
	cmpl	$9, %eax
	jne	.LBB10_6
# %bb.5:
	movl	$0, front(%rip)
	.pseudoprobe	7461797368796251411 9 0 0 deleteFront
	jmp	.LBB10_7
.LBB10_6:
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	.pseudoprobe	7461797368796251411 10 0 0 deleteFront
	movl	%eax, front(%rip)
.LBB10_7:
.LBB10_8:
	movl	36(%rsp), %eax
	.pseudoprobe	7461797368796251411 12 0 0 deleteFront
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteRear;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRear                      # -- Begin function deleteRear
	.p2align	4
deleteRear:                             # @deleteRear
.seh_proc deleteRear
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	.pseudoprobe	8842964642262142296 1 0 0 deleteRear
	cmpl	$0, %eax
	je	.LBB11_2
# %bb.1:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	.pseudoprobe	8842964642262142296 3 0 0 deleteRear
	callq	exit
.LBB11_2:
	movslq	rear(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 36(%rsp)
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	.pseudoprobe	8842964642262142296 6 0 0 deleteRear
	cmpl	%ecx, %eax
	jne	.LBB11_4
# %bb.3:
	movl	$-1, front(%rip)
	movl	$-1, rear(%rip)
	.pseudoprobe	8842964642262142296 7 0 0 deleteRear
	jmp	.LBB11_8
.LBB11_4:
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	8842964642262142296 8 0 0 deleteRear
	cmpl	$0, %eax
	jne	.LBB11_6
# %bb.5:
	movl	$9, rear(%rip)
	.pseudoprobe	8842964642262142296 9 0 0 deleteRear
	jmp	.LBB11_7
.LBB11_6:
	movl	32(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	.pseudoprobe	8842964642262142296 10 0 0 deleteRear
	movl	%eax, rear(%rip)
.LBB11_7:
.LBB11_8:
	movl	36(%rsp), %eax
	.pseudoprobe	8842964642262142296 12 0 0 deleteRear
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	isFull;
	.scl	2;
	.type	32;
	.endef
	.globl	isFull                          # -- Begin function isFull
	.p2align	4
isFull:                                 # @isFull
.seh_proc isFull
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movl	front(%rip), %eax
	.pseudoprobe	11928613276630067047 1 0 0 isFull
	cmpl	$0, %eax
	je	.LBB12_2
# %bb.1:                                # %._crit_edge
	.pseudoprobe	11928613276630067047 2 0 0 isFull
	jmp	.LBB12_5
.LBB12_2:
	movl	rear(%rip), %eax
	.pseudoprobe	11928613276630067047 3 0 0 isFull
	cmpl	$9, %eax
	je	.LBB12_4
# %bb.3:                                # %._crit_edge2
	.pseudoprobe	11928613276630067047 4 0 0 isFull
	jmp	.LBB12_5
.LBB12_4:                               # %._crit_edge1
	.pseudoprobe	11928613276630067047 5 0 0 isFull
	jmp	.LBB12_7
.LBB12_5:
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	addl	$1, %ecx
	.pseudoprobe	11928613276630067047 6 0 0 isFull
	cmpl	%ecx, %eax
	jne	.LBB12_8
# %bb.6:                                # %._crit_edge3
.LBB12_7:
	movl	$1, 4(%rsp)
	.pseudoprobe	11928613276630067047 8 0 0 isFull
	jmp	.LBB12_9
.LBB12_8:
	.pseudoprobe	11928613276630067047 9 0 0 isFull
	movl	$0, 4(%rsp)
.LBB12_9:
	movl	4(%rsp), %eax
	.pseudoprobe	11928613276630067047 10 0 0 isFull
	.seh_startepilogue
	popq	%rcx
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
	movl	front(%rip), %eax
	.pseudoprobe	17744216384328505911 1 0 0 isEmpty
	cmpl	$-1, %eax
	jne	.LBB13_2
# %bb.1:
	movl	$1, 4(%rsp)
	.pseudoprobe	17744216384328505911 2 0 0 isEmpty
	jmp	.LBB13_3
.LBB13_2:
	.pseudoprobe	17744216384328505911 3 0 0 isEmpty
	movl	$0, 4(%rsp)
.LBB13_3:
	movl	4(%rsp), %eax
	.pseudoprobe	17744216384328505911 4 0 0 isEmpty
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.seh_proc display
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	.pseudoprobe	5619966915797317611 1 0 0 display
	cmpl	$0, %eax
	je	.LBB14_2
# %bb.1:
	leaq	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 3 0 0 display
	jmp	.LBB14_12
.LBB14_2:
	leaq	"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@"(%rip), %rcx
	callq	printf
	movl	front(%rip), %eax
	movl	%eax, 36(%rsp)
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	.pseudoprobe	5619966915797317611 5 0 0 display
	cmpl	%ecx, %eax
	jg	.LBB14_6
# %bb.3:
# %bb.4:                                # %codeRepl
	leaq	36(%rsp), %rcx
	callq	display.extracted
# %bb.5:
	.pseudoprobe	5619966915797317611 11 0 0 display
	jmp	.LBB14_11
.LBB14_6:
# %bb.7:                                # %codeRepl2
	leaq	36(%rsp), %rcx
	callq	display.extracted.2
# %bb.8:
	.pseudoprobe	5619966915797317611 16 0 0 display
	movl	$0, 36(%rsp)
# %bb.9:                                # %codeRepl1
	leaq	36(%rsp), %rcx
	callq	display.extracted.1
# %bb.10:
.LBB14_11:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	5619966915797317611 21 0 0 display
	callq	printf
.LBB14_12:
	.pseudoprobe	5619966915797317611 23 0 0 display
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB16_2
# %bb.1:
	movl	$-1, 92(%rsp)
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	jmp	.LBB16_3
.LBB16_2:
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 96(%rsp)
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 92(%rsp)
.LBB16_3:
	movl	92(%rsp), %eax
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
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
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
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
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB21_1
.LBB21_1:                               # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	.pseudoprobe	15822663052811949562 3 0 0 main.extracted
	cmpl	$6, %eax
	je	.LBB21_10
# %bb.2:                                #   in Loop: Header=BB21_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 13 0 0 main.extracted
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$4, %eax
	ja	.LBB21_8
# %bb.11:                               #   in Loop: Header=BB21_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI21_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB21_3:                               #   in Loop: Header=BB21_1 Depth=1
	callq	display
	.pseudoprobe	15822663052811949562 28 0 0 main.extracted
	jmp	.LBB21_9
.LBB21_4:                               #   in Loop: Header=BB21_1 Depth=1
	callq	deleteRear
	movl	%eax, %edx
	leaq	"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 25 0 0 main.extracted
	jmp	.LBB21_9
.LBB21_5:                               #   in Loop: Header=BB21_1 Depth=1
	callq	deleteFront
	movl	%eax, %edx
	leaq	"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 22 0 0 main.extracted
	jmp	.LBB21_9
.LBB21_6:                               #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	callq	insertRear
	.pseudoprobe	15822663052811949562 18 0 0 main.extracted
	jmp	.LBB21_9
.LBB21_7:                               #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	callq	insertFront
	.pseudoprobe	15822663052811949562 14 0 0 main.extracted
	jmp	.LBB21_9
.LBB21_8:                               #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 30 0 0 main.extracted
	callq	printf
.LBB21_9:                               #   in Loop: Header=BB21_1 Depth=1
	.pseudoprobe	15822663052811949562 32 0 0 main.extracted
	jmp	.LBB21_1
.LBB21_10:                              # %.exitStub
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI21_0:
	.long	.LBB21_7-.LJTI21_0
	.long	.LBB21_6-.LJTI21_0
	.long	.LBB21_5-.LJTI21_0
	.long	.LBB21_4-.LJTI21_0
	.long	.LBB21_3-.LJTI21_0
	.text
	.seh_endproc
                                        # -- End function
	.def	display.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.extracted
display.extracted:                      # @display.extracted
.seh_proc display.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB22_1
.LBB22_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movl	rear(%rip), %ecx
	.pseudoprobe	5619966915797317611 8 0 0 display.extracted
	cmpl	%ecx, %eax
	jg	.LBB22_3
# %bb.2:                                #   in Loop: Header=BB22_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	%eax, %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movslq	%eax, %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 9 0 0 display.extracted
	jmp	.LBB22_1
.LBB22_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display.extracted.1;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.extracted.1
display.extracted.1:                    # @display.extracted.1
.seh_proc display.extracted.1
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB23_1
.LBB23_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movl	rear(%rip), %ecx
	.pseudoprobe	5619966915797317611 17 0 0 display.extracted.1
	cmpl	%ecx, %eax
	jg	.LBB23_3
# %bb.2:                                #   in Loop: Header=BB23_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	%eax, %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movslq	%eax, %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 18 0 0 display.extracted.1
	jmp	.LBB23_1
.LBB23_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display.extracted.2;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.extracted.2
display.extracted.2:                    # @display.extracted.2
.seh_proc display.extracted.2
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB24_1
.LBB24_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	.pseudoprobe	5619966915797317611 13 0 0 display.extracted.2
	cmpl	$9, %eax
	jg	.LBB24_3
# %bb.2:                                #   in Loop: Header=BB24_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	%eax, %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movslq	%eax, %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 14 0 0 display.extracted.2
	jmp	.LBB24_1
.LBB24_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@"
	.globl	"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@" # @"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@"
"??_C@_0BL@KMHCPLN@1?4Insert?5at?5the?5front?5end?6?$AA@":
	.asciz	"1.Insert at the front end\n"

	.section	.rdata,"dr",discard,"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@"
	.globl	"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@" # @"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@"
"??_C@_0BK@KAPHKNOM@2?4Insert?5at?5the?5rear?5end?6?$AA@":
	.asciz	"2.Insert at the rear end\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@"
	.globl	"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@" # @"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@"
"??_C@_0BJ@NEAOBABD@3?4Delete?5from?5front?5end?6?$AA@":
	.asciz	"3.Delete from front end\n"

	.section	.rdata,"dr",discard,"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@"
	.globl	"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@" # @"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@"
"??_C@_0BI@BBBJBMIO@4?4Delete?5from?5rear?5end?6?$AA@":
	.asciz	"4.Delete from rear end\n"

	.section	.rdata,"dr",discard,"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@"
	.globl	"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@" # @"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@"
"??_C@_0CB@HOJNHBIE@5?4Display?5all?5elements?5of?5deque?6@":
	.asciz	"5.Display all elements of deque\n"

	.section	.rdata,"dr",discard,"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
	.globl	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" # @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
"??_C@_07FPCEBMMP@6?4Quit?6?$AA@":
	.asciz	"6.Quit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@"
	.globl	"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@" # @"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@"
"??_C@_0CI@MBCOBAMF@Element?5deleted?5from?5front?5end?5i@":
	.asciz	"Element deleted from front end is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@"
	.globl	"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@" # @"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@"
"??_C@_0CH@LOPOIAMB@Element?5deleted?5from?5rear?5end?5is@":
	.asciz	"Element deleted from rear end is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.bss
	.globl	front                           # @front
	.p2align	2, 0x0
front:
	.long	0                               # 0x0

	.globl	rear                            # @rear
	.p2align	2, 0x0
rear:
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"
	.globl	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" # @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"
"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@":
	.asciz	"Queue Overflow\n"

	.bss
	.globl	a                               # @a
	.p2align	4, 0x0
a:
	.zero	40

	.section	.rdata,"dr",discard,"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" # @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@":
	.asciz	"Queue Underflow\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
	.globl	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" # @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@":
	.asciz	"Queue is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@"
	.globl	"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@" # @"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@"
"??_C@_0N@EJHCJMIE@Queue?5is?5?3?5?6?$AA@":
	.asciz	"Queue is : \n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_8bd2h8uw\\opt.s" # Object name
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
