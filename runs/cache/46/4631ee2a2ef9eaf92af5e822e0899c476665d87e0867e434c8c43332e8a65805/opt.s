	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"shell-sort.c"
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
	subq	$568, %rsp                      # imm = 0x238
	.seh_stackalloc 568
	.seh_endprologue
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	156(%rsp), %rcx
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	144(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	128(%rsp), %rax                 # 8-byte Reload
	movslq	156(%rsp), %rcx
	cmpq	%rcx, %rax
	jge	.LBB0_3
# %bb.2:                                # %Flow4._crit_edge
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	128(%rsp), %rax                 # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movl	%eax, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	128(%rsp), %rdx                 # 8-byte Reload
                                        # kill: def $ecx killed $eax
	movq	120(%rsp), %rax                 # 8-byte Reload
	leaq	160(%rsp), %rcx
	shlq	$2, %rdx
	addq	%rdx, %rcx
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jmp	.LBB0_1
.LBB0_3:
	leaq	"??_C@_0CG@CDMODOGE@Enter?5maximum?5increment?$CIodd?5valu@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	152(%rsp), %rdx
	callq	scanf
	movl	152(%rsp), %eax
	movl	156(%rsp), %ecx
	cltq
	movslq	%ecx, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_9 Depth 3
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 92(%rsp)                  # 4-byte Spill
	cmpl	$0, %ecx
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jg	.LBB0_6
	jmp	.LBB0_12
.LBB0_5:                                # %Flow3._crit_edge
                                        #   in Loop: Header=BB0_4 Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	addq	$-2, %rax
	movl	%eax, %ecx
	movl	%ecx, 152(%rsp)
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB0_4
.LBB0_6:                                # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_9 Depth 3
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	cmpq	%rcx, %rax
	jge	.LBB0_5
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	160(%rsp,%rax,4), %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB0_9
.LBB0_8:                                # %Flow2._crit_edge
                                        #   in Loop: Header=BB0_6 Depth=2
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movl	%edx, 160(%rsp,%rcx,4)
	addq	$1, %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jmp	.LBB0_6
.LBB0_9:                                #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	subl	%ecx, %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	cmpl	$-1, %eax
	jle	.LBB0_8
# %bb.10:                               # %._crit_edge
                                        #   in Loop: Header=BB0_9 Depth=3
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %eax
                                        # kill: def $rax killed $eax
	movl	160(%rsp,%rax,4), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB0_8
# %bb.11:                               # %Flow1._crit_edge
                                        #   in Loop: Header=BB0_9 Depth=3
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movl	%edx, 160(%rsp,%rcx,4)
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB0_9
.LBB0_12:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movslq	156(%rsp), %rcx
	cmpq	%rcx, %rax
	jge	.LBB0_15
# %bb.14:                               # %Flow._crit_edge
                                        #   in Loop: Header=BB0_13 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	160(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_13
.LBB0_15:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$568, %rsp                      # imm = 0x238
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_uvzzqhai\\opt.s" # Object name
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
