	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"recursive-binary-search.c"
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$448, %rsp                      # imm = 0x1C0
	.seh_stackalloc 448
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 40(%rsp)
	jle	.LBB0_3
# %bb.1:                                # %.preheader
	leaq	48(%rsp), %rsi
	xorl	%ebx, %ebx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	callq	scanf
	incq	%rbx
	movslq	40(%rsp), %rax
	addq	$4, %rsi
	cmpq	%rax, %rbx
	jl	.LBB0_2
.LBB0_3:
	leaq	"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movl	40(%rsp), %eax
	testl	%eax, %eax
	jle	.LBB0_10
# %bb.4:
	decl	%eax
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	leal	(%rax,%rcx), %r9d
	movl	%r9d, %r8d
	shrl	$31, %r8d
	addl	%r9d, %r8d
	sarl	%r8d
	movslq	%r8d, %r10
	cmpl	48(%rsp,%r10,4), %edx
	jg	.LBB0_6
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	jge	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_5 Depth=1
	leal	-1(%r8), %eax
	cmpl	%r8d, %ecx
	jl	.LBB0_5
	jmp	.LBB0_10
.LBB0_6:                                #   in Loop: Header=BB0_5 Depth=1
	leal	1(%r8), %ecx
	cmpl	%eax, %r8d
	jl	.LBB0_5
	jmp	.LBB0_10
.LBB0_9:
	addl	$3, %r9d
	cmpl	$1, %r9d
	ja	.LBB0_11
.LBB0_10:
	leaq	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_12:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$448, %rsp                      # imm = 0x1C0
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB0_11:
	leaq	"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
                                        # kill: def $r8d killed $r8d killed $r8
	callq	printf
	jmp	.LBB0_12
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
	.def	Search;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	Search                          # -- Begin function Search
	.p2align	4
Search:                                 # @Search
# %bb.0:
                                        # kill: def $edx killed $edx def $rdx
	movl	$-1, %eax
	testl	%edx, %edx
	jle	.LBB3_7
# %bb.1:
	decl	%edx
	xorl	%r9d, %r9d
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	leal	(%rdx,%r9), %r11d
	movl	%r11d, %r10d
	shrl	$31, %r10d
	addl	%r11d, %r10d
	sarl	%r10d
	movslq	%r10d, %r11
	cmpl	(%rcx,%r11,4), %r8d
	jg	.LBB3_3
# %bb.4:                                #   in Loop: Header=BB3_2 Depth=1
	jge	.LBB3_5
# %bb.6:                                #   in Loop: Header=BB3_2 Depth=1
	leal	-1(%r10), %edx
	cmpl	%r10d, %r9d
	jl	.LBB3_2
	jmp	.LBB3_7
.LBB3_3:                                #   in Loop: Header=BB3_2 Depth=1
	leal	1(%r10), %r9d
	cmpl	%edx, %r10d
	jl	.LBB3_2
.LBB3_7:
	retq
.LBB3_5:
	movl	%r10d, %eax
	retq
                                        # -- End function
	.def	SearchR;
	.scl	2;
	.type	32;
	.endef
	.globl	SearchR                         # -- Begin function SearchR
	.p2align	4
SearchR:                                # @SearchR
# %bb.0:
                                        # kill: def $r8d killed $r8d def $r8
                                        # kill: def $edx killed $edx def $rdx
	movl	$-1, %eax
	cmpl	%r8d, %edx
	jle	.LBB4_1
.LBB4_6:
	retq
	.p2align	4
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leal	(%r8,%rdx), %r11d
	movl	%r11d, %r10d
	shrl	$31, %r10d
	addl	%r11d, %r10d
	sarl	%r10d
	movslq	%r10d, %r11
	cmpl	(%rcx,%r11,4), %r9d
	jg	.LBB4_2
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	jge	.LBB4_4
# %bb.5:                                #   in Loop: Header=BB4_1 Depth=1
	leal	-1(%r10), %r8d
	cmpl	%r10d, %edx
	jl	.LBB4_1
	jmp	.LBB4_6
.LBB4_2:                                #   in Loop: Header=BB4_1 Depth=1
	leal	1(%r10), %edx
	cmpl	%r8d, %r10d
	jl	.LBB4_1
	jmp	.LBB4_6
.LBB4_4:
	movl	%r10d, %eax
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

	.section	.rdata,"dr",discard,"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@"
	.globl	"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@" # @"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@"
"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@":
	.asciz	"Enter the item to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"
	.globl	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@" # @"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"
"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@":
	.asciz	"%d not found in array\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@" # @"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"
"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@":
	.asciz	"%d found at index %d\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Enter the elements in sorted order : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_1fcjutin\\base.s" # Object name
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
