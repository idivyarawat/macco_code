	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"build-heap.c"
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
	subq	$168, %rsp
	.seh_stackalloc 168
	.seh_endprologue
	leaq	112(%rsp), %rcx
	leaq	.L__const.main.a1(%rip), %rdx
	movl	$52, %r8d
	callq	memcpy
	leaq	48(%rsp), %rcx
	leaq	.L__const.main.a2(%rip), %rdx
	movl	$52, %r8d
	callq	memcpy
	movl	$12, 44(%rsp)
	leaq	112(%rsp), %rcx
	movl	$12, %edx
	callq	buildHeap_TopDown
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	buildHeap_BottomUp
	movl	44(%rsp), %edx
	leaq	112(%rsp), %rcx
	callq	display
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	display
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$168, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_TopDown;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_TopDown               # -- Begin function buildHeap_TopDown
	.p2align	4
buildHeap_TopDown:                      # @buildHeap_TopDown
.seh_proc buildHeap_TopDown
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$2, 36(%rsp)
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	52(%rsp), %eax
	jg	.LBB1_4
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	movl	32(%rsp), %edx                  # 4-byte Reload
	movq	40(%rsp), %rcx
	callq	restoreUp
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movl	36(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB1_1
.LBB1_4:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_BottomUp;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_BottomUp              # -- Begin function buildHeap_BottomUp
	.p2align	4
buildHeap_BottomUp:                     # @buildHeap_BottomUp
.seh_proc buildHeap_BottomUp
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	52(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 36(%rsp)
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	$1, %eax
	jl	.LBB2_4
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	52(%rsp), %r8d
	movq	40(%rsp), %rcx
	callq	restoreDown
# %bb.3:                                #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB2_1
.LBB2_4:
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	68(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@JIJNAGDF@Heap?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_7
.LBB3_2:
	movl	48(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, 52(%rsp)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	68(%rsp), %eax
	jg	.LBB3_6
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movq	56(%rsp), %rax
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB3_3
.LBB3_6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB3_7:
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, 36(%rsp)
	movq	%rcx, 24(%rsp)
	movslq	36(%rsp), %rax
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 20(%rsp)
	movl	36(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 16(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movslq	16(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	20(%rsp), %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movslq	36(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	16(%rsp), %eax
	movl	%eax, 36(%rsp)
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 16(%rsp)
	jmp	.LBB4_1
.LBB4_3:
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movslq	36(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	.seh_startepilogue
	addq	$40, %rsp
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
	movslq	80(%rsp), %rax
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 68(%rsp)
	movl	80(%rsp), %eax
	shll	%eax
	movl	%eax, 64(%rsp)
	addl	$1, %eax
	movl	%eax, 60(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	60(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movl	84(%rsp), %ecx
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB5_12
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movl	68(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movq	72(%rsp), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movslq	64(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB5_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_7
.LBB5_4:                                #   in Loop: Header=BB5_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movslq	%edx, %rdx
	cmpl	(%rcx,%rdx,4), %eax
	jge	.LBB5_6
# %bb.5:                                # %._crit_edge1
                                        #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_7
.LBB5_6:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB5_18
.LBB5_7:                                #   in Loop: Header=BB5_1 Depth=1
	movq	72(%rsp), %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movslq	64(%rsp), %rax
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movslq	60(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB5_9
# %bb.8:                                #   in Loop: Header=BB5_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	64(%rsp), %eax
	movl	%eax, 80(%rsp)
	jmp	.LBB5_10
.LBB5_9:                                #   in Loop: Header=BB5_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	60(%rsp), %eax
	movl	%eax, 80(%rsp)
.LBB5_10:                               #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_11
.LBB5_11:                               #   in Loop: Header=BB5_1 Depth=1
	movl	80(%rsp), %eax
	shll	%eax
	movl	%eax, 64(%rsp)
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB5_1
.LBB5_12:
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	64(%rsp), %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	je	.LBB5_14
# %bb.13:                               # %._crit_edge2
	jmp	.LBB5_17
.LBB5_14:
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	68(%rsp), %eax
	movq	72(%rsp), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB5_16
# %bb.15:                               # %._crit_edge3
	jmp	.LBB5_17
.LBB5_16:
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	64(%rsp), %eax
	movl	%eax, 80(%rsp)
.LBB5_17:
	movl	68(%rsp), %edx
	movq	72(%rsp), %rax
	movslq	80(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB5_18:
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
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.a1
.L__const.main.a1:
	.long	99999                           # 0x1869f
	.long	20                              # 0x14
	.long	33                              # 0x21
	.long	15                              # 0xf
	.long	6                               # 0x6
	.long	40                              # 0x28
	.long	60                              # 0x3c
	.long	45                              # 0x2d
	.long	16                              # 0x10
	.long	75                              # 0x4b
	.long	10                              # 0xa
	.long	80                              # 0x50
	.long	12                              # 0xc

	.p2align	4, 0x0                          # @__const.main.a2
.L__const.main.a2:
	.long	99999                           # 0x1869f
	.long	20                              # 0x14
	.long	33                              # 0x21
	.long	15                              # 0xf
	.long	6                               # 0x6
	.long	40                              # 0x28
	.long	60                              # 0x3c
	.long	45                              # 0x2d
	.long	16                              # 0x10
	.long	75                              # 0x4b
	.long	10                              # 0xa
	.long	80                              # 0x50
	.long	12                              # 0xc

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco__b0sljis\\opt.s" # Object name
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
