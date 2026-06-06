	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-search-tree-recursive-op.C"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 56(%rsp)
	xorl	%eax, %eax
	movl	%eax, %ecx
	movl	$70, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	movl	$80, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	movl	$75, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	movl	$89, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	movl	$82, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	movl	$93, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	movl	$83, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	movq	56(%rsp), %rcx
	movl	$80, %edx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	%rcx, 56(%rsp)
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
# %bb.1:                                # %codeRepl
	leaq	44(%rsp), %rcx
	leaq	56(%rsp), %rdx
	leaq	48(%rsp), %r8
	leaq	40(%rsp), %r9
	callq	main.bb23
# %bb.2:                                # %bb40
	jmp	.LBB0_3
.LBB0_3:                                # %bb107
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?insertNode@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?insertNode@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?insertNode@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?insertNode@@YAPEAUnode@@PEAU1@H@Z":   # @"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
.seh_proc "?insertNode@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	cmpq	$0, %rcx
	jne	.LBB1_2
# %bb.1:                                # %bb5
	movl	68(%rsp), %ecx
	callq	"?getnode@@YAPEAUnode@@H@Z"
	movq	%rax, 56(%rsp)
	jmp	.LBB1_9
.LBB1_2:                                # %bb8
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movl	8(%rcx), %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB1_4
# %bb.3:                                # %bb14
	movl	40(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB1_8
.LBB1_4:                                # %bb22
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jle	.LBB1_6
# %bb.5:                                # %bb28
	movl	40(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 16(%rax)
	jmp	.LBB1_7
.LBB1_6:                                # %bb36
	movl	40(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"(%rip), %rcx
	callq	printf
.LBB1_7:                                # %bb39
	jmp	.LBB1_8
.LBB1_8:                                # %bb40
	jmp	.LBB1_9
.LBB1_9:                                # %bb41
	movq	56(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?display@@YAXPEAUnode@@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?display@@YAXPEAUnode@@H@Z"    # -- Begin function ?display@@YAXPEAUnode@@H@Z
	.p2align	4
"?display@@YAXPEAUnode@@H@Z":           # @"?display@@YAXPEAUnode@@H@Z"
.seh_proc "?display@@YAXPEAUnode@@H@Z"
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	cmpq	$0, %rcx
	jne	.LBB2_2
# %bb.1:                                # %bb6
	jmp	.LBB2_7
.LBB2_2:                                # %bb7
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	68(%rsp), %edx
	addl	$1, %edx
	movq	16(%rax), %rcx
	callq	"?display@@YAXPEAUnode@@H@Z"
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 52(%rsp)
.LBB2_3:                                # %bb14
                                        # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	cmpl	68(%rsp), %eax
	jge	.LBB2_6
# %bb.4:                                # %bb18
                                        #   in Loop: Header=BB2_3 Depth=1
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                # %bb20
                                        #   in Loop: Header=BB2_3 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB2_3
.LBB2_6:                                # %bb23
	movq	56(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	printf
	movl	68(%rsp), %edx
	addl	$1, %edx
	movq	56(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?display@@YAXPEAUnode@@H@Z"
.LBB2_7:                                # %bb33
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?deleteNode@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?deleteNode@@YAPEAUnode@@PEAU1@H@Z":   # @"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
.seh_proc "?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:                                # %bb
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movl	%edx, 124(%rsp)
	movq	%rcx, 112(%rsp)
	cmpq	$0, %rcx
	jne	.LBB3_2
# %bb.1:                                # %bb9
	movl	124(%rsp), %edx
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	movq	112(%rsp), %rax
	movq	%rax, 128(%rsp)
	jmp	.LBB3_21
.LBB3_2:                                # %bb13
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	124(%rsp), %eax
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	movl	8(%rcx), %ecx
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB3_4
# %bb.3:                                # %bb19
	movl	80(%rsp), %edx                  # 4-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	112(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB3_20
.LBB3_4:                                # %bb27
	movl	80(%rsp), %eax                  # 4-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jle	.LBB3_6
# %bb.5:                                # %bb33
	movl	80(%rsp), %edx                  # 4-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	112(%rsp), %rax
	movq	%rcx, 16(%rax)
	jmp	.LBB3_19
.LBB3_6:                                # %bb41
	movq	88(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, (%rax)
	jne	.LBB3_8
# %bb.7:                                # %._crit_edge
	jmp	.LBB3_14
.LBB3_8:                                # %bb46
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB3_10
# %bb.9:                                # %._crit_edge1
	jmp	.LBB3_14
.LBB3_10:                               # %bb51
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 96(%rsp)
.LBB3_11:                               # %bb55
                                        # =>This Inner Loop Header: Depth=1
	movq	96(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	(%rax), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_13
# %bb.12:                               # %bb60
                                        #   in Loop: Header=BB3_11 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 96(%rsp)
	jmp	.LBB3_11
.LBB3_13:                               # %bb64
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %ecx
	movq	112(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	96(%rsp), %rax
	movl	8(%rax), %edx
	movq	112(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	112(%rsp), %rax
	movq	%rcx, 16(%rax)
	jmp	.LBB3_18
.LBB3_14:                               # %bb79
	movq	112(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_16
# %bb.15:                               # %bb84
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 104(%rsp)
	jmp	.LBB3_17
.LBB3_16:                               # %bb88
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 104(%rsp)
.LBB3_17:                               # %bb92
	movq	112(%rsp), %rcx
	callq	free
	movq	104(%rsp), %rax
	movq	%rax, 112(%rsp)
.LBB3_18:                               # %bb95
	jmp	.LBB3_19
.LBB3_19:                               # %bb96
	jmp	.LBB3_20
.LBB3_20:                               # %bb97
	movq	112(%rsp), %rax
	movq	%rax, 128(%rsp)
.LBB3_21:                               # %bb99
	movq	128(%rsp), %rax
	.seh_startepilogue
	addq	$136, %rsp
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
# %bb.0:                                # %bb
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
	.def	scanf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,scanf
	.globl	scanf                           # -- Begin function scanf
	.p2align	4
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:                                # %bb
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
	.def	"?search@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	"?search@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?search@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?search@@YAPEAUnode@@PEAU1@H@Z":       # @"?search@@YAPEAUnode@@PEAU1@H@Z"
.seh_proc "?search@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 60(%rsp)
	movq	%rcx, 48(%rsp)
	cmpq	$0, %rcx
	jne	.LBB6_2
# %bb.1:                                # %bb6
	movq	$0, 64(%rsp)
	jmp	.LBB6_7
.LBB6_2:                                # %bb7
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	60(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	movl	8(%rcx), %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB6_4
# %bb.3:                                # %bb13
	movl	32(%rsp), %edx                  # 4-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?search@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 64(%rsp)
	jmp	.LBB6_7
.LBB6_4:                                # %bb19
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jle	.LBB6_6
# %bb.5:                                # %bb25
	movl	32(%rsp), %edx                  # 4-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rcx
	callq	"?search@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 64(%rsp)
	jmp	.LBB6_7
.LBB6_6:                                # %bb31
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
.LBB6_7:                                # %bb33
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?preorder@@YAXPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?preorder@@YAXPEAUnode@@@Z"    # -- Begin function ?preorder@@YAXPEAUnode@@@Z
	.p2align	4
"?preorder@@YAXPEAUnode@@@Z":           # @"?preorder@@YAXPEAUnode@@@Z"
.seh_proc "?preorder@@YAXPEAUnode@@@Z"
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)
	cmpq	$0, %rcx
	jne	.LBB7_2
# %bb.1:                                # %bb3
	jmp	.LBB7_3
.LBB7_2:                                # %bb4
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
	movq	48(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
.LBB7_3:                                # %bb15
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?inorder@@YAXPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?inorder@@YAXPEAUnode@@@Z"     # -- Begin function ?inorder@@YAXPEAUnode@@@Z
	.p2align	4
"?inorder@@YAXPEAUnode@@@Z":            # @"?inorder@@YAXPEAUnode@@@Z"
.seh_proc "?inorder@@YAXPEAUnode@@@Z"
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)
	cmpq	$0, %rcx
	jne	.LBB8_2
# %bb.1:                                # %bb3
	jmp	.LBB8_3
.LBB8_2:                                # %bb4
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
.LBB8_3:                                # %bb15
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?postorder@@YAXPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?postorder@@YAXPEAUnode@@@Z"   # -- Begin function ?postorder@@YAXPEAUnode@@@Z
	.p2align	4
"?postorder@@YAXPEAUnode@@@Z":          # @"?postorder@@YAXPEAUnode@@@Z"
.seh_proc "?postorder@@YAXPEAUnode@@@Z"
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)
	cmpq	$0, %rcx
	jne	.LBB9_2
# %bb.1:                                # %bb3
	jmp	.LBB9_3
.LBB9_2:                                # %bb4
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	movq	48(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
.LBB9_3:                                # %bb15
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?height@@YAHPEAUnode@@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?height@@YAHPEAUnode@@@Z"      # -- Begin function ?height@@YAHPEAUnode@@@Z
	.p2align	4
"?height@@YAHPEAUnode@@@Z":             # @"?height@@YAHPEAUnode@@@Z"
.seh_proc "?height@@YAHPEAUnode@@@Z"
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)
	cmpq	$0, %rcx
	jne	.LBB10_2
# %bb.1:                                # %bb6
	movl	$0, 68(%rsp)
	jmp	.LBB10_5
.LBB10_2:                               # %bb7
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, 52(%rsp)
	movq	56(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 48(%rsp)
	movl	52(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB10_4
# %bb.3:                                # %bb19
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB10_5
.LBB10_4:                               # %bb22
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 68(%rsp)
.LBB10_5:                               # %bb25
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?Min@@YAPEAUnode@@PEAU1@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?Min@@YAPEAUnode@@PEAU1@@Z"    # -- Begin function ?Min@@YAPEAUnode@@PEAU1@@Z
	.p2align	4
"?Min@@YAPEAUnode@@PEAU1@@Z":           # @"?Min@@YAPEAUnode@@PEAU1@@Z"
.seh_proc "?Min@@YAPEAUnode@@PEAU1@@Z"
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)
	cmpq	$0, %rcx
	jne	.LBB11_2
# %bb.1:                                # %bb4
	movq	$0, 64(%rsp)
	jmp	.LBB11_5
.LBB11_2:                               # %bb5
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB11_4
# %bb.3:                                # %bb10
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	jmp	.LBB11_5
.LBB11_4:                               # %bb12
	movq	40(%rsp), %rcx                  # 8-byte Reload
	callq	"?Min@@YAPEAUnode@@PEAU1@@Z"
	movq	%rax, 64(%rsp)
.LBB11_5:                               # %bb17
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?Max@@YAPEAUnode@@PEAU1@@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?Max@@YAPEAUnode@@PEAU1@@Z"    # -- Begin function ?Max@@YAPEAUnode@@PEAU1@@Z
	.p2align	4
"?Max@@YAPEAUnode@@PEAU1@@Z":           # @"?Max@@YAPEAUnode@@PEAU1@@Z"
.seh_proc "?Max@@YAPEAUnode@@PEAU1@@Z"
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)
	cmpq	$0, %rcx
	jne	.LBB12_2
# %bb.1:                                # %bb4
	movq	$0, 64(%rsp)
	jmp	.LBB12_5
.LBB12_2:                               # %bb5
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB12_4
# %bb.3:                                # %bb10
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	jmp	.LBB12_5
.LBB12_4:                               # %bb12
	movq	40(%rsp), %rcx                  # 8-byte Reload
	callq	"?Max@@YAPEAUnode@@PEAU1@@Z"
	movq	%rax, 64(%rsp)
.LBB12_5:                               # %bb17
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?getnode@@YAPEAUnode@@H@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	"?getnode@@YAPEAUnode@@H@Z"     # -- Begin function ?getnode@@YAPEAUnode@@H@Z
	.p2align	4
"?getnode@@YAPEAUnode@@H@Z":            # @"?getnode@@YAPEAUnode@@H@Z"
.seh_proc "?getnode@@YAPEAUnode@@H@Z"
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 52(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	52(%rsp), %ecx
	movl	%ecx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, (%rax)
	movq	40(%rsp), %rax
	movq	$0, 16(%rax)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
# %bb.0:                                # %bb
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
	nop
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
# %bb.0:                                # %bb
	leaq	"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"(%rip), %rax
	retq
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
# %bb.0:                                # %bb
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
# %bb.0:                                # %bb
	leaq	"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"(%rip), %rax
	retq
                                        # -- End function
	.def	main.bb23;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.bb23
main.bb23:                              # @main.bb23
.seh_proc main.bb23
# %bb.0:                                # %newFuncRoot
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB18_1
.LBB18_1:                               # %bb23
                                        # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_09ONGFEOHF@2?4Search?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_08OPIAAKIA@11?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	96(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	cmpl	$11, %eax
	je	.LBB18_24
# %bb.2:                                # %bb41
                                        #   in Loop: Header=BB18_1 Depth=1
	movl	68(%rsp), %eax                  # 4-byte Reload
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	subl	$9, %eax
	ja	.LBB18_22
# %bb.25:                               # %bb41
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI18_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB18_3:                               # %bb93
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?Max@@YAPEAUnode@@PEAU1@@Z"
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	%rax, (%rcx)
	cmpq	$0, %rax
	je	.LBB18_5
# %bb.4:                                # %bb100
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB18_6
.LBB18_5:                               # %bb98
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
.LBB18_6:                               # %bb105
                                        #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_23
.LBB18_7:                               # %bb80
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?Min@@YAPEAUnode@@PEAU1@@Z"
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rax, (%rcx)
	cmpq	$0, %rax
	je	.LBB18_9
# %bb.8:                                # %bb87
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB18_10
.LBB18_9:                               # %bb85
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
.LBB18_10:                              # %bb92
                                        #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_23
.LBB18_11:                              # %bb76
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, %edx
	leaq	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB18_23
.LBB18_12:                              # %bb74
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	jmp	.LBB18_23
.LBB18_13:                              # %bb72
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
	jmp	.LBB18_23
.LBB18_14:                              # %bb70
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
	jmp	.LBB18_23
.LBB18_15:                              # %bb64
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	72(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB18_23
.LBB18_16:                              # %bb58
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	72(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB18_23
.LBB18_17:                              # %bb45
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	72(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	"?search@@YAPEAUnode@@PEAU1@H@Z"
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, (%rcx)
	cmpq	$0, %rax
	je	.LBB18_19
# %bb.18:                               # %bb55
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB18_20
.LBB18_19:                              # %bb53
                                        #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB18_20:                              # %bb57
                                        #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_23
.LBB18_21:                              # %bb43
                                        #   in Loop: Header=BB18_1 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	jmp	.LBB18_23
.LBB18_22:                              # %._crit_edge
                                        #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_23
.LBB18_23:                              # %bb106
                                        #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_1
.LBB18_24:                              # %bb40.exitStub
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI18_0:
	.long	.LBB18_21-.LJTI18_0
	.long	.LBB18_17-.LJTI18_0
	.long	.LBB18_16-.LJTI18_0
	.long	.LBB18_15-.LJTI18_0
	.long	.LBB18_14-.LJTI18_0
	.long	.LBB18_13-.LJTI18_0
	.long	.LBB18_12-.LJTI18_0
	.long	.LBB18_11-.LJTI18_0
	.long	.LBB18_7-.LJTI18_0
	.long	.LBB18_3-.LJTI18_0
	.text
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@"
	.globl	"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@" # @"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@"
"??_C@_0BA@FGADCJI@1?4Display?5Tree?6?$AA@":
	.asciz	"1.Display Tree\n"

	.section	.rdata,"dr",discard,"??_C@_09ONGFEOHF@2?4Search?6?$AA@"
	.globl	"??_C@_09ONGFEOHF@2?4Search?6?$AA@" # @"??_C@_09ONGFEOHF@2?4Search?6?$AA@"
"??_C@_09ONGFEOHF@2?4Search?6?$AA@":
	.asciz	"2.Search\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@"
	.globl	"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@" # @"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@"
"??_C@_0BF@EBIDBHDN@3?4Insert?5a?5new?5node?6?$AA@":
	.asciz	"3.Insert a new node\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@"
	.globl	"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@" # @"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@"
"??_C@_0BB@CGAFHCMH@4?4Delete?5a?5node?6?$AA@":
	.asciz	"4.Delete a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@"
	.globl	"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@" # @"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@"
"??_C@_0BG@EOBDIFOI@5?4Preorder?5Traversal?6?$AA@":
	.asciz	"5.Preorder Traversal\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@"
	.globl	"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@" # @"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@"
"??_C@_0BF@BHBFHAFI@6?4Inorder?5Traversal?6?$AA@":
	.asciz	"6.Inorder Traversal\n"

	.section	.rdata,"dr",discard,"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@"
	.globl	"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@" # @"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@"
"??_C@_0BH@KDMMFEOM@7?4Postorder?5Traversal?6?$AA@":
	.asciz	"7.Postorder Traversal\n"

	.section	.rdata,"dr",discard,"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@"
	.globl	"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@" # @"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@"
"??_C@_0BC@DALJHCMC@8?4Height?5of?5tree?6?$AA@":
	.asciz	"8.Height of tree\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@"
	.globl	"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@" # @"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@"
"??_C@_0BE@HNJMDAIM@9?4Find?5Minimum?5key?6?$AA@":
	.asciz	"9.Find Minimum key\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@"
	.globl	"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@" # @"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@"
"??_C@_0BF@MIEIEPKC@10?4Find?5Maximum?5key?6?$AA@":
	.asciz	"10.Find Maximum key\n"

	.section	.rdata,"dr",discard,"??_C@_08OPIAAKIA@11?4Quit?6?$AA@"
	.globl	"??_C@_08OPIAAKIA@11?4Quit?6?$AA@" # @"??_C@_08OPIAAKIA@11?4Quit?6?$AA@"
"??_C@_08OPIAAKIA@11?4Quit?6?$AA@":
	.asciz	"11.Quit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"
	.globl	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@" # @"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"
"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@":
	.asciz	"Enter the key to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"
	.globl	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" # @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"
"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@":
	.asciz	"Key not found\n"

	.section	.rdata,"dr",discard,"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@"
	.globl	"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@" # @"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@"
"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@":
	.asciz	"Key found\n"

	.section	.rdata,"dr",discard,"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"
	.globl	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@" # @"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"
"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@":
	.asciz	"Enter the key to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"
	.globl	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@" # @"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"
"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@":
	.asciz	"Enter the key to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" # @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"
"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@":
	.asciz	"Height of tree is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" # @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@":
	.asciz	"Tree is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@" # @"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"
"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@":
	.asciz	"Minimum key is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@" # @"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"
"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@":
	.asciz	"Maximum key is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"
	.globl	"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@" # @"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"
"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@":
	.asciz	"%d already present in tree\n"

	.section	.rdata,"dr",discard,"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" # @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@":
	.asciz	"%d not found\n"

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
	.globl	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" # @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
"??_C@_04PFOHOKJK@?5?5?5?5?$AA@":
	.asciz	"    "

	.section	.bss,"bw",discard,"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.globl	"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" # @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.p2align	3, 0x0
"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA":
	.quad	0                               # 0x0

	.section	.bss,"bw",discard,"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
	.globl	"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA" # @"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"
	.p2align	3, 0x0
"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA":
	.quad	0                               # 0x0

	.section	.drectve,"yni"
	.ascii	" /FAILIFMISMATCH:\"_CRT_STDIO_ISO_WIDE_SPECIFIERS=0\""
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ge2fsq_w\\opt.s" # Object name
	.p2align	2, 0x0
.Ltmp3:
	.short	.Ltmp5-.Ltmp4                   # Record length
.Ltmp4:
	.short	4412                            # Record kind: S_COMPILE3
	.long	1                               # Flags and language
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
