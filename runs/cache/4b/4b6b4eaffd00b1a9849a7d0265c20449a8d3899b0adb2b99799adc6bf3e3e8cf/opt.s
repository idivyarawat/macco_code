	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap.c"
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
	subq	$264, %rsp                      # imm = 0x108
	.seh_stackalloc 264
	.seh_endprologue
	movl	$0, 260(%rsp)
	movl	$0, 44(%rsp)
	movl	$99999, 48(%rsp)                # imm = 0x1869F
# %bb.1:                                # %codeRepl
	leaq	40(%rsp), %rcx
	leaq	44(%rsp), %rdx
	leaq	48(%rsp), %r8
	leaq	36(%rsp), %r9
	callq	main.extracted
# %bb.2:
	jmp	.LBB4_3
.LBB4_3:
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
	jne	.LBB9_2
# %bb.1:
	leaq	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB9_5
.LBB9_2:
	movl	52(%rsp), %edx
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, 36(%rsp)
# %bb.3:                                # %codeRepl
	leaq	36(%rsp), %rcx
	leaq	52(%rsp), %rdx
	leaq	40(%rsp), %r8
	callq	display.extracted
# %bb.4:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB9_5:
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
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movl	%edx, 20(%rsp)
	movq	%rcx, 8(%rsp)
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 4(%rsp)
	movl	20(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, (%rsp)
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax
	movslq	(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	cmpl	4(%rsp), %eax
	jge	.LBB10_3
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movq	8(%rsp), %rax
	movslq	(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	(%rsp), %eax
	movl	%eax, 20(%rsp)
	movl	20(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, (%rsp)
	jmp	.LBB10_1
.LBB10_3:
	movl	4(%rsp), %edx
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	.seh_startepilogue
	addq	$24, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%r8d, 84(%rsp)
	movl	%edx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	movq	72(%rsp), %rax
	movslq	80(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 68(%rsp)
	movl	80(%rsp), %eax
	shll	%eax
	movl	%eax, 64(%rsp)
	movl	64(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
# %bb.1:                                # %codeRepl
	leaq	60(%rsp), %rcx
	leaq	84(%rsp), %rdx
	leaq	68(%rsp), %r8
	leaq	72(%rsp), %r9
	leaq	64(%rsp), %r10
	leaq	80(%rsp), %rax
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	restoreDown.extracted
	testb	$1, %al
	jne	.LBB11_3
# %bb.2:
	movl	68(%rsp), %edx
	movq	72(%rsp), %rax
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB11_9
.LBB11_3:
	movl	64(%rsp), %eax
	cmpl	84(%rsp), %eax
	je	.LBB11_5
# %bb.4:                                # %._crit_edge2
	jmp	.LBB11_8
.LBB11_5:
	movl	68(%rsp), %eax
	movq	72(%rsp), %rcx
	movslq	64(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jl	.LBB11_7
# %bb.6:                                # %._crit_edge3
	jmp	.LBB11_8
.LBB11_7:
	movq	72(%rsp), %rax
	movslq	64(%rsp), %rcx
	movl	(%rax,%rcx,4), %edx
	movq	72(%rsp), %rax
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	64(%rsp), %eax
	movl	%eax, 80(%rsp)
.LBB11_8:
	movl	68(%rsp), %edx
	movq	72(%rsp), %rax
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB11_9:
	.seh_startepilogue
	addq	$88, %rsp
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
	jge	.LBB13_2
# %bb.1:
	movl	$-1, 92(%rsp)
	jmp	.LBB13_3
.LBB13_2:
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	movl	%eax, 92(%rsp)
.LBB13_3:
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
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB18_1
.LBB18_1:                               # =>This Inner Loop Header: Depth=1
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
	movq	64(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	cmpl	$4, (%rax)
	je	.LBB18_11
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	subl	$1, %eax
	je	.LBB18_8
	jmp	.LBB18_12
.LBB18_12:                              #   in Loop: Header=BB18_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	subl	$2, %eax
	je	.LBB18_4
	jmp	.LBB18_13
.LBB18_13:                              #   in Loop: Header=BB18_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	jne	.LBB18_9
	jmp	.LBB18_3
.LBB18_3:                               #   in Loop: Header=BB18_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	callq	display
	jmp	.LBB18_10
.LBB18_4:                               #   in Loop: Header=BB18_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	je	.LBB18_6
# %bb.5:                                #   in Loop: Header=BB18_1 Depth=1
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	callq	deleteRoot
	movl	%eax, %ecx
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	%ecx, (%rax)
	movl	(%rax), %edx
	leaq	"??_C@_0BF@NHBGJCA@Maximum?5value?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB18_7
.LBB18_6:                               #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0BA@JJBOHCJJ@Heap?5is?5empty?5?6?$AA@"(%rip), %rcx
	callq	printf
.LBB18_7:                               #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_10
.LBB18_8:                               #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0CC@JAJNPKHB@Enter?5the?5value?5to?5be?5inserted?5?3@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	callq	insert
	jmp	.LBB18_10
.LBB18_9:                               #   in Loop: Header=BB18_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB18_10:                              #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_1
.LBB18_11:                              # %.exitStub
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.extracted
display.extracted:                      # @display.extracted
.seh_proc display.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB19_1
.LBB19_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jg	.LBB19_4
# %bb.2:                                #   in Loop: Header=BB19_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movslq	(%rcx), %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.3:                                #   in Loop: Header=BB19_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB19_1
.LBB19_4:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	restoreDown.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function restoreDown.extracted
restoreDown.extracted:                  # @restoreDown.extracted
.seh_proc restoreDown.extracted
# %bb.0:                                # %newFuncRoot
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%r9, (%rsp)                     # 8-byte Spill
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB20_1
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jg	.LBB20_11
# %bb.2:                                #   in Loop: Header=BB20_1 Depth=1
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	movslq	(%rdx), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jl	.LBB20_9
# %bb.3:                                #   in Loop: Header=BB20_1 Depth=1
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	movq	(%rcx), %rcx
	movslq	(%rdx), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB20_12
	jmp	.LBB20_10
.LBB20_4:                               #   in Loop: Header=BB20_1 Depth=1
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	40(%rsp), %r8                   # 8-byte Reload
	movq	(%rcx), %rax
	movslq	(%r8), %r8
	movl	(%rax,%r8,4), %eax
	movq	(%rcx), %rcx
	movslq	(%rdx), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jg	.LBB20_6
# %bb.5:                                #   in Loop: Header=BB20_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	(%rdx), %r8
	movslq	(%rcx), %r9
	movl	(%r8,%r9,4), %r9d
	movq	(%rdx), %rdx
	movslq	(%rax), %r8
	movl	%r9d, (%rdx,%r8,4)
	movl	(%rcx), %ecx
	movl	%ecx, (%rax)
	jmp	.LBB20_7
.LBB20_6:                               #   in Loop: Header=BB20_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	(%rdx), %r8
	movslq	(%rcx), %r9
	movl	(%r8,%r9,4), %r9d
	movq	(%rdx), %rdx
	movslq	(%rax), %r8
	movl	%r9d, (%rdx,%r8,4)
	movl	(%rcx), %ecx
	movl	%ecx, (%rax)
.LBB20_7:                               #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_8
.LBB20_8:                               #   in Loop: Header=BB20_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movl	(%rdx), %edx
	shll	%edx
	movl	%edx, (%rcx)
	movl	(%rcx), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB20_1
.LBB20_9:                               # %._crit_edge
                                        #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_4
.LBB20_10:                              # %._crit_edge1
                                        #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_4
.LBB20_11:                              # %.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$48, %rsp
	.seh_endepilogue
	retq
.LBB20_12:                              # %.exitStub1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$48, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_7ecg8boe\\opt.s" # Object name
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
