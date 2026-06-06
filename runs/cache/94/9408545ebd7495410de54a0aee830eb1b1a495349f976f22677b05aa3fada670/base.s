	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sorting-records.c"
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
	movq	64(%rsp), %rdx
	movq	56(%rsp), %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
	movl	52(%rsp), %eax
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
	movq	%r8, 64(%rsp)
	movq	%rdx, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rcx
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
	movq	64(%rsp), %r8
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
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
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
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
	subq	$296, %rsp                      # imm = 0x128
	.seh_stackalloc 296
	.seh_endprologue
	movl	$0, 292(%rsp)
	leaq	64(%rsp), %rcx
	leaq	.L__const.main.stu(%rip), %rdx
	movl	$216, %r8d
	callq	memcpy
	movl	$6, 56(%rsp)
.LBB4_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_8 Depth 2
	leaq	"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	52(%rsp), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$3, %eax
	ja	.LBB4_6
# %bb.12:                               #   in Loop: Header=BB4_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI4_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB4_2:                                #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortName
	jmp	.LBB4_7
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortDob
	jmp	.LBB4_7
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortGrade
	jmp	.LBB4_7
.LBB4_5:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$296, %rsp                      # imm = 0x128
	.seh_endepilogue
	retq
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	movl	$0, 60(%rsp)
.LBB4_8:                                #   Parent Loop BB4_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %eax
	cmpl	56(%rsp), %eax
	jge	.LBB4_11
# %bb.9:                                #   in Loop: Header=BB4_8 Depth=2
	movslq	60(%rsp), %rax
	leaq	64(%rsp), %rdx
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"(%rip), %rcx
	callq	printf
	movslq	60(%rsp), %rcx
	leaq	64(%rsp), %rax
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	28(%rax), %r9d
	movslq	60(%rsp), %rcx
	leaq	64(%rsp), %rax
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	24(%rax), %r8d
	movslq	60(%rsp), %rcx
	leaq	64(%rsp), %rax
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	20(%rax), %edx
	leaq	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"(%rip), %rcx
	callq	printf
	movslq	60(%rsp), %rcx
	leaq	64(%rsp), %rax
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	32(%rax), %edx
	leaq	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
# %bb.10:                               #   in Loop: Header=BB4_8 Depth=2
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB4_8
.LBB4_11:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_1
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI4_0:
	.long	.LBB4_2-.LJTI4_0
	.long	.LBB4_3-.LJTI4_0
	.long	.LBB4_4-.LJTI4_0
	.long	.LBB4_5-.LJTI4_0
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
	.def	sortName;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	sortName                        # -- Begin function sortName
	.p2align	4
sortName:                               # @sortName
.seh_proc sortName
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 100(%rsp)
	movq	%rcx, 88(%rsp)
	movl	100(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 48(%rsp)
.LBB7_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_3 Depth 2
	cmpl	$0, 48(%rsp)
	jl	.LBB7_12
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movl	$0, 40(%rsp)
	movl	$0, 44(%rsp)
.LBB7_3:                                #   Parent Loop BB7_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	44(%rsp), %eax
	cmpl	48(%rsp), %eax
	jg	.LBB7_8
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=2
	movq	88(%rsp), %rdx
	movl	44(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movq	88(%rsp), %rcx
	movslq	44(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	callq	strcmp
	cmpl	$0, %eax
	jle	.LBB7_6
# %bb.5:                                #   in Loop: Header=BB7_3 Depth=2
	movq	88(%rsp), %rdx
	movslq	44(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	52(%rsp), %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	88(%rsp), %rcx
	movslq	44(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	movq	88(%rsp), %rdx
	movl	44(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	88(%rsp), %rcx
	movl	44(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	leaq	52(%rsp), %rdx
	movl	$36, %r8d
	callq	memcpy
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
.LBB7_6:                                #   in Loop: Header=BB7_3 Depth=2
	jmp	.LBB7_7
.LBB7_7:                                #   in Loop: Header=BB7_3 Depth=2
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB7_3
.LBB7_8:                                #   in Loop: Header=BB7_1 Depth=1
	cmpl	$0, 40(%rsp)
	jne	.LBB7_10
# %bb.9:
	jmp	.LBB7_12
.LBB7_10:                               #   in Loop: Header=BB7_1 Depth=1
	jmp	.LBB7_11
.LBB7_11:                               #   in Loop: Header=BB7_1 Depth=1
	movl	48(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB7_1
.LBB7_12:
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortDob;
	.scl	2;
	.type	32;
	.endef
	.globl	sortDob                         # -- Begin function sortDob
	.p2align	4
sortDob:                                # @sortDob
.seh_proc sortDob
# %bb.0:
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 116(%rsp)
	movq	%rcx, 104(%rsp)
	movl	116(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 64(%rsp)
.LBB8_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_3 Depth 2
	cmpl	$0, 64(%rsp)
	jl	.LBB8_12
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	movl	$0, 56(%rsp)
	movl	$0, 60(%rsp)
.LBB8_3:                                #   Parent Loop BB8_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %eax
	cmpl	64(%rsp), %eax
	jg	.LBB8_8
# %bb.4:                                #   in Loop: Header=BB8_3 Depth=2
	movq	104(%rsp), %rax
	movl	60(%rsp), %ecx
	addl	$1, %ecx
	movslq	%ecx, %rcx
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movq	104(%rsp), %rcx
	movslq	60(%rsp), %rdx
	imulq	$36, %rdx, %rdx
	addq	%rdx, %rcx
	movq	20(%rcx), %rdx
	movq	%rdx, 44(%rsp)
	movl	28(%rcx), %ecx
	movl	%ecx, 52(%rsp)
	movq	20(%rax), %rcx
	movq	%rcx, 32(%rsp)
	movl	28(%rax), %eax
	movl	%eax, 40(%rsp)
	leaq	44(%rsp), %rcx
	leaq	32(%rsp), %rdx
	callq	dateCmp
	cmpl	$0, %eax
	jle	.LBB8_6
# %bb.5:                                #   in Loop: Header=BB8_3 Depth=2
	movq	104(%rsp), %rdx
	movslq	60(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	68(%rsp), %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	104(%rsp), %rcx
	movslq	60(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	movq	104(%rsp), %rdx
	movl	60(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	104(%rsp), %rcx
	movl	60(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	leaq	68(%rsp), %rdx
	movl	$36, %r8d
	callq	memcpy
	movl	56(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 56(%rsp)
.LBB8_6:                                #   in Loop: Header=BB8_3 Depth=2
	jmp	.LBB8_7
.LBB8_7:                                #   in Loop: Header=BB8_3 Depth=2
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB8_3
.LBB8_8:                                #   in Loop: Header=BB8_1 Depth=1
	cmpl	$0, 56(%rsp)
	jne	.LBB8_10
# %bb.9:
	jmp	.LBB8_12
.LBB8_10:                               #   in Loop: Header=BB8_1 Depth=1
	jmp	.LBB8_11
.LBB8_11:                               #   in Loop: Header=BB8_1 Depth=1
	movl	64(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 64(%rsp)
	jmp	.LBB8_1
.LBB8_12:
	.seh_startepilogue
	addq	$120, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sortGrade;
	.scl	2;
	.type	32;
	.endef
	.globl	sortGrade                       # -- Begin function sortGrade
	.p2align	4
sortGrade:                              # @sortGrade
.seh_proc sortGrade
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 100(%rsp)
	movq	%rcx, 88(%rsp)
	movl	100(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 48(%rsp)
.LBB9_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB9_3 Depth 2
	cmpl	$0, 48(%rsp)
	jl	.LBB9_12
# %bb.2:                                #   in Loop: Header=BB9_1 Depth=1
	movl	$0, 40(%rsp)
	movl	$0, 44(%rsp)
.LBB9_3:                                #   Parent Loop BB9_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	44(%rsp), %eax
	cmpl	48(%rsp), %eax
	jg	.LBB9_8
# %bb.4:                                #   in Loop: Header=BB9_3 Depth=2
	movq	88(%rsp), %rax
	movslq	44(%rsp), %rcx
	imulq	$36, %rcx, %rcx
	addq	%rcx, %rax
	movl	32(%rax), %eax
	movq	88(%rsp), %rcx
	movl	44(%rsp), %edx
	addl	$1, %edx
	movslq	%edx, %rdx
	imulq	$36, %rdx, %rdx
	addq	%rdx, %rcx
	cmpl	32(%rcx), %eax
	jle	.LBB9_6
# %bb.5:                                #   in Loop: Header=BB9_3 Depth=2
	movq	88(%rsp), %rdx
	movslq	44(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	52(%rsp), %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	88(%rsp), %rcx
	movslq	44(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	movq	88(%rsp), %rdx
	movl	44(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	88(%rsp), %rcx
	movl	44(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	leaq	52(%rsp), %rdx
	movl	$36, %r8d
	callq	memcpy
	movl	40(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 40(%rsp)
.LBB9_6:                                #   in Loop: Header=BB9_3 Depth=2
	jmp	.LBB9_7
.LBB9_7:                                #   in Loop: Header=BB9_3 Depth=2
	movl	44(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 44(%rsp)
	jmp	.LBB9_3
.LBB9_8:                                #   in Loop: Header=BB9_1 Depth=1
	cmpl	$0, 40(%rsp)
	jne	.LBB9_10
# %bb.9:
	jmp	.LBB9_12
.LBB9_10:                               #   in Loop: Header=BB9_1 Depth=1
	jmp	.LBB9_11
.LBB9_11:                               #   in Loop: Header=BB9_1 Depth=1
	movl	48(%rsp), %eax
	addl	$-1, %eax
	movl	%eax, 48(%rsp)
	jmp	.LBB9_1
.LBB9_12:
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	dateCmp;
	.scl	2;
	.type	32;
	.endef
	.globl	dateCmp                         # -- Begin function dateCmp
	.p2align	4
dateCmp:                                # @dateCmp
.seh_proc dateCmp
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rdx, 24(%rsp)
	movq	%rcx, 16(%rsp)
	movl	8(%rcx), %eax
	cmpl	8(%rdx), %eax
	jge	.LBB10_2
# %bb.1:
	movl	$1, 36(%rsp)
	jmp	.LBB10_13
.LBB10_2:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	8(%rax), %eax
	cmpl	8(%rcx), %eax
	jle	.LBB10_4
# %bb.3:
	movl	$-1, 36(%rsp)
	jmp	.LBB10_13
.LBB10_4:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	4(%rax), %eax
	cmpl	4(%rcx), %eax
	jge	.LBB10_6
# %bb.5:
	movl	$1, 36(%rsp)
	jmp	.LBB10_13
.LBB10_6:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	4(%rax), %eax
	cmpl	4(%rcx), %eax
	jle	.LBB10_8
# %bb.7:
	movl	$-1, 36(%rsp)
	jmp	.LBB10_13
.LBB10_8:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jge	.LBB10_10
# %bb.9:
	movl	$1, 36(%rsp)
	jmp	.LBB10_13
.LBB10_10:
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %eax
	cmpl	(%rcx), %eax
	jle	.LBB10_12
# %bb.11:
	movl	$-1, 36(%rsp)
	jmp	.LBB10_13
.LBB10_12:
	movl	$0, 36(%rsp)
.LBB10_13:
	movl	36(%rsp), %eax
	.seh_startepilogue
	addq	$40, %rsp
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
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	64(%rsp), %rax
	movq	56(%rsp), %r9
	movq	48(%rsp), %r8
	movq	40(%rsp), %rcx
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
	movq	176(%rsp), %rax
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	movq	176(%rsp), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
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
	movl	%eax, 100(%rsp)
	cmpl	$0, 100(%rsp)
	jge	.LBB12_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB12_3
.LBB12_2:
	movl	100(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB12_3:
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
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.stu
.L__const.main.stu:
	.asciz	"Sam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	12                              # 0xc
	.long	1                               # 0x1
	.long	1993                            # 0x7c9
	.long	2                               # 0x2
	.asciz	"Pam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	24                              # 0x18
	.long	1                               # 0x1
	.long	1993                            # 0x7c9
	.long	3                               # 0x3
	.asciz	"Adam\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	14                              # 0xe
	.long	3                               # 0x3
	.long	1992                            # 0x7c8
	.long	4                               # 0x4
	.asciz	"Tom\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	23                              # 0x17
	.long	1                               # 0x1
	.long	1994                            # 0x7ca
	.long	4                               # 0x4
	.asciz	"Chris\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	2                               # 0x2
	.long	1                               # 0x1
	.long	1992                            # 0x7c8
	.long	3                               # 0x3
	.asciz	"John\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.long	23                              # 0x17
	.long	2                               # 0x2
	.long	1993                            # 0x7c9
	.long	2                               # 0x2

	.section	.rdata,"dr",discard,"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@"
	.globl	"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@" # @"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@"
"??_C@_0BP@GKEMALIH@1?4Sort?5by?5name?5alphabetically?6?$AA@":
	.asciz	"1.Sort by name alphabetically\n"

	.section	.rdata,"dr",discard,"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@"
	.globl	"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@" # @"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@"
"??_C@_0CO@NIAMFHJK@2?4Sort?5by?5date?5of?5birth?0?5in?5desc@":
	.asciz	"2.Sort by date of birth, in descending order\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@"
	.globl	"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@" # @"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@"
"??_C@_0CE@GLLLJLDN@3?4Sort?5by?5grade?5in?5ascending?5ord@":
	.asciz	"3.Sort by grade in ascending order\n"

	.section	.rdata,"dr",discard,"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
	.globl	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" # @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
"??_C@_07HNNGJPIO@4?4Exit?6?$AA@":
	.asciz	"4.Exit\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"
	.globl	"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@" # @"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@"
"??_C@_0BE@EHAKGDFF@Enter?5your?5choice?5?3?$AA@":
	.asciz	"Enter your choice :"

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"
	.globl	"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@" # @"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@"
"??_C@_04JHGFCHCC@?$CFs?7?7?$AA@":
	.asciz	"%s\t\t"

	.section	.rdata,"dr",discard,"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"
	.globl	"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@" # @"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@"
"??_C@_0L@LNBEHHDP@?$CFd?1?$CFd?1?$CFd?7?7?$AA@":
	.asciz	"%d/%d/%d\t\t"

	.section	.rdata,"dr",discard,"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"
	.globl	"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" # @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@"
"??_C@_03PMGGPEJJ@?$CFd?6?$AA@":
	.asciz	"%d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_rmmrc36a\\base.s" # Object name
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
