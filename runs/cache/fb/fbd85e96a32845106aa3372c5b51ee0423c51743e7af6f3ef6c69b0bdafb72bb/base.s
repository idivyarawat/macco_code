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
	callq	createList
	testq	%rax, %rax
	je	.LBB0_5
# %bb.1:
	movq	%rax, %rsi
	movq	%rax, %rcx
	movl	$40, %edx
	callq	insertCycle
	movq	%rsi, %rcx
	callq	findCycle
	testq	%rax, %rax
	je	.LBB0_2
# %bb.3:
	movq	%rax, %rdi
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	callq	removeCycle
	leaq	.Lstr.1(%rip), %rcx
	jmp	.LBB0_4
.LBB0_2:
	leaq	.Lstr.2(%rip), %rcx
.LBB0_4:
	callq	puts
	movq	%rsi, %rcx
	callq	displayList
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB0_5:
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
createList:                             # @createList
.seh_proc createList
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
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rsi
	movq	%rsi, %rdx
	callq	scanf
	cmpl	$0, (%rsi)
	je	.LBB1_1
# %bb.3:
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rsi
	movq	%rsi, %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rdi
	leaq	40(%rsp), %rbx
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	scanf
	movl	(%rbx), %edx
	xorl	%ecx, %ecx
	callq	insertInBeginning
	movq	%rax, %r14
	movl	$2, %ebp
.LBB1_4:                                # =>This Inner Loop Header: Depth=1
	cmpl	44(%rsp), %ebp
	jg	.LBB1_2
# %bb.5:                                #   in Loop: Header=BB1_4 Depth=1
	movq	%rsi, %rcx
	callq	printf
	movq	%rdi, %rcx
	movq	%rbx, %rdx
	callq	scanf
	movl	40(%rsp), %edx
	movq	%r14, %rcx
	callq	insertAtEnd
	incl	%ebp
	jmp	.LBB1_4
.LBB1_1:
	xorl	%r14d, %r14d
.LBB1_2:
	movq	%r14, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertCycle;
	.scl	2;
	.type	32;
	.endef
	.globl	insertCycle                     # -- Begin function insertCycle
insertCycle:                            # @insertCycle
# %bb.0:
	xorl	%eax, %eax
                                        # implicit-def: $r8
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	testq	%rcx, %rcx
	je	.LBB2_3
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	cmpl	%edx, (%rcx)
	cmoveq	%rcx, %rax
	movq	%rcx, %r8
	movq	8(%rcx), %rcx
	jmp	.LBB2_1
.LBB2_3:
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
findCycle:                              # @findCycle
# %bb.0:
	cmpq	$0, 8(%rcx)
	je	.LBB3_1
# %bb.2:
	movq	%rcx, %rax
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	testq	%rcx, %rcx
	je	.LBB3_1
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_1
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
	movq	8(%rax), %rax
	movq	8(%rcx), %rcx
	cmpq	%rcx, %rax
	jne	.LBB3_3
# %bb.6:
	retq
.LBB3_1:
	xorl	%eax, %eax
	retq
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
	.def	removeCycle;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	removeCycle                     # -- Begin function removeCycle
removeCycle:                            # @removeCycle
.seh_proc removeCycle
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
	movq	%rdx, %rdi
	movq	%rcx, %rsi
	movl	(%rdx), %edx
	leaq	"??_C@_0CM@NFKOIEPM@Node?5at?5which?5the?5cycle?5was?5dete@"(%rip), %rcx
	callq	printf
	movl	$-1, %ebx
	movq	%rdi, %r14
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	8(%r14), %r14
	incl	%ebx
	cmpq	%r14, %rdi
	jne	.LBB5_1
# %bb.2:
	leal	1(%rbx), %edx
	leaq	"??_C@_0BJ@EHHJLEMN@Length?5of?5cycle?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%edx, %edx
	movq	%rsi, %rax
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	cmpq	%r14, %rax
	je	.LBB5_5
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	incl	%edx
	movq	8(%rax), %rax
	movq	8(%r14), %r14
	incl	%ebx
	jmp	.LBB5_3
.LBB5_5:
	leaq	"??_C@_0DE@OLIMNDNG@Number?5of?5nodes?5not?5included?5in?5@"(%rip), %rcx
	callq	printf
	leal	1(%rbx), %edx
	leaq	"??_C@_0BM@LFNOEADL@Length?5of?5the?5list?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	testl	%ebx, %ebx
	cmovgl	%ebx, %eax
.LBB5_6:                                # =>This Inner Loop Header: Depth=1
	subl	$1, %eax
	jb	.LBB5_8
# %bb.7:                                #   in Loop: Header=BB5_6 Depth=1
	movq	8(%rsi), %rsi
	jmp	.LBB5_6
.LBB5_8:
	andq	$0, 8(%rsi)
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
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.globl	displayList                     # -- Begin function displayList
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
# %bb.3:
	movq	%rcx, %rsi
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	leaq	.Lstr.4(%rip), %rdi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
.LBB6_4:                                # =>This Inner Loop Header: Depth=1
	testq	%rsi, %rsi
	je	.LBB6_2
# %bb.5:                                #   in Loop: Header=BB6_4 Depth=1
	movl	(%rsi), %edx
	movq	%rbx, %rcx
	callq	printf
	movq	8(%rsi), %rsi
	jmp	.LBB6_4
.LBB6_1:
	leaq	.Lstr.5(%rip), %rdi
.LBB6_2:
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
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInBeginning               # -- Begin function insertInBeginning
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
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rdx, %rcx
	movq	8(%rdx), %rdx
	testq	%rdx, %rdx
	jne	.LBB9_1
# %bb.2:
	movq	%rax, 8(%rcx)
	andq	$0, 8(%rax)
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
