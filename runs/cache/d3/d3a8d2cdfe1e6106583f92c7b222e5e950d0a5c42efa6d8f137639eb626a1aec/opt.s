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
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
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
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	cmpl	$7, 44(%rsp)
	jne	.LBB4_3
# %bb.2:
	jmp	.LBB4_27
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	44(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock9
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB4_8
# %bb.5:                                # %NodeBlock7
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB4_17
# %bb.6:                                # %NodeBlock5
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	jl	.LBB4_18
# %bb.7:                                # %LeafBlock3
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	je	.LBB4_22
	jmp	.LBB4_26
.LBB4_8:                                # %NodeBlock1
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jl	.LBB4_10
# %bb.9:                                # %NodeBlock
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB4_12
	jmp	.LBB4_16
.LBB4_10:                               # %LeafBlock
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB4_26
# %bb.11:                               #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rcx
	xorl	%edx, %edx
	callq	display
	jmp	.LBB4_26
.LBB4_12:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	search
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB4_14
# %bb.13:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_15
.LBB4_14:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_15:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_26
.LBB4_16:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertNode
	movq	%rax, 56(%rsp)
	jmp	.LBB4_26
.LBB4_17:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	deleteNode
	movq	%rax, 56(%rsp)
	jmp	.LBB4_26
.LBB4_18:                               #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rcx
	callq	Min
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB4_20
# %bb.19:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_21
.LBB4_20:                               #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_21:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_26
.LBB4_22:                               #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rcx
	callq	Max
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB4_24
# %bb.23:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_25
.LBB4_24:                               #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_25:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_26
.LBB4_26:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_1
.LBB4_27:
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
	jmp	.LBB7_7
.LBB7_2:
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	display
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 36(%rsp)
.LBB7_3:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jge	.LBB7_6
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=1
	leaq	"??_C@_04PFOHOKJK@?5?5?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                #   in Loop: Header=BB7_3 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB7_3
.LBB7_6:
	movq	40(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	display
.LBB7_7:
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, 28(%rsp)
	movq	%rcx, 16(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$0, 16(%rsp)
	je	.LBB8_9
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movl	28(%rsp), %eax
	movq	16(%rsp), %rcx
	movl	8(%rcx), %ecx
	movq	16(%rsp), %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB8_4
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB8_8
.LBB8_4:                                #   in Loop: Header=BB8_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	28(%rsp), %eax
	movl	8(%rcx), %ecx
	movq	16(%rsp), %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB8_6
# %bb.5:                                #   in Loop: Header=BB8_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB8_7
.LBB8_6:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 32(%rsp)
	jmp	.LBB8_10
.LBB8_7:                                #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_8
.LBB8_8:                                #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_1
.LBB8_9:
	movq	$0, 32(%rsp)
.LBB8_10:
	movq	32(%rsp), %rax
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 108(%rsp)
	movq	%rcx, 96(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 72(%rsp)
	movq	$0, 80(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax
	movl	108(%rsp), %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	cmpq	$0, %rax
	je	.LBB9_9
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movl	68(%rsp), %eax                  # 4-byte Reload
	movq	72(%rsp), %rcx
	movq	%rcx, 80(%rsp)
	movq	72(%rsp), %rcx
	movl	8(%rcx), %ecx
	movq	72(%rsp), %rdx
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB9_4
# %bb.3:                                #   in Loop: Header=BB9_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 72(%rsp)
	jmp	.LBB9_8
.LBB9_4:                                #   in Loop: Header=BB9_1 Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	108(%rsp), %eax
	cmpl	8(%rcx), %eax
	jle	.LBB9_6
# %bb.5:                                #   in Loop: Header=BB9_1 Depth=1
	movq	72(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 72(%rsp)
	jmp	.LBB9_7
.LBB9_6:
	movl	108(%rsp), %edx
	leaq	"??_C@_0CA@KCHPABPM@?$CFd?5already?5present?5in?5the?5tree?6?$AA@"(%rip), %rcx
	callq	printf
	movq	96(%rsp), %rax
	movq	%rax, 112(%rsp)
	jmp	.LBB9_16
.LBB9_7:                                #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_8
.LBB9_8:                                #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_1
.LBB9_9:
	movl	68(%rsp), %ecx                  # 4-byte Reload
	callq	getnode
	movq	%rax, 88(%rsp)
	movq	80(%rsp), %rax
	movq	88(%rsp), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB9_11
# %bb.10:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 96(%rsp)
	jmp	.LBB9_15
.LBB9_11:
	movl	108(%rsp), %eax
	movq	80(%rsp), %rcx
	movl	8(%rcx), %ecx
	movq	80(%rsp), %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB9_13
# %bb.12:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB9_14
.LBB9_13:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rax)
.LBB9_14:
	jmp	.LBB9_15
.LBB9_15:
	movq	96(%rsp), %rax
	movq	%rax, 112(%rsp)
.LBB9_16:
	movq	112(%rsp), %rax
	.seh_startepilogue
	addq	$120, %rsp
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
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movl	%edx, 140(%rsp)
	movq	%rcx, 128(%rsp)
	movq	128(%rsp), %rax
	movq	%rax, 112(%rsp)
	movq	$0, 120(%rsp)
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movq	112(%rsp), %rax
	movq	112(%rsp), %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB10_8
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movl	140(%rsp), %eax
	cmpl	8(%rcx), %eax
	jne	.LBB10_4
# %bb.3:
	jmp	.LBB10_8
.LBB10_4:                               #   in Loop: Header=BB10_1 Depth=1
	movq	112(%rsp), %rax
	movq	%rax, 120(%rsp)
	movl	140(%rsp), %eax
	movq	112(%rsp), %rcx
	movl	8(%rcx), %ecx
	movq	112(%rsp), %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB10_6
# %bb.5:                                #   in Loop: Header=BB10_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 112(%rsp)
	jmp	.LBB10_7
.LBB10_6:                               #   in Loop: Header=BB10_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 112(%rsp)
.LBB10_7:                               #   in Loop: Header=BB10_1 Depth=1
	jmp	.LBB10_1
.LBB10_8:
	movq	80(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, %rax
	jne	.LBB10_10
# %bb.9:
	movl	140(%rsp), %edx
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	movq	128(%rsp), %rax
	movq	%rax, 144(%rsp)
	jmp	.LBB10_26
.LBB10_10:
	movq	112(%rsp), %rax
	cmpq	$0, (%rax)
	je	.LBB10_16
# %bb.11:
	movq	112(%rsp), %rax
	cmpq	$0, 16(%rax)
	je	.LBB10_16
# %bb.12:
	movq	112(%rsp), %rax
	movq	%rax, 88(%rsp)
	movq	112(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 96(%rsp)
.LBB10_13:                              # =>This Inner Loop Header: Depth=1
	movq	96(%rsp), %rax
	movq	(%rax), %rax
	movq	96(%rsp), %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB10_15
# %bb.14:                               #   in Loop: Header=BB10_13 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 88(%rsp)
	movq	(%rax), %rax
	movq	%rax, 96(%rsp)
	jmp	.LBB10_13
.LBB10_15:
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	8(%rcx), %edx
	movq	112(%rsp), %rcx
	movl	%edx, 8(%rcx)
	movq	%rax, 112(%rsp)
	movq	88(%rsp), %rax
	movq	%rax, 120(%rsp)
.LBB10_16:
	movq	112(%rsp), %rax
	movq	(%rax), %rax
	movq	112(%rsp), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB10_18
# %bb.17:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 104(%rsp)
	jmp	.LBB10_19
.LBB10_18:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 104(%rsp)
.LBB10_19:
	movq	120(%rsp), %rax
	movq	104(%rsp), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB10_21
# %bb.20:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 128(%rsp)
	jmp	.LBB10_25
.LBB10_21:
	movq	112(%rsp), %rax
	movq	120(%rsp), %rcx
	movq	(%rcx), %rcx
	movq	120(%rsp), %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	cmpq	%rcx, %rax
	jne	.LBB10_23
# %bb.22:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB10_24
.LBB10_23:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rax)
.LBB10_24:
	jmp	.LBB10_25
.LBB10_25:
	movq	112(%rsp), %rcx
	callq	free
	movq	128(%rsp), %rax
	movq	%rax, 144(%rsp)
.LBB10_26:
	movq	144(%rsp), %rax
	.seh_startepilogue
	addq	$152, %rsp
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
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%rcx, 8(%rsp)
	cmpq	$0, 8(%rsp)
	jne	.LBB11_2
# %bb.1:
	movq	$0, 16(%rsp)
	jmp	.LBB11_6
.LBB11_2:
	jmp	.LBB11_3
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax
	movq	(%rax), %rax
	movq	8(%rsp), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB11_5
# %bb.4:                                #   in Loop: Header=BB11_3 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 8(%rsp)
	jmp	.LBB11_3
.LBB11_5:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 16(%rsp)
.LBB11_6:
	movq	16(%rsp), %rax
	.seh_startepilogue
	addq	$24, %rsp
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
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%rcx, 8(%rsp)
	cmpq	$0, 8(%rsp)
	jne	.LBB12_2
# %bb.1:
	movq	$0, 16(%rsp)
	jmp	.LBB12_6
.LBB12_2:
	jmp	.LBB12_3
.LBB12_3:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax
	movq	16(%rax), %rax
	movq	8(%rsp), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB12_5
# %bb.4:                                #   in Loop: Header=BB12_3 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 8(%rsp)
	jmp	.LBB12_3
.LBB12_5:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%rax, 16(%rsp)
.LBB12_6:
	movq	16(%rsp), %rax
	.seh_startepilogue
	addq	$24, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_68f4yadn\\opt.s" # Object name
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
