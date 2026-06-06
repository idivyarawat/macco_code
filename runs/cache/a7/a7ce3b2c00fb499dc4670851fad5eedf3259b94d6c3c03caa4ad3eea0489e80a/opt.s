	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"address-calculation-sort.c"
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
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	.seh_endprologue
	movl	$0, 452(%rsp)
	leaq	"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	$0, 448(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	448(%rsp), %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	44(%rsp), %eax
	cmpl	%eax, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	448(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	448(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 448(%rsp)
	jmp	.LBB0_1
.LBB0_4:
	movl	40(%rsp), %edx                  # 4-byte Reload
	leaq	48(%rsp), %rcx
	callq	addrCalSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 448(%rsp)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	448(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	44(%rsp), %eax
	jge	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cltq
	movl	48(%rsp,%rax,4), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	movl	448(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 448(%rsp)
	jmp	.LBB0_5
.LBB0_8:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	452(%rsp), %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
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
	.def	addrCalSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	addrCalSort                     # -- Begin function addrCalSort
	.p2align	4
addrCalSort:                            # @addrCalSort
.seh_proc addrCalSort
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 100(%rsp)
	movq	%rcx, 88(%rsp)
	movl	$0, 72(%rsp)
	movl	$0, 84(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	84(%rsp), %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	cmpl	$5, %eax
	jg	.LBB3_4
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movl	60(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rcx
	leaq	start(%rip), %rax
	movq	$0, (%rax,%rcx,8)
# %bb.3:                                #   in Loop: Header=BB3_1 Depth=1
	movl	84(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 84(%rsp)
	jmp	.LBB3_1
.LBB3_4:
	movl	$0, 84(%rsp)
.LBB3_5:                                # =>This Inner Loop Header: Depth=1
	movl	84(%rsp), %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	cmpl	100(%rsp), %eax
	jge	.LBB3_10
# %bb.6:                                #   in Loop: Header=BB3_5 Depth=1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movq	88(%rsp), %rax
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	72(%rsp), %eax
	jle	.LBB3_8
# %bb.7:                                #   in Loop: Header=BB3_5 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 72(%rsp)
.LBB3_8:                                #   in Loop: Header=BB3_5 Depth=1
	jmp	.LBB3_9
.LBB3_9:                                #   in Loop: Header=BB3_5 Depth=1
	movl	84(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 84(%rsp)
	jmp	.LBB3_5
.LBB3_10:
	movl	$0, 84(%rsp)
.LBB3_11:                               # =>This Inner Loop Header: Depth=1
	movl	84(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cmpl	100(%rsp), %eax
	jge	.LBB3_14
# %bb.12:                               #   in Loop: Header=BB3_11 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	72(%rsp), %edx
	movq	88(%rsp), %rax
	movslq	%ecx, %rcx
	movl	(%rax,%rcx,4), %ecx
	callq	hashFn
	movl	%eax, %edx
	movl	%edx, 76(%rsp)
	movq	88(%rsp), %rax
	movslq	84(%rsp), %rcx
	movl	(%rax,%rcx,4), %ecx
	callq	insertInList
# %bb.13:                               #   in Loop: Header=BB3_11 Depth=1
	movl	84(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 84(%rsp)
	jmp	.LBB3_11
.LBB3_14:
	movl	$0, 84(%rsp)
	movl	$0, 80(%rsp)
.LBB3_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_17 Depth 2
	movl	80(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	$5, %eax
	jg	.LBB3_21
# %bb.16:                               #   in Loop: Header=BB3_15 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 64(%rsp)
.LBB3_17:                               #   Parent Loop BB3_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	64(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_19
# %bb.18:                               #   in Loop: Header=BB3_17 Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	movq	88(%rsp), %rax
	movl	84(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 84(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	movq	64(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB3_17
.LBB3_19:                               #   in Loop: Header=BB3_15 Depth=1
	jmp	.LBB3_20
.LBB3_20:                               #   in Loop: Header=BB3_15 Depth=1
	movl	80(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 80(%rsp)
	jmp	.LBB3_15
.LBB3_21:
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	hashFn;
	.scl	2;
	.type	32;
	.endef
	.globl	__real@40a00000                 # -- Begin function hashFn
	.section	.rdata,"dr",discard,__real@40a00000
	.p2align	2, 0x0
__real@40a00000:
	.long	0x40a00000                      # float 5
	.text
	.globl	hashFn
	.p2align	4
hashFn:                                 # @hashFn
.seh_proc hashFn
# %bb.0:
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movl	%edx, 12(%rsp)
	movl	%ecx, 8(%rsp)
	cvtsi2ss	%ecx, %xmm0
	cvtsi2ssl	12(%rsp), %xmm1
	divss	%xmm1, %xmm0
	movss	%xmm0, (%rsp)
	movss	__real@40a00000(%rip), %xmm1    # xmm1 = [5.0E+0,0.0E+0,0.0E+0,0.0E+0]
	mulss	%xmm1, %xmm0
	cvttss2si	%xmm0, %eax
	movl	%eax, 4(%rsp)
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInList                    # -- Begin function insertInList
	.p2align	4
insertInList:                           # @insertInList
.seh_proc insertInList
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 84(%rsp)
	movl	%ecx, 80(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 64(%rsp)
	movl	80(%rsp), %ecx
	movl	%ecx, (%rax)
	movslq	84(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB5_2
# %bb.1:
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %eax
	cmpl	(%rcx), %eax
	jge	.LBB5_3
.LBB5_2:
	movslq	84(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rcx
	movq	64(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	64(%rsp), %rdx
	movslq	84(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	%rdx, (%rax,%rcx,8)
	jmp	.LBB5_9
.LBB5_3:
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 72(%rsp)
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rax
	movq	8(%rax), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 55(%rsp)                   # 1-byte Spill
	je	.LBB5_6
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	cmpl	80(%rsp), %eax
	setl	%al
	movb	%al, 55(%rsp)                   # 1-byte Spill
.LBB5_6:                                #   in Loop: Header=BB5_4 Depth=1
	movb	55(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_7
	jmp	.LBB5_8
.LBB5_7:                                #   in Loop: Header=BB5_4 Depth=1
	movq	72(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 72(%rsp)
	jmp	.LBB5_4
.LBB5_8:
	movq	72(%rsp), %rax
	movq	8(%rax), %rcx
	movq	64(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	64(%rsp), %rcx
	movq	72(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB5_9:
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
	.section	.rdata,"dr",discard,"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@"
	.globl	"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@" # @"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@"
"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@":
	.asciz	"Enter the number of elements in the list : "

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

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.bss
	.globl	start                           # @start
	.p2align	4, 0x0
start:
	.zero	48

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_rpdppn79\\opt.s" # Object name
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
	.globl	_fltused
