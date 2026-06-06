	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"priority-queue.c"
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	$0, front(%rip)
	leaq	.Lstr(%rip), %rbx
	leaq	.Lstr.1(%rip), %r14
	leaq	.Lstr.2(%rip), %r15
	leaq	.Lstr.3(%rip), %r13
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %r12
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	leaq	"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"(%rip), %rbp
	jmp	.LBB0_1
	.p2align	4
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_8 Depth 2
	movq	%rbx, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	printf
	movq	%rdi, %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	cmpl	$3, %eax
	ja	.LBB0_20
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r15, %r13
	movq	%r14, %r15
	movq	%rbx, %r14
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	%rdi, %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rdi, %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %esi
	movl	48(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	testq	%rax, %rax
	je	.LBB0_4
# %bb.5:                                #   in Loop: Header=BB0_1 Depth=1
	movl	%ebx, 4(%rax)
	movl	%esi, (%rax)
	movq	front(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB0_11
# %bb.6:                                #   in Loop: Header=BB0_1 Depth=1
	cmpl	(%rcx), %esi
	jge	.LBB0_7
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rcx, 8(%rax)
	movq	%rax, front(%rip)
	jmp	.LBB0_12
	.p2align	4
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
	movq	front(%rip), %rsi
	testq	%rsi, %rsi
	je	.LBB0_17
# %bb.18:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	.p2align	4
.LBB0_19:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rsi), %edx
	movl	4(%rsi), %r8d
	movq	%rbp, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_19
	jmp	.LBB0_1
	.p2align	4
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	movq	front(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB0_22
# %bb.15:                               #   in Loop: Header=BB0_1 Depth=1
	movl	4(%rcx), %esi
	movq	8(%rcx), %rax
	movq	%rax, front(%rip)
	callq	free
	leaq	"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%esi, %edx
	callq	printf
	jmp	.LBB0_1
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.9(%rip), %rcx
	callq	puts
	jmp	.LBB0_1
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	.Lstr.5(%rip), %rcx
	callq	puts
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rbx
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%r15, %r14
	movq	%r13, %r15
	leaq	.Lstr.3(%rip), %r13
	jmp	.LBB0_1
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rbx
	.p2align	4
.LBB0_8:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	cmpl	%esi, (%rcx)
	jle	.LBB0_8
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
	jmp	.LBB0_13
.LBB0_21:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_14-.LJTI0_0
	.long	.LBB0_16-.LJTI0_0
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
.seh_proc insert
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %esi
	movl	%ecx, %edi
	movl	$16, %ecx
	callq	malloc
	testq	%rax, %rax
	je	.LBB3_8
# %bb.1:
	movl	%edi, 4(%rax)
	movl	%esi, (%rax)
	movq	front(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB3_3
# %bb.2:
	cmpl	(%rcx), %esi
	jge	.LBB3_5
.LBB3_3:
	movq	%rcx, 8(%rax)
	movq	%rax, front(%rip)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.p2align	4
.LBB3_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_7
# %bb.6:                                #   in Loop: Header=BB3_5 Depth=1
	cmpl	%esi, (%rcx)
	jle	.LBB3_5
.LBB3_7:
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB3_8:
	leaq	.Lstr.5(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
# %bb.0:
	movq	$0, front(%rip)
	retq
                                        # -- End function
	.def	Delete;
	.scl	2;
	.type	32;
	.endef
	.globl	Delete                          # -- Begin function Delete
	.p2align	4
Delete:                                 # @Delete
.seh_proc Delete
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	front(%rip), %rcx
	testq	%rcx, %rcx
	je	.LBB5_2
# %bb.1:
	movl	4(%rcx), %esi
	movq	8(%rcx), %rax
	movq	%rax, front(%rip)
	callq	free
	movl	%esi, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB5_2:
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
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
	cmpq	$0, front(%rip)
	sete	%al
	retq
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	front(%rip), %rdi
	testq	%rdi, %rdi
	je	.LBB7_4
# %bb.1:
	leaq	.Lstr.7(%rip), %rcx
	callq	puts
	leaq	.Lstr.8(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"(%rip), %rsi
	.p2align	4
.LBB7_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdi), %edx
	movl	4(%rdi), %r8d
	movq	%rsi, %rcx
	callq	printf
	movq	8(%rdi), %rdi
	testq	%rdi, %rdi
	jne	.LBB7_2
# %bb.3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB7_4:
	leaq	.Lstr.9(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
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

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@"
	.globl	"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@" # @"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@"
"??_C@_0BG@LJOHMHML@Enter?5its?5priority?5?3?5?$AA@":
	.asciz	"Enter its priority : "

	.section	.rdata,"dr",discard,"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@" # @"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@"
"??_C@_0BH@OMNIPMDD@Deleted?5element?5is?5?$CFd?6?$AA@":
	.asciz	"Deleted element is %d\n"

	.bss
	.globl	front                           # @front
	.p2align	3, 0x0
front:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"
	.globl	"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@" # @"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@"
"??_C@_0BA@LOIOOOGN@?$CF5d?5?5?5?5?5?5?5?5?$CF5d?6?$AA@":
	.asciz	"%5d        %5d\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1.Insert a new element"

.Lstr.1:                                # @str.1
	.asciz	"2.Delete an element"

.Lstr.2:                                # @str.2
	.asciz	"3.Display the queue"

.Lstr.3:                                # @str.3
	.asciz	"4.Quit"

.Lstr.4:                                # @str.4
	.asciz	"Wrong choice"

.Lstr.5:                                # @str.5
	.asciz	"Memory not available"

.Lstr.6:                                # @str.6
	.asciz	"Queue Underflow"

.Lstr.7:                                # @str.7
	.asciz	"Queue is :"

.Lstr.8:                                # @str.8
	.asciz	"Priority       element"

.Lstr.9:                                # @str.9
	.asciz	"Queue is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_17f3qpbj\\base.s" # Object name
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
