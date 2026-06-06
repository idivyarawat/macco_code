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
.Lfunc_begin0:
.seh_proc main
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0CD@KDGMICBJ@Enter?5a?5positive?5decimal?5number?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	callq	toBinary
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0P@FBKDBGAL@Binary?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	movl	$2, %edx
	callq	convertBase
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	movl	$8, %edx
	callq	convertBase
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	movl	$16, %edx
	callq	convertBase
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end0:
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
.Lfunc_begin1:
.seh_proc printf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	movl	%eax, 60(%rsp)
	movl	60(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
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
.Lfunc_begin2:
.seh_proc scanf
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 80(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	movl	%eax, 76(%rsp)
	movl	76(%rsp), %eax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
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
.Lfunc_begin3:
.seh_proc toBinary
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%ecx, 36(%rsp)
	movb	$1, %al
	cmpl	$0, 36(%rsp)
	movb	%al, 35(%rsp)                   # 1-byte Spill
	jne	.LBB3_3
.LBB3_1:
	movb	35(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_2
	jmp	.LBB3_4
.LBB3_2:
	jmp	.LBB3_4
.LBB3_3:
	movl	36(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, %ecx
	callq	toBinary
	movl	36(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 35(%rsp)                   # 1-byte Spill
	jmp	.LBB3_1
.LBB3_4:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
	.seh_endproc
                                        # -- End function
	.def	convertBase;
	.scl	2;
	.type	32;
	.endef
	.globl	convertBase                     # -- Begin function convertBase
	.p2align	4
convertBase:                            # @convertBase
.Lfunc_begin4:
.seh_proc convertBase
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movl	%ecx, 48(%rsp)
	movb	$1, %al
	cmpl	$0, 48(%rsp)
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB4_3
.LBB4_1:
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_2
	jmp	.LBB4_8
.LBB4_2:
	jmp	.LBB4_8
.LBB4_3:
	movl	52(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	48(%rsp), %eax
	cltd
	idivl	52(%rsp)
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %ecx
	callq	convertBase
	movl	48(%rsp), %eax
	cltd
	idivl	52(%rsp)
	movl	%edx, 44(%rsp)
	movb	$1, %al
	cmpl	$10, 44(%rsp)
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jge	.LBB4_6
.LBB4_4:
	movb	42(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_5
	jmp	.LBB4_7
.LBB4_5:
	movl	44(%rsp), %edx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_7
.LBB4_6:
	movl	44(%rsp), %edx
	subl	$10, %edx
	addl	$65, %edx
	leaq	"??_C@_02HAOIJKIC@?$CFc?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jmp	.LBB4_4
.LBB4_7:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB4_1
.LBB4_8:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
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
.Lfunc_begin5:
# %bb.0:
	leaq	__unnamed_1(%rip), %rax
	retq
.Lfunc_end5:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin6:
.seh_proc _vfprintf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
	.seh_endproc
                                        # -- End function
	.def	_vfscanf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfscanf_l
	.globl	_vfscanf_l                      # -- Begin function _vfscanf_l
	.p2align	4
_vfscanf_l:                             # @_vfscanf_l
.Lfunc_begin7:
.seh_proc _vfscanf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	__local_stdio_scanf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_scanf_options
	.globl	__local_stdio_scanf_options     # -- Begin function __local_stdio_scanf_options
	.p2align	4
__local_stdio_scanf_options:            # @__local_stdio_scanf_options
.Lfunc_begin8:
# %bb.0:
	leaq	__unnamed_2(%rip), %rax
	retq
.Lfunc_end8:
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

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"
	.globl	"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@" # @"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@"
"??_C@_0O@CFBEIHFN@Octal?5form?5?3?5?$AA@":
	.asciz	"Octal form : "

	.section	.rdata,"dr",discard,"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"
	.globl	"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@" # @"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@"
"??_C@_0BE@PMJDMAOK@Hexadecimal?5form?5?3?5?$AA@":
	.asciz	"Hexadecimal form : "

	.section	.rdata,"dr",discard,"??_C@_02HAOIJKIC@?$CFc?$AA@"
	.globl	"??_C@_02HAOIJKIC@?$CFc?$AA@"   # @"??_C@_02HAOIJKIC@?$CFc?$AA@"
"??_C@_02HAOIJKIC@?$CFc?$AA@":
	.asciz	"%c"

	.lcomm	__unnamed_1,8,8                 # @0
	.lcomm	__unnamed_2,8,8                 # @1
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_7woyprw8\\opt.s" # Object name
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
