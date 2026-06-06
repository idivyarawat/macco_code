	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"build-heap.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.seh_proc sprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %r9
	movq	64(%rsp), %rdx
	movq	56(%rsp), %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	vsprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,vsprintf
	.globl	vsprintf                        # -- Begin function vsprintf
	.p2align	4
vsprintf:                               # @vsprintf
.seh_proc vsprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rcx
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_snprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_snprintf
	.globl	_snprintf                       # -- Begin function _snprintf
	.p2align	4
_snprintf:                              # @_snprintf
.seh_proc _snprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 104(%rsp)
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	movq	64(%rsp), %r8
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vsnprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsnprintf
	.globl	_vsnprintf                      # -- Begin function _vsnprintf
	.p2align	4
_vsnprintf:                             # @_vsnprintf
.seh_proc _vsnprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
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
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jg	.LBB5_4
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movl	36(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	restoreUp
# %bb.3:                                #   in Loop: Header=BB5_1 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB5_1
.LBB5_4:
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
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$1, 36(%rsp)
	jl	.LBB6_4
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	52(%rsp), %r8d
	movl	36(%rsp), %edx
	movq	40(%rsp), %rcx
	callq	restoreDown
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	movl	36(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB6_1
.LBB6_4:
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
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_7
.LBB7_2:
	movl	52(%rsp), %edx
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, 36(%rsp)
.LBB7_3:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	cmpl	52(%rsp), %eax
	jg	.LBB7_6
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=1
	movq	40(%rsp), %rax
	movslq	36(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                #   in Loop: Header=BB7_3 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB7_3
.LBB7_6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB7_7:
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
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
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
	jge	.LBB8_3
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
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
	jmp	.LBB8_1
.LBB8_3:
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
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax
	movl	52(%rsp), %ecx
	movl	32(%rsp), %edx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB9_12
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %eax
	movq	40(%rsp), %rcx
	movslq	%edx, %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB9_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_7
.LBB9_4:                                #   in Loop: Header=BB9_1 Depth=1
	movl	36(%rsp), %eax
	movq	40(%rsp), %rcx
	movslq	28(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB9_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_7
.LBB9_6:
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB9_18
.LBB9_7:                                #   in Loop: Header=BB9_1 Depth=1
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
	jle	.LBB9_9
# %bb.8:                                #   in Loop: Header=BB9_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movslq	32(%rsp), %r8
	movl	(%rdx,%r8,4), %edx
	movl	%edx, (%rax,%rcx,4)
	movl	32(%rsp), %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB9_10
.LBB9_9:                                #   in Loop: Header=BB9_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movslq	28(%rsp), %r8
	movl	(%rdx,%r8,4), %edx
	movl	%edx, (%rax,%rcx,4)
	movl	28(%rsp), %eax
	movl	%eax, 48(%rsp)
.LBB9_10:                               #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_11
.LBB9_11:                               #   in Loop: Header=BB9_1 Depth=1
	movl	48(%rsp), %eax
	shll	%eax
	movl	%eax, 32(%rsp)
	movl	32(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 28(%rsp)
	jmp	.LBB9_1
.LBB9_12:
	movl	24(%rsp), %eax                  # 4-byte Reload
	cmpl	52(%rsp), %eax
	je	.LBB9_14
# %bb.13:                               # %._crit_edge2
	jmp	.LBB9_17
.LBB9_14:
	movl	36(%rsp), %eax
	movq	40(%rsp), %rcx
	movslq	32(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jl	.LBB9_16
# %bb.15:                               # %._crit_edge3
	jmp	.LBB9_17
.LBB9_16:
	movq	40(%rsp), %rax
	movslq	32(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	32(%rsp), %eax
	movl	%eax, 48(%rsp)
.LBB9_17:
	movl	36(%rsp), %edx
	movq	40(%rsp), %rax
	movslq	48(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB9_18:
	.seh_startepilogue
	addq	$56, %rsp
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
	.def	_vsprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsprintf_l
	.globl	_vsprintf_l                     # -- Begin function _vsprintf_l
	.p2align	4
_vsprintf_l:                            # @_vsprintf_l
.seh_proc _vsprintf_l
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r9
	movq	48(%rsp), %r8
	movq	40(%rsp), %rcx
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vsnprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vsnprintf_l
	.globl	_vsnprintf_l                    # -- Begin function _vsnprintf_l
	.p2align	4
_vsnprintf_l:                           # @_vsnprintf_l
.seh_proc _vsnprintf_l
# %bb.0:
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	176(%rsp), %rax
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	movq	176(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 100(%rsp)
	cmpl	$0, 100(%rsp)
	jge	.LBB12_2
# %bb.1:
	movl	$-1, 92(%rsp)
	jmp	.LBB12_3
.LBB12_2:
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	movl	%eax, 92(%rsp)
.LBB12_3:
	movl	92(%rsp), %eax
	.seh_startepilogue
	addq	$136, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_uti69c50\\opt.s" # Object name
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
