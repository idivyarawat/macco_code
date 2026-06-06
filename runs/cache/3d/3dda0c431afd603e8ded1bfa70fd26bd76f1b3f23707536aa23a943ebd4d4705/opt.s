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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %ecx
	callq	print1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	callq	print2
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	callq	sum
	movl	%eax, %edx
	leaq	"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	36(%rsp), %ecx
	callq	series
	movl	%eax, %edx
	leaq	"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%ecx, 52(%rsp)
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jne	.LBB3_3
.LBB3_1:                                # %Flow
	movb	51(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_2
	jmp	.LBB3_4
.LBB3_2:
	jmp	.LBB3_4
.LBB3_3:
	movl	44(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %ecx
	subl	$1, %ecx
	callq	print1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jmp	.LBB3_1
.LBB3_4:
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%ecx, 52(%rsp)
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jne	.LBB4_3
.LBB4_1:                                # %Flow
	movb	51(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_2
	jmp	.LBB4_4
.LBB4_2:
	jmp	.LBB4_4
.LBB4_3:
	movl	44(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	callq	print2
	movl	52(%rsp), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jmp	.LBB4_1
.LBB4_4:
	.seh_startepilogue
	addq	$56, %rsp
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
.seh_proc sum
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%ecx, 48(%rsp)
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB5_3
.LBB5_1:                                # %Flow
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_2
	jmp	.LBB5_4
.LBB5_2:
	movl	$0, 52(%rsp)
	jmp	.LBB5_4
.LBB5_3:
	movl	40(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	callq	sum
	movl	%eax, %ecx
	movl	40(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jmp	.LBB5_1
.LBB5_4:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	%ecx, 48(%rsp)
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB6_3
.LBB6_1:                                # %Flow
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB6_2
	jmp	.LBB6_4
.LBB6_2:
	movl	$0, 52(%rsp)
	jmp	.LBB6_4
.LBB6_3:
	movl	36(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	callq	series
	movl	%eax, %ecx
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 44(%rsp)
	movl	48(%rsp), %edx
	leaq	"??_C@_05HEEADJMJ@?$CFd?5?$CL?5?$AA@"(%rip), %rcx
	callq	printf
	movl	44(%rsp), %eax
	movl	%eax, 52(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB6_1
.LBB6_4:
	movl	52(%rsp), %eax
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
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
.seh_proc _vfscanf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_mpahs3ge\\opt.s" # Object name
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
