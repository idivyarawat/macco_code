	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"quick-sort.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.Lfunc_begin0:
.seh_proc main
# %bb.0:
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.1:                                # %codeRepl12
	leaq	44(%rsp), %rcx
	leaq	48(%rsp), %rdx
	leaq	452(%rsp), %r8
	callq	main.extracted.1
	movl	452(%rsp), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
# %bb.2:
	movl	40(%rsp), %r8d                  # 4-byte Reload
	addl	$-1, %r8d
	leaq	48(%rsp), %rcx
	xorl	%edx, %edx
	callq	quickSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
# %bb.3:                                # %codeRepl
	leaq	44(%rsp), %rcx
	leaq	48(%rsp), %rdx
	callq	main.extracted
# %bb.4:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
	.seh_endepilogue
	retq
.Lfunc_end0:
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
.Lfunc_begin1:
.seh_proc printf
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 88(%rsp)
	movq	%r8, 80(%rsp)
	movq	%rdx, 72(%rsp)
	leaq	72(%rsp), %rax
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
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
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
.Lfunc_begin2:
.seh_proc scanf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	leaq	88(%rsp), %rax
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
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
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
.Lfunc_begin3:
.seh_proc quickSort
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 52(%rsp)                  # 4-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB3_1
.LBB3_1:                                # %tailrecurse
                                        # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %edx                  # 4-byte Reload
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movb	$1, %al
	cmpl	%edx, %ecx
                                        # implicit-def: $ecx
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jge	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movl	44(%rsp), %edx                  # 4-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	52(%rsp), %r8d                  # 4-byte Reload
	callq	partition
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %r8d
	movl	%r8d, 36(%rsp)                  # 4-byte Spill
	addl	$-1, %r8d
	callq	quickSort
	movl	36(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movb	%al, 51(%rsp)                   # 1-byte Spill
.LBB3_3:                                # %Flow
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	movb	51(%rsp), %cl                   # 1-byte Reload
	testb	$1, %cl
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jne	.LBB3_4
	jmp	.LBB3_1
.LBB3_4:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
	.seh_endproc
                                        # -- End function
	.def	partition;
	.scl	2;
	.type	32;
	.endef
	.globl	partition                       # -- Begin function partition
	.p2align	4
partition:                              # @partition
.Lfunc_begin4:
.seh_proc partition
# %bb.0:
	subq	$248, %rsp
	.seh_stackalloc 248
	.seh_endprologue
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	movslq	%edx, %rax
	movq	%rax, %r10
	shlq	$2, %r10
	movq	%rcx, %r9
	addq	%r10, %r9
	movq	%r9, 168(%rsp)                  # 8-byte Spill
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 180(%rsp)                 # 4-byte Spill
	movslq	%r8d, %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movl	%r8d, 192(%rsp)                 # 4-byte Spill
	movl	%edx, 196(%rsp)                 # 4-byte Spill
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	192(%rsp), %ecx                 # 4-byte Reload
	movl	196(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 144(%rsp)                 # 4-byte Spill
	movl	%ecx, 148(%rsp)                 # 4-byte Spill
	movb	$1, %al
	cmpl	%ecx, %edx
                                        # implicit-def: $edx
	movl	%ecx, 152(%rsp)                 # 4-byte Spill
	movb	%al, 159(%rsp)                  # 1-byte Spill
	jge	.LBB4_3
# %bb.2:                                # %.preheader.preheader
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	144(%rsp), %eax                 # 4-byte Reload
	cltq
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	jmp	.LBB4_4
.LBB4_3:                                # %Flow
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	128(%rsp), %eax                 # 4-byte Reload
	movl	152(%rsp), %ecx                 # 4-byte Reload
	movb	159(%rsp), %dl                  # 1-byte Reload
	movl	%ecx, 132(%rsp)                 # 4-byte Spill
	testb	$1, %dl
	movl	%ecx, 192(%rsp)                 # 4-byte Spill
	movl	%eax, 196(%rsp)                 # 4-byte Spill
	jne	.LBB4_10
	jmp	.LBB4_1
.LBB4_4:                                # %codeRepl
                                        #   in Loop: Header=BB4_1 Depth=1
	movq	184(%rsp), %r9                  # 8-byte Reload
	movl	180(%rsp), %r8d                 # 4-byte Reload
	movq	160(%rsp), %rdx                 # 8-byte Reload
	movq	136(%rsp), %rcx                 # 8-byte Reload
	leaq	200(%rsp), %r11
	leaq	208(%rsp), %r10
	leaq	220(%rsp), %rax
	movq	%r11, 32(%rsp)
	movq	%r10, 40(%rsp)
	movq	%rax, 48(%rsp)
	callq	partition..preheader
	movq	200(%rsp), %rax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	208(%rsp), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movl	220(%rsp), %eax
	movl	%eax, 124(%rsp)                 # 4-byte Spill
# %bb.5:                                # %.thread.preheader
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	148(%rsp), %eax                 # 4-byte Reload
	cltq
	movq	%rax, 96(%rsp)                  # 8-byte Spill
# %bb.6:                                # %codeRepl57
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	180(%rsp), %r8d                 # 4-byte Reload
	movq	160(%rsp), %rdx                 # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	leaq	224(%rsp), %r9
	leaq	232(%rsp), %r10
	leaq	244(%rsp), %rax
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	partition..thread
	movq	224(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	232(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movl	244(%rsp), %eax
	movl	%eax, 92(%rsp)                  # 4-byte Spill
# %bb.7:                                #   in Loop: Header=BB4_1 Depth=1
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movq	72(%rsp), %r8                   # 8-byte Reload
	movl	%r8d, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movb	$1, %al
	cmpq	%r8, %rdx
                                        # implicit-def: $edx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movb	%al, 71(%rsp)                   # 1-byte Spill
	jge	.LBB4_9
# %bb.8:                                #   in Loop: Header=BB4_1 Depth=1
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	124(%rsp), %r8d                 # 4-byte Reload
	movq	112(%rsp), %r9                  # 8-byte Reload
	movl	92(%rsp), %r10d                 # 4-byte Reload
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movl	%r10d, (%r9)
	movl	%r8d, (%rax)
	addl	$-1, %ecx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movl	%edx, 56(%rsp)                  # 4-byte Spill
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movb	%al, 71(%rsp)                   # 1-byte Spill
.LBB4_9:                                # %Flow62
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movb	71(%rsp), %al                   # 1-byte Reload
	movl	%edx, 128(%rsp)                 # 4-byte Spill
	movl	%ecx, 152(%rsp)                 # 4-byte Spill
	movb	%al, 159(%rsp)                  # 1-byte Spill
	jmp	.LBB4_3
.LBB4_10:
	movl	132(%rsp), %eax                 # 4-byte Reload
	movq	160(%rsp), %rcx                 # 8-byte Reload
	movl	180(%rsp), %r8d                 # 4-byte Reload
	movq	168(%rsp), %r9                  # 8-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %r10d
	movl	%r10d, (%r9)
	movl	%r8d, (%rcx,%rdx,4)
	.seh_startepilogue
	addq	$248, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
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
.Lfunc_begin5:
# %bb.0:
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end5:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin6:
.seh_proc _vfprintf_l
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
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
.Lfunc_begin7:
.seh_proc _vfscanf_l
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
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
.Lfunc_begin8:
# %bb.0:
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end8:
                                        # -- End function
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.Lfunc_begin9:
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB9_1
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movslq	(%rax), %rdx
	movb	$1, %al
	cmpq	%rdx, %rcx
                                        # implicit-def: $rcx
	movb	%al, 63(%rsp)                   # 1-byte Spill
	jge	.LBB9_3
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx                  # 8-byte Reload
	addq	$1, %rcx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movb	%al, 63(%rsp)                   # 1-byte Spill
.LBB9_3:                                # %Flow
                                        #   in Loop: Header=BB9_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movb	63(%rsp), %cl                   # 1-byte Reload
	testb	$1, %cl
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB9_4
	jmp	.LBB9_1
.LBB9_4:                                # %.exitStub
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	main.extracted.1;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function main.extracted.1
main.extracted.1:                       # @main.extracted.1
.Lfunc_begin10:
.seh_proc main.extracted.1
# %bb.0:                                # %newFuncRoot
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB10_1
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $r8d killed $eax
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, (%rdx)
	movslq	%eax, %rdx
	movb	$1, %al
	cmpq	%rdx, %rcx
                                        # implicit-def: $rcx
                                        # implicit-def: $rcx
	movb	%al, 79(%rsp)                   # 1-byte Spill
	jge	.LBB10_3
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	%eax, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
                                        # kill: def $r8d killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	shlq	$2, %rax
	addq	%rax, %rcx
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movb	%al, 79(%rsp)                   # 1-byte Spill
.LBB10_3:                               # %Flow
                                        #   in Loop: Header=BB10_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movb	79(%rsp), %dl                   # 1-byte Reload
	testb	$1, %dl
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jne	.LBB10_4
	jmp	.LBB10_1
.LBB10_4:                               # %.exitStub
	.seh_startepilogue
	addq	$120, %rsp
	.seh_endepilogue
	retq
.Lfunc_end10:
	.seh_endproc
                                        # -- End function
	.def	partition..preheader;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function partition..preheader
partition..preheader:                   # @partition..preheader
.Lfunc_begin11:
.seh_proc partition..preheader
# %bb.0:                                # %newFuncRoot
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r9, (%rsp)                     # 8-byte Spill
	movl	%r8d, 12(%rsp)                  # 4-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB11_1
.LBB11_1:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %r10                  # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movl	12(%rsp), %r8d                  # 4-byte Reload
	movq	24(%rsp), %r9                   # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %r11                  # 8-byte Reload
	movq	40(%rsp), %rsi                  # 8-byte Reload
	movq	%r10, %rax
	addq	$1, %rax
	movq	%rax, (%rsi)
	movq	%rax, %rdi
	shlq	$2, %rdi
	movq	%rcx, %rsi
	addq	%rdi, %rsi
	movq	%rsi, (%r11)
	movl	4(%rcx,%r10,4), %ecx
	movl	%ecx, (%r9)
	cmpl	%r8d, %ecx
	setl	%cl
	cmpq	%rdx, %rax
	setl	%dl
	andb	%dl, %cl
	xorb	$-1, %cl
	testb	$1, %cl
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB11_2
	jmp	.LBB11_1
.LBB11_2:                               # %.thread.preheader.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.Lfunc_end11:
	.seh_endproc
                                        # -- End function
	.def	partition..thread;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function partition..thread
partition..thread:                      # @partition..thread
.Lfunc_begin12:
.seh_proc partition..thread
# %bb.0:                                # %newFuncRoot
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%r9, (%rsp)                     # 8-byte Spill
	movl	%r8d, 12(%rsp)                  # 4-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB12_1
.LBB12_1:                               # %.thread
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %r8                   # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %r9                   # 8-byte Reload
	movq	(%rsp), %r10                    # 8-byte Reload
	movq	%rax, (%r10)
	movq	%rax, %r11
	shlq	$2, %r11
	movq	%rcx, %r10
	addq	%r11, %r10
	movq	%r10, (%r9)
	movl	(%rcx,%rax,4), %ecx
	movl	%ecx, (%r8)
	addq	$-1, %rax
	cmpl	%edx, %ecx
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jg	.LBB12_1
# %bb.2:                                # %.exitStub
	.seh_startepilogue
	addq	$48, %rsp
	.seh_endepilogue
	retq
.Lfunc_end12:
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

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted list is :"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_nal1jbey\\opt.s" # Object name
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
