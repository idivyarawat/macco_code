	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap.c"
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
	subq	$264, %rsp                      # imm = 0x108
	.seh_stackalloc 264
	.seh_endprologue
	movl	$0, 260(%rsp)
	movl	$0, 44(%rsp)
	.pseudoprobe	15822663052811949562 1 0 0 main
	movl	$99999, 48(%rsp)                # imm = 0x1869F
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_09IIGJAOID@1?4Insert?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0L@JAILMPPO@3?4Display?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %eax
	.pseudoprobe	15822663052811949562 2 0 0 main
	cmpl	$4, %eax
	jne	.LBB4_3
# %bb.2:
	.pseudoprobe	15822663052811949562 9 0 0 main
	jmp	.LBB4_16
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax
	.pseudoprobe	15822663052811949562 10 0 0 main
	movl	%eax, 32(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock3
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 11 0 0 main
	cmpl	$2, %eax
	jl	.LBB4_7
# %bb.5:                                # %NodeBlock
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 12 0 0 main
	cmpl	$3, %eax
	jl	.LBB4_9
# %bb.6:                                # %LeafBlock1
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 13 0 0 main
	cmpl	$3, %eax
	je	.LBB4_13
	jmp	.LBB4_14
.LBB4_7:                                # %LeafBlock
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 14 0 0 main
	cmpl	$1, %eax
	jne	.LBB4_14
# %bb.8:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	leaq	48(%rsp), %rdx
	movl	36(%rsp), %ecx
	leaq	44(%rsp), %r8
	callq	insert
	.pseudoprobe	15822663052811949562 15 0 0 main
	jmp	.LBB4_15
.LBB4_9:                                #   in Loop: Header=BB4_1 Depth=1
	movl	44(%rsp), %eax
	.pseudoprobe	15822663052811949562 19 0 0 main
	cmpl	$0, %eax
	jne	.LBB4_11
# %bb.10:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 20 0 0 main
	jmp	.LBB4_12
.LBB4_11:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	48(%rsp), %rcx
	leaq	44(%rsp), %rdx
	callq	deleteRoot
	movl	%eax, 36(%rsp)
	movl	36(%rsp), %edx
	leaq	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 22 0 0 main
	callq	printf
.LBB4_12:                               #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 25 0 0 main
	jmp	.LBB4_15
.LBB4_13:                               #   in Loop: Header=BB4_1 Depth=1
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	display
	.pseudoprobe	15822663052811949562 26 0 0 main
	jmp	.LBB4_15
.LBB4_14:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 28 0 0 main
	callq	printf
.LBB4_15:                               #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 30 0 0 main
	jmp	.LBB4_1
.LBB4_16:
	movl	260(%rsp), %eax
	.pseudoprobe	15822663052811949562 31 0 0 main
	.seh_startepilogue
	addq	$264, %rsp                      # imm = 0x108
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 48(%rsp)
	movq	%rdx, 40(%rsp)
	movl	%ecx, 36(%rsp)
	movq	48(%rsp), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movq	48(%rsp), %rcx
	movslq	(%rcx), %rcx
	movl	%edx, (%rax,%rcx,4)
	movq	48(%rsp), %rax
	movl	(%rax), %edx
	movq	40(%rsp), %rcx
	callq	restoreUp
	.pseudoprobe	12560582229834588128 1 0 0 insert
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	deleteRoot;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRoot                      # -- Begin function deleteRoot
	.p2align	4
deleteRoot:                             # @deleteRoot
.Lfunc_begin8:
.seh_proc deleteRoot
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	40(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 36(%rsp)
	movq	40(%rsp), %rax
	movq	48(%rsp), %rcx
	movslq	(%rcx), %rcx
	movl	(%rax,%rcx,4), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, 4(%rax)
	movq	48(%rsp), %rax
	movl	(%rax), %ecx
	addl	$-1, %ecx
	movl	%ecx, (%rax)
	movq	48(%rsp), %rax
	movl	(%rax), %r8d
	movq	40(%rsp), %rcx
	movl	$1, %edx
	callq	restoreDown
	movl	36(%rsp), %eax
	.pseudoprobe	11000180618413834047 1 0 0 deleteRoot
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end8:
	.seh_endproc
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.Lfunc_begin9:
.seh_proc display
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	52(%rsp), %eax
	.pseudoprobe	5619966915797317611 1 0 0 display
	cmpl	$0, %eax
	jne	.LBB9_2
# %bb.1:
	leaq	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 2 0 0 display
	jmp	.LBB9_7
.LBB9_2:
	movl	52(%rsp), %edx
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	5619966915797317611 4 0 0 display
	movl	$1, 36(%rsp)
.LBB9_3:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	movl	52(%rsp), %ecx
	.pseudoprobe	5619966915797317611 6 0 0 display
	cmpl	%ecx, %eax
	jg	.LBB9_6
# %bb.4:                                #   in Loop: Header=BB9_3 Depth=1
	movq	40(%rsp), %rax
	movslq	36(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	.pseudoprobe	5619966915797317611 7 0 0 display
	callq	printf
# %bb.5:                                #   in Loop: Header=BB9_3 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	.pseudoprobe	5619966915797317611 9 0 0 display
	jmp	.LBB9_3
.LBB9_6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	5619966915797317611 10 0 0 display
	callq	printf
.LBB9_7:
	.pseudoprobe	5619966915797317611 12 0 0 display
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	restoreUp;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreUp                       # -- Begin function restoreUp
	.p2align	4
restoreUp:                              # @restoreUp
.Lfunc_begin10:
.seh_proc restoreUp
# %bb.0:
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movl	%edx, 20(%rsp)
	movq	%rcx, 8(%rsp)
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 4(%rsp)
	movl	20(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	.pseudoprobe	13904947992701649959 1 0 0 restoreUp
	movl	%eax, (%rsp)
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax
	movslq	(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	4(%rsp), %ecx
	.pseudoprobe	13904947992701649959 2 0 0 restoreUp
	cmpl	%ecx, %eax
	jge	.LBB10_3
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movq	8(%rsp), %rax
	movslq	(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	(%rsp), %eax
	movl	%eax, 20(%rsp)
	movl	20(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, (%rsp)
	.pseudoprobe	13904947992701649959 3 0 0 restoreUp
	jmp	.LBB10_1
.LBB10_3:
	movl	4(%rsp), %edx
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	.pseudoprobe	13904947992701649959 4 0 0 restoreUp
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
.Lfunc_end10:
	.seh_endproc
                                        # -- End function
	.def	restoreDown;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreDown                     # -- Begin function restoreDown
	.p2align	4
restoreDown:                            # @restoreDown
.Lfunc_begin11:
.seh_proc restoreDown
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%r8d, 28(%rsp)
	movl	%edx, 24(%rsp)
	movq	%rcx, 16(%rsp)
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 12(%rsp)
	movl	24(%rsp), %eax
	shll	%eax
	movl	%eax, 8(%rsp)
	movl	8(%rsp), %eax
	addl	$1, %eax
	.pseudoprobe	5750737179966644385 1 0 0 restoreDown
	movl	%eax, 4(%rsp)
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %ecx
	movl	28(%rsp), %edx
	.pseudoprobe	5750737179966644385 2 0 0 restoreDown
	movb	$1, %al
	cmpl	%edx, %ecx
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jg	.LBB11_19
# %bb.2:                                #   in Loop: Header=BB11_1 Depth=1
	movl	12(%rsp), %eax
	movq	16(%rsp), %rcx
	movslq	8(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	.pseudoprobe	5750737179966644385 3 0 0 restoreDown
	cmpl	%ecx, %eax
	jge	.LBB11_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB11_1 Depth=1
	.pseudoprobe	5750737179966644385 4 0 0 restoreDown
	jmp	.LBB11_7
.LBB11_4:                               #   in Loop: Header=BB11_1 Depth=1
	movl	12(%rsp), %ecx
	movq	16(%rsp), %rax
	movslq	4(%rsp), %rdx
	movl	(%rax,%rdx,4), %edx
	.pseudoprobe	5750737179966644385 5 0 0 restoreDown
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jge	.LBB11_19
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB11_1 Depth=1
	.pseudoprobe	5750737179966644385 6 0 0 restoreDown
	jmp	.LBB11_7
.LBB11_6:
	movl	12(%rsp), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	.pseudoprobe	5750737179966644385 7 0 0 restoreDown
	jmp	.LBB11_18
.LBB11_7:                               #   in Loop: Header=BB11_1 Depth=1
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movq	16(%rsp), %rcx
	movslq	4(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	.pseudoprobe	5750737179966644385 8 0 0 restoreDown
	cmpl	%ecx, %eax
	jle	.LBB11_9
# %bb.8:                                #   in Loop: Header=BB11_1 Depth=1
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	8(%rsp), %eax
	movl	%eax, 24(%rsp)
	.pseudoprobe	5750737179966644385 9 0 0 restoreDown
	jmp	.LBB11_10
.LBB11_9:                               #   in Loop: Header=BB11_1 Depth=1
	movq	16(%rsp), %rax
	movslq	4(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	4(%rsp), %eax
	.pseudoprobe	5750737179966644385 10 0 0 restoreDown
	movl	%eax, 24(%rsp)
.LBB11_10:                              #   in Loop: Header=BB11_1 Depth=1
# %bb.11:                               #   in Loop: Header=BB11_1 Depth=1
	movl	24(%rsp), %eax
	shll	%eax
	movl	%eax, 8(%rsp)
	movl	8(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 4(%rsp)
	.pseudoprobe	5750737179966644385 12 0 0 restoreDown
	jmp	.LBB11_1
.LBB11_12:
	movl	8(%rsp), %eax
	movl	28(%rsp), %ecx
	.pseudoprobe	5750737179966644385 13 0 0 restoreDown
	cmpl	%ecx, %eax
	je	.LBB11_14
# %bb.13:                               # %._crit_edge2
	.pseudoprobe	5750737179966644385 14 0 0 restoreDown
	jmp	.LBB11_17
.LBB11_14:
	movl	12(%rsp), %eax
	movq	16(%rsp), %rcx
	movslq	8(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	.pseudoprobe	5750737179966644385 15 0 0 restoreDown
	cmpl	%ecx, %eax
	jl	.LBB11_16
# %bb.15:                               # %._crit_edge3
	.pseudoprobe	5750737179966644385 16 0 0 restoreDown
	jmp	.LBB11_17
.LBB11_16:
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	8(%rsp), %eax
	.pseudoprobe	5750737179966644385 17 0 0 restoreDown
	movl	%eax, 24(%rsp)
.LBB11_17:
	movl	12(%rsp), %edx
	movq	16(%rsp), %rax
	movslq	24(%rsp), %rcx
	.pseudoprobe	5750737179966644385 18 0 0 restoreDown
	movl	%edx, (%rax,%rcx,4)
.LBB11_18:
	.pseudoprobe	5750737179966644385 19 0 0 restoreDown
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
.LBB11_19:                              # %loop.exit.guard
	movb	3(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB11_12
	jmp	.LBB11_6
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
	movl	100(%rsp), %eax
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB13_2
# %bb.1:
	movl	$-1, 92(%rsp)
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	jmp	.LBB13_3
.LBB13_2:
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 92(%rsp)
.LBB13_3:
	movl	92(%rsp), %eax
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
	.section	.rdata,"dr",discard,"??_C@_09IIGJAOID@1?4Insert?6?$AA@"
	.globl	"??_C@_09IIGJAOID@1?4Insert?6?$AA@" # @"??_C@_09IIGJAOID@1?4Insert?6?$AA@"
"??_C@_09IIGJAOID@1?4Insert?6?$AA@":
	.asciz	"1.Insert\n"

	.section	.rdata,"dr",discard,"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@"
	.globl	"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@" # @"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@"
"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@":
	.asciz	"2.Delete root\n"

	.section	.rdata,"dr",discard,"??_C@_0L@JAILMPPO@3?4Display?6?$AA@"
	.globl	"??_C@_0L@JAILMPPO@3?4Display?6?$AA@" # @"??_C@_0L@JAILMPPO@3?4Display?6?$AA@"
"??_C@_0L@JAILMPPO@3?4Display?6?$AA@":
	.asciz	"3.Display\n"

	.section	.rdata,"dr",discard,"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
	.globl	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" # @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
"??_C@_07HNNGJPIO@4?4Exit?6?$AA@":
	.asciz	"4.Exit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"
	.globl	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" # @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"
"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@":
	.asciz	"Enter the value to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"
	.globl	"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@" # @"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"
"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@":
	.asciz	"Heap is empty \n"

	.section	.rdata,"dr",discard,"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" # @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"
"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@":
	.asciz	"Maximum value is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" # @"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"
"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@":
	.asciz	"Heap is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Heap size = %d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_j9d7a028\\opt.s" # Object name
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
