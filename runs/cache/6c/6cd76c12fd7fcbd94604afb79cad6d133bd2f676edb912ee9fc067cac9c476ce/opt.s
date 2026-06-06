	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-iterative.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.seh_proc sprintf
# %bb.0:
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
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	%rax, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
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
# %bb.0:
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
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, %rax
	movq	%rax, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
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
# %bb.0:
	subq	$488, %rsp                      # imm = 0x1E8
	.seh_stackalloc 488
	.seh_endprologue
	movl	$0, 484(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	72(%rsp), %rdx
	callq	scanf
	movl	$0, 76(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	76(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 60(%rsp)
	movl	72(%rsp), %ecx
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	movl	%ecx, 64(%rsp)
	movl	%ecx, 56(%rsp)
	cmpl	%ecx, %eax
	jge	.LBB4_4
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movl	48(%rsp), %eax                  # 4-byte Reload
	cltq
	leaq	80(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 76(%rsp)
	jmp	.LBB4_1
.LBB4_4:
	movl	52(%rsp), %edx                  # 4-byte Reload
	leaq	80(%rsp), %rcx
	callq	mergeSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$0, 76(%rsp)
.LBB4_5:                                # =>This Inner Loop Header: Depth=1
	movl	76(%rsp), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)
	cmpl	72(%rsp), %eax
	jge	.LBB4_8
# %bb.6:                                #   in Loop: Header=BB4_5 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	cltq
	movl	80(%rsp,%rax,4), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
# %bb.7:                                #   in Loop: Header=BB4_5 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 76(%rsp)
	jmp	.LBB4_5
.LBB4_8:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$488, %rsp                      # imm = 0x1E8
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
# %bb.0:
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
	.def	mergeSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	mergeSort                       # -- Begin function mergeSort
	.p2align	4
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	subq	$488, %rsp                      # imm = 0x1E8
	.seh_stackalloc 488
	.seh_endprologue
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 484(%rsp)
	movq	%rcx, 472(%rsp)
	movl	$1, 60(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	60(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)
	movl	%ecx, 56(%rsp)
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jg	.LBB7_3
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movl	32(%rsp), %r8d                  # 4-byte Reload
	movl	36(%rsp), %r9d                  # 4-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	64(%rsp), %rdx
	callq	sortPass
	movl	32(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	movl	%eax, 60(%rsp)
	jmp	.LBB7_1
.LBB7_3:
	.seh_startepilogue
	addq	$488, %rsp                      # imm = 0x1E8
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortPass;
	.scl	2;
	.type	32;
	.endef
	.globl	sortPass                        # -- Begin function sortPass
	.p2align	4
sortPass:                               # @sortPass
.seh_proc sortPass
# %bb.0:
	subq	$216, %rsp
	.seh_stackalloc 216
	.seh_endprologue
	movl	%r9d, 80(%rsp)                  # 4-byte Spill
	movl	%r8d, 84(%rsp)                  # 4-byte Spill
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movl	%r9d, 212(%rsp)
	movl	%r8d, 208(%rsp)
	movq	%rdx, 200(%rsp)
	movq	%rcx, 192(%rsp)
	movl	$0, 184(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	84(%rsp), %r8d                  # 4-byte Reload
	movl	184(%rsp), %edx
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movl	%edx, 132(%rsp)
	movl	%edx, %eax
	addl	%r8d, %eax
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	%eax, 136(%rsp)
	subl	$1, %ecx
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movl	%edx, 104(%rsp)
	cmpl	%ecx, %eax
	jg	.LBB8_6
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	72(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	subl	$1, %r8d
	movl	%r8d, 64(%rsp)                  # 4-byte Spill
	movl	%r8d, 180(%rsp)
	movl	%eax, 176(%rsp)
	addl	%edx, %eax
	subl	$1, %eax
	movl	%eax, 172(%rsp)
	movl	%ecx, 140(%rsp)
	cmpl	%ecx, %eax
	jge	.LBB8_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_5
.LBB8_4:                                #   in Loop: Header=BB8_1 Depth=1
	movl	76(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 172(%rsp)
.LBB8_5:                                #   in Loop: Header=BB8_1 Depth=1
	movl	72(%rsp), %r10d                 # 4-byte Reload
	movl	64(%rsp), %r9d                  # 4-byte Reload
	movl	68(%rsp), %r8d                  # 4-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movl	172(%rsp), %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movl	%r10d, 32(%rsp)
	movl	%eax, 40(%rsp)
	callq	merge
	movl	60(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 184(%rsp)
	jmp	.LBB8_1
.LBB8_6:
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 188(%rsp)
.LBB8_7:                                # =>This Inner Loop Header: Depth=1
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	80(%rsp), %edx                  # 4-byte Reload
	movq	88(%rsp), %r8                   # 8-byte Reload
	movq	96(%rsp), %r9                   # 8-byte Reload
	movl	188(%rsp), %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	movl	%eax, 144(%rsp)
	movl	%edx, 148(%rsp)
	movq	%r8, 152(%rsp)
	movq	%r9, 160(%rsp)
	movq	%r9, 120(%rsp)
	movq	%r8, 112(%rsp)
	movl	%edx, 108(%rsp)
	cmpl	%ecx, %eax
	jg	.LBB8_10
# %bb.8:                                #   in Loop: Header=BB8_7 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movl	(%rdx,%rcx,4), %edx
	movl	%edx, (%rax,%rcx,4)
# %bb.9:                                #   in Loop: Header=BB8_7 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 188(%rsp)
	jmp	.LBB8_7
.LBB8_10:
	movl	80(%rsp), %r8d                  # 4-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	callq	copy
	nop
	.seh_startepilogue
	addq	$216, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	merge;
	.scl	2;
	.type	32;
	.endef
	.globl	merge                           # -- Begin function merge
	.p2align	4
merge:                                  # @merge
.seh_proc merge
# %bb.0:
	subq	$192, %rsp
	.seh_stackalloc 192
	.seh_endprologue
	movl	%r9d, 52(%rsp)                  # 4-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movl	240(%rsp), %eax
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	232(%rsp), %eax
	movl	%r9d, 188(%rsp)
	movl	%r8d, 184(%rsp)
	movq	%rdx, 176(%rsp)
	movq	%rcx, 168(%rsp)
	movl	%r8d, 164(%rsp)
	movl	%eax, 160(%rsp)
	movl	%r8d, 156(%rsp)
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	164(%rsp), %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB9_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB9_1 Depth=1
	movb	$0, 79(%rsp)
	jmp	.LBB9_4
.LBB9_3:                                #   in Loop: Header=BB9_1 Depth=1
	movl	72(%rsp), %eax                  # 4-byte Reload
	cmpl	%eax, 160(%rsp)
	setle	%al
	movb	%al, %cl
	andb	$1, %cl
	movb	%cl, 91(%rsp)
	andb	$1, %al
	movb	%al, 79(%rsp)
.LBB9_4:                                #   in Loop: Header=BB9_1 Depth=1
	testb	$1, 79(%rsp)
	jne	.LBB9_5
	jmp	.LBB9_9
.LBB9_5:                                #   in Loop: Header=BB9_1 Depth=1
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 92(%rsp)
	cltq
	movq	%rax, %r9
	shlq	$2, %r9
	movq	%rcx, %r8
	addq	%r9, %r8
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	movq	%r8, 96(%rsp)
	movl	(%rcx,%rax,4), %eax
	movl	160(%rsp), %r8d
	movl	%r8d, 20(%rsp)                  # 4-byte Spill
	movl	%r8d, 108(%rsp)
	movslq	%r8d, %r8
	movq	%r8, %r10
	shlq	$2, %r10
	movq	%rcx, %r9
	addq	%r10, %r9
	movq	%r9, 24(%rsp)                   # 8-byte Spill
	movq	%r9, 112(%rsp)
	movl	(%rcx,%r8,4), %ecx
	movq	%rdx, 120(%rsp)
	movl	156(%rsp), %edx
	movl	%edx, %r8d
	addl	$1, %r8d
	movl	%r8d, 36(%rsp)                  # 4-byte Spill
	movl	%r8d, 132(%rsp)
	movslq	%edx, %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rdx, 136(%rsp)
	cmpl	%ecx, %eax
	jg	.LBB9_7
# %bb.6:                                #   in Loop: Header=BB9_1 Depth=1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 164(%rsp)
	movq	%rax, 80(%rsp)
	jmp	.LBB9_8
.LBB9_7:                                #   in Loop: Header=BB9_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 160(%rsp)
	movq	%rax, 80(%rsp)
.LBB9_8:                                #   in Loop: Header=BB9_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %r8d                  # 4-byte Reload
	movq	80(%rsp), %rdx
	movl	(%rdx), %edx
	movl	%r8d, 156(%rsp)
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB9_1
.LBB9_9:
	jmp	.LBB9_10
.LBB9_10:                               # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	164(%rsp), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	%eax, 148(%rsp)
	cmpl	%ecx, %eax
	jg	.LBB9_12
# %bb.11:                               #   in Loop: Header=BB9_10 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movl	%edx, %r8d
	addl	$1, %r8d
	movl	%r8d, 164(%rsp)
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %edx
	movl	156(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 156(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB9_10
.LBB9_12:
	jmp	.LBB9_13
.LBB9_13:                               # =>This Inner Loop Header: Depth=1
	movl	72(%rsp), %ecx                  # 4-byte Reload
	movl	160(%rsp), %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%eax, 152(%rsp)
	cmpl	%ecx, %eax
	jg	.LBB9_15
# %bb.14:                               #   in Loop: Header=BB9_13 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movl	(%rsp), %edx                    # 4-byte Reload
	movl	%edx, %r8d
	addl	$1, %r8d
	movl	%r8d, 160(%rsp)
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %edx
	movl	156(%rsp), %ecx
	movl	%ecx, %r8d
	addl	$1, %r8d
	movl	%r8d, 156(%rsp)
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB9_13
.LBB9_15:
	.seh_startepilogue
	addq	$192, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	copy;
	.scl	2;
	.type	32;
	.endef
	.globl	copy                            # -- Begin function copy
	.p2align	4
copy:                                   # @copy
.seh_proc copy
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%r8d, 4(%rsp)                   # 4-byte Spill
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movl	%r8d, 52(%rsp)
	movq	%rdx, 40(%rsp)
	movq	%rcx, 32(%rsp)
	movl	$0, 28(%rsp)
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	28(%rsp), %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%eax, 24(%rsp)
	cmpl	%ecx, %eax
	jge	.LBB10_4
# %bb.2:                                #   in Loop: Header=BB10_1 Depth=1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
	movslq	%ecx, %rcx
	movl	(%rdx,%rcx,4), %edx
	movl	%edx, (%rax,%rcx,4)
# %bb.3:                                #   in Loop: Header=BB10_1 Depth=1
	movl	(%rsp), %eax                    # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 28(%rsp)
	jmp	.LBB10_1
.LBB10_4:
	.seh_startepilogue
	addq	$56, %rsp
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
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, %rax
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	%rax, 64(%rsp)
	movq	%r9, 56(%rsp)
	movq	%r8, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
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
# %bb.0:
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	callq	__local_stdio_printf_options
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	orq	$1, %rcx
	movq	%r10, 32(%rsp)
	movq	%rax, 40(%rsp)
	callq	__stdio_common_vsprintf
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 96(%rsp)
	movl	%eax, 100(%rsp)
	cmpl	$0, %eax
	jge	.LBB12_2
# %bb.1:
	movl	$-1, 92(%rsp)
	jmp	.LBB12_3
.LBB12_2:
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 92(%rsp)
.LBB12_3:
	movl	92(%rsp), %eax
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_q6vxwl6f\\opt.s" # Object name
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
