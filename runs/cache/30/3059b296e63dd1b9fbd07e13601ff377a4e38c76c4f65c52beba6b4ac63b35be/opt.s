	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-tree-sort.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.Lfunc_begin0:
.seh_proc main
# %bb.0:                                # %bb
	subq	$472, %rsp                      # imm = 0x1D8
	.seh_stackalloc 472
	.seh_endprologue
	movl	$0, 468(%rsp)
	movq	$0, 456(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	$0, 40(%rsp)
.LBB0_1:                                # %bb9
                                        # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %ecx
	movb	$1, %al
	cmpl	44(%rsp), %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jge	.LBB0_3
# %bb.2:                                # %bb13
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %edx
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	40(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 39(%rsp)                   # 1-byte Spill
.LBB0_3:                                # %Flow2
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_4
	jmp	.LBB0_1
.LBB0_4:                                # %bb24
	movl	$0, 40(%rsp)
.LBB0_5:                                # %bb25
                                        # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %ecx
	movb	$1, %al
	cmpl	44(%rsp), %ecx
	movb	%al, 38(%rsp)                   # 1-byte Spill
	jge	.LBB0_7
# %bb.6:                                # %bb29
                                        #   in Loop: Header=BB0_5 Depth=1
	movslq	40(%rsp), %rax
	movl	48(%rsp,%rax,4), %edx
	movq	456(%rsp), %rcx
	callq	insertNode
	movq	%rax, 456(%rsp)
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 38(%rsp)                   # 1-byte Spill
.LBB0_7:                                # %Flow1
                                        #   in Loop: Header=BB0_5 Depth=1
	movb	38(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_8
	jmp	.LBB0_5
.LBB0_8:                                # %bb39
	movq	456(%rsp), %rcx
	leaq	48(%rsp), %rdx
	callq	inorder
	leaq	"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 40(%rsp)
.LBB0_9:                                # %bb42
                                        # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %ecx
	movb	$1, %al
	cmpl	44(%rsp), %ecx
	movb	%al, 37(%rsp)                   # 1-byte Spill
	jge	.LBB0_11
# %bb.10:                               # %bb46
                                        #   in Loop: Header=BB0_9 Depth=1
	movslq	40(%rsp), %rax
	movl	48(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 37(%rsp)                   # 1-byte Spill
.LBB0_11:                               # %Flow
                                        #   in Loop: Header=BB0_9 Depth=1
	movb	37(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_12
	jmp	.LBB0_9
.LBB0_12:                               # %bb55
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movq	456(%rsp), %rcx
	callq	Destroy
	movq	%rax, 456(%rsp)
	movl	468(%rsp), %eax
	.seh_startepilogue
	addq	$472, %rsp                      # imm = 0x1D8
	.seh_endepilogue
	retq
.Lfunc_end0:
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
.Lfunc_begin1:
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
.Lfunc_end1:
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
.Lfunc_begin2:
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
.Lfunc_end2:
	.seh_endproc
                                        # -- End function
	.def	insertNode;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertNode                      # -- Begin function insertNode
	.p2align	4
insertNode:                             # @insertNode
.Lfunc_begin3:
.seh_proc insertNode
# %bb.0:                                # %bb
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 84(%rsp)
	movq	%rcx, 72(%rsp)
	movq	72(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	$0, 56(%rsp)
.LBB3_1:                                # %bb10
                                        # =>This Inner Loop Header: Depth=1
	movb	$1, %al
	cmpq	$0, 48(%rsp)
	movb	%al, 47(%rsp)                   # 1-byte Spill
	je	.LBB3_6
# %bb.2:                                # %bb13
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	48(%rsp), %rax
	movq	%rax, 56(%rsp)
	movl	84(%rsp), %ecx
	movq	48(%rsp), %rdx
	movb	$1, %al
	cmpl	8(%rdx), %ecx
	movb	%al, 46(%rsp)                   # 1-byte Spill
	jge	.LBB3_5
.LBB3_3:                                # %Flow2
                                        #   in Loop: Header=BB3_1 Depth=1
	movb	46(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_4
	jmp	.LBB3_7
.LBB3_4:                                # %bb21
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	48(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB3_7
.LBB3_5:                                # %bb24
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 46(%rsp)                   # 1-byte Spill
	jmp	.LBB3_3
.LBB3_6:                                # %Flow3
                                        #   in Loop: Header=BB3_1 Depth=1
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_8
	jmp	.LBB3_1
.LBB3_7:                                # %bb29
                                        #   in Loop: Header=BB3_1 Depth=1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jmp	.LBB3_6
.LBB3_8:                                # %bb30
	movl	84(%rsp), %ecx
	callq	getnode
	movq	%rax, 64(%rsp)
	movb	$1, %al
	cmpq	$0, 56(%rsp)
	movb	%al, 45(%rsp)                   # 1-byte Spill
	jne	.LBB3_10
	jmp	.LBB3_14
.LBB3_9:                                # %bb35
	movq	64(%rsp), %rax
	movq	%rax, 72(%rsp)
	jmp	.LBB3_16
.LBB3_10:                               # %bb37
	movl	84(%rsp), %ecx
	movq	56(%rsp), %rdx
	movb	$1, %al
	cmpl	8(%rdx), %ecx
	movb	%al, 44(%rsp)                   # 1-byte Spill
	jge	.LBB3_13
.LBB3_11:                               # %Flow
	movb	44(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_12
	jmp	.LBB3_15
.LBB3_12:                               # %bb44
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB3_15
.LBB3_13:                               # %bb47
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 16(%rax)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 44(%rsp)                   # 1-byte Spill
	jmp	.LBB3_11
.LBB3_14:                               # %Flow1
	movb	45(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_9
	jmp	.LBB3_16
.LBB3_15:                               # %bb52
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 45(%rsp)                   # 1-byte Spill
	jmp	.LBB3_14
.LBB3_16:                               # %bb53
	movq	72(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
	.seh_endproc
                                        # -- End function
	.def	inorder;
	.scl	2;
	.type	32;
	.endef
	.globl	inorder                         # -- Begin function inorder
	.p2align	4
inorder:                                # @inorder
.Lfunc_begin4:
.seh_proc inorder
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movb	$1, %al
	cmpq	$0, 56(%rsp)
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB4_2
	jmp	.LBB4_3
.LBB4_1:                                # %bb12
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_18
.LBB4_2:                                # %bb14
	callq	initializeStack
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
	movl	$0, 44(%rsp)
	jmp	.LBB4_4
.LBB4_3:                                # %Flow5
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_1
	jmp	.LBB4_18
.LBB4_4:                                # %bb17
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_5 Depth 2
                                        #     Child Loop BB4_9 Depth 2
	jmp	.LBB4_5
.LBB4_5:                                # %bb18
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	48(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, (%rcx)
	movb	%al, 42(%rsp)                   # 1-byte Spill
	je	.LBB4_7
# %bb.6:                                # %bb22
                                        #   in Loop: Header=BB4_5 Depth=2
	movq	48(%rsp), %rcx
	callq	push
	movq	48(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
.LBB4_7:                                # %Flow
                                        #   in Loop: Header=BB4_5 Depth=2
	movb	42(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_8
	jmp	.LBB4_5
.LBB4_8:                                # %bb27
                                        #   in Loop: Header=BB4_4 Depth=1
	jmp	.LBB4_9
.LBB4_9:                                # %bb28
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	48(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 16(%rcx)
	movb	%al, %cl
	movb	%cl, 40(%rsp)                   # 1-byte Spill
	movb	%al, 41(%rsp)                   # 1-byte Spill
	jne	.LBB4_13
# %bb.10:                               # %bb33
                                        #   in Loop: Header=BB4_9 Depth=2
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	movq	64(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	callq	empty
	movl	%eax, %ecx
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB4_14
	jmp	.LBB4_15
.LBB4_11:                               # %Flow4
                                        #   in Loop: Header=BB4_4 Depth=1
	movb	38(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_12
	jmp	.LBB4_4
.LBB4_12:                               # %bb45
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB4_3
.LBB4_13:                               # %Flow1
                                        #   in Loop: Header=BB4_9 Depth=2
	movb	40(%rsp), %cl                   # 1-byte Reload
	movb	41(%rsp), %al                   # 1-byte Reload
	testb	$1, %cl
	movb	%al, 37(%rsp)                   # 1-byte Spill
	jne	.LBB4_16
	jmp	.LBB4_9
.LBB4_14:                               # %bb48
                                        #   in Loop: Header=BB4_9 Depth=2
	callq	pop
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 39(%rsp)                   # 1-byte Spill
.LBB4_15:                               # %Flow2
                                        #   in Loop: Header=BB4_9 Depth=2
	movb	39(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%cl, 40(%rsp)                   # 1-byte Spill
	movb	%al, 41(%rsp)                   # 1-byte Spill
	jmp	.LBB4_13
.LBB4_16:                               # %Flow3
                                        #   in Loop: Header=BB4_4 Depth=1
	movb	37(%rsp), %cl                   # 1-byte Reload
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 38(%rsp)                   # 1-byte Spill
	jne	.LBB4_17
	jmp	.LBB4_11
.LBB4_17:                               # %bb51
                                        #   in Loop: Header=BB4_4 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	movq	64(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 38(%rsp)                   # 1-byte Spill
	jmp	.LBB4_11
.LBB4_18:                               # %bb63
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	Destroy;
	.scl	2;
	.type	32;
	.endef
	.globl	Destroy                         # -- Begin function Destroy
	.p2align	4
Destroy:                                # @Destroy
.Lfunc_begin5:
.seh_proc Destroy
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	je	.LBB5_2
# %bb.1:                                # %bb3
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	Destroy
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	Destroy
	movq	32(%rsp), %rcx
	callq	free
.LBB5_2:                                # %bb12
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
	.seh_endproc
                                        # -- End function
	.def	getnode;
	.scl	2;
	.type	32;
	.endef
	.globl	getnode                         # -- Begin function getnode
	.p2align	4
getnode:                                # @getnode
.Lfunc_begin6:
.seh_proc getnode
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 52(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	52(%rsp), %ecx
	movq	40(%rsp), %rax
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
.Lfunc_end6:
	.seh_endproc
                                        # -- End function
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
.Lfunc_begin7:
.seh_proc push
# %bb.0:                                # %bb
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movb	$1, %al
	cmpl	$99, top(%rip)
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB7_3
.LBB7_1:                                # %Flow
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB7_2
	jmp	.LBB7_4
.LBB7_2:                                # %bb4
	leaq	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_4
.LBB7_3:                                # %bb6
	movq	48(%rsp), %rdx
	movl	top(%rip), %eax
	addl	$1, %eax
	movl	%eax, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movq	%rdx, (%rax,%rcx,8)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jmp	.LBB7_1
.LBB7_4:                                # %bb12
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	initializeStack;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeStack                 # -- Begin function initializeStack
	.p2align	4
initializeStack:                        # @initializeStack
.Lfunc_begin8:
# %bb.0:                                # %bb
	movl	$-1, top(%rip)
	retq
.Lfunc_end8:
                                        # -- End function
	.def	pop;
	.scl	2;
	.type	32;
	.endef
	.globl	pop                             # -- Begin function pop
	.p2align	4
pop:                                    # @pop
.Lfunc_begin9:
.seh_proc pop
# %bb.0:                                # %bb
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	cmpl	$-1, top(%rip)
	jne	.LBB9_2
# %bb.1:                                # %bb3
	leaq	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB9_2:                                # %bb5
	movl	top(%rip), %eax
	movl	%eax, %ecx
	addl	$-1, %ecx
	movl	%ecx, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	empty;
	.scl	2;
	.type	32;
	.endef
	.globl	empty                           # -- Begin function empty
	.p2align	4
empty:                                  # @empty
.Lfunc_begin10:
.seh_proc empty
# %bb.0:                                # %bb
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movb	$1, %al
	cmpl	$-1, top(%rip)
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jne	.LBB10_3
.LBB10_1:                               # %Flow
	movb	3(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_2
	jmp	.LBB10_4
.LBB10_2:                               # %bb4
	movl	$1, 4(%rsp)
	jmp	.LBB10_4
.LBB10_3:                               # %bb5
	movl	$0, 4(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jmp	.LBB10_1
.LBB10_4:                               # %bb6
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
.Lfunc_end10:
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
.Lfunc_begin11:
# %bb.0:                                # %bb
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end11:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin12:
.seh_proc _vfprintf_l
# %bb.0:                                # %bb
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
.Lfunc_end12:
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
.Lfunc_begin13:
.seh_proc _vfscanf_l
# %bb.0:                                # %bb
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
.Lfunc_end13:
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
.Lfunc_begin14:
# %bb.0:                                # %bb
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end14:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter the number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@"
	.globl	"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@" # @"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@"
"??_C@_0BD@CCNDIKDI@?6Sorted?5list?5is?5?3?6?$AA@":
	.asciz	"\nSorted list is :\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" # @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@":
	.asciz	"Tree is empty\n"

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
	.zero	800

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_pdmwhbud\\opt.s" # Object name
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
