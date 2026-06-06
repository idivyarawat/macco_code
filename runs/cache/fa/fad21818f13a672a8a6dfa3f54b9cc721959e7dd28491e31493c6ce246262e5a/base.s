	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-iterative.c"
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
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	44(%rsp), %rdx
	xorl	%r14d, %r14d
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rsi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rdi
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	callq	scanf
	movslq	44(%rsp), %rdx
	cmpq	%rdx, %r14
	jge	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	1(%r14), %rbx
	movq	%rdi, %rcx
	movl	%ebx, %edx
	callq	printf
	leaq	(%rsp,%r14,4), %rdx
	addq	$48, %rdx
	movq	%rbx, %r14
	jmp	.LBB0_1
.LBB0_3:
	leaq	48(%rsp), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	mergeSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jge	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	jmp	.LBB0_4
.LBB0_6:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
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
	.def	mergeSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	mergeSort                       # -- Begin function mergeSort
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$440, %rsp                      # imm = 0x1B8
	.seh_stackalloc 440
	.seh_endprologue
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$1, %ebx
	leaq	32(%rsp), %r14
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	%esi, %ebx
	jge	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	%rdi, %rcx
	movq	%r14, %rdx
	movl	%ebx, %r8d
	movl	%esi, %r9d
	callq	sortPass
	addl	%ebx, %ebx
	jmp	.LBB3_1
.LBB3_3:
	.seh_startepilogue
	addq	$440, %rsp                      # imm = 0x1B8
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortPass;
	.scl	2;
	.type	32;
	.endef
	.globl	sortPass                        # -- Begin function sortPass
sortPass:                               # @sortPass
.seh_proc sortPass
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movl	%r9d, %esi
	movl	%r8d, %r14d
	movq	%rdx, %rdi
	movq	%rcx, %rbx
	xorl	%r8d, %r8d
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leal	(%r8,%r14), %eax
	cmpl	%esi, %eax
	jge	.LBB4_2
# %bb.6:                                #   in Loop: Header=BB4_1 Depth=1
	leal	-1(%rax), %r9d
	leal	(%rax,%r14), %r15d
	cmpl	%esi, %r15d
	cmovgel	%esi, %r15d
	leal	-1(%r15), %ecx
	movl	%eax, 32(%rsp)
	movl	%ecx, 40(%rsp)
	movq	%rbx, %rcx
	movq	%rdi, %rdx
                                        # kill: def $r8d killed $r8d killed $r8
	callq	merge
	movl	%r15d, %r8d
	jmp	.LBB4_1
.LBB4_2:
	movslq	%r8d, %rax
	movslq	%esi, %rcx
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	cmpq	%rcx, %rax
	jge	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_3 Depth=1
	movl	(%rbx,%rax,4), %edx
	movl	%edx, (%rdi,%rax,4)
	incq	%rax
	jmp	.LBB4_3
.LBB4_5:
	movq	%rbx, %rcx
	movq	%rdi, %rdx
	movl	%esi, %r8d
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	jmp	copy                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
merge:                                  # @merge
.seh_proc merge
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
                                        # kill: def $r8d killed $r8d def $r8
	movl	72(%rsp), %r10d
	movl	64(%rsp), %r11d
	movslq	%r8d, %rax
	leaq	(%rdx,%rax,4), %rax
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	%r9d, %r8d
	movslq	%r8d, %r8
	jg	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	cmpl	%r10d, %r11d
	jg	.LBB5_3
# %bb.9:                                #   in Loop: Header=BB5_1 Depth=1
	movl	(%rcx,%r8,4), %edx
	movslq	%r11d, %rsi
	movl	(%rcx,%rsi,4), %esi
	xorl	%edi, %edi
	xorl	%ebx, %ebx
	cmpl	%esi, %edx
	setg	%dil
	setle	%bl
	cmovll	%edx, %esi
	addl	%ebx, %r8d
	addl	%edi, %r11d
	movl	%esi, (%rax)
	addq	$4, %rax
	jmp	.LBB5_1
.LBB5_3:
	movslq	%r11d, %rdx
	movslq	%r9d, %r9
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	cmpq	%r9, %r8
	jg	.LBB5_5
# %bb.10:                               #   in Loop: Header=BB5_4 Depth=1
	movl	(%rcx,%r8,4), %r11d
	incq	%r8
	movl	%r11d, (%rax)
	addq	$4, %rax
	jmp	.LBB5_4
.LBB5_5:
	movslq	%r10d, %r8
.LBB5_6:                                # =>This Inner Loop Header: Depth=1
	cmpq	%r8, %rdx
	jg	.LBB5_8
# %bb.7:                                #   in Loop: Header=BB5_6 Depth=1
	movl	(%rcx,%rdx,4), %r9d
	incq	%rdx
	movl	%r9d, (%rax)
	addq	$4, %rax
	jmp	.LBB5_6
.LBB5_8:
	.seh_startepilogue
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	copy;
	.scl	2;
	.type	32;
	.endef
	.globl	copy                            # -- Begin function copy
copy:                                   # @copy
# %bb.0:
                                        # kill: def $r8d killed $r8d def $r8
	xorl	%eax, %eax
	testl	%r8d, %r8d
	cmovlel	%eax, %r8d
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	%rax, %r8
	je	.LBB6_3
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	(%rdx,%rax,4), %r9d
	movl	%r9d, (%rcx,%rax,4)
	incq	%rax
	jmp	.LBB6_1
.LBB6_3:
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
	.section	.rdata,"dr",discard,"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter the number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted list is :"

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
