	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-linked-list.c"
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
	xorl	%ecx, %ecx
	callq	createList
	movq	%rax, %rcx
	callq	mergeSort
	testq	%rax, %rax
	je	.LBB0_1
# %bb.2:
	movq	%rax, %rsi
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB0_3
# %bb.4:
	movl	$10, %ecx
	callq	putchar
	jmp	.LBB0_5
.LBB0_1:
	leaq	.Lstr(%rip), %rcx
	callq	puts
.LBB0_5:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	jle	.LBB1_7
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
	jl	.LBB1_6
# %bb.2:                                # %.preheader
	movl	$2, %r15d
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB1_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_4 Depth 2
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
.LBB1_4:                                #   Parent Loop BB1_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB1_4
# %bb.5:                                #   in Loop: Header=BB1_3 Depth=1
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	cmpl	36(%rsp), %r15d
	leal	1(%r15), %eax
	movl	%eax, %r15d
	jl	.LBB1_3
.LBB1_6:
	movq	%rsi, %rdi
.LBB1_7:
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
	.def	mergeSort;
	.scl	2;
	.type	32;
	.endef
	.globl	mergeSort                       # -- Begin function mergeSort
	.p2align	4
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB2_1
# %bb.2:
	movq	8(%rcx), %rsi
	testq	%rsi, %rsi
	je	.LBB2_21
# %bb.3:
	movq	8(%rsi), %rdx
	movq	%rcx, %rax
	testq	%rdx, %rdx
	je	.LBB2_8
# %bb.4:                                # %.preheader1
	movq	%rcx, %rax
	.p2align	4
.LBB2_5:                                # =>This Inner Loop Header: Depth=1
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	je	.LBB2_7
# %bb.6:                                #   in Loop: Header=BB2_5 Depth=1
	movq	8(%rax), %rax
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB2_5
.LBB2_7:
	movq	8(%rax), %rsi
.LBB2_8:
	movq	$0, 8(%rax)
	callq	mergeSort
	movq	%rax, %rdi
	movq	%rsi, %rcx
	callq	mergeSort
	movq	%rdi, %rcx
	movl	(%rdi), %edx
	cmpl	(%rax), %edx
	jle	.LBB2_9
# %bb.10:
	movq	8(%rax), %r8
	movq	%rcx, %rdx
	movq	%rax, %rcx
	testq	%rdx, %rdx
	jne	.LBB2_13
	jmp	.LBB2_12
.LBB2_1:
	xorl	%ecx, %ecx
	jmp	.LBB2_21
.LBB2_9:
	movq	8(%rcx), %rdx
	movq	%rax, %r8
	testq	%rdx, %rdx
	je	.LBB2_12
.LBB2_13:
	testq	%r8, %r8
	je	.LBB2_12
# %bb.14:                               # %.preheader
	movq	%rcx, %rax
	.p2align	4
.LBB2_15:                               # =>This Inner Loop Header: Depth=1
	movl	(%rdx), %r9d
	cmpl	(%r8), %r9d
	jle	.LBB2_16
# %bb.17:                               #   in Loop: Header=BB2_15 Depth=1
	movq	%r8, 8(%rax)
	movq	8(%r8), %r9
	movq	%rdx, %r10
	movq	%r8, %rax
	testq	%r10, %r10
	jne	.LBB2_19
	jmp	.LBB2_20
	.p2align	4
.LBB2_16:                               #   in Loop: Header=BB2_15 Depth=1
	movq	%rdx, 8(%rax)
	movq	8(%rdx), %r10
	movq	%r8, %r9
	movq	%rdx, %rax
	testq	%r10, %r10
	je	.LBB2_20
.LBB2_19:                               #   in Loop: Header=BB2_15 Depth=1
	movq	%r10, %rdx
	movq	%r9, %r8
	testq	%r9, %r9
	jne	.LBB2_15
	jmp	.LBB2_20
.LBB2_12:
	movq	%r8, %r9
	movq	%rdx, %r10
	movq	%rcx, %rax
.LBB2_20:
	testq	%r10, %r10
	cmovneq	%r10, %r9
	movq	%r9, 8(%rax)
.LBB2_21:
	movq	%rcx, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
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
	je	.LBB3_4
# %bb.1:
	movq	%rcx, %rsi
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB3_2
# %bb.3:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB3_4:
	leaq	.Lstr(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	divideList;
	.scl	2;
	.type	32;
	.endef
	.globl	divideList                      # -- Begin function divideList
	.p2align	4
divideList:                             # @divideList
# %bb.0:
	movq	8(%rcx), %rax
	movq	8(%rax), %rdx
	testq	%rdx, %rdx
	je	.LBB4_4
	.p2align	4
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movq	8(%rdx), %rax
	testq	%rax, %rax
	je	.LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movq	8(%rcx), %rcx
	movq	8(%rax), %rdx
	testq	%rdx, %rdx
	jne	.LBB4_1
.LBB4_3:
	movq	8(%rcx), %rax
.LBB4_4:
	movq	$0, 8(%rcx)
	retq
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
# %bb.0:
	movq	%rcx, %rax
	movl	(%rcx), %ecx
	cmpl	(%rdx), %ecx
	jle	.LBB5_1
# %bb.2:
	movq	8(%rdx), %r8
	movq	%rax, %rcx
	movq	%rdx, %rax
	jmp	.LBB5_3
.LBB5_1:
	movq	8(%rax), %rcx
	movq	%rdx, %r8
.LBB5_3:
	testq	%rcx, %rcx
	setne	%dl
	testq	%r8, %r8
	setne	%r9b
	andb	%dl, %r9b
	cmpb	$1, %r9b
	jne	.LBB5_4
# %bb.5:                                # %.preheader
	movq	%rax, %rdx
	.p2align	4
.LBB5_6:                                # =>This Inner Loop Header: Depth=1
	movl	(%rcx), %r9d
	cmpl	(%r8), %r9d
	jle	.LBB5_7
# %bb.8:                                #   in Loop: Header=BB5_6 Depth=1
	movq	%r8, 8(%rdx)
	movq	8(%r8), %r9
	movq	%rcx, %r10
	movq	%r8, %rdx
	testq	%r10, %r10
	jne	.LBB5_10
	jmp	.LBB5_11
	.p2align	4
.LBB5_7:                                #   in Loop: Header=BB5_6 Depth=1
	movq	%rcx, 8(%rdx)
	movq	8(%rcx), %r10
	movq	%r8, %r9
	movq	%rcx, %rdx
	testq	%r10, %r10
	je	.LBB5_11
.LBB5_10:                               #   in Loop: Header=BB5_6 Depth=1
	movq	%r10, %rcx
	movq	%r9, %r8
	testq	%r9, %r9
	jne	.LBB5_6
.LBB5_11:
	testq	%r10, %r10
	cmovneq	%r10, %r9
	movq	%r9, 8(%rdx)
	retq
.LBB5_4:
	movq	%r8, %r9
	movq	%rcx, %r10
	movq	%rax, %rdx
	testq	%r10, %r10
	cmovneq	%r10, %r9
	movq	%r9, 8(%rdx)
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
	.p2align	4
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, %rcx
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	jne	.LBB9_1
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_d_adh4tb\\base.s" # Object name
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
