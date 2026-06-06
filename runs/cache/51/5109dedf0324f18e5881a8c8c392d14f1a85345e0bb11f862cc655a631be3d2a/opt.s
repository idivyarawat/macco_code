	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"radix-sort.c"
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	$0, 84(%rsp)
	leaq	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	$0, 60(%rsp)
# %bb.1:                                # %codeRepl1
	leaq	60(%rsp), %rcx
	leaq	56(%rsp), %rdx
	leaq	52(%rsp), %r8
	leaq	72(%rsp), %r9
	leaq	64(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	main.extracted.1
# %bb.2:
	callq	radixSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movq	start(%rip), %rax
	movq	%rax, 64(%rsp)
# %bb.3:                                # %codeRepl
	leaq	64(%rsp), %rcx
	callq	main.extracted
# %bb.4:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	84(%rsp), %eax
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	movl	$1, 232(%rsp)
	callq	digitsInLargest
	movl	%eax, 228(%rsp)
	movl	232(%rsp), %eax
	movl	%eax, 240(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movl	240(%rsp), %eax
	cmpl	228(%rsp), %eax
	jg	.LBB7_12
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movl	$0, 244(%rsp)
# %bb.3:                                # %codeRepl
                                        #   in Loop: Header=BB7_1 Depth=1
	leaq	244(%rsp), %rcx
	leaq	128(%rsp), %rdx
	leaq	48(%rsp), %r8
	callq	radixSort.extracted
# %bb.4:                                #   in Loop: Header=BB7_1 Depth=1
	movq	start(%rip), %rax
	movq	%rax, 216(%rsp)
# %bb.5:                                # %codeRepl1
                                        #   in Loop: Header=BB7_1 Depth=1
	leaq	216(%rsp), %rcx
	leaq	240(%rsp), %rdx
	leaq	236(%rsp), %r8
	leaq	48(%rsp), %r9
	leaq	128(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	radixSort.extracted.2
# %bb.6:                                #   in Loop: Header=BB7_1 Depth=1
	movl	$0, 244(%rsp)
# %bb.7:                                # %codeRepl2
                                        #   in Loop: Header=BB7_1 Depth=1
	leaq	244(%rsp), %rcx
	leaq	48(%rsp), %rdx
	callq	radixSort.extracted.3
# %bb.8:                                #   in Loop: Header=BB7_1 Depth=1
	movslq	244(%rsp), %rax
	movq	48(%rsp,%rax,8), %rax
	movq	%rax, start(%rip)
# %bb.9:                                # %codeRepl3
                                        #   in Loop: Header=BB7_1 Depth=1
	leaq	244(%rsp), %rcx
	leaq	128(%rsp), %rdx
	leaq	48(%rsp), %r8
	callq	radixSort.extracted.4
# %bb.10:                               #   in Loop: Header=BB7_1 Depth=1
	movq	200(%rsp), %rax
	movq	$0, 8(%rax)
# %bb.11:                               #   in Loop: Header=BB7_1 Depth=1
	movl	240(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 240(%rsp)
	jmp	.LBB7_1
.LBB7_12:
	.seh_startepilogue
	addq	$248, %rsp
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
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsp), %eax
	cmpl	12(%rsp), %eax
	jg	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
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
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movl	(%rsp), %eax
	addl	$1, %eax
	movl	%eax, (%rsp)
	jmp	.LBB8_1
.LBB8_4:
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	start(%rip), %rax
	movq	%rax, 48(%rsp)
	movl	$0, 44(%rsp)
	movl	$0, 40(%rsp)
# %bb.1:                                # %codeRepl1
	leaq	48(%rsp), %rcx
	leaq	44(%rsp), %rdx
	callq	digitsInLargest.extracted.5
# %bb.2:
	jmp	.LBB9_3
.LBB9_3:                                # %codeRepl
	leaq	44(%rsp), %rcx
	leaq	40(%rsp), %rdx
	callq	digitsInLargest.extracted
# %bb.4:
	movl	40(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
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
	movl	%eax, 100(%rsp)
	cmpl	$0, 100(%rsp)
	jge	.LBB11_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB11_3
.LBB11_2:
	movl	100(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB11_3:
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB16_1
.LBB16_1:                               # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, (%rax)
	je	.LBB16_3
# %bb.2:                                #   in Loop: Header=BB16_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB16_1
.LBB16_3:                               # %.exitStub
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	main.extracted.1;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function main.extracted.1
main.extracted.1:                       # @main.extracted.1
.seh_proc main.extracted.1
# %bb.0:                                # %newFuncRoot
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB17_1
.LBB17_1:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB17_4 Depth 2
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB17_10
# %bb.2:                                #   in Loop: Header=BB17_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	56(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, %rdx
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rdx, (%rax)
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	movl	%edx, (%rcx)
	movq	(%rax), %rax
	movq	$0, 8(%rax)
	cmpq	$0, start(%rip)
	je	.LBB17_7
# %bb.3:                                #   in Loop: Header=BB17_1 Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	start(%rip), %rcx
	movq	%rcx, (%rax)
.LBB17_4:                               #   Parent Loop BB17_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rax
	movq	8(%rax), %rax
	movq	(%rcx), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB17_6
# %bb.5:                                #   in Loop: Header=BB17_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%rcx, 8(%rax)
	jmp	.LBB17_8
.LBB17_6:                               #   in Loop: Header=BB17_4 Depth=2
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB17_4
.LBB17_7:                               #   in Loop: Header=BB17_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, start(%rip)
.LBB17_8:                               #   in Loop: Header=BB17_1 Depth=1
	jmp	.LBB17_9
.LBB17_9:                               #   in Loop: Header=BB17_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB17_1
.LBB17_10:                              # %.exitStub
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	radixSort.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function radixSort.extracted
radixSort.extracted:                    # @radixSort.extracted
.seh_proc radixSort.extracted
# %bb.0:                                # %newFuncRoot
	subq	$24, %rsp
	.seh_stackalloc 24
	.seh_endprologue
	movq	%r8, (%rsp)                     # 8-byte Spill
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB18_1
.LBB18_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	cmpl	$9, (%rax)
	jg	.LBB18_4
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movslq	(%rcx), %r8
	movq	$0, (%rdx,%r8,8)
	movslq	(%rcx), %rcx
	movq	$0, (%rax,%rcx,8)
# %bb.3:                                #   in Loop: Header=BB18_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB18_1
.LBB18_4:                               # %.exitStub
	.seh_startepilogue
	addq	$24, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	radixSort.extracted.2;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function radixSort.extracted.2
radixSort.extracted.2:                  # @radixSort.extracted.2
.seh_proc radixSort.extracted.2
# %bb.0:                                # %newFuncRoot
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB19_1
.LBB19_1:                               # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, (%rax)
	je	.LBB19_7
# %bb.2:                                #   in Loop: Header=BB19_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rax
	movl	(%rax), %ecx
	callq	digit
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	%eax, %r8d
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	%r8d, (%rcx)
	movslq	(%rcx), %r8
	movq	(%rax,%r8,8), %rax
	movq	(%rdx), %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movslq	(%rcx), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB19_4
# %bb.3:                                #   in Loop: Header=BB19_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	(%rax,%rdx,8), %rax
	movq	%rcx, 8(%rax)
	jmp	.LBB19_5
.LBB19_4:                               #   in Loop: Header=BB19_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, (%rax,%rcx,8)
.LBB19_5:                               #   in Loop: Header=BB19_1 Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rdx
	movslq	(%rcx), %rcx
	movq	%rdx, (%rax,%rcx,8)
# %bb.6:                                #   in Loop: Header=BB19_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB19_1
.LBB19_7:                               # %.exitStub
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	radixSort.extracted.3;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function radixSort.extracted.3
radixSort.extracted.3:                  # @radixSort.extracted.3
.seh_proc radixSort.extracted.3
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB20_1
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movslq	(%rcx), %rcx
	cmpq	$0, (%rax,%rcx,8)
	jne	.LBB20_3
# %bb.2:                                #   in Loop: Header=BB20_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB20_1
.LBB20_3:                               # %.exitStub
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	radixSort.extracted.4;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function radixSort.extracted.4
radixSort.extracted.4:                  # @radixSort.extracted.4
.seh_proc radixSort.extracted.4
# %bb.0:                                # %newFuncRoot
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	jmp	.LBB21_1
.LBB21_1:                               # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	cmpl	$8, (%rax)
	jg	.LBB21_6
# %bb.2:                                #   in Loop: Header=BB21_1 Depth=1
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	addl	$1, %edx
	movslq	%edx, %rdx
	movq	(%rax,%rdx,8), %rax
	movl	(%rcx), %edx
	movl	%edx, (%rsp)                    # 4-byte Spill
	movl	(%rcx), %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	cmpq	$0, %rax
	jne	.LBB21_4
# %bb.3:                                #   in Loop: Header=BB21_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	(%rsp), %edx                    # 4-byte Reload
	movslq	%edx, %rdx
	movq	(%rax,%rdx,8), %rdx
	addl	$1, %ecx
	movslq	%ecx, %rcx
	movq	%rdx, (%rax,%rcx,8)
	jmp	.LBB21_5
.LBB21_4:                               #   in Loop: Header=BB21_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	(%rsp), %r8d                    # 4-byte Reload
	addl	$1, %r8d
	movslq	%r8d, %r8
	movq	(%rcx,%r8,8), %rcx
	movslq	%edx, %rdx
	movq	(%rax,%rdx,8), %rax
	movq	%rcx, 8(%rax)
.LBB21_5:                               #   in Loop: Header=BB21_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB21_1
.LBB21_6:                               # %.exitStub
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digitsInLargest.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function digitsInLargest.extracted
digitsInLargest.extracted:              # @digitsInLargest.extracted
.seh_proc digitsInLargest.extracted
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB22_1
.LBB22_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	cmpl	$0, (%rax)
	je	.LBB22_3
# %bb.2:                                #   in Loop: Header=BB22_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rsp), %rcx                    # 8-byte Reload
	movl	(%rcx), %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	movl	$10, %ecx
	cltd
	idivl	%ecx
	movl	%eax, %ecx
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	%ecx, (%rax)
	jmp	.LBB22_1
.LBB22_3:                               # %.exitStub
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digitsInLargest.extracted.5;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function digitsInLargest.extracted.5
digitsInLargest.extracted.5:            # @digitsInLargest.extracted.5
.seh_proc digitsInLargest.extracted.5
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB23_1
.LBB23_1:                               # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	cmpq	$0, (%rax)
	je	.LBB23_5
# %bb.2:                                #   in Loop: Header=BB23_1 Depth=1
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rax
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jle	.LBB23_4
# %bb.3:                                #   in Loop: Header=BB23_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rcx), %rcx
	movl	(%rcx), %ecx
	movl	%ecx, (%rax)
.LBB23_4:                               #   in Loop: Header=BB23_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB23_1
.LBB23_5:                               # %.exitStub
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_yp8xemnm\\opt.s" # Object name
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
