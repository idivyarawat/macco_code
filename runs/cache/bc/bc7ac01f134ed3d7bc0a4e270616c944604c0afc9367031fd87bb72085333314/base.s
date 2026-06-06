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
	.p2align	4
main:                                   # @main
.seh_proc main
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
	subq	$848, %rsp                      # imm = 0x350
	.seh_stackalloc 848
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %esi
	testl	%esi, %esi
	jle	.LBB0_3
# %bb.1:                                # %.preheader3
	leaq	48(%rsp), %rdi
	xorl	%ebx, %ebx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %r14
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r15
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	incq	%rbx
	movq	%r14, %rcx
	movl	%ebx, %edx
	callq	printf
	movq	%r15, %rcx
	movq	%rdi, %rdx
	callq	scanf
	movslq	44(%rsp), %rsi
	addq	$4, %rdi
	cmpq	%rsi, %rbx
	jl	.LBB0_2
.LBB0_3:
	cmpl	$2, %esi
	jl	.LBB0_6
# %bb.4:                                # %.preheader1
	movl	$1, %edi
	leaq	48(%rsp), %rbx
	leaq	448(%rsp), %r14
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rbx, %rcx
	movq	%r14, %rdx
	movl	%edi, %r8d
	movl	%esi, %r9d
	callq	sortPass
	addl	%edi, %edi
	cmpl	%esi, %edi
	jl	.LBB0_5
.LBB0_6:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_9
# %bb.7:                                # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jl	.LBB0_8
.LBB0_9:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$848, %rsp                      # imm = 0x350
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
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
	cmpl	$2, %edx
	jl	.LBB3_3
# %bb.1:                                # %.preheader
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$1, %ebx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	movq	%r14, %rdx
	movl	%ebx, %r8d
	movl	%esi, %r9d
	callq	sortPass
	addl	%ebx, %ebx
	cmpl	%esi, %ebx
	jl	.LBB3_2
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
	.p2align	4
sortPass:                               # @sortPass
.seh_proc sortPass
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
                                        # kill: def $r8d killed $r8d def $r8
	xorl	%eax, %eax
	cmpl	%r9d, %r8d
	jge	.LBB4_12
# %bb.1:
	xorl	%r10d, %r10d
	movl	%r8d, %r11d
	jmp	.LBB4_2
	.p2align	4
.LBB4_11:                               #   in Loop: Header=BB4_2 Depth=1
	leal	(%rax,%r8), %r11d
	movl	%eax, %r10d
	cmpl	%r9d, %r11d
	jge	.LBB4_12
.LBB4_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_20 Depth 2
                                        #     Child Loop BB4_6 Depth 2
                                        #     Child Loop BB4_10 Depth 2
	leal	(%r11,%r8), %eax
	cmpl	%r9d, %eax
	cmovgel	%r9d, %eax
	testl	%r8d, %r8d
	jle	.LBB4_3
# %bb.19:                               #   in Loop: Header=BB4_2 Depth=1
	movslq	%r10d, %rsi
	leaq	(%rdx,%rsi,4), %rbx
	movl	%r11d, %esi
	movl	%r10d, %edi
	.p2align	4
.LBB4_20:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movslq	%edi, %rdi
	movl	(%rcx,%rdi,4), %ebp
	movslq	%esi, %rsi
	movl	(%rcx,%rsi,4), %r14d
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	cmpl	%r14d, %ebp
	setg	%r15b
	setle	%r12b
	cmovll	%ebp, %r14d
	addl	%r12d, %edi
	addl	%r15d, %esi
	movl	%r14d, (%rbx)
	incl	%r10d
	cmpl	%r11d, %edi
	jge	.LBB4_4
# %bb.21:                               #   in Loop: Header=BB4_20 Depth=2
	addq	$4, %rbx
	cmpl	%eax, %esi
	jl	.LBB4_20
.LBB4_4:                                #   in Loop: Header=BB4_2 Depth=1
	subl	%edi, %r11d
	jg	.LBB4_5
	jmp	.LBB4_8
	.p2align	4
.LBB4_3:                                #   in Loop: Header=BB4_2 Depth=1
	movl	%r10d, %edi
	movl	%r11d, %esi
	subl	%edi, %r11d
	jle	.LBB4_8
.LBB4_5:                                #   in Loop: Header=BB4_2 Depth=1
	movslq	%r10d, %rbx
	movslq	%edi, %rdi
	leaq	(%rcx,%rdi,4), %rdi
	leaq	(%rdx,%rbx,4), %r14
	xorl	%ebx, %ebx
	.p2align	4
.LBB4_6:                                #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rdi,%rbx,4), %ebp
	movl	%ebp, (%r14,%rbx,4)
	incq	%rbx
	cmpl	%ebx, %r11d
	jne	.LBB4_6
# %bb.7:                                #   in Loop: Header=BB4_2 Depth=1
	addl	%ebx, %r10d
.LBB4_8:                                #   in Loop: Header=BB4_2 Depth=1
	movl	%eax, %r11d
	subl	%esi, %r11d
	jle	.LBB4_11
# %bb.9:                                #   in Loop: Header=BB4_2 Depth=1
	movslq	%r10d, %rdi
	movslq	%esi, %r10
	leaq	(%rcx,%r10,4), %r10
	leaq	(%rdx,%rdi,4), %rsi
	xorl	%edi, %edi
	.p2align	4
.LBB4_10:                               #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r10,%rdi,4), %ebx
	movl	%ebx, (%rsi,%rdi,4)
	incq	%rdi
	cmpl	%edi, %r11d
	jne	.LBB4_10
	jmp	.LBB4_11
.LBB4_12:
	cmpl	%r9d, %eax
	jge	.LBB4_15
# %bb.13:
	cltq
	movslq	%r9d, %r8
	.p2align	4
.LBB4_14:                               # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%rax,4), %r10d
	movl	%r10d, (%rdx,%rax,4)
	incq	%rax
	cmpq	%rax, %r8
	jne	.LBB4_14
.LBB4_15:
	testl	%r9d, %r9d
	jle	.LBB4_18
# %bb.16:
	movl	%r9d, %eax
	xorl	%r8d, %r8d
	.p2align	4
.LBB4_17:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r8,4), %r9d
	movl	%r9d, (%rcx,%r8,4)
	incq	%r8
	cmpq	%r8, %rax
	jne	.LBB4_17
.LBB4_18:
	.seh_startepilogue
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r12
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
	jne	.LBB5_1
# %bb.10:
	movslq	%r8d, %r11
	leaq	(%rdx,%r11,4), %rsi
	movl	%r8d, %r11d
	.p2align	4
.LBB5_11:                               # =>This Inner Loop Header: Depth=1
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
	jg	.LBB5_2
# %bb.12:                               #   in Loop: Header=BB5_11 Depth=1
	addq	$4, %rsi
	cmpl	%eax, %r10d
	jle	.LBB5_11
	jmp	.LBB5_2
.LBB5_1:
	movl	%r8d, %r11d
.LBB5_2:
	cmpl	%r9d, %r11d
	jg	.LBB5_6
# %bb.3:
	movslq	%r8d, %rdi
	movslq	%r11d, %rsi
	leaq	(%rcx,%rsi,4), %rsi
	subl	%r11d, %r9d
	incl	%r9d
	leaq	(%rdx,%rdi,4), %rdi
	xorl	%r11d, %r11d
	.p2align	4
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi,%r11,4), %ebx
	movl	%ebx, (%rdi,%r11,4)
	incq	%r11
	cmpl	%r11d, %r9d
	jne	.LBB5_4
# %bb.5:
	addl	%r11d, %r8d
.LBB5_6:
	cmpl	%eax, %r10d
	jg	.LBB5_9
# %bb.7:
	movslq	%r8d, %r8
	movslq	%r10d, %r9
	leaq	(%rcx,%r9,4), %rcx
	subl	%r10d, %eax
	incl	%eax
	leaq	(%rdx,%r8,4), %rdx
	xorl	%r8d, %r8d
	.p2align	4
.LBB5_8:                                # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%r8,4), %r9d
	movl	%r9d, (%rdx,%r8,4)
	incq	%r8
	cmpl	%r8d, %eax
	jne	.LBB5_8
.LBB5_9:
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
	testl	%r8d, %r8d
	jle	.LBB6_3
# %bb.1:
	movl	%r8d, %eax
	xorl	%r8d, %r8d
	.p2align	4
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r8,4), %r9d
	movl	%r9d, (%rcx,%r8,4)
	incq	%r8
	cmpq	%r8, %rax
	jne	.LBB6_2
.LBB6_3:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_18m4qqk7\\base.s" # Object name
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
