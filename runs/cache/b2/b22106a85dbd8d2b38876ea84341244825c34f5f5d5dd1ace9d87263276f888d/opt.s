	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merging.c"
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
	subq	$1672, %rsp                     # imm = 0x688
	.seh_stackalloc 1672
	.seh_endprologue
	movl	$0, 1668(%rsp)
	leaq	"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@"(%rip), %rcx
	callq	printf
	movl	$0, 52(%rsp)
# %bb.1:
	leaq	52(%rsp), %rcx
	leaq	60(%rsp), %rdx
	leaq	1264(%rsp), %r8
	callq	__unnamed_1
# %bb.2:
	leaq	"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@"(%rip), %rcx
	callq	printf
	movl	$0, 52(%rsp)
# %bb.3:
	leaq	52(%rsp), %rcx
	leaq	56(%rsp), %rdx
	leaq	864(%rsp), %r8
	callq	__unnamed_2
# %bb.4:
	movl	56(%rsp), %eax
	movl	60(%rsp), %r9d
	leaq	64(%rsp), %r8
	leaq	864(%rsp), %rdx
	leaq	1264(%rsp), %rcx
	movl	%eax, 32(%rsp)
	callq	merge
	leaq	"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 52(%rsp)
# %bb.5:
	leaq	52(%rsp), %rcx
	leaq	60(%rsp), %rdx
	leaq	56(%rsp), %r8
	leaq	64(%rsp), %r9
	callq	__unnamed_3
# %bb.6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$1672, %rsp                     # imm = 0x688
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
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
.seh_proc merge
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$112, %rsp
	.seh_stackalloc 112
	.seh_endprologue
	movl	160(%rsp), %eax
	movl	%r9d, 108(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 80(%rsp)
	movl	$0, 76(%rsp)
	movl	$0, 72(%rsp)
	movl	$0, 68(%rsp)
# %bb.1:
	leaq	76(%rsp), %rcx
	leaq	108(%rsp), %rdx
	leaq	72(%rsp), %r8
	leaq	160(%rsp), %r9
	leaq	80(%rsp), %rsi
	leaq	88(%rsp), %r11
	leaq	96(%rsp), %r10
	leaq	68(%rsp), %rax
	movq	%rsi, 32(%rsp)
	movq	%r11, 40(%rsp)
	movq	%r10, 48(%rsp)
	movq	%rax, 56(%rsp)
	callq	__unnamed_4
# %bb.2:
	jmp	.LBB3_3
.LBB3_3:
	leaq	76(%rsp), %rcx
	leaq	108(%rsp), %rdx
	leaq	80(%rsp), %r8
	leaq	96(%rsp), %r9
	leaq	68(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	__unnamed_5
# %bb.4:
	jmp	.LBB3_5
.LBB3_5:
	leaq	72(%rsp), %rcx
	leaq	160(%rsp), %rdx
	leaq	88(%rsp), %r8
	leaq	96(%rsp), %r9
	leaq	68(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	__unnamed_6
# %bb.6:
	nop
	.seh_startepilogue
	addq	$112, %rsp
	popq	%rsi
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
	leaq	__unnamed_7(%rip), %rax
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
	leaq	__unnamed_8(%rip), %rax
	retq
                                        # -- End function
	.def	__unnamed_3;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function 
__unnamed_3:                            # @2
.seh_proc __unnamed_3
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB8_1
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rcx), %ecx
	addl	(%rdx), %ecx
	cmpl	%ecx, %eax
	jge	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movslq	(%rcx), %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB8_1
.LBB8_4:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__unnamed_2;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function 
__unnamed_2:                            # @3
.seh_proc __unnamed_2
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB9_1
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB9_4
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rdx                  # 8-byte Reload
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	movslq	(%rax), %rax
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB9_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB9_1
.LBB9_4:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__unnamed_1;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function 
__unnamed_1:                            # @4
.seh_proc __unnamed_1
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB10_1
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB10_4
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rdx                  # 8-byte Reload
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	movslq	(%rax), %rax
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB10_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB10_1
.LBB10_4:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__unnamed_6;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function 
__unnamed_6:                            # @5
.seh_proc __unnamed_6
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, (%rsp)                     # 8-byte Spill
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB11_1
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rcx), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB11_3
# %bb.2:                                #   in Loop: Header=BB11_1 Depth=1
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	24(%rsp), %r9                   # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rcx), %rcx
	movl	(%r9), %edx
	movl	%edx, %r10d
	addl	$1, %r10d
	movl	%r10d, (%r9)
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %edx
	movq	(%rax), %rax
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB11_1
.LBB11_3:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__unnamed_5;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function 
__unnamed_5:                            # @6
.seh_proc __unnamed_5
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, (%rsp)                     # 8-byte Spill
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB12_1
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rcx), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB12_3
# %bb.2:                                #   in Loop: Header=BB12_1 Depth=1
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	24(%rsp), %r9                   # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	(%rcx), %rcx
	movl	(%r9), %edx
	movl	%edx, %r10d
	addl	$1, %r10d
	movl	%r10d, (%r9)
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %edx
	movq	(%rax), %rax
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB12_1
.LBB12_3:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	__unnamed_4;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function 
__unnamed_4:                            # @7
.seh_proc __unnamed_4
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB13_1
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %ecx
	movl	(%rax), %edx
	subl	$1, %edx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 7(%rsp)                    # 1-byte Spill
	jg	.LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rcx), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	setle	%al
	movb	%al, 7(%rsp)                    # 1-byte Spill
.LBB13_3:                               #   in Loop: Header=BB13_1 Depth=1
	movb	7(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB13_4
	jmp	.LBB13_8
.LBB13_4:                               #   in Loop: Header=BB13_1 Depth=1
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movslq	(%r8), %r8
	movl	(%rax,%r8,4), %eax
	movq	(%rcx), %rcx
	movslq	(%rdx), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jl	.LBB13_6
# %bb.5:                                #   in Loop: Header=BB13_1 Depth=1
	movq	40(%rsp), %r8                   # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	16(%rsp), %r9                   # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rcx
	movl	(%r9), %edx
	movl	%edx, %r10d
	addl	$1, %r10d
	movl	%r10d, (%r9)
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %edx
	movq	(%rax), %rax
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB13_7
.LBB13_6:                               #   in Loop: Header=BB13_1 Depth=1
	movq	40(%rsp), %r8                   # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %r9                   # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rcx
	movl	(%r9), %edx
	movl	%edx, %r10d
	addl	$1, %r10d
	movl	%r10d, (%r9)
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %edx
	movq	(%rax), %rax
	movl	(%r8), %ecx
	movl	%ecx, %r9d
	addl	$1, %r9d
	movl	%r9d, (%r8)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB13_7:                               #   in Loop: Header=BB13_1 Depth=1
	jmp	.LBB13_1
.LBB13_8:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"
	.globl	"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@" # @"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"
"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@":
	.asciz	"Enter the number of elements in first array : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@"
	.globl	"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@" # @"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@"
"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@":
	.asciz	"Enter elements in sorted order :\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"
	.globl	"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@" # @"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"
"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@":
	.asciz	"Enter the number of elements in second array : "

	.section	.rdata,"dr",discard,"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"
	.globl	"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@" # @"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"
"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@":
	.asciz	"Merged Array is : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.lcomm	__unnamed_7,8,8                 # @0
	.lcomm	__unnamed_8,8,8                 # @1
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_z63l2z8r\\opt.s" # Object name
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
