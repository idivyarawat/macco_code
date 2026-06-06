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
	subq	$1688, %rsp                     # imm = 0x698
	.seh_stackalloc 1688
	.seh_endprologue
	movl	$0, 1684(%rsp)
	leaq	"??_C@_0CP@BNBIKPGF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@"(%rip), %rcx
	callq	printf
	movl	$0, 68(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %eax
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	cmpl	76(%rsp), %eax
	jge	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	64(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	68(%rsp), %rax
	leaq	1280(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB0_1
.LBB0_4:
	leaq	"??_C@_0DA@GCOEGGBF@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	72(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CC@KPGPJANH@Enter?5elements?5in?5sorted?5order?5?3@"(%rip), %rcx
	callq	printf
	movl	$0, 68(%rsp)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	movl	72(%rsp), %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	movl	56(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	68(%rsp), %rax
	leaq	880(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB0_5
.LBB0_8:
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	76(%rsp), %r9d
	leaq	1280(%rsp), %rcx
	leaq	880(%rsp), %rdx
	leaq	80(%rsp), %r8
	movl	%eax, 32(%rsp)
	callq	merge
	leaq	"??_C@_0BD@DKCODEEG@Merged?5Array?5is?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 68(%rsp)
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movl	76(%rsp), %ecx
	addl	72(%rsp), %ecx
	cmpl	%ecx, %eax
	jge	.LBB0_12
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	cltq
	movl	80(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB0_9
.LBB0_12:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$1688, %rsp                     # imm = 0x698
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	128(%rsp), %eax
	movl	%r9d, 84(%rsp)
	movq	%r8, 72(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$0, 52(%rsp)
	movl	$0, 48(%rsp)
	movl	$0, 44(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	84(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jle	.LBB3_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB3_1 Depth=1
	movb	$0, 42(%rsp)
	jmp	.LBB3_4
.LBB3_3:                                #   in Loop: Header=BB3_1 Depth=1
	movl	48(%rsp), %eax
	movl	128(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	setle	%al
	movb	%al, %cl
	andb	$1, %cl
	movb	%cl, 43(%rsp)
	andb	$1, %al
	movb	%al, 42(%rsp)
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	testb	$1, 42(%rsp)
	jne	.LBB3_5
	jmp	.LBB3_9
.LBB3_5:                                #   in Loop: Header=BB3_1 Depth=1
	movq	56(%rsp), %rax
	movl	52(%rsp), %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movslq	%ecx, %rcx
	movq	%rcx, %r8
	shlq	$2, %r8
	movq	%rax, %rdx
	addq	%r8, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movl	(%rax,%rcx,4), %eax
	movq	64(%rsp), %rcx
	movl	48(%rsp), %edx
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movslq	%edx, %rdx
	movq	%rdx, %r9
	shlq	$2, %r9
	movq	%rcx, %r8
	addq	%r9, %r8
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB3_7
# %bb.6:                                #   in Loop: Header=BB3_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 52(%rsp)
	movl	(%rax), %edx
	movq	72(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB3_8
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 48(%rsp)
	movl	(%rax), %edx
	movq	72(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB3_8:                                #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_1
.LBB3_9:
	jmp	.LBB3_10
.LBB3_10:                               # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	84(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB3_12
# %bb.11:                               #   in Loop: Header=BB3_10 Depth=1
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movq	56(%rsp), %rax
	movl	%ecx, %edx
	addl	$1, %edx
	movl	%edx, 52(%rsp)
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	movq	72(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB3_10
.LBB3_12:
	jmp	.LBB3_13
.LBB3_13:                               # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	128(%rsp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB3_15
# %bb.14:                               #   in Loop: Header=BB3_13 Depth=1
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movq	64(%rsp), %rax
	movl	%ecx, %edx
	addl	$1, %edx
	movl	%edx, 48(%rsp)
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	movq	72(%rsp), %rax
	movl	44(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 44(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB3_13
.LBB3_15:
	.seh_startepilogue
	addq	$88, %rsp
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
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_6nw6x93x\\opt.s" # Object name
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
