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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	$24, %ecx
	callq	malloc
	movq	%rax, %rsi
	movb	$80, 8(%rax)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, %rdi
	movb	$81, 8(%rax)
	movq	%rax, (%rsi)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, %rbx
	movb	$82, 8(%rax)
	movq	$0, 16(%rax)
	movq	%rax, 16(%rsi)
	movl	$24, %ecx
	callq	malloc
	movb	$65, 8(%rax)
	movq	$0, 16(%rax)
	movq	$0, (%rax)
	movq	%rax, (%rdi)
	movl	$24, %ecx
	callq	malloc
	movb	$66, 8(%rax)
	movq	$0, 16(%rax)
	movq	$0, (%rax)
	movq	%rax, 16(%rdi)
	movl	$24, %ecx
	callq	malloc
	movb	$88, 8(%rax)
	movq	$0, 16(%rax)
	movq	$0, (%rax)
	movq	%rax, (%rbx)
	movq	%rsi, %rcx
	xorl	%edx, %edx
	callq	display
	leaq	.Lstr.4(%rip), %rdi
	movq	%rdi, %rcx
	callq	puts
	leaq	"??_C@_0M@PMOGDBGI@Preorder?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	callq	preorder
	movq	%rdi, %rcx
	callq	puts
	leaq	"??_C@_0L@CDGECLEI@Inorder?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	callq	inorder
	movq	%rdi, %rcx
	callq	puts
	leaq	"??_C@_0N@OOJCBKJH@Postorder?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	callq	postorder
	movq	%rdi, %rcx
	callq	puts
	leaq	"??_C@_0P@MFBIAGFJ@Level?5order?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rcx
	callq	levelOrder
	movq	%rdi, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	height
	leaq	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
	callq	getchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%ecx, %ebx
	movl	$24, %ecx
	callq	malloc
	movb	%bl, 8(%rax)
	movq	$0, 16(%rax)
	movq	$0, (%rax)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB2_5
# %bb.1:                                # %.preheader1
	movl	%edx, %ebx
	movq	%rcx, %rsi
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rdi
	jmp	.LBB2_2
	.p2align	4
.LBB2_4:                                #   in Loop: Header=BB2_2 Depth=1
	movsbl	8(%rsi), %ecx
	callq	putchar
	movq	(%rsi), %rsi
	movl	%ebp, %ebx
	testq	%rsi, %rsi
	je	.LBB2_5
.LBB2_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_3 Depth 2
	leal	1(%rbx), %ebp
	movq	16(%rsi), %rcx
	movl	%ebp, %edx
	callq	display
	movl	$10, %ecx
	callq	putchar
	testl	%ebx, %ebx
	jle	.LBB2_4
	.p2align	4
.LBB2_3:                                #   Parent Loop BB2_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdi, %rcx
	callq	printf
	decl	%ebx
	jne	.LBB2_3
	jmp	.LBB2_4
.LBB2_5:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB4_3
# %bb.1:                                # %.preheader
	movq	%rcx, %rsi
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movsbl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	(%rsi), %rcx
	callq	preorder
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB4_2
.LBB4_3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB5_3
# %bb.1:                                # %.preheader
	movq	%rcx, %rsi
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB5_2:                                # =>This Inner Loop Header: Depth=1
	movq	(%rsi), %rcx
	callq	inorder
	movsbl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB5_2
.LBB5_3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB6_2
# %bb.1:
	movq	(%rcx), %rax
	movq	%rcx, %rsi
	movq	%rax, %rcx
	callq	postorder
	movq	16(%rsi), %rcx
	callq	postorder
	movsbl	8(%rsi), %edx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rcx
	callq	printf
.LBB6_2:
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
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
	testq	%rcx, %rcx
	je	.LBB7_24
# %bb.1:
	movslq	rear(%rip), %rax
	cmpq	$99, %rax
	jne	.LBB7_3
# %bb.2:
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movl	front(%rip), %edx
	movl	rear(%rip), %r8d
	cmpl	$-1, %edx
	jne	.LBB7_7
	jmp	.LBB7_23
.LBB7_24:
	leaq	.Lstr.5(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB7_3:
	movl	front(%rip), %edx
	cmpl	$-1, %edx
	jne	.LBB7_5
# %bb.4:
	movl	$0, front(%rip)
	xorl	%edx, %edx
.LBB7_5:
	leaq	1(%rax), %r8
	movl	%r8d, rear(%rip)
	leaq	queue(%rip), %r9
	movq	%rcx, 8(%r9,%rax,8)
	cmpl	$-1, %edx
	je	.LBB7_23
.LBB7_7:
	incl	%r8d
	cmpl	%r8d, %edx
	je	.LBB7_23
# %bb.8:                                # %.preheader
	leaq	queue(%rip), %rbx
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rsi
	leaq	.Lstr.6(%rip), %rdi
	.p2align	4
.LBB7_9:                                # =>This Inner Loop Header: Depth=1
	movslq	%edx, %rax
	movq	(%rbx,%rax,8), %r14
	incl	%eax
	movl	%eax, front(%rip)
	movsbl	8(%r14), %edx
	movq	%rsi, %rcx
	callq	printf
	movq	(%r14), %rcx
	movl	rear(%rip), %eax
	testq	%rcx, %rcx
	je	.LBB7_15
# %bb.10:                               #   in Loop: Header=BB7_9 Depth=1
	cmpl	$99, %eax
	jne	.LBB7_12
# %bb.11:                               #   in Loop: Header=BB7_9 Depth=1
	movq	%rdi, %rcx
	callq	puts
	movl	rear(%rip), %eax
.LBB7_15:                               #   in Loop: Header=BB7_9 Depth=1
	movq	16(%r14), %rcx
	testq	%rcx, %rcx
	jne	.LBB7_16
	jmp	.LBB7_21
	.p2align	4
.LBB7_12:                               #   in Loop: Header=BB7_9 Depth=1
	cmpl	$-1, front(%rip)
	jne	.LBB7_14
# %bb.13:                               #   in Loop: Header=BB7_9 Depth=1
	movl	$0, front(%rip)
.LBB7_14:                               #   in Loop: Header=BB7_9 Depth=1
	movslq	%eax, %rdx
	leaq	1(%rdx), %rax
	movl	%eax, rear(%rip)
	movq	%rcx, 8(%rbx,%rdx,8)
	movq	16(%r14), %rcx
	testq	%rcx, %rcx
	je	.LBB7_21
.LBB7_16:                               #   in Loop: Header=BB7_9 Depth=1
	cmpl	$99, %eax
	jne	.LBB7_18
# %bb.17:                               #   in Loop: Header=BB7_9 Depth=1
	movq	%rdi, %rcx
	callq	puts
	movl	rear(%rip), %eax
.LBB7_21:                               #   in Loop: Header=BB7_9 Depth=1
	movl	front(%rip), %edx
	cmpl	$-1, %edx
	jne	.LBB7_22
	jmp	.LBB7_23
	.p2align	4
.LBB7_18:                               #   in Loop: Header=BB7_9 Depth=1
	cmpl	$-1, front(%rip)
	jne	.LBB7_20
# %bb.19:                               #   in Loop: Header=BB7_9 Depth=1
	movl	$0, front(%rip)
.LBB7_20:                               #   in Loop: Header=BB7_9 Depth=1
	movslq	%eax, %rdx
	incl	%eax
	movl	%eax, rear(%rip)
	movq	%rcx, 8(%rbx,%rdx,8)
                                        # kill: def $eax killed $eax def $rax
	movl	front(%rip), %edx
	cmpl	$-1, %edx
	je	.LBB7_23
.LBB7_22:                               #   in Loop: Header=BB7_9 Depth=1
	incl	%eax
	cmpl	%eax, %edx
	jne	.LBB7_9
.LBB7_23:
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
	.def	height;
	.scl	2;
	.type	32;
	.endef
	.globl	height                          # -- Begin function height
	.p2align	4
height:                                 # @height
.seh_proc height
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB8_3
# %bb.1:
	movq	(%rcx), %rax
	movq	%rcx, %rdi
	movq	%rax, %rcx
	callq	height
	movl	%eax, %esi
	movq	16(%rdi), %rcx
	callq	height
	movl	%eax, %ecx
	cmpl	%eax, %esi
	jbe	.LBB8_5
# %bb.2:
	movl	%esi, %eax
	incl	%eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB8_3:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB8_5:
	incl	%ecx
	movl	%ecx, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
# %bb.0:
	movslq	rear(%rip), %rax
	cmpq	$99, %rax
	jne	.LBB9_1
# %bb.4:
	leaq	.Lstr.6(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB9_1:
	cmpl	$-1, front(%rip)
	jne	.LBB9_3
# %bb.2:
	movl	$0, front(%rip)
.LBB9_3:
	leaq	1(%rax), %rdx
	movl	%edx, rear(%rip)
	leaq	queue(%rip), %rdx
	movq	%rcx, 8(%rdx,%rax,8)
	retq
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	front(%rip), %rcx
	cmpq	$-1, %rcx
	je	.LBB10_2
# %bb.1:
	movl	rear(%rip), %eax
	incl	%eax
	cmpl	%eax, %ecx
	jne	.LBB10_3
.LBB10_2:
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB10_3:
	leaq	queue(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	incl	%ecx
	movl	%ecx, front(%rip)
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:
	movl	front(%rip), %eax
	cmpl	$-1, %eax
	sete	%cl
	movl	rear(%rip), %edx
	incl	%edx
	cmpl	%edx, %eax
	sete	%al
	orb	%cl, %al
	movzbl	%al, %eax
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
	.data
	.globl	front                           # @front
	.p2align	2, 0x0
front:
	.long	4294967295                      # 0xffffffff

	.globl	rear                            # @rear
	.p2align	2, 0x0
rear:
	.long	4294967295                      # 0xffffffff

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

	.section	.rdata,"dr",discard,"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
	.globl	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" # @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
"??_C@_04PFOHOKJK@?5?5?5?5?$AA@":
	.asciz	"    "

	.section	.rdata,"dr",discard,"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"
	.globl	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@" # @"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"
"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@":
	.asciz	"%c  "

	.bss
	.globl	queue                           # @queue
	.p2align	4, 0x0
queue:
	.zero	800

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr.4:                                # @str.4
	.asciz	"\n"

.Lstr.5:                                # @str.5
	.asciz	"Tree is empty"

.Lstr.6:                                # @str.6
	.asciz	"Queue Overflow"

.Lstr.7:                                # @str.7
	.asciz	"Queue Underflow"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_q9ifwbtj\\base.s" # Object name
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
