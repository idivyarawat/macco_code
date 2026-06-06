	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-tree.c"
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
	movq	40(%rsp), %rax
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB2_2
# %bb.1:
	jmp	.LBB2_7
.LBB2_2:
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	display
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 36(%rsp)
.LBB2_3:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jge	.LBB2_6
# %bb.4:                                #   in Loop: Header=BB2_3 Depth=1
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                #   in Loop: Header=BB2_3 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB2_3
.LBB2_6:
	movq	40(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_02HAOIJKIC@?$CFc?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	display
.LBB2_7:
	nop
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB4_2
# %bb.1:
	jmp	.LBB4_3
.LBB4_2:
	movq	32(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	preorder
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	preorder
.LBB4_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB5_2
# %bb.1:
	jmp	.LBB5_3
.LBB5_2:
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	inorder
	movq	32(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	inorder
.LBB5_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB6_2
# %bb.1:
	jmp	.LBB6_3
.LBB6_2:
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	postorder
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	postorder
	movq	32(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
.LBB6_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_12
.LBB7_2:
	movq	32(%rsp), %rcx
	callq	insertQueue
.LBB7_3:                                # =>This Inner Loop Header: Depth=1
	callq	queueEmpty
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	testb	$1, %al
	jne	.LBB7_5
# %bb.4:                                # %._crit_edge
	jmp	.LBB7_12
.LBB7_5:                                #   in Loop: Header=BB7_3 Depth=1
	callq	deleteQueue
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rax
	movsbl	8(%rax), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	cmpq	$0, (%rax)
	jne	.LBB7_7
# %bb.6:                                # %._crit_edge1
                                        #   in Loop: Header=BB7_3 Depth=1
	jmp	.LBB7_8
.LBB7_7:                                #   in Loop: Header=BB7_3 Depth=1
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	insertQueue
.LBB7_8:                                #   in Loop: Header=BB7_3 Depth=1
	movq	32(%rsp), %rax
	cmpq	$0, 16(%rax)
	jne	.LBB7_10
# %bb.9:                                # %._crit_edge2
                                        #   in Loop: Header=BB7_3 Depth=1
	jmp	.LBB7_11
.LBB7_10:                               #   in Loop: Header=BB7_3 Depth=1
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	insertQueue
.LBB7_11:                               #   in Loop: Header=BB7_3 Depth=1
	jmp	.LBB7_3
.LBB7_12:
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB8_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB8_5
.LBB8_2:
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	height
	movl	%eax, 36(%rsp)
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	height
	movl	%eax, 32(%rsp)
	movl	36(%rsp), %eax
	cmpl	32(%rsp), %eax
	jle	.LBB8_4
# %bb.3:
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB8_5
.LBB8_4:
	movl	32(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
.LBB8_5:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	jne	.LBB9_2
# %bb.1:
	leaq	"??_C@_0BA@JMOJLNMK@Queue?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB9_6
.LBB9_2:
	cmpl	$-1, front(%rip)
	je	.LBB9_4
# %bb.3:                                # %._crit_edge
	jmp	.LBB9_5
.LBB9_4:
	movl	$0, front(%rip)
.LBB9_5:
	movl	rear(%rip), %eax
	addl	$1, %eax
	movl	%eax, rear(%rip)
	movq	32(%rsp), %rdx
	movslq	rear(%rip), %rcx
	leaq	queue(%rip), %rax
	movq	%rdx, (%rax,%rcx,8)
.LBB9_6:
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
	cmpl	$-1, front(%rip)
	jne	.LBB10_2
# %bb.1:                                # %._crit_edge
	jmp	.LBB10_4
.LBB10_2:
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	addl	$1, %ecx
	cmpl	%ecx, %eax
	jne	.LBB10_5
# %bb.3:                                # %._crit_edge1
	jmp	.LBB10_4
.LBB10_4:
	leaq	"??_C@_0BB@CEMJDOKD@Queue?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movq	$0, 48(%rsp)
	jmp	.LBB10_6
.LBB10_5:
	movslq	front(%rip), %rcx
	leaq	queue(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 40(%rsp)
	movl	front(%rip), %eax
	addl	$1, %eax
	movl	%eax, front(%rip)
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB10_6:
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
	cmpl	$-1, front(%rip)
	jne	.LBB11_2
# %bb.1:                                # %._crit_edge
	jmp	.LBB11_4
.LBB11_2:
	movl	front(%rip), %eax
	movl	rear(%rip), %ecx
	addl	$1, %ecx
	cmpl	%ecx, %eax
	jne	.LBB11_5
# %bb.3:                                # %._crit_edge1
	jmp	.LBB11_4
.LBB11_4:
	movl	$1, 4(%rsp)
	jmp	.LBB11_6
.LBB11_5:
	movl	$0, 4(%rsp)
.LBB11_6:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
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

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_q3g04ff7\\opt.s" # Object name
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
