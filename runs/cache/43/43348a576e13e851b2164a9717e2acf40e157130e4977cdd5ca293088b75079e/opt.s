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
.Lfunc_begin0:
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
	.pseudoprobe	15822663052811949562 1 0 0 main
	movl	$0, 448(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	448(%rsp), %eax
	movl	44(%rsp), %ecx
	.pseudoprobe	15822663052811949562 4 0 0 main
	cmpl	%ecx, %eax
	jge	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	448(%rsp), %edx
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movslq	448(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 5 0 0 main
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	448(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 448(%rsp)
	.pseudoprobe	15822663052811949562 8 0 0 main
	jmp	.LBB0_1
.LBB0_4:
	movl	44(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	addrCalSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 9 0 0 main
	movl	$0, 448(%rsp)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	448(%rsp), %eax
	movl	44(%rsp), %ecx
	.pseudoprobe	15822663052811949562 12 0 0 main
	cmpl	%ecx, %eax
	jge	.LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	movslq	448(%rsp), %rax
	movl	48(%rsp,%rax,4), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 13 0 0 main
	callq	printf
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	movl	448(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 448(%rsp)
	.pseudoprobe	15822663052811949562 15 0 0 main
	jmp	.LBB0_5
.LBB0_8:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	movl	452(%rsp), %eax
	.pseudoprobe	15822663052811949562 16 0 0 main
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	.seh_startepilogue
	addq	$72, %rsp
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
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
.Lfunc_begin3:
.seh_proc addrCalSort
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$0, 40(%rsp)
	.pseudoprobe	6665499417374110350 1 0 0 addrCalSort
	movl	$0, 52(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	.pseudoprobe	6665499417374110350 2 0 0 addrCalSort
	cmpl	$5, %eax
	jg	.LBB3_4
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movslq	52(%rsp), %rcx
	leaq	start(%rip), %rax
	.pseudoprobe	6665499417374110350 3 0 0 addrCalSort
	movq	$0, (%rax,%rcx,8)
# %bb.3:                                #   in Loop: Header=BB3_1 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	.pseudoprobe	6665499417374110350 4 0 0 addrCalSort
	jmp	.LBB3_1
.LBB3_4:
	.pseudoprobe	6665499417374110350 5 0 0 addrCalSort
	movl	$0, 52(%rsp)
.LBB3_5:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	68(%rsp), %ecx
	.pseudoprobe	6665499417374110350 6 0 0 addrCalSort
	cmpl	%ecx, %eax
	jge	.LBB3_11
# %bb.6:                                #   in Loop: Header=BB3_5 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	movl	40(%rsp), %ecx
	.pseudoprobe	6665499417374110350 7 0 0 addrCalSort
	cmpl	%ecx, %eax
	jg	.LBB3_8
# %bb.7:                                # %._crit_edge
                                        #   in Loop: Header=BB3_5 Depth=1
	.pseudoprobe	6665499417374110350 8 0 0 addrCalSort
	jmp	.LBB3_9
.LBB3_8:                                #   in Loop: Header=BB3_5 Depth=1
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movl	(%rax,%rcx,4), %eax
	.pseudoprobe	6665499417374110350 9 0 0 addrCalSort
	movl	%eax, 40(%rsp)
.LBB3_9:                                #   in Loop: Header=BB3_5 Depth=1
# %bb.10:                               #   in Loop: Header=BB3_5 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	.pseudoprobe	6665499417374110350 11 0 0 addrCalSort
	jmp	.LBB3_5
.LBB3_11:
	.pseudoprobe	6665499417374110350 12 0 0 addrCalSort
	movl	$0, 52(%rsp)
.LBB3_12:                               # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	68(%rsp), %ecx
	.pseudoprobe	6665499417374110350 13 0 0 addrCalSort
	cmpl	%ecx, %eax
	jge	.LBB3_15
# %bb.13:                               #   in Loop: Header=BB3_12 Depth=1
	movl	40(%rsp), %edx
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movl	(%rax,%rcx,4), %ecx
	callq	hashFn
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %edx
	movq	56(%rsp), %rax
	movslq	52(%rsp), %rcx
	movl	(%rax,%rcx,4), %ecx
	.pseudoprobe	6665499417374110350 14 0 0 addrCalSort
	callq	insertInList
# %bb.14:                               #   in Loop: Header=BB3_12 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	.pseudoprobe	6665499417374110350 17 0 0 addrCalSort
	jmp	.LBB3_12
.LBB3_15:
	movl	$0, 52(%rsp)
	.pseudoprobe	6665499417374110350 18 0 0 addrCalSort
	movl	$0, 48(%rsp)
.LBB3_16:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_18 Depth 2
	movl	48(%rsp), %eax
	.pseudoprobe	6665499417374110350 19 0 0 addrCalSort
	cmpl	$5, %eax
	jg	.LBB3_22
# %bb.17:                               #   in Loop: Header=BB3_16 Depth=1
	movslq	48(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	6665499417374110350 20 0 0 addrCalSort
	movq	%rax, 32(%rsp)
.LBB3_18:                               #   Parent Loop BB3_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rax
	.pseudoprobe	6665499417374110350 21 0 0 addrCalSort
	cmpq	$0, %rax
	je	.LBB3_20
# %bb.19:                               #   in Loop: Header=BB3_18 Depth=2
	movq	32(%rsp), %rax
	movl	(%rax), %edx
	movq	56(%rsp), %rax
	movl	52(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 52(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	.pseudoprobe	6665499417374110350 22 0 0 addrCalSort
	jmp	.LBB3_18
.LBB3_20:                               #   in Loop: Header=BB3_16 Depth=1
# %bb.21:                               #   in Loop: Header=BB3_16 Depth=1
	movl	48(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	.pseudoprobe	6665499417374110350 24 0 0 addrCalSort
	jmp	.LBB3_16
.LBB3_22:
	.pseudoprobe	6665499417374110350 25 0 0 addrCalSort
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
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
.Lfunc_begin4:
.seh_proc hashFn
# %bb.0:
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movl	%edx, 12(%rsp)
	movl	%ecx, 8(%rsp)
	cvtsi2ssl	8(%rsp), %xmm0
	cvtsi2ssl	12(%rsp), %xmm1
	divss	%xmm1, %xmm0
	movss	%xmm0, (%rsp)
	movss	__real@40a00000(%rip), %xmm0    # xmm0 = [5.0E+0,0.0E+0,0.0E+0,0.0E+0]
	mulss	(%rsp), %xmm0
	cvttss2si	%xmm0, %eax
	movl	%eax, 4(%rsp)
	movl	4(%rsp), %eax
	.pseudoprobe	3158480214178402799 1 0 0 hashFn
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	insertInList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInList                    # -- Begin function insertInList
	.p2align	4
insertInList:                           # @insertInList
.Lfunc_begin5:
.seh_proc insertInList
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movl	%ecx, 64(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	64(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, (%rax)
	movslq	68(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	4027024597473947453 1 0 0 insertInList
	cmpq	$0, %rax
	jne	.LBB5_2
# %bb.1:                                # %._crit_edge
	.pseudoprobe	4027024597473947453 3 0 0 insertInList
	jmp	.LBB5_4
.LBB5_2:
	movl	64(%rsp), %eax
	movslq	68(%rsp), %rdx
	leaq	start(%rip), %rcx
	movq	(%rcx,%rdx,8), %rcx
	movl	(%rcx), %ecx
	.pseudoprobe	4027024597473947453 4 0 0 insertInList
	cmpl	%ecx, %eax
	jge	.LBB5_5
# %bb.3:                                # %._crit_edge1
.LBB5_4:
	movslq	68(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rdx
	movslq	68(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	%rdx, (%rax,%rcx,8)
	.pseudoprobe	4027024597473947453 6 0 0 insertInList
	jmp	.LBB5_12
.LBB5_5:
	movslq	68(%rsp), %rcx
	leaq	start(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	4027024597473947453 7 0 0 insertInList
	movq	%rax, 56(%rsp)
.LBB5_6:                                # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	4027024597473947453 8 0 0 insertInList
	cmpq	$0, %rax
	jne	.LBB5_8
# %bb.7:                                # %._crit_edge2
                                        #   in Loop: Header=BB5_6 Depth=1
	movb	$0, 46(%rsp)
	.pseudoprobe	4027024597473947453 9 0 0 insertInList
	jmp	.LBB5_9
.LBB5_8:                                #   in Loop: Header=BB5_6 Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	64(%rsp), %eax
	setl	%al
	andb	$1, %al
	movb	%al, 47(%rsp)
	movb	47(%rsp), %al
	andb	$1, %al
	.pseudoprobe	4027024597473947453 10 0 0 insertInList
	movb	%al, 46(%rsp)
.LBB5_9:                                #   in Loop: Header=BB5_6 Depth=1
	movb	46(%rsp), %al
	.pseudoprobe	4027024597473947453 11 0 0 insertInList
	testb	$1, %al
	jne	.LBB5_10
	jmp	.LBB5_11
.LBB5_10:                               #   in Loop: Header=BB5_6 Depth=1
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	.pseudoprobe	4027024597473947453 12 0 0 insertInList
	jmp	.LBB5_6
.LBB5_11:
	movq	56(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	movq	56(%rsp), %rax
	.pseudoprobe	4027024597473947453 13 0 0 insertInList
	movq	%rcx, 8(%rax)
.LBB5_12:
	.pseudoprobe	4027024597473947453 14 0 0 insertInList
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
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
.Lfunc_begin6:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end6:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin7:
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
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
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
.Lfunc_begin8:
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
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end8:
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
.Lfunc_begin9:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end9:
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ue45ef7u\\opt.s" # Object name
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
