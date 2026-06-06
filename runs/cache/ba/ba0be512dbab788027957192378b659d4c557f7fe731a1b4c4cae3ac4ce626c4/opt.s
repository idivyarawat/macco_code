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
.seh_proc main
# %bb.0:
	subq	$536, %rsp                      # imm = 0x218
	.seh_stackalloc 536
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	124(%rsp), %rcx
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movl	124(%rsp), %ecx
	movslq	%ecx, %r8
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	cmpq	%r8, %rdx
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jge	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movl	%eax, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	72(%rsp), %rdx                  # 8-byte Reload
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	leaq	128(%rsp), %rcx
	shlq	$2, %rdx
	addq	%rdx, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB0_1
.LBB0_3:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movslq	%ecx, %rcx
	cmpq	%rcx, %rax
	jge	.LBB0_5
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	128(%rsp,%rax,4), %edx
	callq	insertNode
	movq	56(%rsp), %rcx                  # 8-byte Reload
	addq	$1, %rcx
	movl	124(%rsp), %edx
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB0_3
.LBB0_5:
	movq	48(%rsp), %rcx                  # 8-byte Reload
	leaq	128(%rsp), %rdx
	callq	inorder
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movslq	124(%rsp), %rcx
	cmpq	%rcx, %rax
	jge	.LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	128(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_6
.LBB0_8:
	movl	$10, %ecx
	callq	putchar
	movq	48(%rsp), %rcx                  # 8-byte Reload
	callq	Destroy
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$536, %rsp                      # imm = 0x218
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
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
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
.seh_proc insertNode
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB3_1
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	76(%rsp), %r8d                  # 4-byte Reload
	movl	$16, %eax
	xorl	%edx, %edx
                                        # kill: def $rdx killed $edx
	cmpl	8(%rcx), %r8d
	cmovlq	%rdx, %rax
	movq	(%rcx,%rax), %rax
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB3_1
.LBB3_3:
	movl	76(%rsp), %ecx                  # 4-byte Reload
	callq	getnode
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	je	.LBB3_7
# %bb.4:
	movl	76(%rsp), %eax                  # 4-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	cmpl	8(%rcx), %eax
	jge	.LBB3_6
# %bb.5:
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, (%rcx)
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB3_7
.LBB3_6:
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 16(%rcx)
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB3_7:
	movq	48(%rsp), %rax                  # 8-byte Reload
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	cmpq	$0, %rcx
	jne	.LBB4_2
# %bb.1:
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	jmp	.LBB4_11
.LBB4_2:
	callq	initializeStack
	movq	128(%rsp), %rcx                 # 8-byte Reload
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
.LBB4_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_4 Depth 2
                                        #     Child Loop BB4_7 Depth 2
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
.LBB4_4:                                #   Parent Loop BB4_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	cmpq	$0, (%rax)
	jne	.LBB4_6
# %bb.5:                                # %.preheader.preheader
                                        #   in Loop: Header=BB4_3 Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	shlq	$32, %rcx
	sarq	$32, %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB4_7
.LBB4_6:                                #   in Loop: Header=BB4_4 Depth=2
	movq	80(%rsp), %rcx                  # 8-byte Reload
	callq	push
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB4_4
.LBB4_7:                                # %.preheader
                                        #   Parent Loop BB4_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	addq	$16, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, 16(%rax)
	jne	.LBB4_10
# %bb.8:                                #   in Loop: Header=BB4_7 Depth=2
	movq	120(%rsp), %rax                 # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movl	8(%rdx), %edx
	movl	%edx, (%rax,%rcx,4)
	callq	empty
	cmpl	$0, %eax
	jne	.LBB4_11
# %bb.9:                                #   in Loop: Header=BB4_7 Depth=2
	movq	48(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	callq	pop
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB4_7
.LBB4_10:                               #   in Loop: Header=BB4_3 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	120(%rsp), %rdx                 # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %r9d
	movq	%r8, %rax
	addq	$1, %rax
	shlq	$32, %r8
	sarq	$30, %r8
	movl	%r9d, (%rdx,%r8)
	movq	(%rcx), %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB4_3
.LBB4_11:                               # %.loopexit
	.seh_startepilogue
	addq	$136, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Destroy;
	.scl	2;
	.type	32;
	.endef
	.globl	Destroy                         # -- Begin function Destroy
	.p2align	4
Destroy:                                # @Destroy
.seh_proc Destroy
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	jne	.LBB5_2
.LBB5_1:                                # %common.ret
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB5_2:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	Destroy
                                        # kill: def $rcx killed $rax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rcx
	callq	Destroy
	movq	32(%rsp), %rcx                  # 8-byte Reload
	callq	free
	jmp	.LBB5_1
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	$24, %ecx
	callq	malloc
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	top(%rip), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	$99, %eax
	jne	.LBB7_2
# %bb.1:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	jmp	.LBB7_3
.LBB7_2:
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movq	%rdx, (%rax,%rcx,8)
.LBB7_3:
	.seh_startepilogue
	addq	$56, %rsp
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
	retq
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
	cmpl	$-1, %eax
	jne	.LBB9_2
# %bb.1:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
.LBB9_2:
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %ecx
	addl	$-1, %ecx
	movl	%ecx, top(%rip)
	movslq	%eax, %rcx
	leaq	stack(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	empty;
	.scl	2;
	.type	32;
	.endef
	.globl	empty                           # -- Begin function empty
	.p2align	4
empty:                                  # @empty
# %bb.0:
	cmpl	$-1, top(%rip)
	sete	%al
	andb	$1, %al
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
	callq	__stdio_common_vfscanf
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
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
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

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	800

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Stack Overflow"

.Lstr.1:                                # @str.1
	.asciz	"Stack Underflow"

.Lstr.2:                                # @str.2
	.asciz	"Tree is empty"

.Lstr.3:                                # @str.3
	.asciz	"\nSorted list is :"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_d1ro1mvn\\opt.s" # Object name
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
