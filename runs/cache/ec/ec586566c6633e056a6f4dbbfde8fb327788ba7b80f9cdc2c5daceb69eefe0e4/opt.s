	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-tree.c"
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
	movq	64(%rsp), %rdx
	movq	56(%rsp), %r8
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
	movq	$-1, %rdx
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
	movq	64(%rsp), %r8
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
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
	movq	64(%rsp), %r9
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	%rsp, %rax
	movq	%r9, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	$0, 32(%rsp)
	movl	$80, %ecx
	callq	getnode
	movq	%rax, 32(%rsp)
	movl	$81, %ecx
	callq	getnode
	movq	%rax, %rcx
	movq	32(%rsp), %rax
	movq	%rcx, (%rax)
	movl	$82, %ecx
	callq	getnode
	movq	%rax, %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 16(%rax)
	movl	$65, %ecx
	callq	getnode
	movq	%rax, %rcx
	movq	32(%rsp), %rax
	movq	(%rax), %rax
	movq	%rcx, (%rax)
	movl	$66, %ecx
	callq	getnode
	movq	%rax, %rcx
	movq	32(%rsp), %rax
	movq	(%rax), %rax
	movq	%rcx, 16(%rax)
	movl	$88, %ecx
	callq	getnode
	movq	%rax, %rcx
	movq	32(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rcx, (%rax)
	movq	32(%rsp), %rcx
	xorl	%edx, %edx
	callq	display
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rcx
	callq	preorder
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rcx
	callq	inorder
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rcx
	callq	postorder
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rcx
	callq	levelOrder
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rcx
	callq	height
	movl	%eax, %edx
	leaq	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	callq	getchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	getnode;
	.scl	2;
	.type	32;
	.endef
	.globl	getnode                         # -- Begin function getnode
	.p2align	4
getnode:                                # @getnode
.seh_proc getnode
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movb	%cl, 55(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movb	55(%rsp), %cl
	movb	%cl, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, 16(%rax)
	movq	40(%rsp), %rax
	movq	$0, (%rax)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 48(%rsp)                  # 4-byte Spill
.LBB6_1:                                # %tailrecurse
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_4 Depth 2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movl	%ecx, 68(%rsp)
	movq	%rax, 56(%rsp)
	cmpq	$0, %rax
	jne	.LBB6_3
# %bb.2:
	jmp	.LBB6_8
.LBB6_3:                                #   in Loop: Header=BB6_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	68(%rsp), %edx
	addl	$1, %edx
	movq	16(%rax), %rcx
	callq	display
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 52(%rsp)
.LBB6_4:                                #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	52(%rsp), %eax
	cmpl	68(%rsp), %eax
	jge	.LBB6_7
# %bb.5:                                #   in Loop: Header=BB6_4 Depth=2
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.6:                                #   in Loop: Header=BB6_4 Depth=2
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB6_4
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
	movq	56(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_02HAOIJKIC@?$CFc?$AA@"(%rip), %rcx
	callq	printf
	movl	68(%rsp), %eax
	addl	$1, %eax
	movq	56(%rsp), %rcx
	movq	(%rcx), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB6_1
.LBB6_8:
	.seh_startepilogue
	addq	$72, %rsp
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
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	preorder;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	preorder                        # -- Begin function preorder
	.p2align	4
preorder:                               # @preorder
.seh_proc preorder
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
.LBB8_1:                                # %tailrecurse
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)
	cmpq	$0, %rax
	jne	.LBB8_3
# %bb.2:
	jmp	.LBB8_4
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	(%rax), %rcx
	callq	preorder
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB8_1
.LBB8_4:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	inorder;
	.scl	2;
	.type	32;
	.endef
	.globl	inorder                         # -- Begin function inorder
	.p2align	4
inorder:                                # @inorder
.seh_proc inorder
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
.LBB9_1:                                # %tailrecurse
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)
	cmpq	$0, %rax
	jne	.LBB9_3
# %bb.2:
	jmp	.LBB9_4
.LBB9_3:                                #   in Loop: Header=BB9_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	inorder
	movq	48(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB9_1
.LBB9_4:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	postorder;
	.scl	2;
	.type	32;
	.endef
	.globl	postorder                       # -- Begin function postorder
	.p2align	4
postorder:                              # @postorder
.seh_proc postorder
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)
	cmpq	$0, %rcx
	jne	.LBB10_2
# %bb.1:
	jmp	.LBB10_3
.LBB10_2:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	postorder
	movq	48(%rsp), %rax
	movq	16(%rax), %rcx
	callq	postorder
	movq	48(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.LBB10_3:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	levelOrder;
	.scl	2;
	.type	32;
	.endef
	.globl	levelOrder                      # -- Begin function levelOrder
	.p2align	4
levelOrder:                             # @levelOrder
.seh_proc levelOrder
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)
	cmpq	$0, %rcx
	jne	.LBB11_2
# %bb.1:
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB11_10
.LBB11_2:
	movq	56(%rsp), %rcx                  # 8-byte Reload
	callq	insertQueue
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	callq	queueEmpty
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	testb	$1, %al
	jne	.LBB11_4
	jmp	.LBB11_9
.LBB11_4:                               #   in Loop: Header=BB11_3 Depth=1
	callq	deleteQueue
	movq	%rax, 64(%rsp)
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB11_6
# %bb.5:                                #   in Loop: Header=BB11_3 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	callq	insertQueue
.LBB11_6:                               #   in Loop: Header=BB11_3 Depth=1
	movq	64(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB11_8
# %bb.7:                                #   in Loop: Header=BB11_3 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	callq	insertQueue
.LBB11_8:                               #   in Loop: Header=BB11_3 Depth=1
	jmp	.LBB11_3
.LBB11_9:                               # %.loopexit
	jmp	.LBB11_10
.LBB11_10:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	height;
	.scl	2;
	.type	32;
	.endef
	.globl	height                          # -- Begin function height
	.p2align	4
height:                                 # @height
.seh_proc height
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)
	cmpq	$0, %rcx
	jne	.LBB12_2
# %bb.1:
	movl	$0, 68(%rsp)
	jmp	.LBB12_5
.LBB12_2:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	height
	movl	%eax, 52(%rsp)
	movq	56(%rsp), %rax
	movq	16(%rax), %rcx
	callq	height
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 48(%rsp)
	movl	52(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB12_4
# %bb.3:
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB12_5
.LBB12_4:
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 68(%rsp)
.LBB12_5:
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	insertQueue                     # -- Begin function insertQueue
	.p2align	4
insertQueue:                            # @insertQueue
.seh_proc insertQueue
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpl	$99, rear(%rip)
	jne	.LBB13_2
# %bb.1:
	leaq	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB13_5
.LBB13_2:
	cmpl	$-1, front(%rip)
	jne	.LBB13_4
# %bb.3:
	movl	$0, front(%rip)
.LBB13_4:
	movl	rear(%rip), %eax
	movl	%eax, %ecx
	addl	$1, %ecx
	movl	%ecx, rear(%rip)
	movq	32(%rsp), %rcx
	movslq	%eax, %rdx
	shlq	$3, %rdx
	leaq	queue(%rip), %rax
	addq	%rdx, %rax
	movq	%rcx, 8(%rax)
.LBB13_5:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteQueue                     # -- Begin function deleteQueue
	.p2align	4
deleteQueue:                            # @deleteQueue
.seh_proc deleteQueue
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	front(%rip), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	$-1, %eax
	je	.LBB14_2
# %bb.1:
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	rear(%rip), %ecx
	addl	$1, %ecx
	cmpl	%ecx, %eax
	jne	.LBB14_3
.LBB14_2:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movq	$0, 48(%rsp)
	jmp	.LBB14_4
.LBB14_3:
	movl	36(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rcx
	leaq	queue(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 40(%rsp)
	movl	front(%rip), %eax
	addl	$1, %eax
	movl	%eax, front(%rip)
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB14_4:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	queueEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	queueEmpty                      # -- Begin function queueEmpty
	.p2align	4
queueEmpty:                             # @queueEmpty
.seh_proc queueEmpty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movl	front(%rip), %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	cmpl	$-1, %eax
	je	.LBB15_2
# %bb.1:
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	rear(%rip), %ecx
	addl	$1, %ecx
	cmpl	%ecx, %eax
	jne	.LBB15_3
.LBB15_2:
	movl	$1, 4(%rsp)
	jmp	.LBB15_4
.LBB15_3:
	movl	$0, 4(%rsp)
.LBB15_4:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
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
	movq	64(%rsp), %rdx
	movq	56(%rsp), %r9
	movq	48(%rsp), %r8
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	movq	$-1, %rdx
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
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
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
	jge	.LBB17_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB17_3
.LBB17_2:
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB17_3
.LBB17_3:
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
	leaq	__unnamed_1(%rip), %rax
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.data
	.globl	front                           # @front
	.p2align	2, 0x0
front:
	.long	4294967295                      # 0xffffffff

	.globl	rear                            # @rear
	.p2align	2, 0x0
rear:
	.long	4294967295                      # 0xffffffff

	.section	.rdata,"dr",discard,"??_C@_02PHMGELLB@?6?6?$AA@"
	.globl	"??_C@_02PHMGELLB@?6?6?$AA@"    # @"??_C@_02PHMGELLB@?6?6?$AA@"
"??_C@_02PHMGELLB@?6?6?$AA@":
	.asciz	"\n\n"

	.section	.rdata,"dr",discard,"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@"
	.globl	"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@" # @"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@"
"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@":
	.asciz	"Preorder : "

	.section	.rdata,"dr",discard,"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@"
	.globl	"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@" # @"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@"
"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@":
	.asciz	"Inorder : "

	.section	.rdata,"dr",discard,"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@"
	.globl	"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@" # @"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@"
"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@":
	.asciz	"Postorder : "

	.section	.rdata,"dr",discard,"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@"
	.globl	"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@" # @"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@"
"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@":
	.asciz	"Level order : "

	.section	.rdata,"dr",discard,"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@" # @"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"
"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@":
	.asciz	"Height of tree is %d\n"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
	.globl	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" # @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
"??_C@_04PFOHOKJK@?5?5?5?5?$AA@":
	.asciz	"    "

	.section	.rdata,"dr",discard,"??_C@_02HAOIJKIC@?$CFc?$AA@"
	.globl	"??_C@_02HAOIJKIC@?$CFc?$AA@"   # @"??_C@_02HAOIJKIC@?$CFc?$AA@"
"??_C@_02HAOIJKIC@?$CFc?$AA@":
	.asciz	"%c"

	.section	.rdata,"dr",discard,"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"
	.globl	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@" # @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"
"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@":
	.asciz	"%c  "

	.section	.rdata,"dr",discard,"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@" # @"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"
"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@":
	.asciz	"Tree is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"
	.globl	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@" # @"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"
"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@":
	.asciz	"Queue Overflow\n"

	.bss
	.globl	queue                           # @queue
	.p2align	4, 0x0
queue:
	.zero	800

	.section	.rdata,"dr",discard,"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@" # @"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"
"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@":
	.asciz	"Queue Underflow\n"

	.lcomm	__unnamed_1,8,8                 # @0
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_mdt_zknm\\opt.s" # Object name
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
