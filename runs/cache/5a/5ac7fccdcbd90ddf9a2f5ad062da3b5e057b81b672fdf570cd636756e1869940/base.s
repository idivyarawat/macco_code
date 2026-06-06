	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"binary-tree-sort.c"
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
	movslq	44(%rsp), %rax
	cmpq	%rax, %r14
	jge	.LBB0_2
# %bb.9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	1(%r14), %rbx
	movq	%rdi, %rcx
	movl	%ebx, %edx
	callq	printf
	leaq	(%rsp,%r14,4), %rdx
	addq	$48, %rdx
	movq	%rbx, %r14
	jmp	.LBB0_1
.LBB0_2:
	xorl	%edi, %edi
	xorl	%esi, %esi
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	cltq
	cmpq	%rax, %rdi
	jge	.LBB0_5
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	insertNode
	movq	%rax, %rsi
	incq	%rdi
	movl	44(%rsp), %eax
	jmp	.LBB0_3
.LBB0_5:
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	callq	inorder
	leaq	.Lstr(%rip), %rcx
	callq	puts
	xorl	%ebx, %ebx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rdi
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	movslq	44(%rsp), %rax
	cmpq	%rax, %rbx
	jge	.LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	movl	48(%rsp,%rbx,4), %edx
	movq	%rdi, %rcx
	callq	printf
	incq	%rbx
	jmp	.LBB0_6
.LBB0_8:
	movl	$10, %ecx
	callq	putchar
	movq	%rsi, %rcx
	callq	Destroy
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
	.def	insertNode;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertNode                      # -- Begin function insertNode
insertNode:                             # @insertNode
.seh_proc insertNode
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
	movl	%edx, %edi
	movq	%rcx, %rsi
	xorl	%ebx, %ebx
	movq	%rcx, %rax
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	testq	%rax, %rax
	je	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	xorl	%ecx, %ecx
	cmpl	8(%rax), %edi
	setge	%cl
	shll	$4, %ecx
	movq	%rax, %rbx
	movq	(%rax,%rcx), %rax
	jmp	.LBB3_1
.LBB3_3:
	movl	%edi, %ecx
	callq	getnode
	testq	%rbx, %rbx
	je	.LBB3_4
# %bb.5:
	cmpl	8(%rbx), %edi
	jge	.LBB3_7
# %bb.6:
	movq	%rax, (%rbx)
	jmp	.LBB3_8
.LBB3_4:
	movq	%rax, %rsi
	jmp	.LBB3_8
.LBB3_7:
	movq	%rax, 16(%rbx)
.LBB3_8:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	inorder;
	.scl	2;
	.type	32;
	.endef
	.globl	inorder                         # -- Begin function inorder
inorder:                                # @inorder
.seh_proc inorder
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB4_9
# %bb.1:
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	orl	$-1, top(%rip)
	xorl	%r14d, %r14d
	movabsq	$4294967296, %rbx               # imm = 0x100000000
.LBB4_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_4 Depth 2
	cmpq	$0, (%rdi)
	je	.LBB4_3
# %bb.10:                               #   in Loop: Header=BB4_2 Depth=1
	movq	%rdi, %rcx
	callq	push
	movq	(%rdi), %rdi
	jmp	.LBB4_2
.LBB4_3:                                #   in Loop: Header=BB4_2 Depth=1
	movq	%r14, %r15
	movslq	%r14d, %r14
	shlq	$32, %r15
.LBB4_4:                                #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	incq	%r14
	cmpq	$0, 16(%rdi)
	jne	.LBB4_7
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=2
	movl	8(%rdi), %eax
	movl	%eax, -4(%rsi,%r14,4)
	cmpl	$-1, top(%rip)
	je	.LBB4_8
# %bb.6:                                #   in Loop: Header=BB4_4 Depth=2
	callq	pop
	movq	%rax, %rdi
	addq	%rbx, %r15
	jmp	.LBB4_4
.LBB4_7:                                #   in Loop: Header=BB4_2 Depth=1
	movl	8(%rdi), %eax
	sarq	$30, %r15
	movl	%eax, (%rsi,%r15)
	movq	16(%rdi), %rdi
	jmp	.LBB4_2
.LBB4_8:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB4_9:
	leaq	.Lstr.1(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	Destroy;
	.scl	2;
	.type	32;
	.endef
	.globl	Destroy                         # -- Begin function Destroy
Destroy:                                # @Destroy
.seh_proc Destroy
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	testq	%rcx, %rcx
	je	.LBB5_2
# %bb.1:
	movq	%rcx, %rsi
	movq	(%rcx), %rcx
	callq	Destroy
	movq	16(%rsi), %rcx
	callq	Destroy
	movq	%rsi, %rcx
	callq	free
.LBB5_2:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	getnode;
	.scl	2;
	.type	32;
	.endef
	.globl	getnode                         # -- Begin function getnode
getnode:                                # @getnode
.seh_proc getnode
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%ecx, %esi
	movl	$24, %ecx
	callq	malloc
	movl	%esi, 8(%rax)
	andq	$0, (%rax)
	andq	$0, 16(%rax)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	push;
	.scl	2;
	.type	32;
	.endef
	.globl	push                            # -- Begin function push
push:                                   # @push
# %bb.0:
	movslq	top(%rip), %rax
	cmpq	$99, %rax
	jne	.LBB7_1
# %bb.2:
	leaq	.Lstr.2(%rip), %rcx
	jmp	puts                            # TAILCALL
.LBB7_1:
	leaq	1(%rax), %rdx
	movl	%edx, top(%rip)
	leaq	stack(%rip), %rdx
	movq	%rcx, 8(%rdx,%rax,8)
	retq
                                        # -- End function
	.def	initializeStack;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeStack                 # -- Begin function initializeStack
initializeStack:                        # @initializeStack
# %bb.0:
	orl	$-1, top(%rip)
	retq
                                        # -- End function
	.def	pop;
	.scl	2;
	.type	32;
	.endef
	.globl	pop                             # -- Begin function pop
pop:                                    # @pop
.seh_proc pop
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movslq	top(%rip), %rax
	cmpq	$-1, %rax
	je	.LBB9_2
# %bb.1:
	leal	-1(%rax), %ecx
	movl	%ecx, top(%rip)
	leaq	stack(%rip), %rcx
	movq	(%rcx,%rax,8), %rax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB9_2:
	leaq	.Lstr.3(%rip), %rcx
	callq	puts
	movl	$1, %ecx
	callq	exit
	int3
	.seh_endproc
                                        # -- End function
	.def	empty;
	.scl	2;
	.type	32;
	.endef
	.globl	empty                           # -- Begin function empty
empty:                                  # @empty
# %bb.0:
	xorl	%eax, %eax
	cmpl	$-1, top(%rip)
	sete	%al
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

	.bss
	.globl	top                             # @top
	.p2align	2, 0x0
top:
	.long	0                               # 0x0

	.globl	stack                           # @stack
	.p2align	4, 0x0
stack:
	.zero	800

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"\nSorted list is :"

.Lstr.1:                                # @str.1
	.asciz	"Tree is empty"

.Lstr.2:                                # @str.2
	.asciz	"Stack Overflow"

.Lstr.3:                                # @str.3
	.asciz	"Stack Underflow"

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
