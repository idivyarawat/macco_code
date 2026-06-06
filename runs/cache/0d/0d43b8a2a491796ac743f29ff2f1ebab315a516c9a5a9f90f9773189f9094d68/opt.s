	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"heap-sort.c"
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
	subq	$280, %rsp                      # imm = 0x118
	.seh_stackalloc 280
	.seh_endprologue
	leaq	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	movl	$1, %eax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	76(%rsp), %eax
	movslq	%eax, %rdx
	cmpq	%rdx, %rcx
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jg	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	%eax, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	leaq	80(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB0_1
.LBB0_3:
	movl	60(%rsp), %edx                  # 4-byte Reload
	leaq	80(%rsp), %rcx
	callq	heapSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	$1, %eax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movslq	76(%rsp), %rcx
	cmpq	%rcx, %rax
	jg	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	80(%rsp,%rax,4), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	addq	$1, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_4
.LBB0_6:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$280, %rsp                      # imm = 0x118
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
	.def	heapSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	heapSort                        # -- Begin function heapSort
	.p2align	4
heapSort:                               # @heapSort
.seh_proc heapSort
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 68(%rsp)
	callq	buildHeap_BottomUp
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	addq	$4, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movl	%edx, 64(%rsp)                  # 4-byte Spill
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	64(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jle	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	68(%rsp), %rdx
	callq	deleteRoot
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	%eax, %r8d
	movl	68(%rsp), %eax
	movslq	%eax, %rdx
	movl	%r8d, (%rcx,%rdx,4)
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jmp	.LBB3_1
.LBB3_3:
	.seh_startepilogue
	addq	$72, %rsp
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
	movl	%edx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	jle	.LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %r8d                  # 4-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	callq	restoreDown
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$-1, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB4_1
.LBB4_3:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteRoot;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteRoot                      # -- Begin function deleteRoot
	.p2align	4
deleteRoot:                             # @deleteRoot
.seh_proc deleteRoot
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	4(%rcx), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movslq	(%rdx), %rax
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 4(%rcx)
	movl	(%rdx), %r8d
	addl	$-1, %r8d
	movl	%r8d, (%rdx)
	movl	$1, %edx
	callq	restoreDown
	movl	36(%rsp), %eax                  # 4-byte Reload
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
	subq	$64, %rsp
	.seh_stackalloc 64
	.seh_endprologue
	movl	%r8d, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movslq	%edx, %rax
	movl	(%rcx,%rax,4), %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	movl	%edx, 60(%rsp)                  # 4-byte Spill
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, %eax
	shll	%eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %r8d
	orl	$1, %r8d
	movl	%r8d, 32(%rsp)                  # 4-byte Spill
	cmpl	%edx, %eax
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB6_4
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movl	32(%rsp), %r9d                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movl	(%r8,%rcx,4), %r10d
	movl	%r10d, 12(%rsp)                 # 4-byte Spill
	movl	%edx, %ecx
	subl	%r10d, %ecx
	setl	%cl
	movslq	%r9d, %r9
	movl	(%r8,%r9,4), %r8d
	movl	%r8d, 16(%rsp)                  # 4-byte Spill
	subl	%r8d, %edx
	setl	%dl
	orb	%dl, %cl
	testb	$1, %cl
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jne	.LBB6_3
	jmp	.LBB6_7
.LBB6_3:                                # %._crit_edge
                                        #   in Loop: Header=BB6_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	28(%rsp), %r9d                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	12(%rsp), %r10d                 # 4-byte Reload
	movl	16(%rsp), %r11d                 # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movslq	%edx, %rdx
	movl	%r10d, %r8d
	subl	%r11d, %r8d
	movl	%r11d, %r8d
	cmovgl	%r10d, %r8d
	cmpl	%r11d, %r10d
	cmovgl	%r9d, %eax
	movl	%r8d, (%rcx,%rdx,4)
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jmp	.LBB6_1
.LBB6_4:
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jne	.LBB6_8
# %bb.5:
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	44(%rsp), %r8d                  # 4-byte Reload
	movslq	%r8d, %r8
	movl	(%rdx,%r8,4), %edx
	movl	%edx, (%rsp)                    # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jge	.LBB6_8
# %bb.6:
	movl	44(%rsp), %eax                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	(%rsp), %r8d                    # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movslq	%edx, %rdx
	movl	%r8d, (%rcx,%rdx,4)
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jmp	.LBB6_8
.LBB6_7:                                # %._crit_edge2.loopexit
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
.LBB6_8:                                # %._crit_edge2
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	.seh_startepilogue
	addq	$64, %rsp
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
	.section	.rdata,"dr",discard,"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0BM@EJCFNAGK@Enter?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted array is :"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ny8a9r85\\opt.s" # Object name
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
