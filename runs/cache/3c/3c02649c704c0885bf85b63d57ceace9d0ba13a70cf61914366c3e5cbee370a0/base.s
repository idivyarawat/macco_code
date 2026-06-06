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
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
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
	movl	$-1, top(%rip)
	leaq	.Lstr(%rip), %r14
	leaq	.Lstr.1(%rip), %r15
	leaq	.Lstr.2(%rip), %r12
	leaq	.Lstr.3(%rip), %rsi
	leaq	.Lstr.4(%rip), %r13
	leaq	.Lstr.5(%rip), %rbp
	leaq	.LJTI0_0(%rip), %rbx
	leaq	"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"(%rip), %rdi
	jmp	.LBB0_4
.LBB0_1:                                #   in Loop: Header=BB0_4 Depth=1
	movl	top(%rip), %edx
	incl	%edx
	leaq	"??_C@_0BE@PKBMHHGA@Size?5of?5stack?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
.LBB0_2:                                #   in Loop: Header=BB0_4 Depth=1
	callq	printf
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=1
	movl	$10, %ecx
	callq	putchar
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%rbp, %rcx
	callq	puts
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$5, %eax
	ja	.LBB0_10
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	movslq	(%rbx,%rax,4), %rax
	addq	%rbx, %rax
	jmpq	*%rax
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	"??_C@_0CC@PMAIOKGN@Enter?5the?5element?5to?5be?5pushed?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movslq	top(%rip), %rax
	cmpq	$19, %rax
	jne	.LBB0_18
# %bb.7:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	jmp	.LBB0_20
.LBB0_8:                                #   in Loop: Header=BB0_4 Depth=1
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB0_22
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=1
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %edx
	leaq	"??_C@_0BM@ICDPLL@Element?5at?5the?5top?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_2
.LBB0_10:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.6(%rip), %rcx
	jmp	.LBB0_20
.LBB0_11:                               #   in Loop: Header=BB0_4 Depth=1
	movl	top(%rip), %edx
	leaq	"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	cmpl	$-1, top(%rip)
	je	.LBB0_19
# %bb.12:                               #   in Loop: Header=BB0_4 Depth=1
	movq	%rsi, %rbp
	movq	%r12, %rsi
	movq	%r15, %r13
	movq	%r14, %r12
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movslq	top(%rip), %r14
	testq	%r14, %r14
	js	.LBB0_15
# %bb.13:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	a(%rip), %rax
	leaq	(%rax,%r14,4), %r15
	incq	%r14
	.p2align	4
.LBB0_14:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r15), %edx
	movq	%rdi, %rcx
	callq	printf
	addq	$-4, %r15
	decq	%r14
	jg	.LBB0_14
.LBB0_15:                               #   in Loop: Header=BB0_4 Depth=1
	movl	$10, %ecx
	callq	putchar
	movq	%r12, %r14
	movq	%r13, %r15
	movq	%rsi, %r12
	movq	%rbp, %rsi
	leaq	.Lstr.4(%rip), %r13
	leaq	.Lstr.5(%rip), %rbp
	jmp	.LBB0_3
.LBB0_16:                               #   in Loop: Header=BB0_4 Depth=1
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB0_22
# %bb.17:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %edx
	decl	%eax
	movl	%eax, top(%rip)
	movl	%edx, 32(%rsp)
	leaq	"??_C@_0BI@LHJBKCJD@Popped?5element?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	jmp	.LBB0_2
.LBB0_18:                               #   in Loop: Header=BB0_4 Depth=1
	movl	32(%rsp), %ecx
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	a(%rip), %rdx
	movl	%ecx, 4(%rdx,%rax,4)
	jmp	.LBB0_3
.LBB0_19:                               #   in Loop: Header=BB0_4 Depth=1
	leaq	.Lstr.11(%rip), %rcx
	.p2align	4
.LBB0_20:                               #   in Loop: Header=BB0_4 Depth=1
	callq	puts
	jmp	.LBB0_3
.LBB0_21:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB0_22:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_16-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_1-.LJTI0_0
	.long	.LBB0_21-.LJTI0_0
	.text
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
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfscanf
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
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	push                            # -- Begin function push
	.p2align	4
push:                                   # @push
# %bb.0:
	movslq	top(%rip), %rax
	cmpq	$19, %rax
	jne	.LBB3_1
# %bb.2:
	leaq	.Lstr.7(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB3_1:
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	a(%rip), %rdx
	movl	%ecx, 4(%rdx,%rax,4)
	retq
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
	incl	%eax
	retq
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
# %bb.0:
	xorl	%eax, %eax
	cmpl	$-1, top(%rip)
	sete	%al
	retq
                                        # -- End function
	.def	isFull;
	.scl	2;
	.type	32;
	.endef
	.globl	isFull                          # -- Begin function isFull
	.p2align	4
isFull:                                 # @isFull
# %bb.0:
	xorl	%eax, %eax
	cmpl	$19, top(%rip)
	sete	%al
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
	movslq	top(%rip), %rcx
	cmpq	$-1, %rcx
	je	.LBB8_2
# %bb.1:
	leaq	a(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	decl	%ecx
	movl	%ecx, top(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB8_2:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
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
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB9_2
# %bb.1:
	leaq	a(%rip), %rcx
	movl	(%rcx,%rax,4), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB9_2:
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	top(%rip), %edx
	leaq	"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	cmpl	$-1, top(%rip)
	je	.LBB10_5
# %bb.1:
	leaq	.Lstr.10(%rip), %rcx
	callq	puts
	movslq	top(%rip), %rdi
	testq	%rdi, %rdi
	js	.LBB10_4
# %bb.2:
	leaq	a(%rip), %rax
	leaq	(%rax,%rdi,4), %rbx
	incq	%rdi
	leaq	"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"(%rip), %rsi
	.p2align	4
.LBB10_3:                               # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rsi, %rcx
	callq	printf
	addq	$-4, %rbx
	decq	%rdi
	jg	.LBB10_3
.LBB10_4:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB10_5:
	leaq	.Lstr.11(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.globl	a                               # @a
	.p2align	4, 0x0
a:
	.zero	80

	.section	.rdata,"dr",discard,"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"
	.globl	"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@" # @"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@"
"??_C@_07LPHHCGHM@top?$DN?$CFd?6?$AA@":
	.asciz	"top=%d\n"

	.section	.rdata,"dr",discard,"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"
	.globl	"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@" # @"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@"
"??_C@_04NKMBPDJM@?5?$CFd?6?$AA@":
	.asciz	" %d\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Push an element on the stack"

.Lstr.1:                                # @str.1
	.asciz	"2.Pop an element from the stack"

.Lstr.2:                                # @str.2
	.asciz	"3.Display the top element"

.Lstr.3:                                # @str.3
	.asciz	"4.Display all stack elements"

.Lstr.4:                                # @str.4
	.asciz	"5.Display size of the stack"

.Lstr.5:                                # @str.5
	.asciz	"6.Quit"

.Lstr.6:                                # @str.6
	.asciz	"Wrong choice"

.Lstr.7:                                # @str.7
	.asciz	"Stack Overflow"

.Lstr.9:                                # @str.9
	.asciz	"Stack Underflow"

.Lstr.10:                               # @str.10
	.asciz	"Stack is : \n"

.Lstr.11:                               # @str.11
	.asciz	"Stack is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_jx3xbinx\\base.s" # Object name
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
