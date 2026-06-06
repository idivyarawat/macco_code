	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"bubble-sort.c"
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
	subq	$616, %rsp                      # imm = 0x268
	.seh_stackalloc 616
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	204(%rsp), %rcx
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	184(%rsp), %rdx                 # 8-byte Reload
	movq	192(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	168(%rsp), %rcx                 # 8-byte Reload
	movl	204(%rsp), %eax
	movslq	%eax, %rdx
	cmpq	%rdx, %rcx
	movl	%eax, 180(%rsp)                 # 4-byte Spill
	jge	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movq	168(%rsp), %rax                 # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movl	%eax, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	168(%rsp), %rdx                 # 8-byte Reload
                                        # kill: def $ecx killed $eax
	movq	160(%rsp), %rax                 # 8-byte Reload
	leaq	208(%rsp), %rcx
	shlq	$2, %rdx
	addq	%rdx, %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	jmp	.LBB0_1
.LBB0_3:
	movl	180(%rsp), %ecx                 # 4-byte Reload
	movl	%ecx, %eax
	addl	$-2, %eax
	addl	$-1, %ecx
	movl	%ecx, %ecx
                                        # kill: def $rcx killed $ecx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	movl	%eax, 156(%rsp)                 # 4-byte Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movq	144(%rsp), %rcx                 # 8-byte Reload
	movl	156(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	cmpl	$-1, %eax
	jle	.LBB0_11
# %bb.5:                                # %.preheader.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	xorl	%eax, %eax
	movl	%eax, %ecx
	xorl	%eax, %eax
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jmp	.LBB0_6
.LBB0_6:                                # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movl	128(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	cmpq	%rdx, %rcx
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	je	.LBB0_10
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	movl	100(%rsp), %eax                 # 4-byte Reload
	movq	104(%rsp), %rdx                 # 8-byte Reload
	leaq	208(%rsp), %rcx
	movq	%rdx, %r8
	shlq	$2, %r8
	addq	%r8, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movl	208(%rsp,%rdx,4), %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rdx, %r9
	addq	$1, %r9
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	leaq	208(%rsp), %r8
	shlq	$2, %r9
	addq	%r9, %r8
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	movl	212(%rsp,%rdx,4), %edx
	movl	%edx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, %r8d
	addl	$1, %r8d
	movl	%r8d, 92(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	jle	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=2
	movl	92(%rsp), %eax                  # 4-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movl	88(%rsp), %r9d                  # 4-byte Reload
	movl	%r9d, (%r8)
	movl	%edx, (%rcx)
	movl	%eax, 96(%rsp)                  # 4-byte Spill
.LBB0_9:                                #   in Loop: Header=BB0_6 Depth=2
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	96(%rsp), %eax                  # 4-byte Reload
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jmp	.LBB0_6
.LBB0_10:                               #   in Loop: Header=BB0_4 Depth=1
	movq	136(%rsp), %rcx                 # 8-byte Reload
	movl	132(%rsp), %eax                 # 4-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	addl	$-1, %eax
	addq	$-1, %rcx
	cmpl	$0, %edx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	movl	%eax, 156(%rsp)                 # 4-byte Spill
	jne	.LBB0_4
.LBB0_11:                               # %.loopexit
	leaq	.Lstr(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movslq	204(%rsp), %rcx
	cmpq	%rcx, %rax
	jge	.LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	208(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB0_12
.LBB0_14:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$616, %rsp                      # imm = 0x268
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
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
	.p2align	4
__local_stdio_printf_options:           # @__local_stdio_printf_options
.Lfunc_begin3:
# %bb.0:
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end3:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin4:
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
.Lfunc_end4:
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
.Lfunc_begin5:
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
.Lfunc_end5:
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
.Lfunc_begin6:
# %bb.0:
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end6:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_u1n373w0\\opt.s" # Object name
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
