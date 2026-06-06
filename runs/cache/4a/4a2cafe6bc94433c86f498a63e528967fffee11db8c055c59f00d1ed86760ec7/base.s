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
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$1656, %rsp                     # imm = 0x678
	.seh_stackalloc 1656
	.seh_endprologue
	leaq	"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	cmpl	$0, 40(%rsp)
	jle	.LBB0_3
# %bb.1:                                # %.preheader3
	leaq	448(%rsp), %rsi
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
	movslq	40(%rsp), %rax
	addq	$4, %rsi
	cmpq	%rax, %rdi
	jl	.LBB0_2
.LBB0_3:
	leaq	"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	movl	44(%rsp), %r15d
	testl	%r15d, %r15d
	jle	.LBB0_19
# %bb.4:                                # %.preheader2
	leaq	48(%rsp), %rsi
	xorl	%edi, %edi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rbx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	incq	%rdi
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	scanf
	movslq	44(%rsp), %r15
	addq	$4, %rsi
	cmpq	%r15, %rdi
	jl	.LBB0_5
# %bb.6:
	movl	40(%rsp), %esi
	testl	%esi, %esi
	setle	%al
	testl	%r15d, %r15d
	setle	%cl
	xorl	%ebp, %ebp
	orb	%al, %cl
	jne	.LBB0_7
# %bb.16:                               # %.preheader1
	xorl	%edi, %edi
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	movl	%ebp, %eax
	movl	%ebx, %ecx
	movl	%ebp, %edx
	movl	448(%rsp,%rdx,4), %edx
	movl	%ebx, %r8d
	movl	48(%rsp,%r8,4), %r8d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	cmpl	%r8d, %edx
	setge	%bl
	setl	%bpl
	cmovll	%edx, %r8d
	addl	%eax, %ebp
	addl	%ecx, %ebx
	movl	%r8d, 848(%rsp,%rdi,4)
	incq	%rdi
	cmpl	%esi, %ebp
	jge	.LBB0_8
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	cmpl	%r15d, %ebx
	jl	.LBB0_17
	jmp	.LBB0_8
.LBB0_19:
	xorl	%ebp, %ebp
	movl	40(%rsp), %esi
.LBB0_7:
	xorl	%ebx, %ebx
	xorl	%edi, %edi
.LBB0_8:
	cmpl	%esi, %ebp
	jge	.LBB0_10
# %bb.9:
	movl	%edi, %eax
	movslq	%ebp, %r9
	movslq	%esi, %r8
	leaq	(%rsp,%rax,4), %rcx
	addq	$848, %rcx                      # imm = 0x350
	leaq	(%rsp,%r9,4), %rdx
	addq	$448, %rdx                      # imm = 0x1C0
	subq	%r9, %r8
	shlq	$2, %r8
	callq	memcpy
	addl	%edi, %esi
	subl	%ebp, %esi
	movl	%esi, %edi
.LBB0_10:
	cmpl	%r15d, %ebx
	jge	.LBB0_12
# %bb.11:
	movl	%edi, %eax
	movslq	%ebx, %r9
	movslq	%r15d, %r8
	leaq	(%rsp,%rax,4), %rcx
	addq	$848, %rcx                      # imm = 0x350
	leaq	(%rsp,%r9,4), %rdx
	addq	$48, %rdx
	subq	%r9, %r8
	shlq	$2, %r8
	callq	memcpy
.LBB0_12:
	leaq	"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	44(%rsp), %eax
	addl	40(%rsp), %eax
	jle	.LBB0_15
# %bb.13:                               # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	movl	848(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	40(%rsp), %rax
	movslq	44(%rsp), %rcx
	addq	%rax, %rcx
	cmpq	%rcx, %rdi
	jl	.LBB0_14
.LBB0_15:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$1656, %rsp                     # imm = 0x678
	popq	%rbx
	popq	%rbp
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
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
.seh_proc merge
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
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
                                        # kill: def $r9d killed $r9d def $r9
	movl	104(%rsp), %eax
	testl	%r9d, %r9d
	setle	%r10b
	testl	%eax, %eax
	setle	%r11b
	xorl	%esi, %esi
	orb	%r10b, %r11b
	movl	$0, %r10d
	movl	$0, %r11d
	jne	.LBB3_3
# %bb.1:                                # %.preheader5
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
	xorl	%esi, %esi
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	%esi, %edi
	movl	%r10d, %ebx
	movl	%esi, %r10d
	movl	(%rcx,%r10,4), %ebp
	movl	%ebx, %r10d
	movl	(%rdx,%r10,4), %r14d
	xorl	%r10d, %r10d
	xorl	%esi, %esi
	cmpl	%r14d, %ebp
	setge	%r10b
	setl	%sil
	cmovll	%ebp, %r14d
	addl	%edi, %esi
	addl	%ebx, %r10d
	movl	%r14d, (%r8,%r11,4)
	incq	%r11
	cmpl	%r9d, %esi
	jge	.LBB3_3
# %bb.29:                               #   in Loop: Header=BB3_2 Depth=1
	cmpl	%eax, %r10d
	jl	.LBB3_2
.LBB3_3:
	cmpl	%r9d, %esi
	jge	.LBB3_16
# %bb.4:
	movl	%r11d, %r14d
	movslq	%esi, %r12
	movslq	%r9d, %rsi
	movq	%rsi, %rbx
	subq	%r12, %rbx
	cmpq	$12, %rbx
	jb	.LBB3_5
# %bb.6:
	leaq	(%r8,%r14,4), %r11
	leaq	(%rcx,%r12,4), %rdi
	subq	%rdi, %r11
	cmpq	$32, %r11
	jae	.LBB3_7
.LBB3_5:
	movq	%r12, %rdi
	movq	%r14, %r11
.LBB3_10:
	subl	%edi, %r9d
	movq	%rdi, %rbx
	andl	$3, %r9d
	je	.LBB3_12
	.p2align	4
.LBB3_11:                               # =>This Inner Loop Header: Depth=1
	movl	(%rcx,%rbx,4), %ebp
	incq	%rbx
	movl	%ebp, (%r8,%r11,4)
	incq	%r11
	decq	%r9
	jne	.LBB3_11
.LBB3_12:
	subq	%rsi, %rdi
	cmpq	$-4, %rdi
	ja	.LBB3_16
# %bb.13:
	leaq	(%rcx,%rbx,4), %rcx
	addq	$12, %rcx
	subq	%rbx, %rsi
	leaq	(%r8,%r11,4), %rdi
	addq	$12, %rdi
	xorl	%r9d, %r9d
	.p2align	4
.LBB3_14:                               # =>This Inner Loop Header: Depth=1
	movl	-12(%rcx,%r9,4), %ebx
	movl	%ebx, -12(%rdi,%r9,4)
	movl	-8(%rcx,%r9,4), %ebx
	movl	%ebx, -8(%rdi,%r9,4)
	movl	-4(%rcx,%r9,4), %ebx
	movl	%ebx, -4(%rdi,%r9,4)
	movl	(%rcx,%r9,4), %ebx
	movl	%ebx, (%rdi,%r9,4)
	addq	$4, %r9
	cmpq	%r9, %rsi
	jne	.LBB3_14
# %bb.15:                               # %.loopexit2
	addq	%r9, %r11
	jmp	.LBB3_16
.LBB3_7:
	movq	%rbx, %r15
	andq	$-8, %r15
	leaq	(%r15,%r12), %rdi
	shlq	$2, %r12
	leaq	(%r15,%r14), %r11
	shlq	$2, %r14
	addq	%r8, %r14
	addq	$16, %r14
	addq	%rcx, %r12
	addq	$16, %r12
	xorl	%r13d, %r13d
	.p2align	4
.LBB3_8:                                # =>This Inner Loop Header: Depth=1
	movups	-16(%r12,%r13,4), %xmm0
	movups	(%r12,%r13,4), %xmm1
	movups	%xmm0, -16(%r14,%r13,4)
	movups	%xmm1, (%r14,%r13,4)
	addq	$8, %r13
	cmpq	%r13, %r15
	jne	.LBB3_8
# %bb.9:
	cmpq	%r15, %rbx
	jne	.LBB3_10
.LBB3_16:
	cmpl	%eax, %r10d
	jge	.LBB3_28
# %bb.17:
	movl	%r11d, %esi
	movslq	%r10d, %rbx
	movslq	%eax, %rcx
	movq	%rcx, %r11
	subq	%rbx, %r11
	cmpq	$12, %r11
	jb	.LBB3_18
# %bb.19:
	leaq	(%r8,%rsi,4), %r9
	leaq	(%rdx,%rbx,4), %r10
	subq	%r10, %r9
	cmpq	$32, %r9
	jae	.LBB3_20
.LBB3_18:
	movq	%rbx, %r10
	movq	%rsi, %r9
.LBB3_23:
	subl	%r10d, %eax
	movq	%r10, %r11
	andl	$3, %eax
	je	.LBB3_25
	.p2align	4
.LBB3_24:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdx,%r11,4), %esi
	incq	%r11
	movl	%esi, (%r8,%r9,4)
	incq	%r9
	decq	%rax
	jne	.LBB3_24
.LBB3_25:
	subq	%rcx, %r10
	cmpq	$-4, %r10
	ja	.LBB3_28
# %bb.26:
	leaq	(%rdx,%r11,4), %rax
	addq	$12, %rax
	subq	%r11, %rcx
	leaq	(%r8,%r9,4), %rdx
	addq	$12, %rdx
	xorl	%r8d, %r8d
	.p2align	4
.LBB3_27:                               # =>This Inner Loop Header: Depth=1
	movl	-12(%rax,%r8,4), %r9d
	movl	%r9d, -12(%rdx,%r8,4)
	movl	-8(%rax,%r8,4), %r9d
	movl	%r9d, -8(%rdx,%r8,4)
	movl	-4(%rax,%r8,4), %r9d
	movl	%r9d, -4(%rdx,%r8,4)
	movl	(%rax,%r8,4), %r9d
	movl	%r9d, (%rdx,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %rcx
	jne	.LBB3_27
	jmp	.LBB3_28
.LBB3_20:
	movq	%r11, %rdi
	andq	$-8, %rdi
	leaq	(%rdi,%rbx), %r10
	shlq	$2, %rbx
	leaq	(%rdi,%rsi), %r9
	shlq	$2, %rsi
	addq	%r8, %rsi
	addq	$16, %rsi
	addq	%rdx, %rbx
	addq	$16, %rbx
	xorl	%r14d, %r14d
	.p2align	4
.LBB3_21:                               # =>This Inner Loop Header: Depth=1
	movups	-16(%rbx,%r14,4), %xmm0
	movups	(%rbx,%r14,4), %xmm1
	movups	%xmm0, -16(%rsi,%r14,4)
	movups	%xmm1, (%rsi,%r14,4)
	addq	$8, %r14
	cmpq	%r14, %rdi
	jne	.LBB3_21
# %bb.22:
	cmpq	%rdi, %r11
	jne	.LBB3_23
.LBB3_28:
	.seh_startepilogue
	popq	%rbx
	popq	%rbp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_l21f0ck8\\base.s" # Object name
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
