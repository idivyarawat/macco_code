	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"radix-sort.c"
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
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	$0, 100(%rsp)
	leaq	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	72(%rsp), %rdx
	callq	scanf
	movl	$0, 76(%rsp)
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_5 Depth 2
	movl	76(%rsp), %eax
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	cmpl	72(%rsp), %eax
	jge	.LBB0_10
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	64(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	68(%rsp), %rdx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 88(%rsp)
	movl	68(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	88(%rsp), %rax
	movq	$0, 8(%rax)
	movq	start(%rip), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	88(%rsp), %rax
	movq	%rax, start(%rip)
	jmp	.LBB0_8
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)
.LBB0_5:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	80(%rsp), %rax
	movq	%rax, %rcx
	addq	$8, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=2
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)
	jmp	.LBB0_5
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx
	movq	%rcx, (%rax)
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_9
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	movl	76(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 76(%rsp)
	jmp	.LBB0_1
.LBB0_10:
	callq	radixSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movq	start(%rip), %rax
	movq	%rax, 80(%rsp)
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	80(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB0_11
.LBB0_13:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	100(%rsp), %eax
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	movl	%eax, 60(%rsp)
	movl	60(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 80(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	callq	__acrt_iob_func
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	callq	_vfscanf_l
	movl	%eax, 76(%rsp)
	movl	76(%rsp), %eax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	radixSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	radixSort                       # -- Begin function radixSort
	.p2align	4
radixSort:                              # @radixSort
.seh_proc radixSort
# %bb.0:
	subq	$296, %rsp                      # imm = 0x128
	.seh_stackalloc 296
	.seh_endprologue
	movl	$1, 280(%rsp)
	callq	digitsInLargest
	movl	%eax, 276(%rsp)
	movl	280(%rsp), %eax
	movl	%eax, 288(%rsp)
.LBB3_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_3 Depth 2
                                        #     Child Loop BB3_7 Depth 2
                                        #     Child Loop BB3_14 Depth 2
                                        #     Child Loop BB3_17 Depth 2
	movl	288(%rsp), %eax
	cmpl	276(%rsp), %eax
	jg	.LBB3_24
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movl	$0, 292(%rsp)
.LBB3_3:                                #   Parent Loop BB3_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	292(%rsp), %eax
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	cmpl	$9, %eax
	jg	.LBB3_6
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=2
	movl	92(%rsp), %eax                  # 4-byte Reload
	cltq
	movq	$0, 176(%rsp,%rax,8)
	movslq	292(%rsp), %rax
	movq	$0, 96(%rsp,%rax,8)
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=2
	movl	292(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 292(%rsp)
	jmp	.LBB3_3
.LBB3_6:                                #   in Loop: Header=BB3_1 Depth=1
	movq	start(%rip), %rax
	movq	%rax, 264(%rsp)
.LBB3_7:                                #   Parent Loop BB3_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	264(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_13
# %bb.8:                                #   in Loop: Header=BB3_7 Depth=2
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	288(%rsp), %edx
	movl	(%rax), %ecx
	callq	digit
	movl	%eax, 284(%rsp)
	cltq
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	leaq	96(%rsp), %rcx
	movq	%rax, %rdx
	shlq	$3, %rdx
	addq	%rdx, %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	cmpq	$0, 96(%rsp,%rax,8)
	jne	.LBB3_10
# %bb.9:                                #   in Loop: Header=BB3_7 Depth=2
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	264(%rsp), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB3_11
.LBB3_10:                               #   in Loop: Header=BB3_7 Depth=2
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	264(%rsp), %rcx
	movq	176(%rsp,%rax,8), %rax
	movq	%rcx, 8(%rax)
.LBB3_11:                               #   in Loop: Header=BB3_7 Depth=2
	movq	264(%rsp), %rcx
	movslq	284(%rsp), %rax
	movq	%rcx, 176(%rsp,%rax,8)
# %bb.12:                               #   in Loop: Header=BB3_7 Depth=2
	movq	264(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 264(%rsp)
	jmp	.LBB3_7
.LBB3_13:                               #   in Loop: Header=BB3_1 Depth=1
	movl	$0, 292(%rsp)
.LBB3_14:                               #   Parent Loop BB3_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	292(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cltq
	movq	96(%rsp,%rax,8), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB3_16
# %bb.15:                               #   in Loop: Header=BB3_14 Depth=2
	movl	52(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 292(%rsp)
	jmp	.LBB3_14
.LBB3_16:                               #   in Loop: Header=BB3_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, start(%rip)
.LBB3_17:                               #   Parent Loop BB3_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	292(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cmpl	$8, %eax
	jg	.LBB3_22
# %bb.18:                               #   in Loop: Header=BB3_17 Depth=2
	movl	48(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rcx
	leaq	176(%rsp), %rax
	shlq	$3, %rcx
	addq	%rcx, %rax
	movq	%rax, %rcx
	addq	$8, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, 8(%rax)
	je	.LBB3_20
# %bb.19:                               #   in Loop: Header=BB3_17 Depth=2
	movl	48(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	leaq	96(%rsp), %rcx
	shlq	$3, %rdx
	addq	%rdx, %rcx
	movq	8(%rcx), %rcx
	cltq
	movq	176(%rsp,%rax,8), %rax
	movq	%rcx, 8(%rax)
	jmp	.LBB3_21
.LBB3_20:                               #   in Loop: Header=BB3_17 Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movq	176(%rsp,%rcx,8), %rcx
	movq	%rcx, (%rax)
.LBB3_21:                               #   in Loop: Header=BB3_17 Depth=2
	movl	292(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 292(%rsp)
	jmp	.LBB3_17
.LBB3_22:                               #   in Loop: Header=BB3_1 Depth=1
	movq	248(%rsp), %rax
	movq	$0, 8(%rax)
# %bb.23:                               #   in Loop: Header=BB3_1 Depth=1
	movl	288(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 288(%rsp)
	jmp	.LBB3_1
.LBB3_24:
	.seh_startepilogue
	addq	$296, %rsp                      # imm = 0x128
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digit;
	.scl	2;
	.type	32;
	.endef
	.globl	digit                           # -- Begin function digit
	.p2align	4
digit:                                  # @digit
.seh_proc digit
# %bb.0:
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movl	%edx, 12(%rsp)
	movl	%ecx, 8(%rsp)
	movl	$1, (%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsp), %eax
	cmpl	12(%rsp), %eax
	jg	.LBB4_4
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	8(%rsp), %eax
	movl	$10, %ecx
	cltd
	idivl	%ecx
	movl	%edx, 4(%rsp)
	movl	8(%rsp), %eax
	movl	$10, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 8(%rsp)
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	(%rsp), %eax
	addl	$1, %eax
	movl	%eax, (%rsp)
	jmp	.LBB4_1
.LBB4_4:
	movl	4(%rsp), %eax
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digitsInLargest;
	.scl	2;
	.type	32;
	.endef
	.globl	digitsInLargest                 # -- Begin function digitsInLargest
	.p2align	4
digitsInLargest:                        # @digitsInLargest
.seh_proc digitsInLargest
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	start(%rip), %rax
	movq	%rax, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB5_6
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	20(%rsp), %eax
	jg	.LBB5_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_5
.LBB5_4:                                #   in Loop: Header=BB5_1 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 20(%rsp)
.LBB5_5:                                #   in Loop: Header=BB5_1 Depth=1
	movq	24(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 24(%rsp)
	jmp	.LBB5_1
.LBB5_6:
	jmp	.LBB5_7
.LBB5_7:                                # =>This Inner Loop Header: Depth=1
	cmpl	$0, 20(%rsp)
	je	.LBB5_9
# %bb.8:                                #   in Loop: Header=BB5_7 Depth=1
	movl	16(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 16(%rsp)
	movl	20(%rsp), %eax
	movl	$10, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 20(%rsp)
	jmp	.LBB5_7
.LBB5_9:
	movl	16(%rsp), %eax
	.seh_startepilogue
	addq	$32, %rsp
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
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$104, %rsp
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
	.p2align	4
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rax, 32(%rsp)
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$104, %rsp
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
	.p2align	4
__local_stdio_scanf_options:            # @__local_stdio_scanf_options
# %bb.0:
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.bss
	.globl	start                           # @start
	.p2align	3, 0x0
start:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"
	.globl	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" # @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"
"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@":
	.asciz	"Enter number of elements in the list : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"
	.globl	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@" # @"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"
"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@":
	.asciz	"Sorted list is :\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_icv09rth\\opt.s" # Object name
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
