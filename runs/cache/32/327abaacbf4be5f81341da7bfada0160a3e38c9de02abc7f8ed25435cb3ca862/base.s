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
	movb	$80, %cl
	callq	getnode
	movq	%rax, %rsi
	movb	$81, %cl
	callq	getnode
	movq	%rax, %rdi
	movq	%rax, (%rsi)
	movb	$82, %cl
	callq	getnode
	movq	%rax, %rbx
	movq	%rax, 16(%rsi)
	movb	$65, %cl
	callq	getnode
	movq	%rax, (%rdi)
	movb	$66, %cl
	callq	getnode
	movq	%rax, 16(%rdi)
	movb	$88, %cl
	callq	getnode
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
	andq	$0, 16(%rax)
	andq	$0, (%rax)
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
	movl	%edx, %esi
	movq	%rcx, %rdi
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rbx
.LBB2_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_3 Depth 2
	testl	%esi, %esi
	movl	$0, %ebp
	cmovgl	%esi, %ebp
	testq	%rdi, %rdi
	je	.LBB2_6
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	incl	%esi
	movq	16(%rdi), %rcx
	movl	%esi, %edx
	callq	display
	movl	$10, %ecx
	callq	putchar
.LBB2_3:                                #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	subl	$1, %ebp
	jb	.LBB2_5
# %bb.4:                                #   in Loop: Header=BB2_3 Depth=2
	movq	%rbx, %rcx
	callq	printf
	jmp	.LBB2_3
.LBB2_5:                                #   in Loop: Header=BB2_1 Depth=1
	movsbl	8(%rdi), %ecx
	callq	putchar
	movq	(%rdi), %rdi
	jmp	.LBB2_1
.LBB2_6:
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
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	movq	%rcx, %rsi
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rdi
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	testq	%rsi, %rsi
	je	.LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movsbl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	(%rsi), %rcx
	callq	preorder
	movq	16(%rsi), %rsi
	jmp	.LBB4_1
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
	movq	%rcx, %rsi
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rdi
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	testq	%rsi, %rsi
	je	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movq	(%rsi), %rcx
	callq	inorder
	movsbl	8(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	16(%rsi), %rsi
	jmp	.LBB5_1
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
	movq	%rcx, %rsi
	movq	(%rcx), %rcx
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
levelOrder:                             # @levelOrder
.seh_proc levelOrder
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB7_8
# %bb.1:
	leaq	"??_C@_04LEKGJCDJ@?$CFc?5?5?$AA@"(%rip), %rsi
.LBB7_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_3 Depth 2
	callq	insertQueue
.LBB7_3:                                #   Parent Loop BB7_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	callq	queueEmpty
	testl	%eax, %eax
	jne	.LBB7_7
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=2
	callq	deleteQueue
	movq	%rax, %rdi
	movsbl	8(%rax), %edx
	movq	%rsi, %rcx
	callq	printf
	movq	(%rdi), %rcx
	testq	%rcx, %rcx
	je	.LBB7_6
# %bb.5:                                #   in Loop: Header=BB7_3 Depth=2
	callq	insertQueue
.LBB7_6:                                #   in Loop: Header=BB7_3 Depth=2
	movq	16(%rdi), %rcx
	testq	%rcx, %rcx
	jne	.LBB7_2
	jmp	.LBB7_3
.LBB7_7:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB7_8:
	leaq	.Lstr.5(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	height;
	.scl	2;
	.type	32;
	.endef
	.globl	height                          # -- Begin function height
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
	je	.LBB8_1
# %bb.2:
	movq	%rcx, %rdi
	movq	(%rcx), %rcx
	callq	height
	movl	%eax, %esi
	movq	16(%rdi), %rcx
	callq	height
	cmpl	%eax, %esi
	jbe	.LBB8_4
# %bb.3:
	incl	%esi
	jmp	.LBB8_5
.LBB8_1:
	xorl	%esi, %esi
	jmp	.LBB8_5
.LBB8_4:
	incl	%eax
	movl	%eax, %esi
.LBB8_5:
	movl	%esi, %eax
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
	andl	$0, front(%rip)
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
	jmp	.LBB10_4
.LBB10_3:
	leaq	queue(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	incl	%ecx
	movl	%ecx, front(%rip)
.LBB10_4:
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
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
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
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfprintf
	nop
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
	.byte	0                               # Object name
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
	.addrsig
	.addrsig_sym __local_stdio_printf_options._OptionsStorage
