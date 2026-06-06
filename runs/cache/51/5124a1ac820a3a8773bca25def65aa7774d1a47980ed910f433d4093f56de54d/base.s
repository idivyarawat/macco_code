	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"tower-of-hanoi.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BN@MMNNDGFJ@Enter?5the?5number?5of?5disks?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %ecx
	movb	$65, %dl
	movb	$66, %r8b
	movb	$67, %r9b
	callq	hanoi
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	.def	hanoi;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	hanoi                           # -- Begin function hanoi
	.p2align	4
hanoi:                                  # @hanoi
.seh_proc hanoi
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
	movl	%edx, %ebx
	movsbl	%r9b, %esi
	cmpl	$1, %ecx
	jne	.LBB3_3
# %bb.1:
	movl	%ebx, %ebp
	jmp	.LBB3_2
.LBB3_3:                                # %.preheader
	movl	%ecx, %edi
	decl	%edi
	leaq	"??_C@_0BL@NADKFMPP@Move?5Disk?5?$CFd?5from?5?$CFc?9?9?$DO?$CFc?6?$AA@"(%rip), %r14
	.p2align	4
.LBB3_4:                                # =>This Inner Loop Header: Depth=1
	movl	%r8d, %ebp
	leal	1(%rdi), %r15d
	movl	%edi, %ecx
	movl	%ebx, %edx
	movl	%esi, %r8d
	movl	%ebp, %r9d
	callq	hanoi
	movsbl	%bl, %r8d
	movq	%r14, %rcx
	movl	%r15d, %edx
	movl	%esi, %r9d
	callq	printf
	movl	%ebx, %r8d
	movl	%ebp, %ebx
	decl	%edi
	jne	.LBB3_4
.LBB3_2:
	movsbl	%bpl, %r8d
	leaq	"??_C@_0BL@NADKFMPP@Move?5Disk?5?$CFd?5from?5?$CFc?9?9?$DO?$CFc?6?$AA@"(%rip), %rcx
	movl	$1, %edx
	movl	%esi, %r9d
	callq	printf
	nop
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
	.section	.rdata,"dr",discard,"??_C@_0BN@MMNNDGFJ@Enter?5the?5number?5of?5disks?5?3?5?$AA@"
	.globl	"??_C@_0BN@MMNNDGFJ@Enter?5the?5number?5of?5disks?5?3?5?$AA@" # @"??_C@_0BN@MMNNDGFJ@Enter?5the?5number?5of?5disks?5?3?5?$AA@"
"??_C@_0BN@MMNNDGFJ@Enter?5the?5number?5of?5disks?5?3?5?$AA@":
	.asciz	"Enter the number of disks : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BL@NADKFMPP@Move?5Disk?5?$CFd?5from?5?$CFc?9?9?$DO?$CFc?6?$AA@"
	.globl	"??_C@_0BL@NADKFMPP@Move?5Disk?5?$CFd?5from?5?$CFc?9?9?$DO?$CFc?6?$AA@" # @"??_C@_0BL@NADKFMPP@Move?5Disk?5?$CFd?5from?5?$CFc?9?9?$DO?$CFc?6?$AA@"
"??_C@_0BL@NADKFMPP@Move?5Disk?5?$CFd?5from?5?$CFc?9?9?$DO?$CFc?6?$AA@":
	.asciz	"Move Disk %d from %c-->%c\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_zzriicsb\\base.s" # Object name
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
