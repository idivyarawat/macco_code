	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"stack-using-array.c"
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 52(%rsp)
	callq	initializeStack
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0CA@IHHLBEFP@1?4Push?5an?5element?5on?5the?5stack?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CB@BNJKDLLL@2?4Pop?5an?5element?5from?5the?5stack?6@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BL@ELKHFIDO@3?4Display?5the?5top?5element?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BO@BIHIFAGD@4?4Display?5all?5stack?5elements?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BN@KHIAJFEJ@5?4Display?5size?5of?5the?5stack?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	cmpl	$6, 48(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_17
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	48(%rsp), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_8
# %bb.5:                                # %NodeBlock5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB0_12
# %bb.6:                                # %NodeBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB0_13
# %bb.7:                                # %LeafBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	je	.LBB0_14
	jmp	.LBB0_15
.LBB0_8:                                # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jge	.LBB0_11
# %bb.9:                                # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_15
# %bb.10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %ecx
	callq	push
	jmp	.LBB0_16
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	callq	pop
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %edx
	leaq	"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_16
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	callq	peek
	movl	%eax, %edx
	leaq	"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_16
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	callq	display
	jmp	.LBB0_16
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	callq	size
	movl	%eax, %edx
	leaq	"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_16
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_17:
	movl	52(%rsp), %eax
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
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
.seh_proc push
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, 36(%rsp)
	callq	isFull
	cmpl	$0, %eax
	je	.LBB3_2
# %bb.1:
	leaq	"??_C@_0BA@EGMNGGED@Stack?5Overflow?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_3
.LBB3_2:
	movl	top(%rip), %eax
	addl	$1, %eax
	movl	%eax, top(%rip)
	movl	36(%rsp), %edx
	movslq	top(%rip), %rcx
	leaq	a(%rip), %rax
	movl	%edx, (%rax,%rcx,4)
.LBB3_3:
	.seh_startepilogue
	addq	$40, %rsp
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
	.def	size;
	.scl	2;
	.type	32;
	.endef
	.globl	size                            # -- Begin function size
	.p2align	4
size:                                   # @size
# %bb.0:
	movl	top(%rip), %eax
	addl	$1, %eax
	retq
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
.seh_proc isEmpty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpl	$-1, top(%rip)
	jne	.LBB6_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB6_3
.LBB6_2:
	movl	$0, 4(%rsp)
.LBB6_3:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	isFull;
	.scl	2;
	.type	32;
	.endef
	.globl	isFull                          # -- Begin function isFull
	.p2align	4
isFull:                                 # @isFull
.seh_proc isFull
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpl	$19, top(%rip)
	jne	.LBB7_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB7_3
.LBB7_2:
	movl	$0, 4(%rsp)
.LBB7_3:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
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
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB8_2
# %bb.1:
	leaq	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB8_2:
	movslq	top(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 36(%rsp)
	movl	top(%rip), %eax
	subl	$1, %eax
	movl	%eax, top(%rip)
	movl	36(%rsp), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	peek;
	.scl	2;
	.type	32;
	.endef
	.globl	peek                            # -- Begin function peek
	.p2align	4
peek:                                   # @peek
.seh_proc peek
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB9_2
# %bb.1:
	leaq	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB9_2:
	movslq	top(%rip), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	top(%rip), %edx
	leaq	"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB10_2
# %bb.1:
	leaq	"??_C@_0BA@MPEMEJIG@Stack?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB10_7
.LBB10_2:
	leaq	"??_C@_0O@HHAHMFED@Stack?5is?5?3?5?6?6?$AA@"(%rip), %rcx
	callq	printf
	movl	top(%rip), %eax
	movl	%eax, 36(%rsp)
.LBB10_3:                               # =>This Inner Loop Header: Depth=1
	cmpl	$0, 36(%rsp)
	jl	.LBB10_6
# %bb.4:                                #   in Loop: Header=BB10_3 Depth=1
	movslq	36(%rsp), %rcx
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                #   in Loop: Header=BB10_3 Depth=1
	movl	36(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB10_3
.LBB10_6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB10_7:
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	.section	.rdata,"dr",discard,"??_C@_0CA@IHHLBEFP@1?4Push?5an?5element?5on?5the?5stack?6?$AA@"
	.globl	"??_C@_0CA@IHHLBEFP@1?4Push?5an?5element?5on?5the?5stack?6?$AA@" # @"??_C@_0CA@IHHLBEFP@1?4Push?5an?5element?5on?5the?5stack?6?$AA@"
"??_C@_0CA@IHHLBEFP@1?4Push?5an?5element?5on?5the?5stack?6?$AA@":
	.asciz	"1.Push an element on the stack\n"

	.section	.rdata,"dr",discard,"??_C@_0CB@BNJKDLLL@2?4Pop?5an?5element?5from?5the?5stack?6@"
	.globl	"??_C@_0CB@BNJKDLLL@2?4Pop?5an?5element?5from?5the?5stack?6@" # @"??_C@_0CB@BNJKDLLL@2?4Pop?5an?5element?5from?5the?5stack?6@"
"??_C@_0CB@BNJKDLLL@2?4Pop?5an?5element?5from?5the?5stack?6@":
	.asciz	"2.Pop an element from the stack\n"

	.section	.rdata,"dr",discard,"??_C@_0BL@ELKHFIDO@3?4Display?5the?5top?5element?6?$AA@"
	.globl	"??_C@_0BL@ELKHFIDO@3?4Display?5the?5top?5element?6?$AA@" # @"??_C@_0BL@ELKHFIDO@3?4Display?5the?5top?5element?6?$AA@"
"??_C@_0BL@ELKHFIDO@3?4Display?5the?5top?5element?6?$AA@":
	.asciz	"3.Display the top element\n"

	.section	.rdata,"dr",discard,"??_C@_0BO@BIHIFAGD@4?4Display?5all?5stack?5elements?6?$AA@"
	.globl	"??_C@_0BO@BIHIFAGD@4?4Display?5all?5stack?5elements?6?$AA@" # @"??_C@_0BO@BIHIFAGD@4?4Display?5all?5stack?5elements?6?$AA@"
"??_C@_0BO@BIHIFAGD@4?4Display?5all?5stack?5elements?6?$AA@":
	.asciz	"4.Display all stack elements\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@KHIAJFEJ@5?4Display?5size?5of?5the?5stack?6?$AA@"
	.globl	"??_C@_0BN@KHIAJFEJ@5?4Display?5size?5of?5the?5stack?6?$AA@" # @"??_C@_0BN@KHIAJFEJ@5?4Display?5size?5of?5the?5stack?6?$AA@"
"??_C@_0BN@KHIAJFEJ@5?4Display?5size?5of?5the?5stack?6?$AA@":
	.asciz	"5.Display size of the stack\n"

	.section	.rdata,"dr",discard,"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
	.globl	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" # @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
"??_C@_07FPCEBMMP@6?4Quit?6?$AA@":
	.asciz	"6.Quit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@"
	.globl	"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@" # @"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@"
"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@":
	.asciz	"Enter the element to be pushed : "

	.section	.rdata,"dr",discard,"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Popped element is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Element at the top is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Size of stack = %d\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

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
	.globl	a                               # @a
	.p2align	4, 0x0
a:
	.zero	80

	.section	.rdata,"dr",discard,"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"
	.globl	"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@" # @"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@"
"??_C@_0BB@LAHHCBPM@Stack?5Underflow?6?$AA@":
	.asciz	"Stack Underflow\n"

	.section	.rdata,"dr",discard,"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"
	.globl	"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@" # @"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"
"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@":
	.asciz	"top=%d\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@MPEMEJIG@Stack?5is?5empty?6?$AA@"
	.globl	"??_C@_0BA@MPEMEJIG@Stack?5is?5empty?6?$AA@" # @"??_C@_0BA@MPEMEJIG@Stack?5is?5empty?6?$AA@"
"??_C@_0BA@MPEMEJIG@Stack?5is?5empty?6?$AA@":
	.asciz	"Stack is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0O@HHAHMFED@Stack?5is?5?3?5?6?6?$AA@"
	.globl	"??_C@_0O@HHAHMFED@Stack?5is?5?3?5?6?6?$AA@" # @"??_C@_0O@HHAHMFED@Stack?5is?5?3?5?6?6?$AA@"
"??_C@_0O@HHAHMFED@Stack?5is?5?3?5?6?6?$AA@":
	.asciz	"Stack is : \n\n"

	.section	.rdata,"dr",discard,"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"
	.globl	"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@" # @"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"
"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@":
	.asciz	" %d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_nsqm3sel\\opt.s" # Object name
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
