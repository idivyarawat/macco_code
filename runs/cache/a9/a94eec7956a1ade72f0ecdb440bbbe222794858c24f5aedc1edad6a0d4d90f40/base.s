	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"euclids-algorithm.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BM@MELFIFPB@Enter?5values?5for?5a?5and?5b?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04LLKPOCGK@?$CFd?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	leaq	32(%rsp), %r8
	callq	scanf
	movl	32(%rsp), %r8d
	movl	36(%rsp), %r10d
	movl	%r10d, %r9d
	testl	%r8d, %r8d
	je	.LBB0_3
# %bb.1:                                # %.preheader
	movl	%r8d, %edx
	movl	%r10d, %eax
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movl	%edx, %r9d
	cltd
	idivl	%r9d
	movl	%r9d, %eax
	testl	%edx, %edx
	jne	.LBB0_2
.LBB0_3:
	leaq	"??_C@_0BI@BHMBFCJI@GCD?5of?5?$CFd?5and?5?$CFd?5is?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%r10d, %edx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	.def	GCD;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	GCD                             # -- Begin function GCD
	.p2align	4
GCD:                                    # @GCD
# %bb.0:
	movl	%ecx, %eax
	testl	%edx, %edx
	je	.LBB3_3
	.p2align	4
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	%edx, %ecx
	cltd
	idivl	%ecx
	movl	%ecx, %eax
	testl	%edx, %edx
	jne	.LBB3_1
# %bb.2:
	movl	%ecx, %eax
.LBB3_3:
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
	.section	.rdata,"dr",discard,"??_C@_0BM@MELFIFPB@Enter?5values?5for?5a?5and?5b?5?3?5?$AA@"
	.globl	"??_C@_0BM@MELFIFPB@Enter?5values?5for?5a?5and?5b?5?3?5?$AA@" # @"??_C@_0BM@MELFIFPB@Enter?5values?5for?5a?5and?5b?5?3?5?$AA@"
"??_C@_0BM@MELFIFPB@Enter?5values?5for?5a?5and?5b?5?3?5?$AA@":
	.asciz	"Enter values for a and b : "

	.section	.rdata,"dr",discard,"??_C@_04LLKPOCGK@?$CFd?$CFd?$AA@"
	.globl	"??_C@_04LLKPOCGK@?$CFd?$CFd?$AA@" # @"??_C@_04LLKPOCGK@?$CFd?$CFd?$AA@"
"??_C@_04LLKPOCGK@?$CFd?$CFd?$AA@":
	.asciz	"%d%d"

	.section	.rdata,"dr",discard,"??_C@_0BI@BHMBFCJI@GCD?5of?5?$CFd?5and?5?$CFd?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BI@BHMBFCJI@GCD?5of?5?$CFd?5and?5?$CFd?5is?5?$CFd?6?$AA@" # @"??_C@_0BI@BHMBFCJI@GCD?5of?5?$CFd?5and?5?$CFd?5is?5?$CFd?6?$AA@"
"??_C@_0BI@BHMBFCJI@GCD?5of?5?$CFd?5and?5?$CFd?5is?5?$CFd?6?$AA@":
	.asciz	"GCD of %d and %d is %d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_x5c7qc_u\\base.s" # Object name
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
