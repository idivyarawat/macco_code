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
	subq	$472, %rsp                      # imm = 0x1D8
	.seh_stackalloc 472
	.seh_endprologue
	movl	$0, 468(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	$0, 60(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	60(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	movl	56(%rsp), %ecx
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	60(%rsp), %rax
	leaq	64(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB0_1
.LBB0_4:
	movl	52(%rsp), %edx                  # 4-byte Reload
	leaq	64(%rsp), %rcx
	callq	mergeSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 60(%rsp)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	60(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	56(%rsp), %eax
	jge	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	cltq
	movl	64(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB0_5
.LBB0_8:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	468(%rsp), %eax
	.seh_startepilogue
	addq	$472, %rsp                      # imm = 0x1D8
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
	subq	$472, %rsp                      # imm = 0x1D8
	.seh_stackalloc 472
	.seh_endprologue
	movl	%edx, 468(%rsp)
	movq	%rcx, 456(%rsp)
	movl	$1, 44(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	468(%rsp), %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movl	40(%rsp), %r9d                  # 4-byte Reload
	movl	36(%rsp), %r8d                  # 4-byte Reload
	movq	456(%rsp), %rcx
	leaq	48(%rsp), %rdx
	callq	sortPass
	movl	44(%rsp), %eax
	shll	%eax
	movl	%eax, 44(%rsp)
	jmp	.LBB3_1
.LBB3_3:
	.seh_startepilogue
	addq	$472, %rsp                      # imm = 0x1D8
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%r9d, 116(%rsp)
	movl	%r8d, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 96(%rsp)
	movl	$0, 88(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	88(%rsp), %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	addl	112(%rsp), %eax
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	116(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB4_6
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	72(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 84(%rsp)
	movl	88(%rsp), %eax
	addl	112(%rsp), %eax
	movl	%eax, 80(%rsp)
	addl	112(%rsp), %eax
	subl	$1, %eax
	movl	%eax, 76(%rsp)
	movl	116(%rsp), %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB4_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_5
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movl	64(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 76(%rsp)
.LBB4_5:                                #   in Loop: Header=BB4_1 Depth=1
	movl	76(%rsp), %eax
	movl	80(%rsp), %r10d
	movl	84(%rsp), %r9d
	movl	88(%rsp), %r8d
	movq	104(%rsp), %rdx
	movq	96(%rsp), %rcx
	movl	%r10d, 32(%rsp)
	movl	%eax, 40(%rsp)
	callq	merge
	movl	76(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 88(%rsp)
	jmp	.LBB4_1
.LBB4_6:
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 92(%rsp)
.LBB4_7:                                # =>This Inner Loop Header: Depth=1
	movl	92(%rsp), %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	movl	116(%rsp), %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB4_10
# %bb.8:                                #   in Loop: Header=BB4_7 Depth=1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movq	96(%rsp), %rax
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	movq	104(%rsp), %rax
	movl	%edx, (%rax,%rcx,4)
# %bb.9:                                #   in Loop: Header=BB4_7 Depth=1
	movl	92(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 92(%rsp)
	jmp	.LBB4_7
.LBB4_10:
	movl	60(%rsp), %r8d                  # 4-byte Reload
	movq	104(%rsp), %rdx
	movq	96(%rsp), %rcx
	callq	copy
	nop
	.seh_startepilogue
	addq	$120, %rsp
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
	subq	$80, %rsp
	.seh_stackalloc 80
	.seh_endprologue
	movl	128(%rsp), %eax
	movl	120(%rsp), %eax
	movl	%r9d, 76(%rsp)
	movl	%r8d, 72(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movl	72(%rsp), %eax
	movl	%eax, 52(%rsp)
	movl	120(%rsp), %eax
	movl	%eax, 48(%rsp)
	movl	72(%rsp), %eax
	movl	%eax, 44(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	cmpl	76(%rsp), %eax
	jle	.LBB5_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	$0, 42(%rsp)
	jmp	.LBB5_4
.LBB5_3:                                #   in Loop: Header=BB5_1 Depth=1
	movl	48(%rsp), %eax
	cmpl	128(%rsp), %eax
	setle	%al
	movb	%al, %cl
	andb	$1, %cl
	movb	%cl, 43(%rsp)
	andb	$1, %al
	movb	%al, 42(%rsp)
.LBB5_4:                                #   in Loop: Header=BB5_1 Depth=1
	testb	$1, 42(%rsp)
	jne	.LBB5_5
	jmp	.LBB5_9
.LBB5_5:                                #   in Loop: Header=BB5_1 Depth=1
	movq	56(%rsp), %rcx
	movl	52(%rsp), %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cltq
	movq	%rax, %r8
	shlq	$2, %r8
	movq	%rcx, %rdx
	addq	%r8, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movl	(%rcx,%rax,4), %eax
	movl	48(%rsp), %edx
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movslq	%edx, %rdx
	movq	%rdx, %r9
	shlq	$2, %r9
	movq	%rcx, %r8
	addq	%r9, %r8
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	cmpl	(%rcx,%rdx,4), %eax
	jg	.LBB5_7
# %bb.6:                                #   in Loop: Header=BB5_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 52(%rsp)
	movl	(%rax), %edx
	movq	64(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB5_8
.LBB5_7:                                #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 48(%rsp)
	movl	(%rax), %edx
	movq	64(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB5_8:                                #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_1
.LBB5_9:
	jmp	.LBB5_10
.LBB5_10:                               # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	cmpl	76(%rsp), %eax
	jg	.LBB5_12
# %bb.11:                               #   in Loop: Header=BB5_10 Depth=1
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movq	56(%rsp), %rax
	movl	%ecx, %edx
	addl	$1, %edx
	movl	%edx, 52(%rsp)
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	movq	64(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB5_10
.LBB5_12:
	jmp	.LBB5_13
.LBB5_13:                               # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	128(%rsp), %eax
	jg	.LBB5_15
# %bb.14:                               #   in Loop: Header=BB5_13 Depth=1
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movq	56(%rsp), %rax
	movl	%ecx, %edx
	addl	$1, %edx
	movl	%edx, 48(%rsp)
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	movq	64(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB5_13
.LBB5_15:
	.seh_startepilogue
	addq	$80, %rsp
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
.seh_proc copy
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%r8d, 28(%rsp)
	movq	%rdx, 16(%rsp)
	movq	%rcx, 8(%rsp)
	movl	$0, 4(%rsp)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	cmpl	28(%rsp), %eax
	jge	.LBB6_4
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	(%rsp), %ecx                    # 4-byte Reload
	movq	16(%rsp), %rax
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	movq	8(%rsp), %rax
	movl	%edx, (%rax,%rcx,4)
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	movl	4(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 4(%rsp)
	jmp	.LBB6_1
.LBB6_4:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_wh8lqln1\\opt.s" # Object name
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
