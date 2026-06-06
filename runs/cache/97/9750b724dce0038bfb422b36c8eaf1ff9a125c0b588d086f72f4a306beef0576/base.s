	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"selection-sort.c"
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
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$448, %rsp                      # imm = 0x1C0
	.seh_stackalloc 448
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	cmpl	$0, 44(%rsp)
	jle	.LBB0_24
# %bb.1:                                # %.preheader6
	leaq	48(%rsp), %rsi
	xorl	%edi, %edi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rbx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	incq	%rdi
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	scanf
	movslq	44(%rsp), %rax
	addq	$4, %rsi
	cmpq	%rax, %rdi
	jl	.LBB0_2
# %bb.3:
	cmpl	$2, %eax
	jl	.LBB0_24
# %bb.4:
	leal	-1(%rax), %ecx
	leaq	-2(%rax), %rdx
	leal	3(%rax), %r8d
	movl	$1, %r9d
	xorl	%r10d, %r10d
	jmp	.LBB0_5
	.p2align	4
.LBB0_23:                               #   in Loop: Header=BB0_5 Depth=1
	incq	%r10
	incq	%r9
	addb	$3, %r8b
	cmpq	%rcx, %r10
	je	.LBB0_24
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_12 Depth 2
	movzbl	%r8b, %r8d
	andl	$3, %r8d
	movl	%r10d, %r11d
	notl	%r11d
	addl	%eax, %r11d
	testb	$3, %r11b
	je	.LBB0_6
# %bb.7:                                # %.preheader3
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	%r8, %rsi
	movq	%r9, %r11
	movl	%r10d, %ebx
	jmp	.LBB0_8
	.p2align	4
.LBB0_10:                               #   in Loop: Header=BB0_8 Depth=2
	incq	%r11
	movl	%edi, %ebx
	decq	%rsi
	je	.LBB0_11
.LBB0_8:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	48(%rsp,%r11,4), %ebp
	movslq	%ebx, %r14
	movl	%r11d, %edi
	cmpl	48(%rsp,%r14,4), %ebp
	jl	.LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	movl	%ebx, %edi
	jmp	.LBB0_10
	.p2align	4
.LBB0_6:                                #   in Loop: Header=BB0_5 Depth=1
	movq	%r9, %r11
	movl	%r10d, %edi
.LBB0_11:                               #   in Loop: Header=BB0_5 Depth=1
	movq	%rdx, %rbx
	subq	%r10, %rbx
	movl	%edi, %esi
	cmpq	$3, %rbx
	jae	.LBB0_12
.LBB0_21:                               #   in Loop: Header=BB0_5 Depth=1
	movl	%esi, %r11d
	cmpq	%r11, %r10
	je	.LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_5 Depth=1
	movl	48(%rsp,%r10,4), %r11d
	movslq	%esi, %rsi
	movl	48(%rsp,%rsi,4), %edi
	movl	%edi, 48(%rsp,%r10,4)
	movl	%r11d, 48(%rsp,%rsi,4)
	jmp	.LBB0_23
	.p2align	4
.LBB0_20:                               #   in Loop: Header=BB0_12 Depth=2
	addq	$4, %r11
	movl	%esi, %edi
	cmpq	%rax, %r11
	je	.LBB0_21
.LBB0_12:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%edi, %rbx
	movl	48(%rsp,%r11,4), %ebp
	movl	%r11d, %esi
	cmpl	48(%rsp,%rbx,4), %ebp
	jge	.LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_12 Depth=2
	movl	52(%rsp,%r11,4), %edi
	movslq	%esi, %rbx
	cmpl	48(%rsp,%rbx,4), %edi
	jl	.LBB0_15
.LBB0_16:                               #   in Loop: Header=BB0_12 Depth=2
	movl	56(%rsp,%r11,4), %edi
	movslq	%esi, %rbx
	cmpl	48(%rsp,%rbx,4), %edi
	jl	.LBB0_17
.LBB0_18:                               #   in Loop: Header=BB0_12 Depth=2
	movl	60(%rsp,%r11,4), %edi
	movslq	%esi, %rbx
	cmpl	48(%rsp,%rbx,4), %edi
	jge	.LBB0_20
	jmp	.LBB0_19
	.p2align	4
.LBB0_13:                               #   in Loop: Header=BB0_12 Depth=2
	movl	%edi, %esi
	movl	52(%rsp,%r11,4), %edi
	movslq	%esi, %rbx
	cmpl	48(%rsp,%rbx,4), %edi
	jge	.LBB0_16
.LBB0_15:                               #   in Loop: Header=BB0_12 Depth=2
	leal	1(%r11), %esi
	movl	56(%rsp,%r11,4), %edi
	movslq	%esi, %rbx
	cmpl	48(%rsp,%rbx,4), %edi
	jge	.LBB0_18
.LBB0_17:                               #   in Loop: Header=BB0_12 Depth=2
	leal	2(%r11), %esi
	movl	60(%rsp,%r11,4), %edi
	movslq	%esi, %rbx
	cmpl	48(%rsp,%rbx,4), %edi
	jge	.LBB0_20
.LBB0_19:                               #   in Loop: Header=BB0_12 Depth=2
	leal	3(%r11), %esi
	jmp	.LBB0_20
.LBB0_24:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_27
# %bb.25:                               # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jl	.LBB0_26
.LBB0_27:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$448, %rsp                      # imm = 0x1C0
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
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

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted array is : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_ftz8roxe\\base.s" # Object name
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
