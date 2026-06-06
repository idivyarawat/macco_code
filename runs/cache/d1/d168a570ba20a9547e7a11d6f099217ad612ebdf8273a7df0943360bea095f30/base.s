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
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	leaq	"??_C@_0BE@IOLCENHG@Enter?5value?5of?5n?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rsi
	movq	%rsi, %rdx
	callq	scanf
	movl	(%rsi), %ecx
	callq	print1
	movl	$10, %ecx
	callq	putchar
	movl	(%rsi), %ecx
	callq	print2
	movl	$10, %ecx
	callq	putchar
	movl	(%rsi), %eax
	leal	-1(%rax), %ecx
	imulq	%rax, %rcx
	movl	%eax, %edx
	imull	%eax, %edx
	shrq	%rcx
	subl	%ecx, %edx
	leaq	"??_C@_09CLMJEPKD@Sum?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	(%rsi), %ecx
	callq	series
	leaq	"??_C@_08OFIOIEGN@?$AI?$AI?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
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
	.def	print1;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	print1                          # -- Begin function print1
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
	movl	%ecx, %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	movl	%ecx, %edi
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	subl	$1, %edi
	jb	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	%rsi, %rcx
	callq	printf
	movl	%edi, %edx
	jmp	.LBB3_1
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
sum:                                    # @sum
# %bb.0:
                                        # kill: def $ecx killed $ecx def $rcx
	movl	%ecx, %eax
	imull	%ecx, %eax
	movl	%ecx, %edx
	decl	%ecx
	imulq	%rdx, %rcx
	shrq	%rcx
	subl	%ecx, %eax
	retq
                                        # -- End function
	.def	series;
	.scl	2;
	.type	32;
	.endef
	.globl	series                          # -- Begin function series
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
