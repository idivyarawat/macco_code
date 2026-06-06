	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sorting-records.c"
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
	subq	$296, %rsp                      # imm = 0x128
	.seh_stackalloc 296
	.seh_endprologue
	movl	$0, 292(%rsp)
	leaq	64(%rsp), %rcx
	leaq	.L__const.main.stu(%rip), %rdx
	movl	$216, %r8d
	callq	memcpy
	movl	$6, 56(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$3, %eax
	ja	.LBB4_6
# %bb.10:                               #   in Loop: Header=BB4_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI4_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB4_2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortName
	jmp	.LBB4_7
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortDob
	jmp	.LBB4_7
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortGrade
	jmp	.LBB4_7
.LBB4_5:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$296, %rsp                      # imm = 0x128
	.seh_endepilogue
	retq
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	movl	$0, 60(%rsp)
# %bb.8:                                # %codeRepl
                                        #   in Loop: Header=BB4_1 Depth=1
	leaq	60(%rsp), %rcx
	leaq	56(%rsp), %rdx
	leaq	64(%rsp), %r8
	callq	main.extracted
# %bb.9:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_1
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI4_0:
	.long	.LBB4_2-.LJTI4_0
	.long	.LBB4_3-.LJTI4_0
	.long	.LBB4_4-.LJTI4_0
	.long	.LBB4_5-.LJTI4_0
	.text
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
	.def	sortName;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	sortName                        # -- Begin function sortName
	.p2align	4
sortName:                               # @sortName
.seh_proc sortName
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 100(%rsp)
	movq	%rcx, 88(%rsp)
	movl	100(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 48(%rsp)
# %bb.1:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	40(%rsp), %rdx
	leaq	44(%rsp), %r8
	leaq	88(%rsp), %r9
	leaq	52(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	sortName.extracted
	testb	$1, %al
	jne	.LBB7_2
	jmp	.LBB7_3
.LBB7_2:                                # %._crit_edge
	jmp	.LBB7_4
.LBB7_3:
	jmp	.LBB7_4
.LBB7_4:
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortDob;
	.scl	2;
	.type	32;
	.endef
	.globl	sortDob                         # -- Begin function sortDob
	.p2align	4
sortDob:                                # @sortDob
.seh_proc sortDob
# %bb.0:
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movl	%edx, 148(%rsp)
	movq	%rcx, 136(%rsp)
	movl	148(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 96(%rsp)
# %bb.1:                                # %codeRepl
	leaq	96(%rsp), %rcx
	leaq	88(%rsp), %rdx
	leaq	92(%rsp), %r8
	leaq	136(%rsp), %r9
	leaq	76(%rsp), %r11
	leaq	64(%rsp), %r10
	leaq	100(%rsp), %rax
	movq	%r11, 32(%rsp)
	movq	%r10, 40(%rsp)
	movq	%rax, 48(%rsp)
	callq	sortDob.extracted
	testb	$1, %al
	jne	.LBB8_2
	jmp	.LBB8_3
.LBB8_2:                                # %._crit_edge
	jmp	.LBB8_4
.LBB8_3:
	jmp	.LBB8_4
.LBB8_4:
	.seh_startepilogue
	addq	$152, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortGrade;
	.scl	2;
	.type	32;
	.endef
	.globl	sortGrade                       # -- Begin function sortGrade
	.p2align	4
sortGrade:                              # @sortGrade
.seh_proc sortGrade
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 100(%rsp)
	movq	%rcx, 88(%rsp)
	movl	100(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 48(%rsp)
# %bb.1:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	40(%rsp), %rdx
	leaq	44(%rsp), %r8
	leaq	88(%rsp), %r9
	leaq	52(%rsp), %rax
	movq	%rax, 32(%rsp)
	callq	sortGrade.extracted
	testb	$1, %al
	jne	.LBB9_2
	jmp	.LBB9_3
.LBB9_2:                                # %._crit_edge
	jmp	.LBB9_4
.LBB9_3:
	jmp	.LBB9_4
.LBB9_4:
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	dateCmp;
	.scl	2;
	.type	32;
	.endef
	.globl	dateCmp                         # -- Begin function dateCmp
	.p2align	4
dateCmp:                                # @dateCmp
.seh_proc dateCmp
# %bb.0:
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rdx, 32(%rsp)
	movq	%rcx, 24(%rsp)
	movl	8(%rcx), %eax
	cmpl	8(%rdx), %eax
	jge	.LBB10_2
# %bb.1:
	movl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_2:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	cmpl	8(%rcx), %eax
	jle	.LBB10_4
# %bb.3:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_4:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	4(%rax), %eax
	cmpl	4(%rcx), %eax
	jge	.LBB10_6
# %bb.5:
	movl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_6:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	4(%rax), %eax
	cmpl	4(%rcx), %eax
	jle	.LBB10_8
# %bb.7:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_8:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB10_10
# %bb.9:
	movl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_10:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jle	.LBB10_12
# %bb.11:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_12:
	xorl	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB10_13
.LBB10_13:
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	.seh_startepilogue
	addq	$48, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB17_1
.LBB17_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB17_4
# %bb.2:                                #   in Loop: Header=BB17_1 Depth=1
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movslq	(%rcx), %rdx
	imulq	$36, %rdx, %r8
	movq	%rax, %rdx
	addq	%r8, %rdx
	movl	28(%rdx), %r9d
	movslq	(%rcx), %rdx
	imulq	$36, %rdx, %r8
	movq	%rax, %rdx
	addq	%r8, %rdx
	movl	24(%rdx), %r8d
	movslq	(%rcx), %rcx
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	20(%rax), %edx
	leaq	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movslq	(%rcx), %rcx
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	32(%rax), %edx
	leaq	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
# %bb.3:                                #   in Loop: Header=BB17_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB17_1
.LBB17_4:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortName.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function sortName.extracted
sortName.extracted:                     # @sortName.extracted
.seh_proc sortName.extracted
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB18_1
.LBB18_1:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_3 Depth 2
	movq	56(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	jl	.LBB18_12
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	$0, (%rcx)
	movl	$0, (%rax)
.LBB18_3:                               #   Parent Loop BB18_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jle	.LBB18_7
# %bb.4:                                #   in Loop: Header=BB18_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	je	.LBB18_13
# %bb.5:                                #   in Loop: Header=BB18_1 Depth=1
	jmp	.LBB18_6
.LBB18_6:                               #   in Loop: Header=BB18_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$-1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB18_1
.LBB18_7:                               #   in Loop: Header=BB18_3 Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rdx
	movslq	(%rax), %r8
	imulq	$36, %r8, %r8
	addq	%r8, %rdx
	addq	$36, %rdx
	movq	(%rcx), %rcx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	callq	strcmp
	cmpl	$0, %eax
	jg	.LBB18_9
# %bb.8:                                # %._crit_edge1
                                        #   in Loop: Header=BB18_3 Depth=2
	jmp	.LBB18_10
.LBB18_9:                               #   in Loop: Header=BB18_3 Depth=2
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rdx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rdx), %rcx
	movslq	(%rax), %r8
	imulq	$36, %r8, %r8
	addq	%r8, %rcx
	movq	(%rdx), %rdx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	addq	$36, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	(%rcx), %rcx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	addq	$36, %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
.LBB18_10:                              #   in Loop: Header=BB18_3 Depth=2
	jmp	.LBB18_11
.LBB18_11:                              #   in Loop: Header=BB18_3 Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB18_3
.LBB18_12:                              # %._crit_edge.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB18_13:                              # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortDob.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function sortDob.extracted
sortDob.extracted:                      # @sortDob.extracted
.seh_proc sortDob.extracted
# %bb.0:                                # %newFuncRoot
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB19_1
.LBB19_1:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_3 Depth 2
	movq	56(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	jl	.LBB19_12
# %bb.2:                                #   in Loop: Header=BB19_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	$0, (%rcx)
	movl	$0, (%rax)
.LBB19_3:                               #   Parent Loop BB19_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jle	.LBB19_7
# %bb.4:                                #   in Loop: Header=BB19_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	je	.LBB19_13
# %bb.5:                                #   in Loop: Header=BB19_1 Depth=1
	jmp	.LBB19_6
.LBB19_6:                               #   in Loop: Header=BB19_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$-1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB19_1
.LBB19_7:                               #   in Loop: Header=BB19_3 Depth=2
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	(%r8), %rax
	movslq	(%r9), %r10
	imulq	$36, %r10, %r10
	addq	%r10, %rax
	movq	(%r8), %r8
	movslq	(%r9), %r9
	imulq	$36, %r9, %r9
	addq	%r9, %r8
	movq	20(%r8), %r9
	movq	%r9, (%rcx)
	movl	28(%r8), %r8d
	movl	%r8d, 8(%rcx)
	movq	56(%rax), %r8
	movq	%r8, (%rdx)
	movl	64(%rax), %eax
	movl	%eax, 8(%rdx)
	callq	dateCmp
	cmpl	$0, %eax
	jg	.LBB19_9
# %bb.8:                                # %._crit_edge1
                                        #   in Loop: Header=BB19_3 Depth=2
	jmp	.LBB19_10
.LBB19_9:                               #   in Loop: Header=BB19_3 Depth=2
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rdx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rdx), %rcx
	movslq	(%rax), %r8
	imulq	$36, %r8, %r8
	addq	%r8, %rcx
	movq	(%rdx), %rdx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	addq	$36, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	(%rcx), %rcx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	addq	$36, %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
.LBB19_10:                              #   in Loop: Header=BB19_3 Depth=2
	jmp	.LBB19_11
.LBB19_11:                              #   in Loop: Header=BB19_3 Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB19_3
.LBB19_12:                              # %._crit_edge.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.LBB19_13:                              # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortGrade.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function sortGrade.extracted
sortGrade.extracted:                    # @sortGrade.extracted
.seh_proc sortGrade.extracted
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB20_1
.LBB20_1:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB20_3 Depth 2
	movq	56(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	jl	.LBB20_12
# %bb.2:                                #   in Loop: Header=BB20_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	$0, (%rcx)
	movl	$0, (%rax)
.LBB20_3:                               #   Parent Loop BB20_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jle	.LBB20_7
# %bb.4:                                #   in Loop: Header=BB20_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpl	$0, (%rax)
	je	.LBB20_13
# %bb.5:                                #   in Loop: Header=BB20_1 Depth=1
	jmp	.LBB20_6
.LBB20_6:                               #   in Loop: Header=BB20_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$-1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB20_1
.LBB20_7:                               #   in Loop: Header=BB20_3 Depth=2
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rax
	movslq	(%rdx), %r8
	imulq	$36, %r8, %r8
	addq	%r8, %rax
	movl	32(%rax), %eax
	movq	(%rcx), %rcx
	movslq	(%rdx), %rdx
	imulq	$36, %rdx, %rdx
	addq	%rdx, %rcx
	cmpl	68(%rcx), %eax
	jg	.LBB20_9
# %bb.8:                                # %._crit_edge1
                                        #   in Loop: Header=BB20_3 Depth=2
	jmp	.LBB20_10
.LBB20_9:                               #   in Loop: Header=BB20_3 Depth=2
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rdx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	(%rdx), %rcx
	movslq	(%rax), %r8
	imulq	$36, %r8, %r8
	addq	%r8, %rcx
	movq	(%rdx), %rdx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	addq	$36, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	(%rcx), %rcx
	movslq	(%rax), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	addq	$36, %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
.LBB20_10:                              #   in Loop: Header=BB20_3 Depth=2
	jmp	.LBB20_11
.LBB20_11:                              #   in Loop: Header=BB20_3 Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB20_3
.LBB20_12:                              # %._crit_edge.exitStub
	movb	$1, %al
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB20_13:                              # %.exitStub
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.stu
.L__const.main.stu:
	.asciz	"Sam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	12                              # 0xc
	.long	1                               # 0x1
	.long	1993                            # 0x7c9
	.long	2                               # 0x2
	.asciz	"Pam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	24                              # 0x18
	.long	1                               # 0x1
	.long	1993                            # 0x7c9
	.long	3                               # 0x3
	.asciz	"Adam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	14                              # 0xe
	.long	3                               # 0x3
	.long	1992                            # 0x7c8
	.long	4                               # 0x4
	.asciz	"Tom\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	23                              # 0x17
	.long	1                               # 0x1
	.long	1994                            # 0x7ca
	.long	4                               # 0x4
	.asciz	"Chris\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	2                               # 0x2
	.long	1                               # 0x1
	.long	1992                            # 0x7c8
	.long	3                               # 0x3
	.asciz	"John\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	23                              # 0x17
	.long	2                               # 0x2
	.long	1993                            # 0x7c9
	.long	2                               # 0x2

	.section	.rdata,"dr",discard,"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@"
	.globl	"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@" # @"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@"
"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@":
	.asciz	"1.Sort by name alphabetically\n"

	.section	.rdata,"dr",discard,"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@"
	.globl	"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@" # @"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@"
"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@":
	.asciz	"2.Sort by date of birth, in descending order\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@"
	.globl	"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@" # @"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@"
"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@":
	.asciz	"3.Sort by grade in ascending order\n"

	.section	.rdata,"dr",discard,"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
	.globl	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" # @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
"??_C@_07HNNGJPIO@4?4Exit?6?$AA@":
	.asciz	"4.Exit\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"
	.globl	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" # @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"
"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@":
	.asciz	"Enter your choice :"

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"
	.globl	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" # @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"
"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@":
	.asciz	"%s\t\t"

	.section	.rdata,"dr",discard,"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"
	.globl	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" # @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"
"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@":
	.asciz	"%d/%d/%d\t\t"

	.section	.rdata,"dr",discard,"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"
	.globl	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" # @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"
"??_C@_03PMGGPEJJ@?$CFd?6?$AA@":
	.asciz	"%d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_e_48d6dr\\opt.s" # Object name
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
