	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"bubble-sort-linked-list.c"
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	.Lstr(%rip), %rcx
	callq	puts
	xorl	%ecx, %ecx
	callq	createList
	movq	%rax, %rsi
	movq	8(%rax), %rcx
	testq	%rcx, %rcx
	je	.LBB0_13
# %bb.1:                                # %.preheader2
	leaq	8(%rsi), %rax
	xorl	%edx, %edx
	jmp	.LBB0_4
	.p2align	4
.LBB0_2:                                #   in Loop: Header=BB0_4 Depth=1
	movq	(%rax), %rcx
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=1
	movq	%r8, %rdx
	cmpq	%rcx, %r8
	je	.LBB0_11
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
	cmpq	%rdx, %rcx
	je	.LBB0_5
# %bb.6:                                # %.preheader1
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	%rax, %r9
	movq	%rsi, %r8
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=2
	movl	%r11d, (%r8)
	movl	%r10d, (%rcx)
	movq	(%r9), %r8
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=2
	leaq	8(%r8), %r9
	movq	8(%r8), %rcx
	cmpq	%rdx, %rcx
	je	.LBB0_2
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r8), %r10d
	movl	(%rcx), %r11d
	cmpl	%r11d, %r10d
	jg	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	movq	%rcx, %r8
	jmp	.LBB0_10
	.p2align	4
.LBB0_5:                                #   in Loop: Header=BB0_4 Depth=1
	movq	%rsi, %r8
	jmp	.LBB0_3
.LBB0_11:
	testq	%rsi, %rsi
	je	.LBB0_12
.LBB0_13:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_14
# %bb.15:
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_16
.LBB0_12:
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
.LBB0_16:
	leaq	.Lstr.1(%rip), %rcx
	callq	puts
	xorl	%ecx, %ecx
	callq	createList
	movq	%rax, %rsi
	movq	8(%rax), %rax
	testq	%rax, %rax
	je	.LBB0_31
# %bb.17:                               # %.preheader
	xorl	%ecx, %ecx
	jmp	.LBB0_20
	.p2align	4
.LBB0_18:                               #   in Loop: Header=BB0_20 Depth=1
	movq	8(%rsi), %rax
.LBB0_19:                               #   in Loop: Header=BB0_20 Depth=1
	movq	%rdx, %rcx
	cmpq	%rax, %rdx
	je	.LBB0_29
.LBB0_20:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_23 Depth 2
	cmpq	%rcx, %rax
	je	.LBB0_21
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=1
	leaq	8(%rsi), %r9
	movq	%rsi, %rdx
	movq	%rsi, %r8
	jmp	.LBB0_23
	.p2align	4
.LBB0_24:                               #   in Loop: Header=BB0_23 Depth=2
	movq	%rdx, %rax
.LBB0_28:                               #   in Loop: Header=BB0_23 Depth=2
	movq	%rax, %r8
	movq	8(%rax), %rdx
	leaq	8(%rdx), %r9
	movq	8(%rdx), %rax
	cmpq	%rcx, %rax
	je	.LBB0_18
.LBB0_23:                               #   Parent Loop BB0_20 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%rdx), %r10d
	cmpl	(%rax), %r10d
	jle	.LBB0_24
# %bb.25:                               #   in Loop: Header=BB0_23 Depth=2
	movq	8(%rax), %r10
	movq	%r10, (%r9)
	movq	%rdx, 8(%rax)
	cmpq	%rsi, %rdx
	je	.LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_23 Depth=2
	movq	%rax, 8(%r8)
	jmp	.LBB0_28
.LBB0_26:                               #   in Loop: Header=BB0_23 Depth=2
	movq	%rax, %rsi
	jmp	.LBB0_28
	.p2align	4
.LBB0_21:                               #   in Loop: Header=BB0_20 Depth=1
	movq	%rsi, %rdx
	jmp	.LBB0_19
.LBB0_29:
	testq	%rsi, %rsi
	je	.LBB0_30
.LBB0_31:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_32:                               # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_32
# %bb.33:
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_34
.LBB0_30:
	leaq	.Lstr.2(%rip), %rcx
	callq	puts
.LBB0_34:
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
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.text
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
	movq	%rcx, %rdi
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	cmpl	$0, 36(%rsp)
	jle	.LBB2_7
# %bb.1:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	32(%rsp), %rdx
	callq	scanf
	movl	32(%rsp), %ebx
	movl	$16, %ecx
	callq	malloc
	movq	%rax, %rsi
	movl	%ebx, (%rax)
	movq	%rdi, 8(%rax)
	cmpl	$2, 36(%rsp)
	jl	.LBB2_6
# %bb.2:                                # %.preheader
	movl	$2, %r15d
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB2_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_4 Depth 2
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
.LBB2_4:                                #   Parent Loop BB2_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB2_4
# %bb.5:                                #   in Loop: Header=BB2_3 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	cmpl	36(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jl	.LBB2_3
.LBB2_6:
	movq	%rsi, %rdi
.LBB2_7:
	movq	%rdi, %rax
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
	.def	SortByExchangingData;
	.scl	2;
	.type	32;
	.endef
	.globl	SortByExchangingData            # -- Begin function SortByExchangingData
	.p2align	4
SortByExchangingData:                   # @SortByExchangingData
.seh_proc SortByExchangingData
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
	movq	8(%rcx), %rdx
	testq	%rdx, %rdx
	je	.LBB3_11
# %bb.1:                                # %.preheader1
	leaq	8(%rcx), %rax
	xorl	%r8d, %r8d
	jmp	.LBB3_4
	.p2align	4
.LBB3_2:                                #   in Loop: Header=BB3_4 Depth=1
	movq	(%rax), %rdx
.LBB3_3:                                #   in Loop: Header=BB3_4 Depth=1
	movq	%r9, %r8
	cmpq	%rdx, %r9
	je	.LBB3_11
.LBB3_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_7 Depth 2
	cmpq	%r8, %rdx
	je	.LBB3_5
# %bb.6:                                # %.preheader
                                        #   in Loop: Header=BB3_4 Depth=1
	movq	%rax, %r10
	movq	%rcx, %r9
	jmp	.LBB3_7
	.p2align	4
.LBB3_9:                                #   in Loop: Header=BB3_7 Depth=2
	movl	%esi, (%r9)
	movl	%r11d, (%rdx)
	movq	(%r10), %r9
.LBB3_10:                               #   in Loop: Header=BB3_7 Depth=2
	leaq	8(%r9), %r10
	movq	8(%r9), %rdx
	cmpq	%r8, %rdx
	je	.LBB3_2
.LBB3_7:                                #   Parent Loop BB3_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r9), %r11d
	movl	(%rdx), %esi
	cmpl	%esi, %r11d
	jg	.LBB3_9
# %bb.8:                                #   in Loop: Header=BB3_7 Depth=2
	movq	%rdx, %r9
	jmp	.LBB3_10
	.p2align	4
.LBB3_5:                                #   in Loop: Header=BB3_4 Depth=1
	movq	%rcx, %r9
	jmp	.LBB3_3
.LBB3_11:
	.seh_startepilogue
	popq	%rsi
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB4_4
# %bb.1:
	movq	%rcx, %rsi
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB4_2
# %bb.3:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB4_4:
	leaq	.Lstr.2(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	SortByExchangingLinks;
	.scl	2;
	.type	32;
	.endef
	.globl	SortByExchangingLinks           # -- Begin function SortByExchangingLinks
	.p2align	4
SortByExchangingLinks:                  # @SortByExchangingLinks
# %bb.0:
	movq	%rcx, %rax
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB5_13
# %bb.1:                                # %.preheader
	xorl	%edx, %edx
	jmp	.LBB5_4
	.p2align	4
.LBB5_2:                                #   in Loop: Header=BB5_4 Depth=1
	movq	8(%rax), %rcx
.LBB5_3:                                #   in Loop: Header=BB5_4 Depth=1
	movq	%r8, %rdx
	cmpq	%rcx, %r8
	je	.LBB5_13
.LBB5_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_7 Depth 2
	cmpq	%rdx, %rcx
	je	.LBB5_5
# %bb.6:                                #   in Loop: Header=BB5_4 Depth=1
	leaq	8(%rax), %r10
	movq	%rax, %r8
	movq	%rax, %r9
	jmp	.LBB5_7
	.p2align	4
.LBB5_8:                                #   in Loop: Header=BB5_7 Depth=2
	movq	%r8, %rcx
.LBB5_12:                               #   in Loop: Header=BB5_7 Depth=2
	movq	%rcx, %r9
	movq	8(%rcx), %r8
	leaq	8(%r8), %r10
	movq	8(%r8), %rcx
	cmpq	%rdx, %rcx
	je	.LBB5_2
.LBB5_7:                                #   Parent Loop BB5_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r8), %r11d
	cmpl	(%rcx), %r11d
	jle	.LBB5_8
# %bb.9:                                #   in Loop: Header=BB5_7 Depth=2
	movq	8(%rcx), %r11
	movq	%r11, (%r10)
	movq	%r8, 8(%rcx)
	cmpq	%rax, %r8
	je	.LBB5_10
# %bb.11:                               #   in Loop: Header=BB5_7 Depth=2
	movq	%rcx, 8(%r9)
	jmp	.LBB5_12
.LBB5_10:                               #   in Loop: Header=BB5_7 Depth=2
	movq	%rcx, %rax
	jmp	.LBB5_12
	.p2align	4
.LBB5_5:                                #   in Loop: Header=BB5_4 Depth=1
	movq	%rax, %r8
	jmp	.LBB5_3
.LBB5_13:
	retq
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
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
	.p2align	4
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB7_1
# %bb.2:
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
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
	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
	.globl	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" # @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@":
	.asciz	"Enter the first element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
	.globl	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" # @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@":
	.asciz	"Enter the next element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Create first list "

.Lstr.1:                                # @str.1
	.asciz	"Create second list "

.Lstr.2:                                # @str.2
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_t7ppiohj\\base.s" # Object name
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
