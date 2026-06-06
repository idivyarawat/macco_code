	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"shell-sort.c"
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
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	%rax, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rcx, 48(%rsp)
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
	movq	%r9, %rax
	movq	%rax, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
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
	subq	$520, %rsp                      # imm = 0x208
	.seh_stackalloc 520
	.seh_endprologue
	movl	$0, 516(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	96(%rsp), %rdx
	callq	scanf
	movl	$0, 108(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	108(%rsp), %ecx
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movb	$1, %al
	cmpl	96(%rsp), %ecx
	movb	%al, 91(%rsp)                   # 1-byte Spill
	jge	.LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	84(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	movl	%edx, 80(%rsp)                  # 4-byte Spill
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movl	84(%rsp), %eax                  # 4-byte Reload
	cltq
	leaq	112(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	jmp	.LBB4_4
.LBB4_3:                                # %Flow4
                                        #   in Loop: Header=BB4_1 Depth=1
	movb	91(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_5
	jmp	.LBB4_1
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movl	80(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 108(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 91(%rsp)                   # 1-byte Spill
	jmp	.LBB4_3
.LBB4_5:
	leaq	"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	92(%rsp), %rdx
	callq	scanf
.LBB4_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_9 Depth 2
                                        #       Child Loop BB4_12 Depth 3
	movl	92(%rsp), %ecx
	movl	%ecx, 72(%rsp)                  # 4-byte Spill
	movb	$1, %al
	cmpl	$1, %ecx
	movb	%al, 79(%rsp)                   # 1-byte Spill
	jl	.LBB4_8
# %bb.7:                                #   in Loop: Header=BB4_6 Depth=1
	movl	72(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 108(%rsp)
	jmp	.LBB4_9
.LBB4_8:                                # %Flow3
                                        #   in Loop: Header=BB4_6 Depth=1
	movb	79(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_21
	jmp	.LBB4_6
.LBB4_9:                                #   Parent Loop BB4_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_12 Depth 3
	movl	108(%rsp), %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movb	$1, %al
	cmpl	96(%rsp), %ecx
	movb	%al, 71(%rsp)                   # 1-byte Spill
	jge	.LBB4_11
# %bb.10:                               #   in Loop: Header=BB4_9 Depth=2
	movl	72(%rsp), %ecx                  # 4-byte Reload
	movl	64(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	112(%rsp,%rdx,4), %edx
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movl	%edx, 100(%rsp)
	subl	%ecx, %eax
	movl	%eax, 104(%rsp)
	jmp	.LBB4_12
.LBB4_11:                               # %Flow2
                                        #   in Loop: Header=BB4_9 Depth=2
	movb	71(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_20
	jmp	.LBB4_9
.LBB4_12:                               #   Parent Loop BB4_6 Depth=1
                                        #     Parent Loop BB4_9 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	104(%rsp), %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movslq	%ecx, %rdx
	leaq	112(%rsp), %rax
	shlq	$2, %rdx
	addq	%rdx, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	$0, %ecx
	movb	%al, 59(%rsp)                   # 1-byte Spill
	jl	.LBB4_14
# %bb.13:                               #   in Loop: Header=BB4_12 Depth=3
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, (%rax)
	setg	%al
	movb	%al, 59(%rsp)                   # 1-byte Spill
.LBB4_14:                               #   in Loop: Header=BB4_12 Depth=3
	movb	59(%rsp), %cl                   # 1-byte Reload
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB4_15
	jmp	.LBB4_16
.LBB4_15:                               #   in Loop: Header=BB4_12 Depth=3
	movl	72(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rcx
	movl	112(%rsp,%rcx,4), %ecx
	addl	%edx, %eax
	cltq
	movl	%ecx, 112(%rsp,%rax,4)
	jmp	.LBB4_17
.LBB4_16:                               # %Flow1
                                        #   in Loop: Header=BB4_12 Depth=3
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_18
	jmp	.LBB4_12
.LBB4_17:                               #   in Loop: Header=BB4_12 Depth=3
	movl	72(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	movl	%eax, 104(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB4_16
.LBB4_18:                               #   in Loop: Header=BB4_9 Depth=2
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	72(%rsp), %eax                  # 4-byte Reload
	addl	104(%rsp), %eax
	cltq
	movl	%ecx, 112(%rsp,%rax,4)
# %bb.19:                               #   in Loop: Header=BB4_9 Depth=2
	movl	64(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 108(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 71(%rsp)                   # 1-byte Spill
	jmp	.LBB4_11
.LBB4_20:                               #   in Loop: Header=BB4_6 Depth=1
	movl	72(%rsp), %eax                  # 4-byte Reload
	subl	$2, %eax
	movl	%eax, 92(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 79(%rsp)                   # 1-byte Spill
	jmp	.LBB4_8
.LBB4_21:
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 108(%rsp)
.LBB4_22:                               # =>This Inner Loop Header: Depth=1
	movl	108(%rsp), %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movb	$1, %al
	cmpl	96(%rsp), %ecx
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jge	.LBB4_24
# %bb.23:                               #   in Loop: Header=BB4_22 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	cltq
	movl	112(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_25
.LBB4_24:                               # %Flow
                                        #   in Loop: Header=BB4_22 Depth=1
	movb	42(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_26
	jmp	.LBB4_22
.LBB4_25:                               #   in Loop: Header=BB4_22 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 108(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jmp	.LBB4_24
.LBB4_26:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$520, %rsp                      # imm = 0x208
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
	movq	%r9, %rax
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	%rax, 64(%rsp)
	movq	%r9, 56(%rsp)
	movq	%r8, 48(%rsp)
	movq	%rcx, 40(%rsp)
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
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movq	%r9, 88(%rsp)                   # 8-byte Spill
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	192(%rsp), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	%r9, 144(%rsp)
	movq	%r8, 136(%rsp)
	movq	%rdx, 128(%rsp)
	movq	%rcx, 120(%rsp)
	callq	__local_stdio_printf_options
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	72(%rsp), %r8                   # 8-byte Reload
	movq	80(%rsp), %r9                   # 8-byte Reload
	movq	88(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, %ecx
	movl	%ecx, 108(%rsp)                 # 4-byte Spill
	movl	%ecx, 116(%rsp)
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 115(%rsp)                  # 1-byte Spill
	jge	.LBB8_3
.LBB8_1:                                # %Flow
	movl	108(%rsp), %eax                 # 4-byte Reload
	movb	115(%rsp), %cl                  # 1-byte Reload
	testb	$1, %cl
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jne	.LBB8_2
	jmp	.LBB8_4
.LBB8_2:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jmp	.LBB8_4
.LBB8_3:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 115(%rsp)                  # 1-byte Spill
	jmp	.LBB8_1
.LBB8_4:
	movl	60(%rsp), %eax                  # 4-byte Reload
	.seh_startepilogue
	addq	$152, %rsp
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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

	.section	.rdata,"dr",discard,"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@"
	.globl	"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@" # @"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@"
"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@":
	.asciz	"Enter maximum increment(odd value) : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_f9_uive4\\opt.s" # Object name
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
