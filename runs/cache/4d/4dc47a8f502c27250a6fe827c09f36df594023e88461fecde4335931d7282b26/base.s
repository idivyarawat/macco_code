	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap-sort.c"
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
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	leaq	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	44(%rsp), %rdx
	movq	%rsi, %rcx
	callq	scanf
	movl	$1, %edi
	leaq	52(%rsp), %rbx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %r14
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movslq	44(%rsp), %rdx
	cmpq	%rdx, %rdi
	jg	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movq	%r14, %rcx
	movl	%edi, %edx
	callq	printf
	movq	%rsi, %rcx
	movq	%rbx, %rdx
	callq	scanf
	incq	%rdi
	addq	$4, %rbx
	jmp	.LBB0_1
.LBB0_3:
	leaq	48(%rsp), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	heapSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	$1, %edi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rsi
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jg	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	jmp	.LBB0_4
.LBB0_6:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$248, %rsp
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
	.def	heapSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	heapSort                        # -- Begin function heapSort
heapSort:                               # @heapSort
.seh_proc heapSort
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
	movl	%edx, %ebx
	movq	%rcx, %rsi
	leaq	44(%rsp), %rdi
	movl	%edx, (%rdi)
	callq	buildHeap_BottomUp
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$2, %ebx
	jl	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	deleteRoot
	movslq	44(%rsp), %rbx
	movl	%eax, 4(%rsi,%rbx,4)
	jmp	.LBB3_1
.LBB3_3:
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_BottomUp;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_BottomUp              # -- Begin function buildHeap_BottomUp
buildHeap_BottomUp:                     # @buildHeap_BottomUp
.seh_proc buildHeap_BottomUp
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$2, %ecx
	movl	%edx, %eax
	cltd
	idivl	%ecx
	movl	%eax, %ebx
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	testl	%ebx, %ebx
	jle	.LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movq	%rdi, %rcx
	movl	%ebx, %edx
	movl	%esi, %r8d
	callq	restoreDown
	decl	%ebx
	jmp	.LBB4_1
.LBB4_3:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteRoot;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRoot                      # -- Begin function deleteRoot
deleteRoot:                             # @deleteRoot
.seh_proc deleteRoot
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	4(%rcx), %esi
	movslq	(%rdx), %rax
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 4(%rcx)
	movl	(%rdx), %r8d
	decl	%r8d
	movl	%r8d, (%rdx)
	movl	$1, %edx
	callq	restoreDown
	movl	%esi, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	restoreDown;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreDown                     # -- Begin function restoreDown
restoreDown:                            # @restoreDown
.seh_proc restoreDown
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
                                        # kill: def $edx killed $edx def $rdx
	movslq	%edx, %rax
	movl	(%rcx,%rax,4), %eax
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	leal	(%rdx,%rdx), %r10d
	movslq	%edx, %r9
	cmpl	%r8d, %r10d
	jge	.LBB6_4
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	leal	1(,%rdx,2), %r11d
	movslq	%r10d, %rsi
	movl	(%rcx,%rsi,4), %esi
	cmpl	%esi, %eax
	setl	%bl
	movslq	%r11d, %rdi
	movl	(%rcx,%rdi,4), %edi
	cmpl	%edi, %eax
	setl	%bpl
	orb	%bl, %bpl
	cmpb	$1, %bpl
	jne	.LBB6_7
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	cmpl	%edi, %esi
	cmovgl	%esi, %edi
	cmovgl	%r10d, %r11d
	movl	%edi, (%rcx,%r9,4)
	movl	%r11d, %edx
	jmp	.LBB6_1
.LBB6_4:
	jne	.LBB6_7
# %bb.5:
	movslq	%r8d, %r10
	movl	(%rcx,%r10,4), %r10d
	cmpl	%r10d, %eax
	jge	.LBB6_7
# %bb.6:
	movl	%r10d, (%rcx,%r9,4)
	movl	%r8d, %edx
.LBB6_7:
	movslq	%edx, %rdx
	movl	%eax, (%rcx,%rdx,4)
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
	.section	.rdata,"dr",discard,"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted array is :"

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
