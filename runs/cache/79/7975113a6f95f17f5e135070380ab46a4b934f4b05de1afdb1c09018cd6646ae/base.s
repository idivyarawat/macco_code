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
	leaq	"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rsi
	movq	%rsi, %rdx
	callq	scanf
	leaq	"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@"(%rip), %rdi
	movq	%rdi, %rcx
	callq	printf
	movl	(%rsi), %ecx
	callq	toBinary
	movl	$10, %ecx
	callq	putchar
	movq	%rdi, %rcx
	callq	printf
	movl	(%rsi), %ecx
	movl	$2, %edx
	callq	convertBase
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	(%rsi), %ecx
	movl	$8, %edx
	callq	convertBase
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	(%rsi), %ecx
	movl	$16, %edx
	callq	convertBase
	movl	$10, %ecx
	callq	putchar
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
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfscanf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
toBinary:                               # @toBinary
.seh_proc toBinary
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testl	%ecx, %ecx
	je	.LBB3_2
# %bb.1:
	movl	$2, %r8d
	movl	%ecx, %eax
	cltd
	idivl	%r8d
	movl	%edx, %esi
	movl	%eax, %ecx
	callq	toBinary
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	movl	%esi, %edx
	callq	printf
.LBB3_2:
	nop
	.seh_startepilogue
	addq	$32, %rsp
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
__local_stdio_printf_options:           # @__local_stdio_printf_options
# %bb.0:
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vfscanf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfscanf_l
	.globl	_vfscanf_l                      # -- Begin function _vfscanf_l
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__local_stdio_scanf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_scanf_options
	.globl	__local_stdio_scanf_options     # -- Begin function __local_stdio_scanf_options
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
	.byte	0                               # Object name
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
	.addrsig
	.addrsig_sym __local_stdio_printf_options._OptionsStorage
	.addrsig_sym __local_stdio_scanf_options._OptionsStorage
