	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"separate-chaining.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.seh_proc sprintf
# %bb.0:                                # %bb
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
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rdx, %r8
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
	movq	$-1, %rdx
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
# %bb.0:                                # %bb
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
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%rsp, %rax
	movq	%r9, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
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
# %bb.0:                                # %bb
	subq	$184, %rsp
	.seh_stackalloc 184
	.seh_endprologue
	movl	$0, 180(%rsp)
	movl	$0, 84(%rsp)
.LBB4_1:                                # %bb7
                                        # =>This Inner Loop Header: Depth=1
	movl	84(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cmpl	$6, %eax
	jg	.LBB4_3
# %bb.2:                                # %bb10
                                        #   in Loop: Header=BB4_1 Depth=1
	movl	48(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rcx
	movq	$0, 112(%rsp,%rcx,8)
	addl	$1, %eax
	movl	%eax, 84(%rsp)
	jmp	.LBB4_1
.LBB4_3:                                # %bb16
	jmp	.LBB4_4
.LBB4_4:                                # %bb17
                                        # =>This Inner Loop Header: Depth=1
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
	leaq	76(%rsp), %rdx
	callq	scanf
	movl	76(%rsp), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$4, %eax
	ja	.LBB4_13
# %bb.14:                               # %bb17
                                        #   in Loop: Header=BB4_4 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI4_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB4_5:                                # %bb26
                                        #   in Loop: Header=BB4_4 Depth=1
	leaq	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	88(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	88(%rsp), %rdx
	addq	$4, %rdx
	leaq	"??_C@_02DKCKIIND@?$CFs?$AA@"(%rip), %rcx
	callq	scanf
	movq	88(%rsp), %rax
	movq	%rax, 52(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 60(%rsp)
	movq	104(%rsp), %rax
	movq	%rax, 68(%rsp)
	leaq	52(%rsp), %rcx
	leaq	112(%rsp), %rdx
	callq	insert
	jmp	.LBB4_13
.LBB4_6:                                # %bb35
                                        #   in Loop: Header=BB4_4 Depth=1
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movl	80(%rsp), %ecx
	leaq	112(%rsp), %rdx
	callq	search
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)
	cmpl	$-1, %eax
	jne	.LBB4_8
# %bb.7:                                # %bb43
                                        #   in Loop: Header=BB4_4 Depth=1
	leaq	"??_C@_0P@CJEENPKO@Key?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_9
.LBB4_8:                                # %bb45
                                        #   in Loop: Header=BB4_4 Depth=1
	movl	36(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BH@NEOMOCBB@Key?5found?5in?5chain?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_9:                                # %bb48
                                        #   in Loop: Header=BB4_4 Depth=1
	jmp	.LBB4_13
.LBB4_10:                               # %bb49
                                        #   in Loop: Header=BB4_4 Depth=1
	leaq	"??_C@_0BL@NDCPOOFM@Enter?5a?5key?5to?5be?5deleted?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movl	80(%rsp), %ecx
	leaq	112(%rsp), %rdx
	callq	del
	jmp	.LBB4_13
.LBB4_11:                               # %bb54
                                        #   in Loop: Header=BB4_4 Depth=1
	leaq	112(%rsp), %rcx
	callq	displayTable
	jmp	.LBB4_13
.LBB4_12:                               # %bb56
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$184, %rsp
	.seh_endepilogue
	retq
.LBB4_13:                               # %bb57
                                        #   in Loop: Header=BB4_4 Depth=1
	jmp	.LBB4_4
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI4_0:
	.long	.LBB4_5-.LJTI4_0
	.long	.LBB4_6-.LJTI4_0
	.long	.LBB4_10-.LJTI4_0
	.long	.LBB4_11-.LJTI4_0
	.long	.LBB4_12-.LJTI4_0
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
# %bb.0:                                # %bb
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%r9, 104(%rsp)
	movq	%r8, 96(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	88(%rsp), %rax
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
	movl	%eax, 60(%rsp)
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
# %bb.0:                                # %bb
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movq	%rdx, 104(%rsp)
	movq	%rcx, 80(%rsp)
	leaq	104(%rsp), %rax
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
	movl	%eax, 76(%rsp)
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
# %bb.0:                                # %bb
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rdx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movl	(%rcx), %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movl	%ecx, 80(%rsp)
	callq	search
	cmpl	$-1, %eax
	je	.LBB7_2
# %bb.1:                                # %bb12
	leaq	"??_C@_0P@HOHHODCM@Duplicate?5key?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_3
.LBB7_2:                                # %bb14
	movl	68(%rsp), %ecx                  # 4-byte Reload
	callq	hash
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)
	movl	$32, %ecx
	callq	malloc
	movq	56(%rsp), %r8                   # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movq	%rax, %rdx
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rdx, 72(%rsp)
	movq	(%r8), %r9
	movq	%r9, (%rdx)
	movq	8(%r8), %r9
	movq	%r9, 8(%rdx)
	movq	16(%r8), %r8
	movq	%r8, 16(%rdx)
	movslq	%ecx, %rcx
	movq	(%rax,%rcx,8), %r8
	movq	%r8, 24(%rdx)
	movq	%rdx, (%rax,%rcx,8)
.LBB7_3:                                # %bb32
	.seh_startepilogue
	addq	$104, %rsp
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
# %bb.0:                                # %bb
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rdx, 104(%rsp)
	movl	%ecx, 100(%rsp)
	callq	hash
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	movl	%eax, 96(%rsp)
	cltq
	movq	(%rdx,%rax,8), %rax
	movq	%rax, 88(%rsp)
.LBB8_1:                                # %bb13
                                        # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB8_5
# %bb.2:                                # %bb16
                                        #   in Loop: Header=BB8_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	(%rax), %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB8_4
# %bb.3:                                # %bb23
	movl	44(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	addq	$4, %r8
	leaq	"??_C@_07OBBHCAAI@?$CFd?5?$CFs?5?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movl	84(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 116(%rsp)
	jmp	.LBB8_6
.LBB8_4:                                # %bb34
                                        #   in Loop: Header=BB8_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	24(%rax), %rax
	movq	%rax, 88(%rsp)
	jmp	.LBB8_1
.LBB8_5:                                # %bb38
	movl	$-1, 116(%rsp)
.LBB8_6:                                # %bb39
	movl	116(%rsp), %eax
	.seh_startepilogue
	addq	$120, %rsp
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
# %bb.0:                                # %bb
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rdx, 128(%rsp)
	movl	%ecx, 124(%rsp)
	callq	hash
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movl	%eax, 120(%rsp)
	cltq
	movq	%rax, %r8
	shlq	$3, %r8
	movq	%rdx, %rcx
	addq	%r8, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	(%rdx,%rax,8), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB9_2
# %bb.1:                                # %bb14
	movl	76(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB9_10
.LBB9_2:                                # %bb17
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, (%rax)
	jne	.LBB9_4
# %bb.3:                                # %bb28
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, 112(%rsp)
	movq	24(%rcx), %rdx
	movq	%rdx, (%rax)
	callq	free
	jmp	.LBB9_10
.LBB9_4:                                # %bb46
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 104(%rsp)
.LBB9_5:                                # %bb52
                                        # =>This Inner Loop Header: Depth=1
	movq	104(%rsp), %rax
	movq	%rax, %rcx
	addq	$24, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	24(%rax), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB9_9
# %bb.6:                                # %bb57
                                        #   in Loop: Header=BB9_5 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	76(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, (%rax)
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB9_8
# %bb.7:                                # %bb66
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 112(%rsp)
	movq	24(%rcx), %rdx
	movq	%rdx, (%rax)
	callq	free
	jmp	.LBB9_10
.LBB9_8:                                # %bb76
                                        #   in Loop: Header=BB9_5 Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 104(%rsp)
	jmp	.LBB9_5
.LBB9_9:                                # %bb80
	movl	76(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BC@HFNIMEAH@Key?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB9_10:                               # %bb83
	nop
	.seh_startepilogue
	addq	$136, %rsp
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
# %bb.0:                                # %bb
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 80(%rsp)
	movl	$0, 76(%rsp)
.LBB10_1:                               # %bb3
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB10_4 Depth 2
	movl	76(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	$7, %eax
	jge	.LBB10_8
# %bb.2:                                # %bb6
                                        #   in Loop: Header=BB10_1 Depth=1
	movl	52(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_07IFLCHBCG@?6?$FL?$CFd?$FN?5?5?$AA@"(%rip), %rcx
	callq	printf
	movl	52(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movslq	%ecx, %rcx
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB10_7
# %bb.3:                                # %bb15
                                        #   in Loop: Header=BB10_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
.LBB10_4:                               # %bb21
                                        #   Parent Loop BB10_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	64(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB10_6
# %bb.5:                                # %bb24
                                        #   in Loop: Header=BB10_4 Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %r8
	addq	$4, %r8
	movl	(%rax), %edx
	leaq	"??_C@_06LNCLGGLO@?$CFd?5?$CFs?7?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	24(%rax), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB10_4
.LBB10_6:                               # %bb37
                                        #   in Loop: Header=BB10_1 Depth=1
	jmp	.LBB10_7
.LBB10_7:                               # %bb38
                                        #   in Loop: Header=BB10_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 76(%rsp)
	jmp	.LBB10_1
.LBB10_8:                               # %bb41
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	nop
	.seh_startepilogue
	addq	$88, %rsp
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
# %bb.0:                                # %bb
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movl	%ecx, %eax
	movl	%eax, 4(%rsp)
	movl	$7, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	.seh_startepilogue
	popq	%rcx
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
# %bb.0:                                # %bb
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 80(%rsp)
	movq	%r9, 72(%rsp)
	movq	%r8, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	movq	$-1, %rdx
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$88, %rsp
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
# %bb.0:                                # %bb
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	callq	__local_stdio_printf_options
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %r8                   # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	movq	80(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	cmpl	$0, %eax
	jge	.LBB13_2
# %bb.1:                                # %bb21
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB13_3
.LBB13_2:                               # %bb22
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB13_3
.LBB13_3:                               # %bb24
	movl	52(%rsp), %eax                  # 4-byte Reload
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
# %bb.0:                                # %bb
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
# %bb.0:                                # %bb
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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
# %bb.0:                                # %bb
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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
# %bb.0:                                # %bb
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_8_efj61h\\opt.s" # Object name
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
