	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-search-tree-non-recursive-op.c"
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
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rcx
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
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
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 56(%rsp)
# %bb.1:                                # %codeRepl
	leaq	44(%rsp), %rcx
	leaq	56(%rsp), %rdx
	leaq	48(%rsp), %r8
	leaq	40(%rsp), %r9
	callq	main.extracted
# %bb.2:
	jmp	.LBB4_3
.LBB4_3:
	movl	68(%rsp), %eax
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
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.text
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
	jne	.LBB7_2
# %bb.1:
	jmp	.LBB7_5
.LBB7_2:
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	display
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 36(%rsp)
# %bb.3:                                # %codeRepl
	leaq	36(%rsp), %rcx
	leaq	52(%rsp), %rdx
	callq	display.extracted
# %bb.4:
	movq	40(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	display
.LBB7_5:
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
.seh_proc search
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 44(%rsp)
	movq	%rcx, 32(%rsp)
# %bb.1:                                # %codeRepl
	leaq	32(%rsp), %rcx
	leaq	44(%rsp), %rdx
	callq	search.extracted
	testb	$1, %al
	jne	.LBB8_3
# %bb.2:
	movq	32(%rsp), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB8_4
.LBB8_3:
	movq	$0, 48(%rsp)
.LBB8_4:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertNode;
	.scl	2;
	.type	32;
	.endef
	.globl	insertNode                      # -- Begin function insertNode
	.p2align	4
insertNode:                             # @insertNode
.seh_proc insertNode
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 76(%rsp)
	movq	%rcx, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	$0, 48(%rsp)
# %bb.1:                                # %codeRepl
	leaq	40(%rsp), %rcx
	leaq	48(%rsp), %rdx
	leaq	76(%rsp), %r8
	callq	insertNode.extracted
	testb	$1, %al
	jne	.LBB9_3
# %bb.2:
	movl	76(%rsp), %edx
	leaq	"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB9_10
.LBB9_3:
	movl	76(%rsp), %ecx
	callq	getnode
	movq	%rax, 56(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB9_5
# %bb.4:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB9_9
.LBB9_5:
	movl	76(%rsp), %eax
	movq	48(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jge	.LBB9_7
# %bb.6:
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB9_8
.LBB9_7:
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 16(%rax)
.LBB9_8:
	jmp	.LBB9_9
.LBB9_9:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
.LBB9_10:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.seh_proc deleteNode
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 92(%rsp)
	movq	%rcx, 80(%rsp)
	movq	80(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	$0, 72(%rsp)
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	cmpq	$0, 64(%rsp)
	je	.LBB10_8
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movl	92(%rsp), %eax
	movq	64(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jne	.LBB10_4
# %bb.3:
	jmp	.LBB10_8
.LBB10_4:                               #   in Loop: Header=BB10_1 Depth=1
	movq	64(%rsp), %rax
	movq	%rax, 72(%rsp)
	movl	92(%rsp), %eax
	movq	64(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jge	.LBB10_6
# %bb.5:                                #   in Loop: Header=BB10_1 Depth=1
	movq	64(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB10_7
.LBB10_6:                               #   in Loop: Header=BB10_1 Depth=1
	movq	64(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 64(%rsp)
.LBB10_7:                               #   in Loop: Header=BB10_1 Depth=1
	jmp	.LBB10_1
.LBB10_8:
	cmpq	$0, 64(%rsp)
	jne	.LBB10_10
# %bb.9:
	movl	92(%rsp), %edx
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	movq	80(%rsp), %rax
	movq	%rax, 96(%rsp)
	jmp	.LBB10_25
.LBB10_10:
	movq	64(%rsp), %rax
	cmpq	$0, (%rax)
	je	.LBB10_15
# %bb.11:
	movq	64(%rsp), %rax
	cmpq	$0, 16(%rax)
	je	.LBB10_15
# %bb.12:
	movq	64(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	64(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
# %bb.13:                               # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	40(%rsp), %rdx
	callq	deleteNode.extracted
# %bb.14:
	movq	48(%rsp), %rax
	movl	8(%rax), %ecx
	movq	64(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	40(%rsp), %rax
	movq	%rax, 72(%rsp)
.LBB10_15:
	movq	64(%rsp), %rax
	cmpq	$0, (%rax)
	je	.LBB10_17
# %bb.16:
	movq	64(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB10_18
.LBB10_17:
	movq	64(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 56(%rsp)
.LBB10_18:
	cmpq	$0, 72(%rsp)
	jne	.LBB10_20
# %bb.19:
	movq	56(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB10_24
.LBB10_20:
	movq	64(%rsp), %rax
	movq	72(%rsp), %rcx
	cmpq	(%rcx), %rax
	jne	.LBB10_22
# %bb.21:
	movq	56(%rsp), %rcx
	movq	72(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB10_23
.LBB10_22:
	movq	56(%rsp), %rcx
	movq	72(%rsp), %rax
	movq	%rcx, 16(%rax)
.LBB10_23:
	jmp	.LBB10_24
.LBB10_24:
	movq	64(%rsp), %rcx
	callq	free
	movq	80(%rsp), %rax
	movq	%rax, 96(%rsp)
.LBB10_25:
	movq	96(%rsp), %rax
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Min;
	.scl	2;
	.type	32;
	.endef
	.globl	Min                             # -- Begin function Min
	.p2align	4
Min:                                    # @Min
.seh_proc Min
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB11_2
# %bb.1:
	movq	$0, 48(%rsp)
	jmp	.LBB11_5
.LBB11_2:
	jmp	.LBB11_3
.LBB11_3:                               # %codeRepl
	leaq	40(%rsp), %rcx
	callq	Min.extracted
# %bb.4:
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB11_5:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Max;
	.scl	2;
	.type	32;
	.endef
	.globl	Max                             # -- Begin function Max
	.p2align	4
Max:                                    # @Max
.seh_proc Max
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB12_2
# %bb.1:
	movq	$0, 48(%rsp)
	jmp	.LBB12_5
.LBB12_2:
	jmp	.LBB12_3
.LBB12_3:                               # %codeRepl
	leaq	40(%rsp), %rcx
	callq	Max.extracted
# %bb.4:
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB12_5:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
	movq	40(%rsp), %rcx
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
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
	cmpl	$0, 100(%rsp)
	jge	.LBB15_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB15_3
.LBB15_2:
	movl	100(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB15_3:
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB20_1
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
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
	leaq	"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07JDIOBMFB@7?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	cmpl	$7, (%rax)
	je	.LBB20_19
# %bb.2:                                #   in Loop: Header=BB20_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	subl	$5, %eax
	ja	.LBB20_18
# %bb.20:                               #   in Loop: Header=BB20_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI20_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB20_3:                               #   in Loop: Header=BB20_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	Max
	movq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	cmpq	$0, (%rax)
	je	.LBB20_5
# %bb.4:                                #   in Loop: Header=BB20_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_6
.LBB20_5:                               #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
.LBB20_6:                               #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_18
.LBB20_7:                               #   in Loop: Header=BB20_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	Min
	movq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	cmpq	$0, (%rax)
	je	.LBB20_9
# %bb.8:                                #   in Loop: Header=BB20_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_10
.LBB20_9:                               #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
.LBB20_10:                              #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_18
.LBB20_11:                              #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	40(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	deleteNode
	movq	%rax, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB20_18
.LBB20_12:                              #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	40(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertNode
	movq	%rax, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB20_18
.LBB20_13:                              #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	40(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	search
	movq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	cmpq	$0, (%rax)
	je	.LBB20_15
# %bb.14:                               #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_16
.LBB20_15:                              #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB20_16:                              #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_18
.LBB20_17:                              #   in Loop: Header=BB20_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	xorl	%edx, %edx
	callq	display
.LBB20_18:                              #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_1
.LBB20_19:                              # %.exitStub
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI20_0:
	.long	.LBB20_17-.LJTI20_0
	.long	.LBB20_13-.LJTI20_0
	.long	.LBB20_12-.LJTI20_0
	.long	.LBB20_11-.LJTI20_0
	.long	.LBB20_7-.LJTI20_0
	.long	.LBB20_3-.LJTI20_0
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
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB21_1
.LBB21_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB21_4
# %bb.2:                                #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.3:                                #   in Loop: Header=BB21_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB21_1
.LBB21_4:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	search.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function search.extracted
search.extracted:                       # @search.extracted
.seh_proc search.extracted
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB22_1
.LBB22_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	cmpq	$0, (%rax)
	je	.LBB22_8
# %bb.2:                                #   in Loop: Header=BB22_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	cmpl	8(%rcx), %eax
	jl	.LBB22_6
# %bb.3:                                #   in Loop: Header=BB22_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	cmpl	8(%rcx), %eax
	jle	.LBB22_9
# %bb.4:                                #   in Loop: Header=BB22_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	16(%rcx), %rcx
	movq	%rcx, (%rax)
# %bb.5:                                #   in Loop: Header=BB22_1 Depth=1
	jmp	.LBB22_7
.LBB22_6:                               #   in Loop: Header=BB22_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	(%rcx), %rcx
	movq	%rcx, (%rax)
.LBB22_7:                               #   in Loop: Header=BB22_1 Depth=1
	jmp	.LBB22_1
.LBB22_8:                               # %.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
.LBB22_9:                               # %.exitStub1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertNode.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function insertNode.extracted
insertNode.extracted:                   # @insertNode.extracted
.seh_proc insertNode.extracted
# %bb.0:                                # %newFuncRoot
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%r8, (%rsp)                     # 8-byte Spill
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB23_1
.LBB23_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, (%rax)
	je	.LBB23_8
# %bb.2:                                #   in Loop: Header=BB23_1 Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movq	(%rcx), %r8
	movq	%r8, (%rdx)
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	cmpl	8(%rcx), %eax
	jl	.LBB23_6
# %bb.3:                                #   in Loop: Header=BB23_1 Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	cmpl	8(%rcx), %eax
	jle	.LBB23_9
# %bb.4:                                #   in Loop: Header=BB23_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	16(%rcx), %rcx
	movq	%rcx, (%rax)
# %bb.5:                                #   in Loop: Header=BB23_1 Depth=1
	jmp	.LBB23_7
.LBB23_6:                               #   in Loop: Header=BB23_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	(%rcx), %rcx
	movq	%rcx, (%rax)
.LBB23_7:                               #   in Loop: Header=BB23_1 Depth=1
	jmp	.LBB23_1
.LBB23_8:                               # %.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
.LBB23_9:                               # %.exitStub1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteNode.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function deleteNode.extracted
deleteNode.extracted:                   # @deleteNode.extracted
.seh_proc deleteNode.extracted
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB24_1
.LBB24_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rax
	cmpq	$0, (%rax)
	je	.LBB24_3
# %bb.2:                                #   in Loop: Header=BB24_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	(%rax), %rdx
	movq	%rdx, (%rcx)
	movq	(%rax), %rcx
	movq	(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB24_1
.LBB24_3:                               # %.exitStub
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Min.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function Min.extracted
Min.extracted:                          # @Min.extracted
.seh_proc Min.extracted
# %bb.0:                                # %newFuncRoot
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movq	%rcx, (%rsp)                    # 8-byte Spill
	jmp	.LBB25_1
.LBB25_1:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rax
	cmpq	$0, (%rax)
	je	.LBB25_3
# %bb.2:                                #   in Loop: Header=BB25_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rcx
	movq	(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB25_1
.LBB25_3:                               # %.exitStub
	.seh_startepilogue
	popq	%rax
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Max.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function Max.extracted
Max.extracted:                          # @Max.extracted
.seh_proc Max.extracted
# %bb.0:                                # %newFuncRoot
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movq	%rcx, (%rsp)                    # 8-byte Spill
	jmp	.LBB26_1
.LBB26_1:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rax
	cmpq	$0, 16(%rax)
	je	.LBB26_3
# %bb.2:                                #   in Loop: Header=BB26_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rcx
	movq	16(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB26_1
.LBB26_3:                               # %.exitStub
	.seh_startepilogue
	popq	%rax
	.seh_endepilogue
	retq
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

	.section	.rdata,"dr",discard,"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@"
	.globl	"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@" # @"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@"
"??_C@_0BA@LCMENINL@5?4Find?5minimum?6?$AA@":
	.asciz	"5.Find minimum\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@"
	.globl	"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@" # @"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@"
"??_C@_0BA@EMOHNOGI@6?4Find?5maximum?6?$AA@":
	.asciz	"6.Find maximum\n"

	.section	.rdata,"dr",discard,"??_C@_07JDIOBMFB@7?4Quit?6?$AA@"
	.globl	"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" # @"??_C@_07JDIOBMFB@7?4Quit?6?$AA@"
"??_C@_07JDIOBMFB@7?4Quit?6?$AA@":
	.asciz	"7.Quit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"
	.globl	"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@" # @"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"
"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@":
	.asciz	"%d already present in the tree\n"

	.section	.rdata,"dr",discard,"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@" # @"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"
"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@":
	.asciz	"%d not found\n"

	.section	.rdata,"dr",discard,"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
	.globl	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@" # @"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"
"??_C@_04PFOHOKJK@?5?5?5?5?$AA@":
	.asciz	"    "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_phwlxsov\\opt.s" # Object name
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
