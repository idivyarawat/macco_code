	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap.c"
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
	subq	$264, %rsp                      # imm = 0x108
	.seh_stackalloc 264
	.seh_endprologue
	movl	$0, 260(%rsp)
	movl	$0, 44(%rsp)
	movl	$99999, 48(%rsp)                # imm = 0x1869F
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_09IIGJAOID@1?4Insert?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0L@JAILMPPO@3?4Display?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	cmpl	$4, 40(%rsp)
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_16
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	40(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
# %bb.4:                                # %NodeBlock3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jl	.LBB0_7
# %bb.5:                                # %NodeBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_9
# %bb.6:                                # %LeafBlock1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	je	.LBB0_13
	jmp	.LBB0_14
.LBB0_7:                                # %LeafBlock
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_14
# %bb.8:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	leaq	48(%rsp), %rdx
	movl	36(%rsp), %ecx
	leaq	44(%rsp), %r8
	callq	insert
	jmp	.LBB0_15
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	cmpl	$0, 44(%rsp)
	jne	.LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_12
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	48(%rsp), %rcx
	leaq	44(%rsp), %rdx
	callq	deleteRoot
	movl	%eax, 36(%rsp)
	movl	36(%rsp), %edx
	leaq	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_12:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_15
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	display
	jmp	.LBB0_15
.LBB0_14:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_16:
	movl	260(%rsp), %eax
	.seh_startepilogue
	addq	$264, %rsp                      # imm = 0x108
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
.seh_proc insert
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 48(%rsp)
	movq	%rdx, 40(%rsp)
	movl	%ecx, 36(%rsp)
	movq	48(%rsp), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movq	48(%rsp), %rcx
	movslq	(%rcx), %rcx
	movl	%edx, (%rax,%rcx,4)
	movq	48(%rsp), %rax
	movl	(%rax), %edx
	movq	40(%rsp), %rcx
	callq	restoreUp
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteRoot;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRoot                      # -- Begin function deleteRoot
	.p2align	4
deleteRoot:                             # @deleteRoot
.seh_proc deleteRoot
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	40(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 36(%rsp)
	movq	40(%rsp), %rax
	movq	48(%rsp), %rcx
	movslq	(%rcx), %rcx
	movl	(%rax,%rcx,4), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, 4(%rax)
	movq	48(%rsp), %rax
	movl	(%rax), %ecx
	addl	$-1, %ecx
	movl	%ecx, (%rax)
	movq	48(%rsp), %rax
	movl	(%rax), %r8d
	movq	40(%rsp), %rcx
	movl	$1, %edx
	callq	restoreDown
	movl	36(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.seh_proc display
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	cmpl	$0, 52(%rsp)
	jne	.LBB5_2
# %bb.1:
	leaq	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB5_7
.LBB5_2:
	movl	52(%rsp), %edx
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, 36(%rsp)
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jg	.LBB5_6
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	movq	40(%rsp), %rax
	movslq	36(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                #   in Loop: Header=BB5_3 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB5_3
.LBB5_6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB5_7:
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	restoreUp;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreUp                       # -- Begin function restoreUp
	.p2align	4
restoreUp:                              # @restoreUp
.seh_proc restoreUp
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, 36(%rsp)
	movq	%rcx, 24(%rsp)
	movq	24(%rsp), %rax
	movslq	36(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 20(%rsp)
	movl	36(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 16(%rsp)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax
	movslq	16(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	20(%rsp), %ecx
	movl	36(%rsp), %edx
	movq	24(%rsp), %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	movslq	%edx, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB6_3
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movslq	16(%rsp), %rdx
	movl	(%rax,%rdx,4), %edx
	movq	24(%rsp), %rax
	movl	%edx, (%rax,%rcx,4)
	movl	16(%rsp), %eax
	movl	%eax, 36(%rsp)
	movl	36(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 16(%rsp)
	jmp	.LBB6_1
.LBB6_3:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	20(%rsp), %edx
	movl	%edx, (%rax,%rcx,4)
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	restoreDown;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreDown                     # -- Begin function restoreDown
	.p2align	4
restoreDown:                            # @restoreDown
.seh_proc restoreDown
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%r8d, 52(%rsp)
	movl	%edx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 36(%rsp)
	movl	48(%rsp), %eax
	shll	%eax
	movl	%eax, 32(%rsp)
	movl	32(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 28(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax
	movl	52(%rsp), %ecx
	movl	32(%rsp), %edx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB7_12
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %eax
	movq	40(%rsp), %rcx
	movslq	%edx, %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB7_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_7
.LBB7_4:                                #   in Loop: Header=BB7_1 Depth=1
	movl	36(%rsp), %eax
	movq	40(%rsp), %rcx
	movslq	28(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB7_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_7
.LBB7_6:
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB7_18
.LBB7_7:                                #   in Loop: Header=BB7_1 Depth=1
	movq	40(%rsp), %rax
	movslq	32(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movq	40(%rsp), %rcx
	movslq	28(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	movl	48(%rsp), %edx
	movq	40(%rsp), %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	movslq	%edx, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	40(%rsp), %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB7_9
# %bb.8:                                #   in Loop: Header=BB7_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movslq	32(%rsp), %r8
	movl	(%rdx,%r8,4), %edx
	movl	%edx, (%rax,%rcx,4)
	movl	32(%rsp), %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB7_10
.LBB7_9:                                #   in Loop: Header=BB7_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movslq	28(%rsp), %r8
	movl	(%rdx,%r8,4), %edx
	movl	%edx, (%rax,%rcx,4)
	movl	28(%rsp), %eax
	movl	%eax, 48(%rsp)
.LBB7_10:                               #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_11
.LBB7_11:                               #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %eax
	shll	%eax
	movl	%eax, 32(%rsp)
	movl	32(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 28(%rsp)
	jmp	.LBB7_1
.LBB7_12:
	movl	24(%rsp), %eax                  # 4-byte Reload
	cmpl	52(%rsp), %eax
	je	.LBB7_14
# %bb.13:                               # %._crit_edge2
	jmp	.LBB7_17
.LBB7_14:
	movl	36(%rsp), %eax
	movq	40(%rsp), %rcx
	movslq	32(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jl	.LBB7_16
# %bb.15:                               # %._crit_edge3
	jmp	.LBB7_17
.LBB7_16:
	movq	40(%rsp), %rax
	movslq	32(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	32(%rsp), %eax
	movl	%eax, 48(%rsp)
.LBB7_17:
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB7_18:
	.seh_startepilogue
	addq	$56, %rsp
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
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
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
	movq	72(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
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
	.section	.rdata,"dr",discard,"??_C@_09IIGJAOID@1?4Insert?6?$AA@"
	.globl	"??_C@_09IIGJAOID@1?4Insert?6?$AA@" # @"??_C@_09IIGJAOID@1?4Insert?6?$AA@"
"??_C@_09IIGJAOID@1?4Insert?6?$AA@":
	.asciz	"1.Insert\n"

	.section	.rdata,"dr",discard,"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@"
	.globl	"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@" # @"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@"
"??_C@_0P@IHBEGMHB@2?4Delete?5root?6?$AA@":
	.asciz	"2.Delete root\n"

	.section	.rdata,"dr",discard,"??_C@_0L@JAILMPPO@3?4Display?6?$AA@"
	.globl	"??_C@_0L@JAILMPPO@3?4Display?6?$AA@" # @"??_C@_0L@JAILMPPO@3?4Display?6?$AA@"
"??_C@_0L@JAILMPPO@3?4Display?6?$AA@":
	.asciz	"3.Display\n"

	.section	.rdata,"dr",discard,"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
	.globl	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" # @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
"??_C@_07HNNGJPIO@4?4Exit?6?$AA@":
	.asciz	"4.Exit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"
	.globl	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@" # @"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"
"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@":
	.asciz	"Enter the value to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"
	.globl	"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@" # @"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"
"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@":
	.asciz	"Heap is empty \n"

	.section	.rdata,"dr",discard,"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@" # @"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"
"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@":
	.asciz	"Maximum value is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@" # @"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"
"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@":
	.asciz	"Heap is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Heap size = %d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_0lnhojfu\\opt.s" # Object name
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
