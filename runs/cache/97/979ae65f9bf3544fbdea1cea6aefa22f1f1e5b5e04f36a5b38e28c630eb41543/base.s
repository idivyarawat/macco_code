	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merging-sorted-lists2.c"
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
	callq	createSortedList
	movq	%rax, %rsi
	callq	createSortedList
	movq	%rax, %rdi
	leaq	"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	testq	%rsi, %rsi
	je	.LBB0_22
# %bb.1:
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	movq	%rsi, %r14
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%r14), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%r14), %r14
	testq	%r14, %r14
	jne	.LBB0_2
# %bb.3:
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	testq	%rdi, %rdi
	je	.LBB0_23
.LBB0_5:
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	movq	%rdi, %r14
	.p2align	4
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	movl	(%r14), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%r14), %r14
	testq	%r14, %r14
	jne	.LBB0_6
# %bb.7:
	movl	$10, %ecx
	callq	putchar
	movl	(%rsi), %eax
	cmpl	(%rdi), %eax
	jle	.LBB0_9
.LBB0_10:
	movq	8(%rdi), %rcx
	movq	%rsi, %rax
	movq	%rdi, %rsi
	jmp	.LBB0_11
.LBB0_22:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	testq	%rdi, %rdi
	jne	.LBB0_5
.LBB0_23:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	(%rsi), %eax
	cmpl	(%rdi), %eax
	jg	.LBB0_10
.LBB0_9:
	movq	8(%rsi), %rax
	movq	%rdi, %rcx
.LBB0_11:
	testq	%rax, %rax
	setne	%dl
	testq	%rcx, %rcx
	setne	%r8b
	andb	%dl, %r8b
	cmpb	$1, %r8b
	jne	.LBB0_12
# %bb.13:                               # %.preheader
	movq	%rsi, %rdx
	.p2align	4
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	movl	(%rax), %r8d
	cmpl	(%rcx), %r8d
	jle	.LBB0_15
# %bb.16:                               #   in Loop: Header=BB0_14 Depth=1
	movq	%rcx, 8(%rdx)
	movq	8(%rcx), %r8
	movq	%rax, %r9
	movq	%rcx, %rdx
	testq	%r9, %r9
	jne	.LBB0_18
	jmp	.LBB0_19
	.p2align	4
.LBB0_15:                               #   in Loop: Header=BB0_14 Depth=1
	movq	%rax, 8(%rdx)
	movq	8(%rax), %r9
	movq	%rcx, %r8
	movq	%rax, %rdx
	testq	%r9, %r9
	je	.LBB0_19
.LBB0_18:                               #   in Loop: Header=BB0_14 Depth=1
	movq	%r9, %rax
	movq	%r8, %rcx
	testq	%r8, %r8
	jne	.LBB0_14
	jmp	.LBB0_19
.LBB0_12:
	movq	%rcx, %r8
	movq	%rax, %r9
	movq	%rsi, %rdx
.LBB0_19:
	testq	%r9, %r9
	cmovneq	%r9, %r8
	movq	%r8, 8(%rdx)
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_20
# %bb.21:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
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
	.def	createSortedList;
	.scl	2;
	.type	32;
	.endef
	.globl	createSortedList                # -- Begin function createSortedList
	.p2align	4
createSortedList:                       # @createSortedList
.seh_proc createSortedList
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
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
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	cmpl	$0, 32(%rsp)
	jle	.LBB1_1
# %bb.2:                                # %.preheader1
	movl	$1, %r14d
	xorl	%r15d, %r15d
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rsi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	leaq	36(%rsp), %rbx
	jmp	.LBB1_3
	.p2align	4
.LBB1_5:                                #   in Loop: Header=BB1_3 Depth=1
	movq	%r15, 8(%rax)
	movq	%rax, %r15
	cmpl	32(%rsp), %r14d
	leal	1(%r14), %ecx
	movl	%ecx, %r14d
	jge	.LBB1_10
.LBB1_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_6 Depth 2
	movq	%rsi, %rcx
	callq	printf
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	scanf
	movl	36(%rsp), %ebp
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	testq	%r15, %r15
	je	.LBB1_5
# %bb.4:                                #   in Loop: Header=BB1_3 Depth=1
	movq	%r15, %rcx
	cmpl	(%r15), %ebp
	jl	.LBB1_5
	.p2align	4
.LBB1_6:                                #   Parent Loop BB1_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB1_8
# %bb.7:                                #   in Loop: Header=BB1_6 Depth=2
	cmpl	%ebp, (%rcx)
	jl	.LBB1_6
.LBB1_8:                                #   in Loop: Header=BB1_3 Depth=1
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
	movq	%r15, %rax
	cmpl	32(%rsp), %r14d
	leal	1(%r14), %ecx
	movl	%ecx, %r14d
	jl	.LBB1_3
	jmp	.LBB1_10
.LBB1_1:
	xorl	%eax, %eax
.LBB1_10:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB3_4
# %bb.1:
	movq	%rcx, %rsi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB3_2
# %bb.3:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB3_4:
	leaq	.Lstr(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
# %bb.0:
	movq	%rcx, %rax
	movl	(%rcx), %ecx
	cmpl	(%rdx), %ecx
	jle	.LBB4_1
# %bb.2:
	movq	8(%rdx), %r8
	movq	%rax, %rcx
	movq	%rdx, %rax
	jmp	.LBB4_3
.LBB4_1:
	movq	8(%rax), %rcx
	movq	%rdx, %r8
.LBB4_3:
	testq	%rcx, %rcx
	setne	%dl
	testq	%r8, %r8
	setne	%r9b
	andb	%dl, %r9b
	cmpb	$1, %r9b
	jne	.LBB4_4
# %bb.5:                                # %.preheader
	movq	%rax, %rdx
	.p2align	4
.LBB4_6:                                # =>This Inner Loop Header: Depth=1
	movl	(%rcx), %r9d
	cmpl	(%r8), %r9d
	jle	.LBB4_7
# %bb.8:                                #   in Loop: Header=BB4_6 Depth=1
	movq	%r8, 8(%rdx)
	movq	8(%r8), %r9
	movq	%rcx, %r10
	movq	%r8, %rdx
	testq	%r10, %r10
	jne	.LBB4_10
	jmp	.LBB4_11
	.p2align	4
.LBB4_7:                                #   in Loop: Header=BB4_6 Depth=1
	movq	%rcx, 8(%rdx)
	movq	8(%rcx), %r10
	movq	%r8, %r9
	movq	%rcx, %rdx
	testq	%r10, %r10
	je	.LBB4_11
.LBB4_10:                               #   in Loop: Header=BB4_6 Depth=1
	movq	%r10, %rcx
	movq	%r9, %r8
	testq	%r9, %r9
	jne	.LBB4_6
.LBB4_11:
	testq	%r10, %r10
	cmovneq	%r10, %r9
	movq	%r9, 8(%rdx)
	retq
.LBB4_4:
	movq	%r8, %r9
	movq	%rcx, %r10
	movq	%rax, %rdx
	testq	%r10, %r10
	cmovneq	%r10, %r9
	movq	%r9, 8(%rdx)
	retq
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
	.def	insertInOrder;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInOrder                   # -- Begin function insertInOrder
	.p2align	4
insertInOrder:                          # @insertInOrder
.seh_proc insertInOrder
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %edi
	movq	%rcx, %rsi
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	testq	%rsi, %rsi
	je	.LBB6_2
# %bb.1:
	cmpl	(%rsi), %edi
	jge	.LBB6_4
.LBB6_2:
	movq	%rsi, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB6_4:
	movq	%rsi, %rcx
	.p2align	4
.LBB6_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB6_7
# %bb.6:                                #   in Loop: Header=BB6_5 Depth=1
	cmpl	%edi, (%rcx)
	jl	.LBB6_5
.LBB6_7:
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	.section	.rdata,"dr",discard,"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"
	.globl	"??_C@_08CDMMFPFP@List1?5?3?5?$AA@" # @"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"
"??_C@_08CDMMFPFP@List1?5?3?5?$AA@":
	.asciz	"List1 : "

	.section	.rdata,"dr",discard,"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"
	.globl	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@" # @"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"
"??_C@_08GEGMCFIP@List2?5?3?5?$AA@":
	.asciz	"List2 : "

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"List is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_v4o4t28d\\base.s" # Object name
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
