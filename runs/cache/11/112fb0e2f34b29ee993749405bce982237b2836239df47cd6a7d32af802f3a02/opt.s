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
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$70, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$80, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$75, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$89, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$82, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$93, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	movl	$83, %edx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	movq	56(%rsp), %rcx
	movl	$80, %edx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	movq	56(%rsp), %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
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
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	cmpl	$11, 44(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_36
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock17
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	jl	.LBB0_10
# %bb.5:                                # %NodeBlock15
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$8, %eax
	jl	.LBB0_9
# %bb.6:                                # %NodeBlock13
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$9, %eax
	jl	.LBB0_26
# %bb.7:                                # %NodeBlock11
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$10, %eax
	jl	.LBB0_27
# %bb.8:                                # %LeafBlock9
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$10, %eax
	je	.LBB0_31
	jmp	.LBB0_15
.LBB0_9:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$7, %eax
	jl	.LBB0_24
	jmp	.LBB0_25
.LBB0_10:                               # %NodeBlock5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_13
# %bb.11:                               # %NodeBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB0_21
# %bb.12:                               # %NodeBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB0_22
	jmp	.LBB0_23
.LBB0_13:                               # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jge	.LBB0_17
# %bb.14:                               # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	je	.LBB0_16
.LBB0_15:                               # %._crit_edge
                                        #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_35
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	xorl	%edx, %edx
	callq	"?display@@YAXPEAUnode@@H@Z"
	jmp	.LBB0_35
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@NHIEHECI@Enter?5the?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	"?search@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_20
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0L@LNJHKIPN@Key?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_35
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CA@OJBPEPJD@Enter?5the?5key?5to?5be?5inserted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	jmp	.LBB0_35
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BP@CEFJGDDN@Enter?5the?5key?5to?5be?5deleted?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 56(%rsp)
	jmp	.LBB0_35
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
	jmp	.LBB0_35
.LBB0_24:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
	jmp	.LBB0_35
.LBB0_25:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	jmp	.LBB0_35
.LBB0_26:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, %edx
	leaq	"??_C@_0BG@DENPOANE@Height?5of?5tree?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_35
.LBB0_27:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	"?Min@@YAPEAUnode@@PEAU1@@Z"
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_30
.LBB0_29:                               #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@IGDMHJFD@Minimum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_30:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_35
.LBB0_31:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	"?Max@@YAPEAUnode@@PEAU1@@Z"
	movq	%rax, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0P@MOHHFGEI@Tree?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_0BD@CBAIPJCK@Maximum?5key?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_34:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_35
.LBB0_35:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_36:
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
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB1_2
# %bb.1:
	movl	52(%rsp), %ecx
	callq	"?getnode@@YAPEAUnode@@H@Z"
	movq	%rax, 40(%rsp)
	jmp	.LBB1_9
.LBB1_2:
	movl	52(%rsp), %eax
	movq	40(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jge	.LBB1_4
# %bb.3:
	movl	52(%rsp), %edx
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB1_8
.LBB1_4:
	movl	52(%rsp), %eax
	movq	40(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jle	.LBB1_6
# %bb.5:
	movl	52(%rsp), %edx
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?insertNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 16(%rax)
	jmp	.LBB1_7
.LBB1_6:
	movl	52(%rsp), %edx
	leaq	"??_C@_0BM@KOCNPCJH@?$CFd?5already?5present?5in?5tree?6?$AA@"(%rip), %rcx
	callq	printf
.LBB1_7:
	jmp	.LBB1_8
.LBB1_8:
	jmp	.LBB1_9
.LBB1_9:
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
	callq	"?display@@YAXPEAUnode@@H@Z"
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
	movl	8(%rax), %edx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %edx
	addl	$1, %edx
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?display@@YAXPEAUnode@@H@Z"
.LBB2_7:
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 60(%rsp)
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB3_2
# %bb.1:
	movl	60(%rsp), %edx
	leaq	"??_C@_0O@IJLBEJFI@?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB3_21
.LBB3_2:
	movl	60(%rsp), %eax
	movq	48(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jge	.LBB3_4
# %bb.3:
	movl	60(%rsp), %edx
	movq	48(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB3_20
.LBB3_4:
	movl	60(%rsp), %eax
	movq	48(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jle	.LBB3_6
# %bb.5:
	movl	60(%rsp), %edx
	movq	48(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 16(%rax)
	jmp	.LBB3_19
.LBB3_6:
	movq	48(%rsp), %rax
	cmpq	$0, (%rax)
	jne	.LBB3_8
# %bb.7:                                # %._crit_edge
	jmp	.LBB3_14
.LBB3_8:
	movq	48(%rsp), %rax
	cmpq	$0, 16(%rax)
	jne	.LBB3_10
# %bb.9:                                # %._crit_edge1
	jmp	.LBB3_14
.LBB3_10:
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 32(%rsp)
.LBB3_11:                               # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	cmpq	$0, (%rax)
	je	.LBB3_13
# %bb.12:                               #   in Loop: Header=BB3_11 Depth=1
	movq	32(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB3_11
.LBB3_13:
	movq	32(%rsp), %rax
	movl	8(%rax), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	32(%rsp), %rax
	movl	8(%rax), %edx
	movq	48(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?deleteNode@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 16(%rax)
	jmp	.LBB3_18
.LBB3_14:
	movq	48(%rsp), %rax
	cmpq	$0, (%rax)
	je	.LBB3_16
# %bb.15:
	movq	48(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB3_17
.LBB3_16:
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
.LBB3_17:
	movq	48(%rsp), %rcx
	callq	free
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB3_18:
	jmp	.LBB3_19
.LBB3_19:
	jmp	.LBB3_20
.LBB3_20:
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB3_21:
	movq	64(%rsp), %rax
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
	.def	"?search@@YAPEAUnode@@PEAU1@H@Z";
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	"?search@@YAPEAUnode@@PEAU1@H@Z" # -- Begin function ?search@@YAPEAUnode@@PEAU1@H@Z
	.p2align	4
"?search@@YAPEAUnode@@PEAU1@H@Z":       # @"?search@@YAPEAUnode@@PEAU1@H@Z"
.seh_proc "?search@@YAPEAUnode@@PEAU1@H@Z"
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 44(%rsp)
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB6_2
# %bb.1:
	movq	$0, 48(%rsp)
	jmp	.LBB6_7
.LBB6_2:
	movl	44(%rsp), %eax
	movq	32(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jge	.LBB6_4
# %bb.3:
	movl	44(%rsp), %edx
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?search@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 48(%rsp)
	jmp	.LBB6_7
.LBB6_4:
	movl	44(%rsp), %eax
	movq	32(%rsp), %rcx
	cmpl	8(%rcx), %eax
	jle	.LBB6_6
# %bb.5:
	movl	44(%rsp), %edx
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?search@@YAPEAUnode@@PEAU1@H@Z"
	movq	%rax, 48(%rsp)
	jmp	.LBB6_7
.LBB6_6:
	movq	32(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB6_7:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB7_2
# %bb.1:
	jmp	.LBB7_3
.LBB7_2:
	movq	32(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?preorder@@YAXPEAUnode@@@Z"
.LBB7_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB8_2
# %bb.1:
	jmp	.LBB8_3
.LBB8_2:
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
	movq	32(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?inorder@@YAXPEAUnode@@@Z"
.LBB8_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB9_2
# %bb.1:
	jmp	.LBB9_3
.LBB9_2:
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	movq	32(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?postorder@@YAXPEAUnode@@@Z"
	movq	32(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
.LBB9_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB10_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB10_5
.LBB10_2:
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, 36(%rsp)
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?height@@YAHPEAUnode@@@Z"
	movl	%eax, 32(%rsp)
	movl	36(%rsp), %eax
	cmpl	32(%rsp), %eax
	jle	.LBB10_4
# %bb.3:
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB10_5
.LBB10_4:
	movl	32(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
.LBB10_5:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	movq	40(%rsp), %rax
	cmpq	$0, (%rax)
	jne	.LBB11_4
# %bb.3:
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB11_5
.LBB11_4:
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	callq	"?Min@@YAPEAUnode@@PEAU1@@Z"
	movq	%rax, 48(%rsp)
.LBB11_5:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
	movq	40(%rsp), %rax
	cmpq	$0, 16(%rax)
	jne	.LBB12_4
# %bb.3:
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB12_5
.LBB12_4:
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	callq	"?Max@@YAPEAUnode@@PEAU1@@Z"
	movq	%rax, 48(%rsp)
.LBB12_5:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
	.p2align	4
__local_stdio_printf_options:           # @__local_stdio_printf_options
# %bb.0:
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
	leaq	"?_OptionsStorage@?1??__local_stdio_scanf_options@@9@4_KA"(%rip), %rax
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ndu2i8mc\\opt.s" # Object name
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
