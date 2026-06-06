	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"separate-chaining.c"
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
	subq	$168, %rsp
	.seh_stackalloc 168
	.seh_endprologue
	movl	$0, 164(%rsp)
	.pseudoprobe	15822663052811949562 1 0 0 main
	movl	$0, 68(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %eax
	.pseudoprobe	15822663052811949562 2 0 0 main
	cmpl	$6, %eax
	jg	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	68(%rsp), %rax
	.pseudoprobe	15822663052811949562 3 0 0 main
	movq	$0, 96(%rsp,%rax,8)
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	68(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	.pseudoprobe	15822663052811949562 4 0 0 main
	jmp	.LBB0_1
.LBB0_4:
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07LBHMJPBA@5?4Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %eax
	.pseudoprobe	15822663052811949562 6 0 0 main
	movl	%eax, 32(%rsp)                  # 4-byte Spill
# %bb.6:                                # %NodeBlock7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 14 0 0 main
	cmpl	$3, %eax
	jl	.LBB0_10
# %bb.7:                                # %NodeBlock5
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 15 0 0 main
	cmpl	$4, %eax
	jl	.LBB0_18
# %bb.8:                                # %NodeBlock3
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 16 0 0 main
	cmpl	$5, %eax
	jl	.LBB0_19
# %bb.9:                                # %LeafBlock1
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 17 0 0 main
	cmpl	$5, %eax
	je	.LBB0_20
	jmp	.LBB0_12
.LBB0_10:                               # %NodeBlock
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 18 0 0 main
	cmpl	$2, %eax
	jge	.LBB0_14
# %bb.11:                               # %LeafBlock
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 19 0 0 main
	cmpl	$1, %eax
	je	.LBB0_13
.LBB0_12:                               # %._crit_edge
                                        #   in Loop: Header=BB0_5 Depth=1
	.pseudoprobe	15822663052811949562 20 0 0 main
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
	.pseudoprobe	15822663052811949562 21 0 0 main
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
	movl	68(%rsp), %eax
	.pseudoprobe	15822663052811949562 27 0 0 main
	cmpl	$-1, %eax
	jne	.LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	15822663052811949562 31 0 0 main
	jmp	.LBB0_17
.LBB0_16:                               #   in Loop: Header=BB0_5 Depth=1
	movl	68(%rsp), %edx
	leaq	"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 33 0 0 main
	callq	printf
.LBB0_17:                               #   in Loop: Header=BB0_5 Depth=1
	.pseudoprobe	15822663052811949562 35 0 0 main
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
	.pseudoprobe	15822663052811949562 36 0 0 main
	jmp	.LBB0_21
.LBB0_19:                               #   in Loop: Header=BB0_5 Depth=1
	leaq	96(%rsp), %rcx
	callq	displayTable
	.pseudoprobe	15822663052811949562 40 0 0 main
	jmp	.LBB0_21
.LBB0_20:
	.pseudoprobe	15822663052811949562 42 0 0 main
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$168, %rsp
	.seh_endepilogue
	retq
.LBB0_21:                               #   in Loop: Header=BB0_5 Depth=1
	.pseudoprobe	15822663052811949562 43 0 0 main
	jmp	.LBB0_5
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
.Lfunc_begin3:
.seh_proc insert
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rdx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movl	(%rcx), %eax
	movl	%eax, 48(%rsp)
	movq	64(%rsp), %rdx
	movl	48(%rsp), %ecx
	callq	search
	.pseudoprobe	12560582229834588128 1 0 0 insert
	cmpl	$-1, %eax
	je	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	12560582229834588128 3 0 0 insert
	jmp	.LBB3_3
.LBB3_2:
	movl	48(%rsp), %ecx
	callq	hash
	movl	%eax, 52(%rsp)
	movl	$32, %ecx
	callq	malloc
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	movq	(%rcx), %rdx
	movq	%rdx, (%rax)
	movq	8(%rcx), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rcx), %rcx
	movq	%rcx, 16(%rax)
	movq	64(%rsp), %rax
	movslq	52(%rsp), %rcx
	movq	(%rax,%rcx,8), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 24(%rax)
	movq	40(%rsp), %rdx
	movq	64(%rsp), %rax
	movslq	52(%rsp), %rcx
	.pseudoprobe	12560582229834588128 5 0 0 insert
	movq	%rdx, (%rax,%rcx,8)
.LBB3_3:
	.pseudoprobe	12560582229834588128 8 0 0 insert
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
	.seh_endproc
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
	.p2align	4
search:                                 # @search
.Lfunc_begin4:
.seh_proc search
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 56(%rsp)
	movl	%ecx, 52(%rsp)
	movl	52(%rsp), %ecx
	callq	hash
	movl	%eax, 48(%rsp)
	movq	56(%rsp), %rax
	movslq	48(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	5450256735350794502 1 0 0 search
	movq	%rax, 40(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx
	.pseudoprobe	5450256735350794502 3 0 0 search
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB4_7
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %ecx
	movl	52(%rsp), %edx
	.pseudoprobe	5450256735350794502 4 0 0 search
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB4_7
	jmp	.LBB4_4
.LBB4_3:
	movq	40(%rsp), %r8
	addq	$4, %r8
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	callq	printf
	movl	48(%rsp), %eax
	movl	%eax, 68(%rsp)
	.pseudoprobe	5450256735350794502 5 0 0 search
	jmp	.LBB4_6
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movq	40(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	5450256735350794502 7 0 0 search
	jmp	.LBB4_1
.LBB4_5:
	.pseudoprobe	5450256735350794502 8 0 0 search
	movl	$-1, 68(%rsp)
.LBB4_6:
	movl	68(%rsp), %eax
	.pseudoprobe	5450256735350794502 9 0 0 search
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB4_7:                                # %loop.exit.guard
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_5
	jmp	.LBB4_3
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	del;
	.scl	2;
	.type	32;
	.endef
	.globl	del                             # -- Begin function del
	.p2align	4
del:                                    # @del
.Lfunc_begin5:
.seh_proc del
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rdx, 64(%rsp)
	movl	%ecx, 60(%rsp)
	movl	60(%rsp), %ecx
	callq	hash
	movl	%eax, 56(%rsp)
	movq	64(%rsp), %rax
	movslq	56(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	16210859787586550994 1 0 0 del
	cmpq	$0, %rax
	jne	.LBB5_2
# %bb.1:
	movl	60(%rsp), %edx
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	16210859787586550994 3 0 0 del
	jmp	.LBB5_10
.LBB5_2:
	movq	64(%rsp), %rax
	movslq	56(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	movl	(%rax), %eax
	movl	60(%rsp), %ecx
	.pseudoprobe	16210859787586550994 5 0 0 del
	cmpl	%ecx, %eax
	jne	.LBB5_4
# %bb.3:
	movq	64(%rsp), %rax
	movslq	56(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 48(%rsp)
	movq	64(%rsp), %rax
	movslq	56(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	movq	24(%rax), %rdx
	movq	64(%rsp), %rax
	movslq	56(%rsp), %rcx
	movq	%rdx, (%rax,%rcx,8)
	movq	48(%rsp), %rcx
	callq	free
	.pseudoprobe	16210859787586550994 6 0 0 del
	jmp	.LBB5_10
.LBB5_4:
	movq	64(%rsp), %rax
	movslq	56(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	16210859787586550994 8 0 0 del
	movq	%rax, 40(%rsp)
.LBB5_5:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movq	24(%rax), %rcx
	.pseudoprobe	16210859787586550994 9 0 0 del
	movb	$1, %al
	cmpq	$0, %rcx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB5_11
# %bb.6:                                #   in Loop: Header=BB5_5 Depth=1
	movq	40(%rsp), %rax
	movq	24(%rax), %rax
	movl	(%rax), %ecx
	movl	60(%rsp), %edx
	.pseudoprobe	16210859787586550994 10 0 0 del
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpl	%edx, %ecx
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB5_11
	jmp	.LBB5_8
.LBB5_7:
	movq	40(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rax
	movq	24(%rax), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 24(%rax)
	movq	48(%rsp), %rcx
	callq	free
	.pseudoprobe	16210859787586550994 11 0 0 del
	jmp	.LBB5_10
.LBB5_8:                                #   in Loop: Header=BB5_5 Depth=1
	movq	40(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	16210859787586550994 13 0 0 del
	jmp	.LBB5_5
.LBB5_9:
	movl	60(%rsp), %edx
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	.pseudoprobe	16210859787586550994 14 0 0 del
	callq	printf
.LBB5_10:
	.pseudoprobe	16210859787586550994 16 0 0 del
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB5_11:                               # %loop.exit.guard
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_9
	jmp	.LBB5_7
.Lfunc_end5:
	.seh_endproc
                                        # -- End function
	.def	displayTable;
	.scl	2;
	.type	32;
	.endef
	.globl	displayTable                    # -- Begin function displayTable
	.p2align	4
displayTable:                           # @displayTable
.Lfunc_begin6:
.seh_proc displayTable
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	.pseudoprobe	1727066739086522783 1 0 0 displayTable
	movl	$0, 44(%rsp)
.LBB6_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_5 Depth 2
	movl	44(%rsp), %eax
	.pseudoprobe	1727066739086522783 2 0 0 displayTable
	cmpl	$7, %eax
	jge	.LBB6_10
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %edx
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movslq	44(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	1727066739086522783 3 0 0 displayTable
	cmpq	$0, %rax
	jne	.LBB6_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB6_1 Depth=1
	.pseudoprobe	1727066739086522783 5 0 0 displayTable
	jmp	.LBB6_8
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	movq	48(%rsp), %rax
	movslq	44(%rsp), %rcx
	movq	(%rax,%rcx,8), %rax
	.pseudoprobe	1727066739086522783 6 0 0 displayTable
	movq	%rax, 32(%rsp)
.LBB6_5:                                #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rax
	.pseudoprobe	1727066739086522783 7 0 0 displayTable
	cmpq	$0, %rax
	je	.LBB6_7
# %bb.6:                                #   in Loop: Header=BB6_5 Depth=2
	movq	32(%rsp), %r8
	addq	$4, %r8
	movq	32(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 32(%rsp)
	.pseudoprobe	1727066739086522783 8 0 0 displayTable
	jmp	.LBB6_5
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
.LBB6_8:                                #   in Loop: Header=BB6_1 Depth=1
# %bb.9:                                #   in Loop: Header=BB6_1 Depth=1
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	.pseudoprobe	1727066739086522783 12 0 0 displayTable
	jmp	.LBB6_1
.LBB6_10:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	1727066739086522783 13 0 0 displayTable
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
	.seh_endproc
                                        # -- End function
	.def	hash;
	.scl	2;
	.type	32;
	.endef
	.globl	hash                            # -- Begin function hash
	.p2align	4
hash:                                   # @hash
.Lfunc_begin7:
.seh_proc hash
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movl	%ecx, 4(%rsp)
	movl	4(%rsp), %eax
	movl	$7, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	.pseudoprobe	5675543174240272392 1 0 0 hash
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
.Lfunc_end7:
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
.Lfunc_begin8:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end8:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin9:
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
.Lfunc_end9:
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
.Lfunc_begin10:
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
.Lfunc_end10:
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
.Lfunc_begin11:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end11:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@"
	.globl	"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@" # @"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@"
"??_C@_0BD@KIIGAACD@1?4Insert?5a?5record?6?$AA@":
	.asciz	"1.Insert a record\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@"
	.globl	"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@" # @"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@"
"??_C@_0BD@PLGOIMED@2?4Search?5a?5record?6?$AA@":
	.asciz	"2.Search a record\n"

	.section	.rdata,"dr",discard,"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@"
	.globl	"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@" # @"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@"
"??_C@_0BD@LDOFKMOB@3?4Delete?5a?5record?6?$AA@":
	.asciz	"3.Delete a record\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@"
	.globl	"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@" # @"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@"
"??_C@_0BB@DGMMCJGM@4?4Display?5table?6?$AA@":
	.asciz	"4.Display table\n"

	.section	.rdata,"dr",discard,"??_C@_07LBHMJPBA@5?4Exit?6?$AA@"
	.globl	"??_C@_07LBHMJPBA@5?4Exit?6?$AA@" # @"??_C@_07LBHMJPBA@5?4Exit?6?$AA@"
"??_C@_07LBHMJPBA@5?4Exit?6?$AA@":
	.asciz	"5.Exit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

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

	.section	.rdata,"dr",discard,"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@" # @"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"
"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@":
	.asciz	"Key found in chain %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@"
	.globl	"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@" # @"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@"
"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@":
	.asciz	"Enter a key to be deleted\n"

	.section	.rdata,"dr",discard,"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@"
	.globl	"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@" # @"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@"
"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@":
	.asciz	"Duplicate key\n"

	.section	.rdata,"dr",discard,"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"
	.globl	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@" # @"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"
"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@":
	.asciz	"%d %s \n"

	.section	.rdata,"dr",discard,"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"
	.globl	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@" # @"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"
"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@":
	.asciz	"\n[%d]  "

	.section	.rdata,"dr",discard,"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"
	.globl	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@" # @"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"
"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@":
	.asciz	"%d %s\t"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@" # @"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"
"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@":
	.asciz	"Key %d not found\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_iig0ubsy\\opt.s" # Object name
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
