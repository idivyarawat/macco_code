	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"loop.c"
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
	movl	$0, 36(%rsp)
	movl	$200000000, %eax                # imm = 0xBEBC200
	movl	$3, %ecx
	xorl	%edx, %edx
	.p2align	4
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	%ecx, %r8d
	imulq	$613566757, %r8, %r9            # imm = 0x24924925
	shrq	$32, %r9
	movl	%ecx, %r8d
	subl	%r9d, %r8d
	shrl	%r8d
	addl	%r9d, %r8d
	shrl	$2, %r8d
	leal	(,%r8,8), %r9d
	subl	%r9d, %r8d
	movl	%edx, %r9d
	imulq	$613566757, %r9, %r9            # imm = 0x24924925
	shrq	$32, %r9
	movl	%edx, %r10d
	subl	%r9d, %r10d
	shrl	%r10d
	addl	%r9d, %r10d
	shrl	$2, %r10d
	leal	(,%r10,8), %r9d
	subl	%r9d, %r10d
	addl	%edx, %r10d
	addl	%r10d, 36(%rsp)
	addl	%ecx, %r8d
	addl	%r8d, 36(%rsp)
	addl	$6, %ecx
	addl	$6, %edx
	addl	$-2, %eax
	jne	.LBB0_1
# %bb.2:
	movl	36(%rsp), %edx
	leaq	"??_C@_04BKGAFJDP@?$CFd?2n?$AA@"(%rip), %rcx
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
	.section	.rdata,"dr",discard,"??_C@_04BKGAFJDP@?$CFd?2n?$AA@"
	.globl	"??_C@_04BKGAFJDP@?$CFd?2n?$AA@" # @"??_C@_04BKGAFJDP@?$CFd?2n?$AA@"
"??_C@_04BKGAFJDP@?$CFd?2n?$AA@":
	.asciz	"%d\\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_ms3ckmnl\\base.s" # Object name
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
