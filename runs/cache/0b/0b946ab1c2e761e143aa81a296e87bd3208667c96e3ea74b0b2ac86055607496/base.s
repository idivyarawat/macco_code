	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sequential-search-sorted-array.c"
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
	subq	$256, %rsp                      # imm = 0x100
	.seh_stackalloc 256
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
	leaq	"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movl	40(%rsp), %eax
	xorl	%r8d, %r8d
	testl	%eax, %eax
	jle	.LBB0_7
	.p2align	4
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	cmpl	%edx, 48(%rsp,%r8,4)
	jge	.LBB0_7
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	incq	%r8
	cmpq	%r8, %rax
	jne	.LBB0_4
# %bb.6:                                # %.loopexit
	movl	%eax, %r8d
.LBB0_7:
	cmpl	$-1, %r8d
	je	.LBB0_9
# %bb.8:
	movl	%r8d, %eax
	cmpl	%edx, 48(%rsp,%rax,4)
	jne	.LBB0_9
# %bb.10:
	leaq	"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
                                        # kill: def $r8d killed $r8d killed $r8
	callq	printf
	jmp	.LBB0_11
.LBB0_9:
	leaq	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_11:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$256, %rsp                      # imm = 0x100
	popq	%rbx
	popq	%rdi
	popq	%rsi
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
	.def	Search;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	Search                          # -- Begin function Search
	.p2align	4
Search:                                 # @Search
# %bb.0:
	testl	%edx, %edx
	jle	.LBB3_1
# %bb.2:
	movl	%edx, %eax
	xorl	%edx, %edx
	.p2align	4
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	cmpl	%r8d, (%rcx,%rdx,4)
	jge	.LBB3_6
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	incq	%rdx
	cmpq	%rdx, %rax
	jne	.LBB3_3
# %bb.5:                                # %.loopexit
	movl	%eax, %edx
	jmp	.LBB3_6
.LBB3_1:
	xorl	%edx, %edx
.LBB3_6:
	movl	%edx, %eax
	cmpl	%r8d, (%rcx,%rax,4)
	movl	$-1, %eax
	cmovel	%edx, %eax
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

	.section	.rdata,"dr",discard,"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"
	.globl	"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@" # @"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"
"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@":
	.asciz	"Enter the value to be searched : "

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
	.asciz	"Enter the elements(in sorted order) : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_xtpa__6s\\base.s" # Object name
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
