	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"exponentiation.c"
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
	subq	$64, %rsp
	.seh_stackalloc 64
	movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 48
	.seh_endprologue
	leaq	"??_C@_0BM@NEPOJCLO@Enter?5values?5for?5x?5and?5n?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_05JAALMNKC@?$CFf?5?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	leaq	40(%rsp), %r8
	callq	scanf
	movl	40(%rsp), %esi
	movss	44(%rsp), %xmm6                 # xmm6 = mem[0],zero,zero,zero
	movaps	%xmm6, %xmm0
	movl	%esi, %edx
	callq	power
	cvtss2sd	%xmm0, %xmm3
	cvtss2sd	%xmm6, %xmm1
	leaq	"??_C@_0M@BAACBEKK@?$CFf?$FO?$CFd?5?$DN?5?$CFf?6?$AA@"(%rip), %rcx
	movq	%xmm1, %rdx
	movl	%esi, %r8d
	movq	%xmm3, %r9
	callq	printf
	xorl	%eax, %eax
	movaps	48(%rsp), %xmm6                 # 16-byte Reload
	.seh_startepilogue
	addq	$64, %rsp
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
	.def	power;
	.scl	2;
	.type	32;
	.endef
	.globl	__real@3f800000                 # -- Begin function power
	.section	.rdata,"dr",discard,__real@3f800000
	.p2align	2, 0x0
__real@3f800000:
	.long	0x3f800000                      # float 1
	.text
	.globl	power
	.p2align	4
power:                                  # @power
.seh_proc power
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 32
	.seh_endprologue
	testl	%edx, %edx
	je	.LBB3_1
# %bb.3:
	decl	%edx
	movaps	%xmm0, %xmm6
	callq	power
	mulss	%xmm6, %xmm0
	movaps	32(%rsp), %xmm6                 # 16-byte Reload
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.LBB3_1:
	movss	__real@3f800000(%rip), %xmm0    # xmm0 = [1.0E+0,0.0E+0,0.0E+0,0.0E+0]
	movaps	32(%rsp), %xmm6                 # 16-byte Reload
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
	.section	.rdata,"dr",discard,"??_C@_0BM@NEPOJCLO@Enter?5values?5for?5x?5and?5n?5?3?5?$AA@"
	.globl	"??_C@_0BM@NEPOJCLO@Enter?5values?5for?5x?5and?5n?5?3?5?$AA@" # @"??_C@_0BM@NEPOJCLO@Enter?5values?5for?5x?5and?5n?5?3?5?$AA@"
"??_C@_0BM@NEPOJCLO@Enter?5values?5for?5x?5and?5n?5?3?5?$AA@":
	.asciz	"Enter values for x and n : "

	.section	.rdata,"dr",discard,"??_C@_05JAALMNKC@?$CFf?5?$CFd?$AA@"
	.globl	"??_C@_05JAALMNKC@?$CFf?5?$CFd?$AA@" # @"??_C@_05JAALMNKC@?$CFf?5?$CFd?$AA@"
"??_C@_05JAALMNKC@?$CFf?5?$CFd?$AA@":
	.asciz	"%f %d"

	.section	.rdata,"dr",discard,"??_C@_0M@BAACBEKK@?$CFf?$FO?$CFd?5?$DN?5?$CFf?6?$AA@"
	.globl	"??_C@_0M@BAACBEKK@?$CFf?$FO?$CFd?5?$DN?5?$CFf?6?$AA@" # @"??_C@_0M@BAACBEKK@?$CFf?$FO?$CFd?5?$DN?5?$CFf?6?$AA@"
"??_C@_0M@BAACBEKK@?$CFf?$FO?$CFd?5?$DN?5?$CFf?6?$AA@":
	.asciz	"%f^%d = %f\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_2jmq1v66\\base.s" # Object name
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
	.globl	_fltused
