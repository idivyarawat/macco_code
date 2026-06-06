	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"cycle-in-linked-list.c"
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
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	callq	createList
	testq	%rax, %rax
	je	.LBB0_28
# %bb.1:                                # %.preheader6
	movq	%rax, %rsi
	xorl	%eax, %eax
	movq	%rsi, %rdx
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rdx, %rcx
	cmpl	$40, (%rdx)
	cmoveq	%rdx, %rax
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB0_2
# %bb.3:
	testq	%rax, %rax
	je	.LBB0_5
# %bb.4:
	movq	%rax, 8(%rcx)
.LBB0_5:
	leaq	.Lstr.2(%rip), %rcx
	cmpq	$0, 8(%rsi)
	je	.LBB0_25
# %bb.6:                                # %.preheader4
	movq	%rsi, %rdi
	movq	%rsi, %rax
	.p2align	4
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	testq	%rax, %rax
	je	.LBB0_25
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	movq	8(%rax), %rax
	testq	%rax, %rax
	je	.LBB0_25
# %bb.9:                                #   in Loop: Header=BB0_7 Depth=1
	movq	8(%rdi), %rdi
	movq	8(%rax), %rax
	cmpq	%rax, %rdi
	jne	.LBB0_7
# %bb.10:
	testq	%rdi, %rdi
	je	.LBB0_25
# %bb.11:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	(%rdi), %edx
	leaq	"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"(%rip), %rcx
	callq	printf
	movl	$-1, %ebx
	movq	%rdi, %r14
	.p2align	4
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	movq	8(%r14), %r14
	incl	%ebx
	cmpq	%r14, %rdi
	jne	.LBB0_12
# %bb.13:
	leal	1(%rbx), %edx
	leaq	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	cmpq	%rdi, %rsi
	je	.LBB0_14
# %bb.15:                               # %.preheader2
	xorl	%edi, %edi
	movq	%rsi, %rax
	.p2align	4
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	incl	%edi
	movq	8(%rax), %rax
	movq	8(%r14), %r14
	cmpq	%r14, %rax
	jne	.LBB0_16
	jmp	.LBB0_17
.LBB0_14:
	xorl	%edi, %edi
.LBB0_17:
	leaq	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	leal	(%rdi,%rbx), %ebp
	leal	(%rdi,%rbx), %edx
	incl	%edx
	leaq	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movq	%rsi, %rax
	testl	%ebp, %ebp
	jle	.LBB0_24
# %bb.18:
	leal	(%rdi,%rbx), %ecx
	decl	%ecx
	movq	%rsi, %rax
	cmpl	$7, %ecx
	jb	.LBB0_21
# %bb.19:
	movl	%ebp, %ecx
	andl	$2147483640, %ecx               # imm = 0x7FFFFFF8
	movq	%rsi, %rax
	.p2align	4
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	movq	8(%rax), %rax
	addl	$-8, %ecx
	jne	.LBB0_20
.LBB0_21:
	testb	$7, %bpl
	je	.LBB0_24
# %bb.22:                               # %.preheader
	addb	%dil, %bl
	movzbl	%bl, %ecx
	andl	$7, %ecx
	.p2align	4
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rax), %rax
	decl	%ecx
	jne	.LBB0_23
.LBB0_24:
	movq	$0, 8(%rax)
	leaq	.Lstr.1(%rip), %rcx
.LBB0_25:
	callq	puts
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_26
# %bb.27:
	leaq	.Lstr.4(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
.LBB0_28:
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.seh_proc createList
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	cmpl	$0, 36(%rsp)
	je	.LBB1_1
# %bb.2:
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %edi
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rsi
	movl	%edi, (%rax)
	movq	$0, 8(%rax)
	cmpl	$2, 36(%rsp)
	jl	.LBB1_7
# %bb.3:                                # %.preheader
	movl	$2, %r15d
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB1_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_5 Depth 2
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	32(%rsp), %ebp
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB1_5:                                #   Parent Loop BB1_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB1_5
# %bb.6:                                #   in Loop: Header=BB1_4 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	cmpl	36(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jl	.LBB1_4
	jmp	.LBB1_7
.LBB1_1:
	xorl	%esi, %esi
.LBB1_7:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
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
	.def	insertCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	insertCycle                     # -- Begin function insertCycle
	.p2align	4
insertCycle:                            # @insertCycle
# %bb.0:
	testq	%rcx, %rcx
	je	.LBB2_5
# %bb.1:                                # %.preheader
	xorl	%eax, %eax
	.p2align	4
.LBB2_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %r8
	cmpl	%edx, (%rcx)
	cmoveq	%rcx, %rax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	jne	.LBB2_2
# %bb.3:
	testq	%rax, %rax
	je	.LBB2_5
# %bb.4:
	movq	%rax, 8(%r8)
.LBB2_5:
	retq
                                        # -- End function
	.def	findCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	findCycle                       # -- Begin function findCycle
	.p2align	4
findCycle:                              # @findCycle
# %bb.0:
	cmpq	$0, 8(%rcx)
	je	.LBB3_6
# %bb.1:                                # %.preheader
	movq	%rcx, %rax
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	testq	%rcx, %rcx
	je	.LBB3_6
# %bb.3:                                #   in Loop: Header=BB3_2 Depth=1
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_6
# %bb.4:                                #   in Loop: Header=BB3_2 Depth=1
	movq	8(%rax), %rax
	movq	8(%rcx), %rcx
	cmpq	%rcx, %rax
	jne	.LBB3_2
# %bb.5:
	retq
.LBB3_6:
	xorl	%eax, %eax
	retq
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
	.def	removeCycle;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	removeCycle                     # -- Begin function removeCycle
	.p2align	4
removeCycle:                            # @removeCycle
.seh_proc removeCycle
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, %rdi
	movq	%rcx, %rsi
	movl	(%rdx), %edx
	leaq	"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"(%rip), %rcx
	callq	printf
	movl	$-1, %ebx
	movq	%rdi, %r14
	.p2align	4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	8(%r14), %r14
	incl	%ebx
	cmpq	%r14, %rdi
	jne	.LBB5_1
# %bb.2:
	leal	1(%rbx), %edx
	leaq	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	cmpq	%rdi, %rsi
	je	.LBB5_3
# %bb.4:                                # %.preheader2
	xorl	%edi, %edi
	movq	%rsi, %rax
	.p2align	4
.LBB5_5:                                # =>This Inner Loop Header: Depth=1
	incl	%edi
	movq	8(%rax), %rax
	movq	8(%r14), %r14
	cmpq	%r14, %rax
	jne	.LBB5_5
	jmp	.LBB5_6
.LBB5_3:
	xorl	%edi, %edi
.LBB5_6:
	leaq	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"(%rip), %rcx
	movl	%edi, %edx
	callq	printf
	leal	(%rdi,%rbx), %ebp
	leal	(%rdi,%rbx), %edx
	incl	%edx
	leaq	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	testl	%ebp, %ebp
	jle	.LBB5_13
# %bb.7:
	leal	(%rdi,%rbx), %eax
	decl	%eax
	cmpl	$7, %eax
	jb	.LBB5_10
# %bb.8:
	movl	%ebp, %eax
	andl	$2147483640, %eax               # imm = 0x7FFFFFF8
	.p2align	4
.LBB5_9:                                # =>This Inner Loop Header: Depth=1
	movq	8(%rsi), %rcx
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rsi
	addl	$-8, %eax
	jne	.LBB5_9
.LBB5_10:
	testb	$7, %bpl
	je	.LBB5_13
# %bb.11:                               # %.preheader
	addb	%dil, %bl
	movzbl	%bl, %eax
	andl	$7, %eax
	.p2align	4
.LBB5_12:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsi), %rsi
	decl	%eax
	jne	.LBB5_12
.LBB5_13:
	movq	$0, 8(%rsi)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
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
	testq	%rcx, %rcx
	je	.LBB6_1
# %bb.2:
	movq	%rcx, %rsi
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	leaq	.Lstr.4(%rip), %rdi
	.p2align	4
.LBB6_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB6_3
	jmp	.LBB6_4
.LBB6_1:
	leaq	.Lstr.5(%rip), %rdi
.LBB6_4:
	movq	%rdi, %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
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
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.seh_proc insertInBeginning
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%rdi, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.seh_proc insertAtEnd
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %edi
	movq	%rcx, %rsi
	movl	$16, %ecx
	callq	malloc
	movl	%edi, (%rax)
	movq	%rsi, %rdx
	.p2align	4
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB9_1
# %bb.2:
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	movq	%rsi, %rax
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
	.section	.rdata,"dr",discard,"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"
	.globl	"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@" # @"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"
"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@":
	.asciz	"Node at which the cycle was detected is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Length of cycle is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"
	.globl	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@" # @"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"
"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@":
	.asciz	"Number of nodes not included in the cycle are : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Length of the list is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Cycle found in the list"

.Lstr.1:                                # @str.1
	.asciz	"Cycle Removed, now list is NULL terminated"

.Lstr.2:                                # @str.2
	.asciz	"List is NULL terminated"

.Lstr.3:                                # @str.3
	.asciz	"List is :"

.Lstr.4:                                # @str.4
	.asciz	"\n"

.Lstr.5:                                # @str.5
	.asciz	"List is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_r23c9rnn\\base.s" # Object name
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
