	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"concatenate-circular-linked-lists.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	createList
	movq	%rax, %rsi
	callq	createList
	movq	%rax, %rdi
	leaq	"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@"(%rip), %rcx
	callq	printf
	testq	%rsi, %rsi
	je	.LBB0_8
# %bb.1:
	movq	8(%rsi), %r14
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%r14), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%r14), %r14
	cmpq	8(%rsi), %r14
	jne	.LBB0_2
# %bb.3:
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@"(%rip), %rcx
	callq	printf
	testq	%rdi, %rdi
	je	.LBB0_9
.LBB0_4:
	movq	8(%rdi), %r14
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	(%r14), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%r14), %r14
	cmpq	8(%rdi), %r14
	jne	.LBB0_5
# %bb.6:
	movl	$10, %ecx
	callq	putchar
	testq	%rsi, %rsi
	je	.LBB0_11
# %bb.7:
	movq	8(%rsi), %rax
	movq	8(%rdi), %rcx
	movq	%rcx, 8(%rsi)
	movq	%rax, 8(%rdi)
.LBB0_11:
	movq	%rdi, %rsi
	jmp	.LBB0_12
.LBB0_8:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	leaq	"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@"(%rip), %rcx
	callq	printf
	testq	%rdi, %rdi
	jne	.LBB0_4
.LBB0_9:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	testq	%rsi, %rsi
	je	.LBB0_10
.LBB0_12:
	leaq	"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	8(%rsi), %rbx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	cmpq	8(%rsi), %rbx
	jne	.LBB0_13
# %bb.14:
	movl	$10, %ecx
	callq	putchar
.LBB0_15:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
.LBB0_10:
	leaq	"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	.Lstr(%rip), %rcx
	callq	puts
	jmp	.LBB0_15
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
	movq	%rax, 8(%rax)
	cmpl	$2, 36(%rsp)
	jge	.LBB1_4
# %bb.3:
	movq	%rsi, %rax
	jmp	.LBB1_6
.LBB1_1:
	xorl	%eax, %eax
	jmp	.LBB1_6
.LBB1_4:                                # %.preheader
	movl	$1, %ebp
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rdi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbx
	leaq	32(%rsp), %r14
	.p2align	4
.LBB1_5:                                # =>This Inner Loop Header: Depth=1
	movq	%rdi, %rcx
	callq	printf
	movq	%rbx, %rcx
	movq	%r14, %rdx
	callq	scanf
	movl	32(%rsp), %r15d
	movl	$16, %ecx
	callq	malloc
	movl	%r15d, (%rax)
	movq	8(%rsi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rsi)
	incl	%ebp
	movq	%rax, %rsi
	cmpl	36(%rsp), %ebp
	jl	.LBB1_5
.LBB1_6:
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
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.text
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
	je	.LBB3_4
# %bb.1:
	movq	%rcx, %rsi
	movq	8(%rcx), %rbx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
	.p2align	4
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	movl	(%rbx), %edx
	movq	%rdi, %rcx
	callq	printf
	movq	8(%rbx), %rbx
	cmpq	8(%rsi), %rbx
	jne	.LBB3_2
# %bb.3:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB3_4:
	leaq	.Lstr(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	concatenate;
	.scl	2;
	.type	32;
	.endef
	.globl	concatenate                     # -- Begin function concatenate
	.p2align	4
concatenate:                            # @concatenate
# %bb.0:
	movq	%rdx, %rax
	testq	%rcx, %rcx
	je	.LBB4_4
# %bb.1:
	testq	%rax, %rax
	je	.LBB4_2
# %bb.3:
	movq	8(%rcx), %rdx
	movq	8(%rax), %r8
	movq	%r8, 8(%rcx)
	movq	%rdx, 8(%rax)
.LBB4_4:
	retq
.LBB4_2:
	movq	%rcx, %rax
	retq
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
	.def	insertInEmptyList;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInEmptyList               # -- Begin function insertInEmptyList
	.p2align	4
insertInEmptyList:                      # @insertInEmptyList
.seh_proc insertInEmptyList
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, %esi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	%rax, 8(%rax)
	.seh_startepilogue
	addq	$32, %rsp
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
	movl	%edx, %esi
	movq	%rcx, %rdi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movq	8(%rdi), %rcx
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdi)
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
	.section	.rdata,"dr",discard,"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@"
	.globl	"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@" # @"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@"
"??_C@_0BC@BOJMBKHK@First?5list?5is?5?3?5?5?$AA@":
	.asciz	"First list is :  "

	.section	.rdata,"dr",discard,"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@"
	.globl	"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@" # @"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@"
"??_C@_0BD@OKMMFKDA@Second?5list?5is?5?3?5?5?$AA@":
	.asciz	"Second list is :  "

	.section	.rdata,"dr",discard,"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"
	.globl	"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@" # @"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"
"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@":
	.asciz	"Concatenated list is  : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_mtfj1aau\\base.s" # Object name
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
