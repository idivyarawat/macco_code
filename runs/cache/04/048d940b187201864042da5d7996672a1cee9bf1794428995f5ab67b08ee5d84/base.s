	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merging.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$1656, %rsp                     # imm = 0x678
	.seh_stackalloc 1656
	.seh_endprologue
	leaq	"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	40(%rsp), %rdx
	movq	%rsi, %rcx
	callq	scanf
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	448(%rsp), %rdi
	xorl	%ebx, %ebx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %r14
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movslq	40(%rsp), %rax
	cmpq	%rax, %rbx
	jge	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	incq	%rbx
	movq	%r14, %rcx
	movl	%ebx, %edx
	callq	printf
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	scanf
	addq	$4, %rdi
	jmp	.LBB0_1
.LBB0_3:
	leaq	"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	44(%rsp), %rdx
	movq	%rsi, %rcx
	callq	scanf
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	leaq	48(%rsp), %rdi
	xorl	%ebx, %ebx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %r14
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	movslq	44(%rsp), %rax
	cmpq	%rax, %rbx
	jge	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	incq	%rbx
	movq	%r14, %rcx
	movl	%ebx, %edx
	callq	printf
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	scanf
	addq	$4, %rdi
	jmp	.LBB0_4
.LBB0_6:
	movl	40(%rsp), %r9d
	movl	%eax, 32(%rsp)
	leaq	448(%rsp), %rcx
	leaq	48(%rsp), %rdx
	leaq	848(%rsp), %r8
	callq	merge
	leaq	"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	movslq	40(%rsp), %rax
	movslq	44(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%rcx, %rdi
	jge	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	movl	848(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	jmp	.LBB0_7
.LBB0_9:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$1656, %rsp                     # imm = 0x678
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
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
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	merge                           # -- Begin function merge
merge:                                  # @merge
.seh_proc merge
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
	xorl	%edi, %edi
	movl	72(%rsp), %eax
	xorl	%esi, %esi
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	%edi, %r11d
	movl	%esi, %r10d
	cmpl	%r9d, %edi
	jge	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	cmpl	%eax, %esi
	jge	.LBB3_3
# %bb.9:                                #   in Loop: Header=BB3_1 Depth=1
	movl	(%rcx,%r11,4), %ebx
	movl	(%rdx,%r10,4), %r10d
	xorl	%ebp, %ebp
	xorl	%edi, %edi
	cmpl	%r10d, %ebx
	setge	%bpl
	setl	%dil
	cmovll	%ebx, %r10d
	addl	%r11d, %edi
	addl	%ebp, %esi
	movl	%r10d, (%r8)
	addq	$4, %r8
	jmp	.LBB3_1
.LBB3_3:
	movslq	%r9d, %r9
.LBB3_4:                                # =>This Inner Loop Header: Depth=1
	cmpq	%r9, %r11
	jge	.LBB3_5
# %bb.10:                               #   in Loop: Header=BB3_4 Depth=1
	movl	(%rcx,%r11,4), %esi
	incq	%r11
	movl	%esi, (%r8)
	addq	$4, %r8
	jmp	.LBB3_4
.LBB3_5:
	cltq
.LBB3_6:                                # =>This Inner Loop Header: Depth=1
	cmpq	%rax, %r10
	jge	.LBB3_8
# %bb.7:                                #   in Loop: Header=BB3_6 Depth=1
	movl	(%rdx,%r10,4), %ecx
	incq	%r10
	movl	%ecx, (%r8)
	addq	$4, %r8
	jmp	.LBB3_6
.LBB3_8:
	.seh_startepilogue
	popq	%rbx
	popq	%rbp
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
	.section	.rdata,"dr",discard,"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"
	.globl	"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@" # @"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"
"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@":
	.asciz	"Enter the number of elements in first array : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"
	.globl	"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@" # @"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"
"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@":
	.asciz	"Enter the number of elements in second array : "

	.section	.rdata,"dr",discard,"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"
	.globl	"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@" # @"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"
"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@":
	.asciz	"Merged Array is : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr.1:                                # @str.1
	.asciz	"Enter elements in sorted order :"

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
