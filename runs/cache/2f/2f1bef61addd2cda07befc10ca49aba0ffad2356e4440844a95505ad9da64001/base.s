	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-recursive.c"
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
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %r8d
	testl	%r8d, %r8d
	jle	.LBB0_3
# %bb.1:                                # %.preheader1
	leaq	48(%rsp), %rsi
	xorl	%edi, %edi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rbx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	incq	%rdi
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	scanf
	movslq	44(%rsp), %r8
	addq	$4, %rsi
	cmpq	%r8, %rdi
	jl	.LBB0_2
.LBB0_3:
	decl	%r8d
	leaq	48(%rsp), %rcx
	xorl	%edx, %edx
                                        # kill: def $r8d killed $r8d killed $r8
	callq	mergeSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_6
# %bb.4:                                # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jl	.LBB0_5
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
	.def	mergeSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	mergeSort                       # -- Begin function mergeSort
	.p2align	4
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$432, %rsp                      # imm = 0x1B0
	.seh_stackalloc 432
	.seh_endprologue
	cmpl	%edx, %r8d
	je	.LBB3_9
# %bb.1:
	movl	%r8d, %esi
	movl	%edx, %ebx
	movq	%rcx, %rdi
	leal	(%rsi,%rbx), %eax
	movl	%eax, %r15d
	shrl	$31, %r15d
	addl	%eax, %r15d
	sarl	%r15d
	movl	%r15d, %r8d
	callq	mergeSort
	leal	1(%r15), %r14d
	movq	%rdi, %rcx
	movl	%r14d, %edx
	movl	%esi, %r8d
	callq	mergeSort
	cmpl	%r15d, %ebx
	setg	%al
	cmpl	%esi, %r15d
	setge	%cl
	orb	%al, %cl
	movslq	%ebx, %r12
	jne	.LBB3_2
# %bb.10:
	leaq	(%rsp,%r12,4), %rdx
	addq	$32, %rdx
	movl	%ebx, %eax
	movl	%ebx, %ecx
	.p2align	4
.LBB3_11:                               # =>This Inner Loop Header: Depth=1
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %r8d
	movslq	%r14d, %r14
	movl	(%rdi,%r14,4), %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	cmpl	%r9d, %r8d
	setg	%r10b
	setle	%r11b
	cmovll	%r8d, %r9d
	addl	%r11d, %ecx
	addl	%r10d, %r14d
	movl	%r9d, (%rdx)
	incl	%eax
	cmpl	%r15d, %ecx
	jg	.LBB3_3
# %bb.12:                               #   in Loop: Header=BB3_11 Depth=1
	addq	$4, %rdx
	cmpl	%esi, %r14d
	jle	.LBB3_11
	jmp	.LBB3_3
.LBB3_2:
	movl	%ebx, %ecx
	movl	%ebx, %eax
.LBB3_3:
	subl	%ecx, %r15d
	jl	.LBB3_5
# %bb.4:
	movslq	%eax, %r13
	movslq	%ecx, %rax
	leaq	(%rsp,%r13,4), %rcx
	addq	$32, %rcx
	leaq	(%rdi,%rax,4), %rdx
	leaq	4(,%r15,4), %r8
	callq	memcpy
	leal	(%r15,%r13), %eax
	incl	%eax
.LBB3_5:
	movl	%esi, %r8d
	subl	%r14d, %r8d
	jl	.LBB3_7
# %bb.6:
	cltq
	movslq	%r14d, %rdx
	leaq	(%rsp,%rax,4), %rcx
	addq	$32, %rcx
	leaq	(%rdi,%rdx,4), %rdx
	leaq	4(,%r8,4), %r8
	callq	memcpy
.LBB3_7:
	subl	%ebx, %esi
	jl	.LBB3_9
# %bb.8:
	leaq	(%rdi,%r12,4), %rcx
	leaq	(%rsp,%r12,4), %rdx
	addq	$32, %rdx
	leaq	4(,%rsi,4), %r8
	callq	memcpy
.LBB3_9:
	nop
	.seh_startepilogue
	addq	$432, %rsp                      # imm = 0x1B0
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
.seh_proc merge
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
                                        # kill: def $r9d killed $r9d def $r9
	movl	88(%rsp), %eax
	movl	80(%rsp), %r10d
	cmpl	%r9d, %r8d
	setg	%r11b
	cmpl	%eax, %r10d
	setg	%bl
	orb	%r11b, %bl
	jne	.LBB4_1
# %bb.10:
	movslq	%r8d, %r11
	leaq	(%rdx,%r11,4), %rsi
	movl	%r8d, %r11d
	.p2align	4
.LBB4_11:                               # =>This Inner Loop Header: Depth=1
	movslq	%r11d, %r11
	movl	(%rcx,%r11,4), %edi
	movslq	%r10d, %r10
	movl	(%rcx,%r10,4), %ebx
	xorl	%ebp, %ebp
	xorl	%r14d, %r14d
	cmpl	%ebx, %edi
	setg	%bpl
	setle	%r14b
	cmovll	%edi, %ebx
	addl	%r14d, %r11d
	addl	%ebp, %r10d
	movl	%ebx, (%rsi)
	incl	%r8d
	cmpl	%r9d, %r11d
	jg	.LBB4_2
# %bb.12:                               #   in Loop: Header=BB4_11 Depth=1
	addq	$4, %rsi
	cmpl	%eax, %r10d
	jle	.LBB4_11
	jmp	.LBB4_2
.LBB4_1:
	movl	%r8d, %r11d
.LBB4_2:
	cmpl	%r9d, %r11d
	jg	.LBB4_6
# %bb.3:
	movslq	%r8d, %rdi
	movslq	%r11d, %rsi
	leaq	(%rcx,%rsi,4), %rsi
	subl	%r11d, %r9d
	incl	%r9d
	leaq	(%rdx,%rdi,4), %rdi
	xorl	%r11d, %r11d
	.p2align	4
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi,%r11,4), %ebx
	movl	%ebx, (%rdi,%r11,4)
	incq	%r11
	cmpl	%r11d, %r9d
	jne	.LBB4_4
# %bb.5:
	addl	%r11d, %r8d
.LBB4_6:
	cmpl	%eax, %r10d
	jg	.LBB4_9
# %bb.7:
	movslq	%r8d, %r8
	movslq	%r10d, %r9
	leaq	(%rcx,%r9,4), %rcx
	subl	%r10d, %eax
	incl	%eax
	leaq	(%rdx,%r8,4), %rdx
	xorl	%r8d, %r8d
	.p2align	4
.LBB4_8:                                # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%r8,4), %r9d
	movl	%r9d, (%rdx,%r8,4)
	incq	%r8
	cmpl	%r8d, %eax
	jne	.LBB4_8
.LBB4_9:
	.seh_startepilogue
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	copy;
	.scl	2;
	.type	32;
	.endef
	.globl	copy                            # -- Begin function copy
	.p2align	4
copy:                                   # @copy
# %bb.0:
                                        # kill: def $r9d killed $r9d def $r9
	cmpl	%r9d, %r8d
	jg	.LBB5_3
# %bb.1:
	movslq	%r8d, %r10
	subl	%r8d, %r9d
	incl	%r9d
	leaq	(%rcx,%r10,4), %rax
	leaq	(%rdx,%r10,4), %rcx
	xorl	%edx, %edx
	.p2align	4
.LBB5_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%rdx,4), %r8d
	movl	%r8d, (%rax,%rdx,4)
	incq	%rdx
	cmpl	%edx, %r9d
	jne	.LBB5_2
.LBB5_3:
	retq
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base__kgvo92c\\base.s" # Object name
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
