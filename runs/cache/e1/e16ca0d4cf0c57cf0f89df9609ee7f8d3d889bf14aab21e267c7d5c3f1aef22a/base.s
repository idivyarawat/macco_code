	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"display-numbers-1toN.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %esi
	testl	%esi, %esi
	je	.LBB0_3
# %bb.1:                                # %.preheader
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
	decl	%esi
	jne	.LBB0_2
.LBB0_3:
	movl	$10, %ecx
	callq	putchar
	movl	36(%rsp), %ecx
	callq	print2
	movl	$10, %ecx
	callq	putchar
	movl	36(%rsp), %eax
	testl	%eax, %eax
	je	.LBB0_4
# %bb.5:
	leal	-1(%rax), %ecx
	movl	%ecx, %edx
	imull	%ecx, %edx
	addl	%eax, %edx
	addl	$-2, %eax
	imulq	%rcx, %rax
	shrq	%rax
	subl	%eax, %edx
	jmp	.LBB0_6
.LBB0_4:
	xorl	%edx, %edx
.LBB0_6:
	leaq	"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	callq	series
	leaq	"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	.def	print1;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	print1                          # -- Begin function print1
	.p2align	4
print1:                                 # @print1
.seh_proc print1
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testl	%ecx, %ecx
	je	.LBB3_3
# %bb.1:                                # %.preheader
	movl	%ecx, %esi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
	decl	%esi
	jne	.LBB3_2
.LBB3_3:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	print2;
	.scl	2;
	.type	32;
	.endef
	.globl	print2                          # -- Begin function print2
	.p2align	4
print2:                                 # @print2
.seh_proc print2
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testl	%ecx, %ecx
	je	.LBB4_2
# %bb.1:
	movl	%ecx, %esi
	leal	-1(%rsi), %ecx
	callq	print2
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	movl	%esi, %edx
	callq	printf
.LBB4_2:
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sum;
	.scl	2;
	.type	32;
	.endef
	.globl	sum                             # -- Begin function sum
	.p2align	4
sum:                                    # @sum
# %bb.0:
                                        # kill: def $ecx killed $ecx def $rcx
	testl	%ecx, %ecx
	je	.LBB5_1
# %bb.2:
	leal	-1(%rcx), %edx
	movl	%edx, %eax
	imull	%edx, %eax
	addl	%ecx, %eax
	addl	$-2, %ecx
	imulq	%rdx, %rcx
	shrq	%rcx
	subl	%ecx, %eax
	retq
.LBB5_1:
	xorl	%eax, %eax
	retq
                                        # -- End function
	.def	series;
	.scl	2;
	.type	32;
	.endef
	.globl	series                          # -- Begin function series
	.p2align	4
series:                                 # @series
.seh_proc series
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testl	%ecx, %ecx
	je	.LBB6_1
# %bb.3:
	movl	%ecx, %esi
	leal	-1(%rsi), %ecx
	callq	series
	movl	%eax, %edi
	addl	%esi, %edi
	leaq	"??_C@_05HEEADJMJ@?$CFd?5?$CL?5?$AA@"(%rip), %rcx
	movl	%esi, %edx
	callq	printf
	jmp	.LBB6_2
.LBB6_1:
	xorl	%edi, %edi
.LBB6_2:
	movl	%edi, %eax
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
	.section	.rdata,"dr",discard,"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@"
	.globl	"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@" # @"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@"
"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@":
	.asciz	"Enter value of n : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@" # @"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@"
"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Sum = %d\n"

	.section	.rdata,"dr",discard,"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@" # @"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@"
"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@":
	.asciz	"\b\b = %d\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_05HEEADJMJ@?$CFd?5?$CL?5?$AA@"
	.globl	"??_C@_05HEEADJMJ@?$CFd?5?$CL?5?$AA@" # @"??_C@_05HEEADJMJ@?$CFd?5?$CL?5?$AA@"
"??_C@_05HEEADJMJ@?$CFd?5?$CL?5?$AA@":
	.asciz	"%d + "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_hobncill\\base.s" # Object name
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
