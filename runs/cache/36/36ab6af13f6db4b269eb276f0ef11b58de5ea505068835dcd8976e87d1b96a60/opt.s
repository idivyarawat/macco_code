	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"quick-sort.c"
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
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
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
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rdx, %r8
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
	movq	$-1, %rdx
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
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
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
	movq	%rsp, %rax
	movq	%r9, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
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
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	.seh_endprologue
	movl	$0, 452(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	$0, 40(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	movl	44(%rsp), %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB4_4
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	32(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	40(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
	jmp	.LBB4_1
.LBB4_4:
	movl	36(%rsp), %r8d                  # 4-byte Reload
	subl	$1, %r8d
	leaq	48(%rsp), %rcx
	xorl	%edx, %edx
	callq	quickSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 40(%rsp)
# %bb.5:                                # %codeRepl
	leaq	40(%rsp), %rcx
	leaq	44(%rsp), %rdx
	leaq	48(%rsp), %r8
	callq	main.extracted
# %bb.6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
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
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vfprintf_l
	movl	%eax, 60(%rsp)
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
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 80(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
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
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	quickSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	quickSort                       # -- Begin function quickSort
	.p2align	4
quickSort:                              # @quickSort
.seh_proc quickSort
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	movl	%r8d, 80(%rsp)                  # 4-byte Spill
.LBB7_1:                                # %tailrecurse
                                        # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movl	76(%rsp), %eax                  # 4-byte Reload
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movl	%ecx, 100(%rsp)
	movl	%eax, 96(%rsp)
	movq	%rdx, 88(%rsp)
	cmpl	%ecx, %eax
	jl	.LBB7_3
# %bb.2:
	jmp	.LBB7_4
.LBB7_3:                                #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %r8d                  # 4-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	callq	partition
	movl	52(%rsp), %edx                  # 4-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	%eax, %r8d
	movl	%r8d, 44(%rsp)                  # 4-byte Spill
	movl	%r8d, 84(%rsp)
	subl	$1, %r8d
	callq	quickSort
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	jmp	.LBB7_1
.LBB7_4:
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	partition;
	.scl	2;
	.type	32;
	.endef
	.globl	partition                       # -- Begin function partition
	.p2align	4
partition:                              # @partition
.seh_proc partition
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%r8d, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	%r8d, 100(%rsp)
	movl	%edx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movslq	%edx, %rax
	movq	%rax, %r10
	shlq	$2, %r10
	movq	%rcx, %r9
	addq	%r10, %r9
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	movl	%eax, 72(%rsp)
	addl	$1, %edx
	movl	%edx, 80(%rsp)
	movl	%r8d, 76(%rsp)
.LBB8_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_4 Depth 2
                                        #     Child Loop BB8_10 Depth 2
	movl	80(%rsp), %eax
	cmpl	76(%rsp), %eax
	jle	.LBB8_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB8_16
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_4
.LBB8_4:                                #   Parent Loop BB8_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	80(%rsp), %edx
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movslq	%edx, %rdx
	movq	%rdx, %r9
	shlq	$2, %r9
	movq	%rax, %r8
	addq	%r9, %r8
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movl	(%rax,%rdx,4), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB8_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB8_4 Depth=2
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 27(%rsp)                   # 1-byte Spill
	jmp	.LBB8_7
.LBB8_6:                                #   in Loop: Header=BB8_4 Depth=2
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 27(%rsp)                   # 1-byte Spill
.LBB8_7:                                #   in Loop: Header=BB8_4 Depth=2
	movb	27(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB8_8
	jmp	.LBB8_9
.LBB8_8:                                #   in Loop: Header=BB8_4 Depth=2
	movl	28(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 80(%rsp)
	jmp	.LBB8_4
.LBB8_9:                                #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_10
.LBB8_10:                               #   Parent Loop BB8_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %edx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movslq	%edx, %rdx
	movq	%rdx, %r9
	shlq	$2, %r9
	movq	%rax, %r8
	addq	%r9, %r8
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movl	(%rax,%rdx,4), %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB8_12
# %bb.11:                               #   in Loop: Header=BB8_10 Depth=2
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	$-1, %eax
	movl	%eax, 76(%rsp)
	jmp	.LBB8_10
.LBB8_12:                               #   in Loop: Header=BB8_1 Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB8_14
# %bb.13:                               #   in Loop: Header=BB8_1 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movl	40(%rsp), %r8d                  # 4-byte Reload
	movq	32(%rsp), %r9                   # 8-byte Reload
	movl	20(%rsp), %r10d                 # 4-byte Reload
	movl	%r8d, 84(%rsp)
	movl	%r10d, (%r9)
	movl	%r8d, (%rdx)
	addl	$1, %ecx
	movl	%ecx, 80(%rsp)
	addl	$-1, %eax
	movl	%eax, 76(%rsp)
	jmp	.LBB8_15
.LBB8_14:
	jmp	.LBB8_16
.LBB8_15:                               #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_1
.LBB8_16:
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %r8d                  # 4-byte Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	movl	76(%rsp), %eax
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %r10d
	movl	%r10d, (%r9)
	movl	%r8d, (%rcx,%rdx,4)
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 80(%rsp)
	movq	%r9, 72(%rsp)
	movq	%r8, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	movq	$-1, %rdx
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$88, %rsp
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
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	callq	__local_stdio_printf_options
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %r8                   # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	movq	80(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	cmpl	$0, %eax
	jge	.LBB10_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB10_3
.LBB10_2:
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB10_3
.LBB10_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	callq	__local_stdio_printf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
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
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB15_1
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	(%rcx), %eax
	jge	.LBB15_4
# %bb.2:                                #   in Loop: Header=BB15_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.3:                                #   in Loop: Header=BB15_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB15_1
.LBB15_4:                               # %.exitStub
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_97me_62g\\opt.s" # Object name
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
