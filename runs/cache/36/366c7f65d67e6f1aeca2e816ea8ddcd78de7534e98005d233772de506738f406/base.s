	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sorted-linked-list.c"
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
	xorl	%esi, %esi
	leaq	.Lstr(%rip), %rbx
	leaq	.Lstr.3(%rip), %r14
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r15
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r12
	leaq	36(%rsp), %r13
	leaq	.LJTI0_0(%rip), %rdi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rbp
	jmp	.LBB0_1
	.p2align	4
.LBB0_21:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_5 Depth 2
	movq	%rbx, %rcx
	callq	puts
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	printf
	movq	%r12, %rcx
	movq	%r13, %rdx
	callq	scanf
	movl	36(%rsp), %eax
	decl	%eax
	cmpl	$3, %eax
	ja	.LBB0_21
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	(%rdi,%rax,4), %rax
	addq	%rdi, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	testq	%rsi, %rsi
	je	.LBB0_7
# %bb.4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rbx
	.p2align	4
.LBB0_5:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rbx), %edx
	movq	%rbp, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.LBB0_5
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.5(%rip), %rcx
	leaq	.Lstr(%rip), %rbx
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	callq	puts
	jmp	.LBB0_1
	.p2align	4
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	movq	%r12, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	testq	%rsi, %rsi
	je	.LBB0_23
# %bb.15:                               # %.preheader1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %edx
	movl	$1, %r8d
	movq	%rsi, %rax
	.p2align	4
.LBB0_16:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpl	%edx, (%rax)
	jge	.LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	incl	%r8d
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.LBB0_16
	jmp	.LBB0_19
	.p2align	4
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%r12, %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	movl	%ebx, (%rax)
	testq	%rsi, %rsi
	je	.LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, %rcx
	cmpl	(%rsi), %ebx
	jl	.LBB0_10
	.p2align	4
.LBB0_11:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=2
	cmpl	%ebx, (%rcx)
	jle	.LBB0_11
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
	leaq	.Lstr(%rip), %rbx
	jmp	.LBB0_1
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	jne	.LBB0_19
# %bb.20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_19:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rsi, 8(%rax)
	movq	%rax, %rsi
	leaq	.Lstr(%rip), %rbx
	jmp	.LBB0_1
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	xorl	%esi, %esi
	jmp	.LBB0_1
.LBB0_22:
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
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_14-.LJTI0_0
	.long	.LBB0_22-.LJTI0_0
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB3_1
# %bb.2:
	movq	%rcx, %rsi
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rbx
	leaq	.Lstr.5(%rip), %rdi
	.p2align	4
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB3_3
	jmp	.LBB3_4
.LBB3_1:
	leaq	.Lstr.7(%rip), %rdi
.LBB3_4:
	movq	%rdi, %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	insertInOrder;
	.scl	2;
	.type	32;
	.endef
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
	je	.LBB4_2
# %bb.1:
	cmpl	(%rsi), %edi
	jge	.LBB4_4
.LBB4_2:
	movq	%rsi, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB4_4:
	movq	%rsi, %rcx
	.p2align	4
.LBB4_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB4_7
# %bb.6:                                #   in Loop: Header=BB4_5 Depth=1
	cmpl	%edi, (%rcx)
	jle	.LBB4_5
.LBB4_7:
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
	testq	%rcx, %rcx
	je	.LBB5_8
# %bb.1:                                # %.preheader
	movl	$1, %r8d
	.p2align	4
.LBB5_2:                                # =>This Inner Loop Header: Depth=1
	cmpl	%edx, (%rcx)
	jge	.LBB5_4
# %bb.3:                                #   in Loop: Header=BB5_2 Depth=1
	incl	%r8d
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB5_2
	jmp	.LBB5_5
.LBB5_8:
	leaq	.Lstr.7(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	jmp	puts                            # TAILCALL
.LBB5_4:
	jne	.LBB5_5
# %bb.7:
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB5_5:
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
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

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
	.globl	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" # @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@":
	.asciz	"Enter the element to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"
	.globl	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" # @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"
"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@":
	.asciz	"%d not found in list\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" # @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"
"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@":
	.asciz	"%d is at position %d\n"

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Display List"

.Lstr.1:                                # @str.1
	.asciz	"2.Insert a new node"

.Lstr.2:                                # @str.2
	.asciz	"3.Search"

.Lstr.3:                                # @str.3
	.asciz	"4.Exit"

.Lstr.4:                                # @str.4
	.asciz	"Wrong choice"

.Lstr.5:                                # @str.5
	.asciz	"\n"

.Lstr.7:                                # @str.7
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base__pvzumsd\\base.s" # Object name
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
