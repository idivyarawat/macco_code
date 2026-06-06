	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"base-conversion.c"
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
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	leaq	"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@"(%rip), %rsi
	movq	%rsi, %rcx
	callq	printf
	movl	44(%rsp), %ecx
	callq	toBinary
	movl	$10, %ecx
	callq	putchar
	movq	%rsi, %rcx
	callq	printf
	movl	44(%rsp), %ecx
	movl	$2, %edx
	callq	convertBase
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	44(%rsp), %ecx
	movl	$8, %edx
	callq	convertBase
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	44(%rsp), %ecx
	movl	$16, %edx
	callq	convertBase
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$48, %rsp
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
	.def	toBinary;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	toBinary                        # -- Begin function toBinary
	.p2align	4
toBinary:                               # @toBinary
.seh_proc toBinary
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testl	%ecx, %ecx
	je	.LBB3_2
# %bb.1:
	movl	%ecx, %edi
	shrl	$31, %edi
	addl	%ecx, %edi
	movl	%edi, %eax
	sarl	%eax
	movl	%ecx, %esi
	movl	%eax, %ecx
	callq	toBinary
	andl	$-2, %edi
	subl	%edi, %esi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	movl	%esi, %edx
	callq	printf
.LBB3_2:
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	convertBase;
	.scl	2;
	.type	32;
	.endef
	.globl	convertBase                     # -- Begin function convertBase
	.p2align	4
convertBase:                            # @convertBase
.seh_proc convertBase
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testl	%ecx, %ecx
	je	.LBB4_3
# %bb.1:
	movl	%edx, %r8d
	movl	%ecx, %eax
	cltd
	idivl	%r8d
	movl	%edx, %esi
	movl	%eax, %ecx
	movl	%r8d, %edx
	callq	convertBase
	cmpl	$9, %esi
	jg	.LBB4_4
# %bb.2:
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	movl	%esi, %edx
	callq	printf
.LBB4_3:
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB4_4:
	addl	$55, %esi
	movl	%esi, %ecx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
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
	.section	.rdata,"dr",discard,"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@"
	.globl	"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@" # @"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@"
"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@":
	.asciz	"Enter a positive decimal number : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@"
	.globl	"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@" # @"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@"
"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@":
	.asciz	"Binary form : "

	.section	.rdata,"dr",discard,"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"
	.globl	"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@" # @"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"
"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@":
	.asciz	"Octal form : "

	.section	.rdata,"dr",discard,"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"
	.globl	"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@" # @"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"
"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@":
	.asciz	"Hexadecimal form : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_6qpfbc10\\base.s" # Object name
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
