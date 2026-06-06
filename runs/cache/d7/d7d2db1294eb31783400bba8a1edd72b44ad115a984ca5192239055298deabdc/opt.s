	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"linked-list.c"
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
	callq	createList
	movq	%rax, 56(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07EKKOAOPN@8?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	cmpl	$8, 52(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_24
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock11
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB0_9
# %bb.5:                                # %NodeBlock9
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	jl	.LBB0_8
# %bb.6:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$7, %eax
	jl	.LBB0_20
# %bb.7:                                # %LeafBlock5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$7, %eax
	je	.LBB0_21
	jmp	.LBB0_22
.LBB0_8:                                # %NodeBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB0_15
	jmp	.LBB0_16
.LBB0_9:                                # %NodeBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jl	.LBB0_11
# %bb.10:                               # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_13
	jmp	.LBB0_14
.LBB0_11:                               # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_22
# %bb.12:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	displayList
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_23
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	displayListR
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_23
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	countNodes
	movl	%eax, %edx
	leaq	"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_23
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	sum
	movl	%eax, %edx
	leaq	"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_23
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	search
	cmpl	$1, %eax
	jne	.LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_1 Depth=1
	movl	48(%rsp), %edx
	leaq	"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_19
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	movl	48(%rsp), %edx
	leaq	"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_23
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertLast
	movq	%rax, 56(%rsp)
	jmp	.LBB0_23
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rcx
	callq	delLast
	movq	%rax, 56(%rsp)
	leaq	"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_23
.LBB0_22:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_24:
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.seh_proc createList
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 64(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	$1, 60(%rsp)
.LBB1_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_5 Depth 2
	movl	60(%rsp), %eax
	cmpl	56(%rsp), %eax
	jg	.LBB1_10
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, (%rax)
	movq	32(%rsp), %rax
	movq	$0, 8(%rax)
	cmpq	$0, 64(%rsp)
	jne	.LBB1_4
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movq	32(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB1_8
.LBB1_4:                                #   in Loop: Header=BB1_1 Depth=1
	movq	64(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB1_5:                                #   Parent Loop BB1_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	je	.LBB1_7
# %bb.6:                                #   in Loop: Header=BB1_5 Depth=2
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB1_5
.LBB1_7:                                #   in Loop: Header=BB1_1 Depth=1
	movq	32(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB1_8:                                #   in Loop: Header=BB1_1 Depth=1
	jmp	.LBB1_9
.LBB1_9:                                #   in Loop: Header=BB1_1 Depth=1
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB1_1
.LBB1_10:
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
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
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
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	8(%rax), %rcx
	callq	displayList
.LBB4_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayListR;
	.scl	2;
	.type	32;
	.endef
	.globl	displayListR                    # -- Begin function displayListR
	.p2align	4
displayListR:                           # @displayListR
.seh_proc displayListR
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
	movq	8(%rax), %rcx
	callq	displayListR
	movq	32(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
.LBB5_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	countNodes;
	.scl	2;
	.type	32;
	.endef
	.globl	countNodes                      # -- Begin function countNodes
	.p2align	4
countNodes:                             # @countNodes
.seh_proc countNodes
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB6_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB6_3
.LBB6_2:
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	countNodes
	addl	$1, %eax
	movl	%eax, 52(%rsp)
.LBB6_3:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sum;
	.scl	2;
	.type	32;
	.endef
	.globl	sum                             # -- Begin function sum
	.p2align	4
sum:                                    # @sum
.seh_proc sum
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB7_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB7_3
.LBB7_2:
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	sum
	movl	%eax, %ecx
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)
.LBB7_3:
	movl	52(%rsp), %eax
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
	movl	%edx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB8_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB8_5
.LBB8_2:
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	cmpl	48(%rsp), %eax
	jne	.LBB8_4
# %bb.3:
	movl	$1, 52(%rsp)
	jmp	.LBB8_5
.LBB8_4:
	movl	48(%rsp), %edx
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	search
	movl	%eax, 52(%rsp)
.LBB8_5:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertLast;
	.scl	2;
	.type	32;
	.endef
	.globl	insertLast                      # -- Begin function insertLast
	.p2align	4
insertLast:                             # @insertLast
.seh_proc insertLast
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 60(%rsp)
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB9_2
# %bb.1:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	60(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB9_3
.LBB9_2:
	movl	60(%rsp), %edx
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	callq	insertLast
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB9_3:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	delLast;
	.scl	2;
	.type	32;
	.endef
	.globl	delLast                         # -- Begin function delLast
	.p2align	4
delLast:                                # @delLast
.seh_proc delLast
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB10_2
# %bb.1:
	movq	40(%rsp), %rcx
	callq	free
	movq	$0, 48(%rsp)
	jmp	.LBB10_3
.LBB10_2:
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	delLast
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB10_3:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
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
	.section	.rdata,"dr",discard,"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
	.globl	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" # @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@":
	.asciz	"1.Display List\n"

	.section	.rdata,"dr",discard,"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@"
	.globl	"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@" # @"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@"
"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@":
	.asciz	"2.Display List in reverse order\n"

	.section	.rdata,"dr",discard,"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@"
	.globl	"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@" # @"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@"
"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@":
	.asciz	"3.Count nodes\n"

	.section	.rdata,"dr",discard,"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@"
	.globl	"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@" # @"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@"
"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@":
	.asciz	"4.Sum of elements of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@"
	.globl	"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@" # @"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@"
"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@":
	.asciz	"5.Search for an element\n"

	.section	.rdata,"dr",discard,"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@"
	.globl	"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@" # @"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@"
"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@":
	.asciz	"6.Insert at the end of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@"
	.globl	"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@" # @"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@"
"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@":
	.asciz	"7.Delete the last node of the list\n"

	.section	.rdata,"dr",discard,"??_C@_07EKKOAOPN@8?4Quit?6?$AA@"
	.globl	"??_C@_07EKKOAOPN@8?4Quit?6?$AA@" # @"??_C@_07EKKOAOPN@8?4Quit?6?$AA@"
"??_C@_07EKKOAOPN@8?4Quit?6?$AA@":
	.asciz	"8.Quit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_02PHMGELLB@?6?6?$AA@"
	.globl	"??_C@_02PHMGELLB@?6?6?$AA@"    # @"??_C@_02PHMGELLB@?6?6?$AA@"
"??_C@_02PHMGELLB@?6?6?$AA@":
	.asciz	"\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"
	.globl	"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@" # @"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"
"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@":
	.asciz	"Number of nodes=%d\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"
	.globl	"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@" # @"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"
"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@":
	.asciz	"Sum of elements = %d\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
	.globl	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" # @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@":
	.asciz	"Enter the element to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"
	.globl	"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@" # @"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"
"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@":
	.asciz	"%d present in list\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"
	.globl	"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@" # @"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"
"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@":
	.asciz	"%d not present in the list\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@"
	.globl	"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@" # @"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@"
"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@":
	.asciz	"Last node deleted......\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_rj0qfwp6\\opt.s" # Object name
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
