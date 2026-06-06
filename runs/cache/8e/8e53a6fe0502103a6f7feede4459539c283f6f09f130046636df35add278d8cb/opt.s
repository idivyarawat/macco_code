	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"radix-sort.c"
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, 72(%rsp)
	movq	%r8, 64(%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	$-1, %rdx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, 72(%rsp)
	leaq	72(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %r9
	callq	_vsnprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rax
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	leaq	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	76(%rsp), %rdx
	callq	scanf
	xorl	%eax, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
.LBB4_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_5 Depth 2
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	cmpl	76(%rsp), %eax
	jge	.LBB4_10
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	64(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	72(%rsp), %rdx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movl	72(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	$0, 8(%rax)
	movq	start(%rip), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB4_4
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, start(%rip)
	jmp	.LBB4_8
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)
.LBB4_5:                                #   Parent Loop BB4_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	80(%rsp), %rcx
	movq	%rcx, %rax
	addq	$8, %rax
	movq	8(%rcx), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	je	.LBB4_7
# %bb.6:                                #   in Loop: Header=BB4_5 Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)
	jmp	.LBB4_5
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
.LBB4_8:                                #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_9
.LBB4_9:                                #   in Loop: Header=BB4_1 Depth=1
	movl	64(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB4_1
.LBB4_10:
	callq	radixSort
	leaq	"??_C@_0BC@OCNFJHGO@Sorted?5list?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movq	start(%rip), %rax
	movq	%rax, 80(%rsp)
# %bb.11:                               # %codeRepl
	leaq	80(%rsp), %rcx
	callq	main.extracted
# %bb.12:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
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
	.def	radixSort;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	radixSort                       # -- Begin function radixSort
	.p2align	4
radixSort:                              # @radixSort
.seh_proc radixSort
# %bb.0:
	subq	$312, %rsp                      # imm = 0x138
	.seh_stackalloc 312
	.seh_endprologue
	callq	digitsInLargest
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	movl	%eax, 140(%rsp)                 # 4-byte Spill
.LBB7_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_3 Depth 2
                                        #     Child Loop BB7_7 Depth 2
                                        #     Child Loop BB7_14 Depth 2
                                        #     Child Loop BB7_17 Depth 2
	movl	136(%rsp), %ecx                 # 4-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB7_24
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	xorl	%eax, %eax
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jmp	.LBB7_3
.LBB7_3:                                #   Parent Loop BB7_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	128(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	cmpl	$9, %eax
	jg	.LBB7_6
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=2
	movl	124(%rsp), %eax                 # 4-byte Reload
	movslq	%eax, %rcx
	movq	$0, 224(%rsp,%rcx,8)
	cltq
	movq	$0, 144(%rsp,%rax,8)
# %bb.5:                                #   in Loop: Header=BB7_3 Depth=2
	movl	124(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jmp	.LBB7_3
.LBB7_6:                                #   in Loop: Header=BB7_1 Depth=1
	movq	start(%rip), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
.LBB7_7:                                #   Parent Loop BB7_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB7_13
# %bb.8:                                #   in Loop: Header=BB7_7 Depth=2
	movl	132(%rsp), %edx                 # 4-byte Reload
	movq	104(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %ecx
	callq	digit
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	cltq
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	leaq	144(%rsp), %rcx
	movq	%rax, %rdx
	shlq	$3, %rdx
	addq	%rdx, %rcx
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	cmpq	$0, 144(%rsp,%rax,8)
	jne	.LBB7_10
# %bb.9:                                #   in Loop: Header=BB7_7 Depth=2
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB7_11
.LBB7_10:                               #   in Loop: Header=BB7_7 Depth=2
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	224(%rsp,%rax,8), %rax
	movq	%rcx, 8(%rax)
.LBB7_11:                               #   in Loop: Header=BB7_7 Depth=2
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movl	84(%rsp), %eax                  # 4-byte Reload
	cltq
	movq	%rcx, 224(%rsp,%rax,8)
# %bb.12:                               #   in Loop: Header=BB7_7 Depth=2
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB7_7
.LBB7_13:                               #   in Loop: Header=BB7_1 Depth=1
	xorl	%eax, %eax
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	jmp	.LBB7_14
.LBB7_14:                               #   Parent Loop BB7_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	80(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	cltq
	movq	144(%rsp,%rax,8), %rax
	cmpq	$0, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jne	.LBB7_16
# %bb.15:                               #   in Loop: Header=BB7_14 Depth=2
	movl	68(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	jmp	.LBB7_14
.LBB7_16:                               #   in Loop: Header=BB7_1 Depth=1
	movl	68(%rsp), %eax                  # 4-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, start(%rip)
	movl	%eax, 64(%rsp)                  # 4-byte Spill
.LBB7_17:                               #   Parent Loop BB7_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	cmpl	$8, %eax
	jg	.LBB7_22
# %bb.18:                               #   in Loop: Header=BB7_17 Depth=2
	movl	60(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cltq
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	leaq	224(%rsp), %rcx
	movq	%rax, %rdx
	shlq	$3, %rdx
	addq	%rdx, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, 224(%rsp,%rax,8)
	je	.LBB7_20
# %bb.19:                               #   in Loop: Header=BB7_17 Depth=2
	movl	60(%rsp), %eax                  # 4-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	144(%rsp,%rcx,8), %rcx
	cltq
	movq	224(%rsp,%rax,8), %rax
	movq	%rcx, 8(%rax)
	jmp	.LBB7_21
.LBB7_20:                               #   in Loop: Header=BB7_17 Depth=2
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%ecx, %rcx
	movq	224(%rsp,%rcx,8), %rcx
	movq	%rcx, (%rax)
.LBB7_21:                               #   in Loop: Header=BB7_17 Depth=2
	movl	60(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jmp	.LBB7_17
.LBB7_22:                               #   in Loop: Header=BB7_1 Depth=1
	movq	296(%rsp), %rax
	movq	$0, 8(%rax)
# %bb.23:                               #   in Loop: Header=BB7_1 Depth=1
	movl	132(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jmp	.LBB7_1
.LBB7_24:
	.seh_startepilogue
	addq	$312, %rsp                      # imm = 0x138
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digit;
	.scl	2;
	.type	32;
	.endef
	.globl	digit                           # -- Begin function digit
	.p2align	4
digit:                                  # @digit
.seh_proc digit
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movl	$1, %eax
                                        # implicit-def: $edx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB8_1
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	32(%rsp), %r8d                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	%r8d, 20(%rsp)                  # 4-byte Spill
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB8_4
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	$10, %ecx
	cltd
	idivl	%ecx
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movl	$10, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 8(%rsp)                   # 4-byte Spill
# %bb.3:                                #   in Loop: Header=BB8_1 Depth=1
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB8_1
.LBB8_4:
	movl	24(%rsp), %eax                  # 4-byte Reload
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	digitsInLargest;
	.scl	2;
	.type	32;
	.endef
	.globl	digitsInLargest                 # -- Begin function digitsInLargest
	.p2align	4
digitsInLargest:                        # @digitsInLargest
.seh_proc digitsInLargest
# %bb.0:
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	start(%rip), %rax
	xorl	%ecx, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	cmpq	$0, %rax
	je	.LBB9_5
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	cmpl	%eax, %ecx
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jle	.LBB9_4
# %bb.3:                                #   in Loop: Header=BB9_1 Depth=1
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB9_4
.LBB9_4:                                #   in Loop: Header=BB9_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movq	8(%rax), %rax
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB9_1
.LBB9_5:
	movl	32(%rsp), %eax                  # 4-byte Reload
	xorl	%ecx, %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB9_6
.LBB9_6:                                # =>This Inner Loop Header: Depth=1
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	je	.LBB9_8
# %bb.7:                                #   in Loop: Header=BB9_6 Depth=1
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	addl	$1, %ecx
	movl	$10, %r8d
	cltd
	idivl	%r8d
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB9_6
.LBB9_8:
	movl	4(%rsp), %eax                   # 4-byte Reload
	.seh_startepilogue
	addq	$48, %rsp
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rax
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	$-1, %rdx
	movq	%rax, 32(%rsp)
	callq	_vsnprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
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
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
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
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jge	.LBB11_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB11_3
.LBB11_2:
	movl	100(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB11_3
.LBB11_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
	.seh_startepilogue
	addq	$104, %rsp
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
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
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB16_1
.LBB16_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB16_3
# %bb.2:                                #   in Loop: Header=BB16_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB16_1
.LBB16_3:                               # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.bss
	.globl	start                           # @start
	.p2align	3, 0x0
start:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"
	.globl	"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@" # @"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@"
"??_C@_0CI@MMGHJIMM@Enter?5number?5of?5elements?5in?5the?5@":
	.asciz	"Enter number of elements in the list : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_0o8c8bky\\opt.s" # Object name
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
