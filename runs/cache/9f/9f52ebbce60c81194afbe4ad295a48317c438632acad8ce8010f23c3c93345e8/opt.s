	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"linear-probing.c"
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
	subq	$632, %rsp                      # imm = 0x278
	.seh_stackalloc 632
	.seh_endprologue
	movl	$0, 628(%rsp)
	movl	$0, 68(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$18, 68(%rsp)
	jg	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	68(%rsp), %rcx
	leaq	96(%rsp), %rax
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	$0, 24(%rax)
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB0_1
.LBB0_4:
	jmp	.LBB0_5
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
# %bb.6:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jl	.LBB0_10
# %bb.7:                                # %NodeBlock5
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jl	.LBB0_18
# %bb.8:                                # %NodeBlock3
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jl	.LBB0_19
# %bb.9:                                # %LeafBlock1
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	je	.LBB0_20
	jmp	.LBB0_12
.LBB0_10:                               # %NodeBlock
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jge	.LBB0_14
# %bb.11:                               # %LeafBlock
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	je	.LBB0_13
.LBB0_12:                               # %._crit_edge
                                        #   in Loop: Header=BB0_5 Depth=1
	jmp	.LBB0_21
.LBB0_13:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	72(%rsp), %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	leaq	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	72(%rsp), %rdx
	addq	$4, %rdx
	leaq	"??_C@_02DKCKIIND@?$CFs?$AA@"(%rip), %rcx
	callq	scanf
	leaq	96(%rsp), %rdx
	movq	72(%rsp), %rax
	movq	%rax, 36(%rsp)
	movq	80(%rsp), %rax
	movq	%rax, 44(%rsp)
	movq	88(%rsp), %rax
	movq	%rax, 52(%rsp)
	leaq	36(%rsp), %rcx
	callq	insert
	jmp	.LBB0_21
.LBB0_14:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	leaq	96(%rsp), %rdx
	movl	64(%rsp), %ecx
	callq	search
	movl	%eax, 68(%rsp)
	cmpl	$-1, 68(%rsp)
	jne	.LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_17
.LBB0_16:                               #   in Loop: Header=BB0_5 Depth=1
	movl	68(%rsp), %edx
	leaq	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	movslq	68(%rsp), %rax
	leaq	96(%rsp), %r8
	imulq	$28, %rax, %rax
	addq	%rax, %r8
	addq	$4, %r8
	movslq	68(%rsp), %rcx
	leaq	96(%rsp), %rax
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	(%rax), %edx
	leaq	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"(%rip), %rcx
	callq	printf
.LBB0_17:                               #   in Loop: Header=BB0_5 Depth=1
	jmp	.LBB0_21
.LBB0_18:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	leaq	96(%rsp), %rdx
	movl	64(%rsp), %ecx
	callq	del
	jmp	.LBB0_21
.LBB0_19:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	96(%rsp), %rcx
	callq	displayTable
	jmp	.LBB0_21
.LBB0_20:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$632, %rsp                      # imm = 0x278
	.seh_endepilogue
	retq
.LBB0_21:                               #   in Loop: Header=BB0_5 Depth=1
	jmp	.LBB0_5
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
.seh_proc insert
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movl	(%rcx), %eax
	movl	%eax, 40(%rsp)
	movl	40(%rsp), %ecx
	callq	hash
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	movl	%eax, 48(%rsp)
	movl	$1, 52(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$19, 52(%rsp)
	jge	.LBB3_11
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	64(%rsp), %rax
	movslq	48(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	cmpl	$0, 24(%rax)
	jne	.LBB3_4
# %bb.3:                                # %._crit_edge
	jmp	.LBB3_6
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	movq	64(%rsp), %rax
	movslq	48(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	cmpl	$1, 24(%rax)
	jne	.LBB3_7
# %bb.5:                                # %split
	jmp	.LBB3_6
.LBB3_6:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rax
	movslq	48(%rsp), %rdx
	imulq	$28, %rdx, %rdx
	addq	%rdx, %rax
	movq	(%rcx), %rdx
	movq	%rdx, (%rax)
	movq	8(%rcx), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rcx), %rcx
	movq	%rcx, 16(%rax)
	movq	64(%rsp), %rax
	movslq	48(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	$2, 24(%rax)
	leaq	"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_12
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	movq	64(%rsp), %rax
	movslq	48(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	(%rax), %eax
	cmpl	40(%rsp), %eax
	jne	.LBB3_9
# %bb.8:
	leaq	"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_12
.LBB3_9:                                #   in Loop: Header=BB3_1 Depth=1
	movl	44(%rsp), %eax
	addl	52(%rsp), %eax
	movl	$19, %ecx
	cltd
	idivl	%ecx
	movl	%edx, 48(%rsp)
# %bb.10:                               #   in Loop: Header=BB3_1 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB3_1
.LBB3_11:
	leaq	"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@"(%rip), %rcx
	callq	printf
.LBB3_12:
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
.seh_proc search
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 56(%rsp)
	movl	%ecx, 52(%rsp)
	movl	52(%rsp), %ecx
	callq	hash
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	movl	%eax, 40(%rsp)
	movl	$1, 48(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$19, 48(%rsp)
	jge	.LBB4_8
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rax
	movslq	40(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	cmpl	$0, 24(%rax)
	jne	.LBB4_4
# %bb.3:
	movl	$-1, 68(%rsp)
	jmp	.LBB4_9
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rax
	movslq	40(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	(%rax), %eax
	cmpl	52(%rsp), %eax
	jne	.LBB4_6
# %bb.5:
	movl	40(%rsp), %eax
	movl	%eax, 68(%rsp)
	jmp	.LBB4_9
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	movl	44(%rsp), %eax
	addl	48(%rsp), %eax
	movl	$19, %ecx
	cltd
	idivl	%ecx
	movl	%edx, 40(%rsp)
# %bb.7:                                #   in Loop: Header=BB4_1 Depth=1
	movl	48(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB4_1
.LBB4_8:
	movl	$-1, 68(%rsp)
.LBB4_9:
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	del;
	.scl	2;
	.type	32;
	.endef
	.globl	del                             # -- Begin function del
	.p2align	4
del:                                    # @del
.seh_proc del
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rdx, 48(%rsp)
	movl	%ecx, 44(%rsp)
	movq	48(%rsp), %rdx
	movl	44(%rsp), %ecx
	callq	search
	movl	%eax, 40(%rsp)
	cmpl	$-1, 40(%rsp)
	jne	.LBB5_2
# %bb.1:
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB5_3
.LBB5_2:
	movq	48(%rsp), %rax
	movslq	40(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	$1, 24(%rax)
.LBB5_3:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayTable;
	.scl	2;
	.type	32;
	.endef
	.globl	displayTable                    # -- Begin function displayTable
	.p2align	4
displayTable:                           # @displayTable
.seh_proc displayTable
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movl	$0, 44(%rsp)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$19, 44(%rsp)
	jge	.LBB6_10
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %edx
	leaq	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movslq	44(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	cmpl	$2, 24(%rax)
	jne	.LBB6_4
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	movq	48(%rsp), %r8
	movslq	44(%rsp), %rax
	imulq	$28, %rax, %rax
	addq	%rax, %r8
	addq	$4, %r8
	movq	48(%rsp), %rax
	movslq	44(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	movl	(%rax), %edx
	leaq	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB6_8
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	movq	48(%rsp), %rax
	movslq	44(%rsp), %rcx
	imulq	$28, %rcx, %rcx
	addq	%rcx, %rax
	cmpl	$1, 24(%rax)
	jne	.LBB6_6
# %bb.5:                                #   in Loop: Header=BB6_1 Depth=1
	leaq	"??_C@_08KDDHGFLF@Deleted?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB6_7
.LBB6_6:                                #   in Loop: Header=BB6_1 Depth=1
	leaq	"??_C@_06HMIKAKIK@Empty?6?$AA@"(%rip), %rcx
	callq	printf
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_8
.LBB6_8:                                #   in Loop: Header=BB6_1 Depth=1
	jmp	.LBB6_9
.LBB6_9:                                #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB6_1
.LBB6_10:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	hash;
	.scl	2;
	.type	32;
	.endef
	.globl	hash                            # -- Begin function hash
	.p2align	4
hash:                                   # @hash
.seh_proc hash
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movl	%ecx, 4(%rsp)
	movl	4(%rsp), %eax
	movl	$19, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	.seh_startepilogue
	popq	%rcx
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
	.section	.rdata,"dr",discard,"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@"
	.globl	"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@" # @"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@"
"??_C@_0BE@KLPGCNOE@1?4?5Insert?5a?5record?6?$AA@":
	.asciz	"1. Insert a record\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@"
	.globl	"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@" # @"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@"
"??_C@_0BE@PEOBGKOH@2?4?5Search?5a?5record?6?$AA@":
	.asciz	"2. Search a record\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@"
	.globl	"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@" # @"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@"
"??_C@_0BE@OOPPBFL@3?4?5Delete?5a?5record?6?$AA@":
	.asciz	"3. Delete a record\n"

	.section	.rdata,"dr",discard,"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@"
	.globl	"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@" # @"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@"
"??_C@_0BC@OFIKJEDN@4?4?5Display?5table?6?$AA@":
	.asciz	"4. Display table\n"

	.section	.rdata,"dr",discard,"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@"
	.globl	"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@" # @"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@"
"??_C@_08CHBPIHGK@5?4?5Exit?6?$AA@":
	.asciz	"5. Exit\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@"
	.globl	"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@" # @"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@"
"??_C@_0BD@BBMLDPHE@Enter?5your?5choice?6?$AA@":
	.asciz	"Enter your choice\n"

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"
	.globl	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" # @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"
"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@":
	.asciz	"Enter studentId  : "

	.section	.rdata,"dr",discard,"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"
	.globl	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" # @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"
"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@":
	.asciz	"Enter student name : "

	.section	.rdata,"dr",discard,"??_C@_02DKCKIIND@?$CFs?$AA@"
	.globl	"??_C@_02DKCKIIND@?$CFs?$AA@"   # @"??_C@_02DKCKIIND@?$CFs?$AA@"
"??_C@_02DKCKIIND@?$CFs?$AA@":
	.asciz	"%s"

	.section	.rdata,"dr",discard,"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"
	.globl	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" # @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"
"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@":
	.asciz	"Enter a key to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"
	.globl	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@" # @"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"
"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@":
	.asciz	"Key not found\n"

	.section	.rdata,"dr",discard,"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" # @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"
"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@":
	.asciz	"Key found at index %d\n"

	.section	.rdata,"dr",discard,"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"
	.globl	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" # @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"
"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@":
	.asciz	"%d %s"

	.section	.rdata,"dr",discard,"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@"
	.globl	"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@" # @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@"
"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@":
	.asciz	"Enter a key to be deleted\n"

	.section	.rdata,"dr",discard,"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@"
	.globl	"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@" # @"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@"
"??_C@_0BC@BJCINJEJ@Record?5inserted?6?6?$AA@":
	.asciz	"Record inserted\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@"
	.globl	"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@" # @"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@"
"??_C@_0BA@MIEJPDIK@Duplicate?5key?6?6?$AA@":
	.asciz	"Duplicate key\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@"
	.globl	"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@" # @"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@"
"??_C@_0CM@COIEGIPH@Record?5can?8t?5be?5inserted?5?3?5Table@":
	.asciz	"Record can't be inserted : Table overFlow\n\n"

	.section	.rdata,"dr",discard,"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"
	.globl	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" # @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"
"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@":
	.asciz	"[%d]  : "

	.section	.rdata,"dr",discard,"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"
	.globl	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" # @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"
"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@":
	.asciz	"Occupied : %d   %s\n"

	.section	.rdata,"dr",discard,"??_C@_08KDDHGFLF@Deleted?6?$AA@"
	.globl	"??_C@_08KDDHGFLF@Deleted?6?$AA@" # @"??_C@_08KDDHGFLF@Deleted?6?$AA@"
"??_C@_08KDDHGFLF@Deleted?6?$AA@":
	.asciz	"Deleted\n"

	.section	.rdata,"dr",discard,"??_C@_06HMIKAKIK@Empty?6?$AA@"
	.globl	"??_C@_06HMIKAKIK@Empty?6?$AA@" # @"??_C@_06HMIKAKIK@Empty?6?$AA@"
"??_C@_06HMIKAKIK@Empty?6?$AA@":
	.asciz	"Empty\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_x1oz3oza\\opt.s" # Object name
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
