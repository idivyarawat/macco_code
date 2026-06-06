	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"factorial.c"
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
	leaq	"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rsi
	movq	%rsi, %rdx
	callq	scanf
	movl	(%rsi), %edi
	movl	%edi, %ecx
	callq	factorial
	leaq	"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@"(%rip), %rcx
	movl	%edi, %edx
	movl	%eax, %r8d
	callq	printf
	movl	(%rsi), %edx
	leal	-1(%rdx), %eax
	leal	-2(%rdx), %ecx
	imulq	%rax, %rcx
	movl	%eax, %r8d
	imull	%edx, %r8d
	shrq	%rcx
	subl	%ecx, %r8d
	incl	%r8d
	leaq	"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@"(%rip), %rcx
                                        # kill: def $edx killed $edx killed $rdx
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
	.def	factorial;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	factorial                       # -- Begin function factorial
factorial:                              # @factorial
# %bb.0:
	movl	$1, %eax
	movl	%ecx, %edx
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	subl	$1, %edx
	jb	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	imull	%ecx, %eax
	movl	%edx, %ecx
	jmp	.LBB3_1
.LBB3_3:
	retq
                                        # -- End function
	.def	sum;
	.scl	2;
	.type	32;
	.endef
	.globl	sum                             # -- Begin function sum
sum:                                    # @sum
# %bb.0:
                                        # kill: def $ecx killed $ecx def $rcx
	leal	-1(%rcx), %edx
	movl	%ecx, %eax
	imull	%edx, %eax
	addl	$-2, %ecx
	imulq	%rdx, %rcx
	shrq	%rcx
	subl	%ecx, %eax
	incl	%eax
	retq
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
	.section	.rdata,"dr",discard,"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@"
	.globl	"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@" # @"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@"
"??_C@_0DA@FPMIEDMF@Enter?5a?5number?5greater?5than?5or?5e@":
	.asciz	"Enter a number greater than or equal to zero : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@"
	.globl	"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@" # @"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@"
"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@":
	.asciz	"Factorial of %d is %ld\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@"
	.globl	"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@" # @"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@"
"??_C@_0CE@BDCHMLPP@Sum?5of?5numbers?5from?51?5to?5?$CFd?5is?5?$CF@":
	.asciz	"Sum of numbers from 1 to %d is %ld\n"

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
