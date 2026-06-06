	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sorting-records.c"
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
	leaq	64(%rsp), %rcx
	leaq	.L__const.main.stu(%rip), %rdx
	movl	$216, %r8d
	callq	memcpy
	movl	$6, 56(%rsp)
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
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
	ja	.LBB0_6
# %bb.12:                               #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI0_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortName
	jmp	.LBB0_7
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortDob
	jmp	.LBB0_7
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movl	56(%rsp), %edx
	leaq	64(%rsp), %rcx
	callq	sortGrade
	jmp	.LBB0_7
.LBB0_5:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$280, %rsp                      # imm = 0x118
	.seh_endepilogue
	retq
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	movl	$0, 60(%rsp)
.LBB0_8:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	56(%rsp), %eax
	jge	.LBB0_11
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	movl	36(%rsp), %eax                  # 4-byte Reload
	cltq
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
	movl	24(%rax), %r8d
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
# %bb.10:                               #   in Loop: Header=BB0_8 Depth=2
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB0_8
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_1
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_2-.LJTI0_0
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_5-.LJTI0_0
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 116(%rsp)
	movq	%rcx, 104(%rsp)
	movl	116(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 64(%rsp)
.LBB3_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_4 Depth 2
	cmpl	$0, 64(%rsp)
	jge	.LBB3_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB3_14
.LBB3_3:                                #   in Loop: Header=BB3_1 Depth=1
	movl	$0, 56(%rsp)
	movl	$0, 60(%rsp)
.LBB3_4:                                #   Parent Loop BB3_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	64(%rsp), %eax
	cmpl	%eax, %ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jg	.LBB3_10
# %bb.5:                                #   in Loop: Header=BB3_4 Depth=2
	movl	48(%rsp), %eax                  # 4-byte Reload
	movq	104(%rsp), %rcx
	movl	%eax, %edx
	addl	$1, %edx
	movslq	%edx, %rdx
	imulq	$36, %rdx, %r8
	movq	%rcx, %rdx
	addq	%r8, %rdx
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	callq	strcmp
	cmpl	$0, %eax
	jg	.LBB3_7
# %bb.6:                                # %._crit_edge1
                                        #   in Loop: Header=BB3_4 Depth=2
	jmp	.LBB3_8
.LBB3_7:                                #   in Loop: Header=BB3_4 Depth=2
	movq	104(%rsp), %rdx
	movslq	60(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	68(%rsp), %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	104(%rsp), %rdx
	movl	60(%rsp), %eax
	movslq	%eax, %rcx
	imulq	$36, %rcx, %r8
	movq	%rdx, %rcx
	addq	%r8, %rcx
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
.LBB3_8:                                #   in Loop: Header=BB3_4 Depth=2
	jmp	.LBB3_9
.LBB3_9:                                #   in Loop: Header=BB3_4 Depth=2
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB3_4
.LBB3_10:                               #   in Loop: Header=BB3_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	$0, 56(%rsp)
	jne	.LBB3_12
# %bb.11:
	jmp	.LBB3_14
.LBB3_12:                               #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_13
.LBB3_13:                               #   in Loop: Header=BB3_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$-1, %eax
	movl	%eax, 64(%rsp)
	jmp	.LBB3_1
.LBB3_14:
	.seh_startepilogue
	addq	$120, %rsp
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
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movl	%edx, 132(%rsp)
	movq	%rcx, 120(%rsp)
	movl	132(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 80(%rsp)
.LBB4_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_4 Depth 2
	cmpl	$0, 80(%rsp)
	jge	.LBB4_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB4_14
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	$0, 72(%rsp)
	movl	$0, 76(%rsp)
.LBB4_4:                                #   Parent Loop BB4_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	76(%rsp), %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	80(%rsp), %eax
	cmpl	%eax, %ecx
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jg	.LBB4_10
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=2
	movl	40(%rsp), %edx                  # 4-byte Reload
	movq	120(%rsp), %rcx
	movl	%edx, %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %r8
	movq	%rcx, %rax
	addq	%r8, %rax
	movslq	%edx, %rdx
	imulq	$36, %rdx, %rdx
	addq	%rdx, %rcx
	movq	20(%rcx), %rdx
	movq	%rdx, 60(%rsp)
	movl	28(%rcx), %ecx
	movl	%ecx, 68(%rsp)
	movq	20(%rax), %rcx
	movq	%rcx, 48(%rsp)
	movl	28(%rax), %eax
	movl	%eax, 56(%rsp)
	leaq	60(%rsp), %rcx
	leaq	48(%rsp), %rdx
	callq	dateCmp
	cmpl	$0, %eax
	jg	.LBB4_7
# %bb.6:                                # %._crit_edge1
                                        #   in Loop: Header=BB4_4 Depth=2
	jmp	.LBB4_8
.LBB4_7:                                #   in Loop: Header=BB4_4 Depth=2
	movq	120(%rsp), %rdx
	movslq	76(%rsp), %rax
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	leaq	84(%rsp), %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	120(%rsp), %rdx
	movl	76(%rsp), %eax
	movslq	%eax, %rcx
	imulq	$36, %rcx, %r8
	movq	%rdx, %rcx
	addq	%r8, %rcx
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rdx
	movl	$36, %r8d
	callq	memcpy
	movq	120(%rsp), %rcx
	movl	76(%rsp), %eax
	addl	$1, %eax
	cltq
	imulq	$36, %rax, %rax
	addq	%rax, %rcx
	leaq	84(%rsp), %rdx
	movl	$36, %r8d
	callq	memcpy
	movl	72(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 72(%rsp)
.LBB4_8:                                #   in Loop: Header=BB4_4 Depth=2
	jmp	.LBB4_9
.LBB4_9:                                #   in Loop: Header=BB4_4 Depth=2
	movl	76(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 76(%rsp)
	jmp	.LBB4_4
.LBB4_10:                               #   in Loop: Header=BB4_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	$0, 72(%rsp)
	jne	.LBB4_12
# %bb.11:
	jmp	.LBB4_14
.LBB4_12:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_13
.LBB4_13:                               #   in Loop: Header=BB4_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$-1, %eax
	movl	%eax, 80(%rsp)
	jmp	.LBB4_1
.LBB4_14:
	.seh_startepilogue
	addq	$136, %rsp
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 116(%rsp)
	movq	%rcx, 104(%rsp)
	movl	116(%rsp), %eax
	subl	$2, %eax
	movl	%eax, 64(%rsp)
.LBB5_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_4 Depth 2
	cmpl	$0, 64(%rsp)
	jge	.LBB5_3
# %bb.2:                                # %._crit_edge
	jmp	.LBB5_14
.LBB5_3:                                #   in Loop: Header=BB5_1 Depth=1
	movl	$0, 56(%rsp)
	movl	$0, 60(%rsp)
.LBB5_4:                                #   Parent Loop BB5_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	64(%rsp), %eax
	cmpl	%eax, %ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jg	.LBB5_10
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=2
	movl	48(%rsp), %edx                  # 4-byte Reload
	movq	104(%rsp), %rcx
	movslq	%edx, %rax
	imulq	$36, %rax, %r8
	movq	%rcx, %rax
	addq	%r8, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	32(%rax), %eax
	addl	$1, %edx
	movslq	%edx, %rdx
	imulq	$36, %rdx, %rdx
	addq	%rdx, %rcx
	cmpl	32(%rcx), %eax
	jg	.LBB5_7
# %bb.6:                                # %._crit_edge1
                                        #   in Loop: Header=BB5_4 Depth=2
	jmp	.LBB5_8
.LBB5_7:                                #   in Loop: Header=BB5_4 Depth=2
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	68(%rsp), %rcx
	movl	$36, %r8d
	callq	memcpy
	movq	104(%rsp), %rdx
	movl	60(%rsp), %eax
	movslq	%eax, %rcx
	imulq	$36, %rcx, %r8
	movq	%rdx, %rcx
	addq	%r8, %rcx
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
.LBB5_8:                                #   in Loop: Header=BB5_4 Depth=2
	jmp	.LBB5_9
.LBB5_9:                                #   in Loop: Header=BB5_4 Depth=2
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB5_4
.LBB5_10:                               #   in Loop: Header=BB5_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	$0, 56(%rsp)
	jne	.LBB5_12
# %bb.11:
	jmp	.LBB5_14
.LBB5_12:                               #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_13
.LBB5_13:                               #   in Loop: Header=BB5_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$-1, %eax
	movl	%eax, 64(%rsp)
	jmp	.LBB5_1
.LBB5_14:
	.seh_startepilogue
	addq	$120, %rsp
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
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movl	8(%rcx), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	8(%rdx), %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB6_2
# %bb.1:
	movl	$1, 44(%rsp)
	jmp	.LBB6_13
.LBB6_2:
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jle	.LBB6_4
# %bb.3:
	movl	$-1, 44(%rsp)
	jmp	.LBB6_13
.LBB6_4:
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	4(%rax), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	4(%rcx), %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB6_6
# %bb.5:
	movl	$1, 44(%rsp)
	jmp	.LBB6_13
.LBB6_6:
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jle	.LBB6_8
# %bb.7:
	movl	$-1, 44(%rsp)
	jmp	.LBB6_13
.LBB6_8:
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	(%rcx), %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB6_10
# %bb.9:
	movl	$1, 44(%rsp)
	jmp	.LBB6_13
.LBB6_10:
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	cmpl	%ecx, %eax
	jle	.LBB6_12
# %bb.11:
	movl	$-1, 44(%rsp)
	jmp	.LBB6_13
.LBB6_12:
	movl	$0, 44(%rsp)
.LBB6_13:
	movl	44(%rsp), %eax
	.seh_startepilogue
	addq	$48, %rsp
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_msmdrd85\\opt.s" # Object name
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
