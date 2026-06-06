	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"build-heap.c"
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
	subq	$168, %rsp
	.seh_stackalloc 168
	.seh_endprologue
	leaq	112(%rsp), %rcx
	leaq	.L__const.main.a1(%rip), %rdx
	movl	$52, %r8d
	callq	memcpy
	leaq	48(%rsp), %rcx
	leaq	.L__const.main.a2(%rip), %rdx
	movl	$52, %r8d
	callq	memcpy
	movl	$12, 44(%rsp)
	movl	44(%rsp), %edx
	leaq	112(%rsp), %rcx
	callq	buildHeap_TopDown
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	buildHeap_BottomUp
	movl	44(%rsp), %edx
	leaq	112(%rsp), %rcx
	callq	display
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	display
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$168, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_TopDown;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_TopDown               # -- Begin function buildHeap_TopDown
	.p2align	4
buildHeap_TopDown:                      # @buildHeap_TopDown
.seh_proc buildHeap_TopDown
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$2, 36(%rsp)
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jle	.LBB1_3
# %bb.2:                                # %.Flow_crit_edge
                                        #   in Loop: Header=BB1_1 Depth=1
	movb	$1, 35(%rsp)
	jmp	.LBB1_4
.LBB1_3:                                #   in Loop: Header=BB1_1 Depth=1
	movl	36(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	restoreUp
	jmp	.LBB1_6
.LBB1_4:                                # %Flow
                                        #   in Loop: Header=BB1_1 Depth=1
	testb	$1, 35(%rsp)
	jne	.LBB1_7
# %bb.5:                                # %Flow._crit_edge
                                        #   in Loop: Header=BB1_1 Depth=1
	jmp	.LBB1_1
.LBB1_6:                                #   in Loop: Header=BB1_1 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	movb	$0, 35(%rsp)
	jmp	.LBB1_4
.LBB1_7:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_BottomUp;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_BottomUp              # -- Begin function buildHeap_BottomUp
	.p2align	4
buildHeap_BottomUp:                     # @buildHeap_BottomUp
.seh_proc buildHeap_BottomUp
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	52(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 36(%rsp)
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$1, 36(%rsp)
	jge	.LBB2_3
# %bb.2:                                # %.Flow_crit_edge
                                        #   in Loop: Header=BB2_1 Depth=1
	movb	$1, 35(%rsp)
	jmp	.LBB2_4
.LBB2_3:                                #   in Loop: Header=BB2_1 Depth=1
	movl	52(%rsp), %r8d
	movl	36(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	restoreDown
	jmp	.LBB2_6
.LBB2_4:                                # %Flow
                                        #   in Loop: Header=BB2_1 Depth=1
	testb	$1, 35(%rsp)
	jne	.LBB2_7
# %bb.5:                                # %Flow._crit_edge
                                        #   in Loop: Header=BB2_1 Depth=1
	jmp	.LBB2_1
.LBB2_6:                                #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 36(%rsp)
	movb	$0, 35(%rsp)
	jmp	.LBB2_4
.LBB2_7:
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
	jne	.LBB3_3
# %bb.1:                                # %.Flow1_crit_edge
	movb	$1, 34(%rsp)
	jmp	.LBB3_4
.LBB3_2:
	leaq	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_13
.LBB3_3:
	movl	52(%rsp), %edx
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, 36(%rsp)
	jmp	.LBB3_6
.LBB3_4:                                # %Flow1
	testb	$1, 34(%rsp)
	jne	.LBB3_2
# %bb.5:                                # %Flow1._crit_edge
	jmp	.LBB3_13
.LBB3_6:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jle	.LBB3_8
# %bb.7:                                # %.Flow_crit_edge
                                        #   in Loop: Header=BB3_6 Depth=1
	movb	$1, 35(%rsp)
	jmp	.LBB3_9
.LBB3_8:                                #   in Loop: Header=BB3_6 Depth=1
	movq	40(%rsp), %rax
	movslq	36(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_11
.LBB3_9:                                # %Flow
                                        #   in Loop: Header=BB3_6 Depth=1
	testb	$1, 35(%rsp)
	jne	.LBB3_12
# %bb.10:                               # %Flow._crit_edge
                                        #   in Loop: Header=BB3_6 Depth=1
	jmp	.LBB3_6
.LBB3_11:                               #   in Loop: Header=BB3_6 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	movb	$0, 35(%rsp)
	jmp	.LBB3_9
.LBB3_12:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movb	$0, 34(%rsp)
	jmp	.LBB3_4
.LBB3_13:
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%edx, 28(%rsp)
	movq	%rcx, 16(%rsp)
	movq	16(%rsp), %rax
	movslq	28(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 12(%rsp)
	movl	28(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 8(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	cmpl	12(%rsp), %eax
	jl	.LBB4_3
# %bb.2:                                # %.Flow_crit_edge
                                        #   in Loop: Header=BB4_1 Depth=1
	movb	$1, 7(%rsp)
	jmp	.LBB4_4
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movq	16(%rsp), %rax
	movslq	8(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	16(%rsp), %rax
	movslq	28(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	8(%rsp), %eax
	movl	%eax, 28(%rsp)
	movl	28(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 8(%rsp)
	movb	$0, 7(%rsp)
.LBB4_4:                                # %Flow
                                        #   in Loop: Header=BB4_1 Depth=1
	testb	$1, 7(%rsp)
	jne	.LBB4_6
# %bb.5:                                # %Flow._crit_edge
                                        #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_1
.LBB4_6:
	movl	12(%rsp), %edx
	movq	16(%rsp), %rax
	movslq	28(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	.seh_startepilogue
	addq	$32, %rsp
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
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movl	%r8d, 44(%rsp)
	movl	%edx, 40(%rsp)
	movq	%rcx, 32(%rsp)
	movq	32(%rsp), %rax
	movslq	40(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 28(%rsp)
	movl	40(%rsp), %eax
	shll	%eax
	movl	%eax, 24(%rsp)
	movl	24(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 20(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax
	cmpl	44(%rsp), %eax
	jle	.LBB5_3
# %bb.2:                                # %.Flow3_crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	$1, 7(%rsp)
	movb	$0, 6(%rsp)
	movb	$1, 5(%rsp)
	jmp	.LBB5_5
.LBB5_3:                                #   in Loop: Header=BB5_1 Depth=1
	movl	28(%rsp), %eax
	movq	32(%rsp), %rcx
	movslq	24(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	setge	%al
	movb	%al, %cl
	xorb	$-1, %cl
	andb	$1, %cl
	movb	%cl, 13(%rsp)
	testb	$1, %al
	jne	.LBB5_7
# %bb.4:                                # %.Flow4_crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	13(%rsp), %al
	andb	$1, %al
	movb	%al, 9(%rsp)
	movb	$0, 8(%rsp)
	jmp	.LBB5_9
.LBB5_5:                                # %Flow3
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	5(%rsp), %al
	movb	6(%rsp), %dl
	movb	7(%rsp), %cl
	andb	$1, %dl
	movb	%dl, 14(%rsp)
	andb	$1, %cl
	movb	%cl, 15(%rsp)
	testb	$1, %al
	jne	.LBB5_20
# %bb.6:                                # %Flow3._crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_1
.LBB5_7:                                #   in Loop: Header=BB5_1 Depth=1
	movl	28(%rsp), %eax
	movq	32(%rsp), %rcx
	movslq	20(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	setl	%al
	andb	$1, %al
	movb	%al, 16(%rsp)
	movb	16(%rsp), %al
	andb	$1, %al
	movb	%al, 9(%rsp)
	movb	$1, 8(%rsp)
	jmp	.LBB5_9
.LBB5_8:
	movl	28(%rsp), %edx
	movq	32(%rsp), %rax
	movslq	40(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB5_31
.LBB5_9:                                # %Flow4
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	8(%rsp), %cl
	movb	9(%rsp), %al
	andb	$1, %cl
	movb	%cl, 17(%rsp)
	testb	$1, %al
	jne	.LBB5_11
# %bb.10:                               # %Flow4.Flow5_crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	17(%rsp), %al
	andb	$1, %al
	movb	%al, 12(%rsp)
	movb	$1, 11(%rsp)
	jmp	.LBB5_17
.LBB5_11:                               #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movq	32(%rsp), %rcx
	movslq	20(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jle	.LBB5_16
# %bb.12:                               # %.Flow1_crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	$1, 10(%rsp)
.LBB5_13:                               # %Flow1
                                        #   in Loop: Header=BB5_1 Depth=1
	testb	$1, 10(%rsp)
	jne	.LBB5_15
# %bb.14:                               # %Flow1._crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_18
.LBB5_15:                               #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	32(%rsp), %rax
	movslq	40(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	24(%rsp), %eax
	movl	%eax, 40(%rsp)
	jmp	.LBB5_18
.LBB5_16:                               #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	32(%rsp), %rax
	movslq	40(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	20(%rsp), %eax
	movl	%eax, 40(%rsp)
	movb	$0, 10(%rsp)
	jmp	.LBB5_13
.LBB5_17:                               # %Flow5
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	11(%rsp), %cl
	movb	12(%rsp), %al
	andb	$1, %cl
	movb	%cl, 18(%rsp)
	andb	$1, %al
	movb	%al, 19(%rsp)
	movb	19(%rsp), %cl
	movb	18(%rsp), %al
	movb	$0, 7(%rsp)
	andb	$1, %cl
	movb	%cl, 6(%rsp)
	andb	$1, %al
	movb	%al, 5(%rsp)
	jmp	.LBB5_5
.LBB5_18:                               #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_19
.LBB5_19:                               #   in Loop: Header=BB5_1 Depth=1
	movl	40(%rsp), %eax
	shll	%eax
	movl	%eax, 24(%rsp)
	movl	24(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 20(%rsp)
	movb	$0, 12(%rsp)
	movb	$0, 11(%rsp)
	jmp	.LBB5_17
.LBB5_20:                               # %Flow6
	testb	$1, 15(%rsp)
	jne	.LBB5_22
# %bb.21:                               # %Flow6.Flow7_crit_edge
	jmp	.LBB5_28
.LBB5_22:
	movl	24(%rsp), %eax
	cmpl	44(%rsp), %eax
	je	.LBB5_24
# %bb.23:                               # %._crit_edge
	jmp	.LBB5_30
.LBB5_24:
	movl	28(%rsp), %eax
	movq	32(%rsp), %rcx
	movslq	24(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jl	.LBB5_26
# %bb.25:                               # %.Flow_crit_edge
	jmp	.LBB5_27
.LBB5_26:
	movq	32(%rsp), %rax
	movslq	24(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	32(%rsp), %rax
	movslq	40(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	24(%rsp), %eax
	movl	%eax, 40(%rsp)
.LBB5_27:                               # %Flow
	jmp	.LBB5_30
.LBB5_28:                               # %Flow7
	testb	$1, 14(%rsp)
	jne	.LBB5_8
# %bb.29:                               # %Flow7._crit_edge
	jmp	.LBB5_31
.LBB5_30:
	movl	28(%rsp), %edx
	movq	32(%rsp), %rax
	movslq	40(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB5_28
.LBB5_31:
	.seh_startepilogue
	addq	$48, %rsp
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
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.a1
.L__const.main.a1:
	.long	99999                           # 0x1869f
	.long	20                              # 0x14
	.long	33                              # 0x21
	.long	15                              # 0xf
	.long	6                               # 0x6
	.long	40                              # 0x28
	.long	60                              # 0x3c
	.long	45                              # 0x2d
	.long	16                              # 0x10
	.long	75                              # 0x4b
	.long	10                              # 0xa
	.long	80                              # 0x50
	.long	12                              # 0xc

	.p2align	4, 0x0                          # @__const.main.a2
.L__const.main.a2:
	.long	99999                           # 0x1869f
	.long	20                              # 0x14
	.long	33                              # 0x21
	.long	15                              # 0xf
	.long	6                               # 0x6
	.long	40                              # 0x28
	.long	60                              # 0x3c
	.long	45                              # 0x2d
	.long	16                              # 0x10
	.long	75                              # 0x4b
	.long	10                              # 0xa
	.long	80                              # 0x50
	.long	12                              # 0xc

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ljuexre4\\opt.s" # Object name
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
