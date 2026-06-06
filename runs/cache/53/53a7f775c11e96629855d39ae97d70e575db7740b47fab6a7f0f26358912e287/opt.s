	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"bubble-sort-linked-list.c"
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	$0, 48(%rsp)
	movq	$0, 40(%rsp)
	leaq	"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx
	callq	createList
	movq	%rax, 48(%rsp)
	movq	48(%rsp), %rcx
	callq	SortByExchangingData
	movq	48(%rsp), %rcx
	callq	displayList
	leaq	"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rcx
	callq	createList
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rcx
	callq	SortByExchangingLinks
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rcx
	callq	displayList
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.seh_proc createList
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movb	$1, %al
	cmpl	$0, 48(%rsp)
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jg	.LBB2_2
	jmp	.LBB2_3
.LBB2_1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB2_9
.LBB2_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 56(%rsp)
	movl	$2, 52(%rsp)
	jmp	.LBB2_4
.LBB2_3:                                # %Flow1
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB2_1
	jmp	.LBB2_9
.LBB2_4:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %ecx
	movb	$1, %al
	cmpl	48(%rsp), %ecx
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jg	.LBB2_6
# %bb.5:                                #   in Loop: Header=BB2_4 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	jmp	.LBB2_7
.LBB2_6:                                # %Flow
                                        #   in Loop: Header=BB2_4 Depth=1
	movb	42(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB2_8
	jmp	.LBB2_4
.LBB2_7:                                #   in Loop: Header=BB2_4 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jmp	.LBB2_6
.LBB2_8:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB2_3
.LBB2_9:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	SortByExchangingData;
	.scl	2;
	.type	32;
	.endef
	.globl	SortByExchangingData            # -- Begin function SortByExchangingData
	.p2align	4
SortByExchangingData:                   # @SortByExchangingData
.seh_proc SortByExchangingData
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	movq	$0, 24(%rsp)
.LBB3_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_4 Depth 2
	movq	24(%rsp), %rcx
	movq	32(%rsp), %rdx
	movb	$1, %al
	cmpq	8(%rdx), %rcx
	movb	%al, 3(%rsp)                    # 1-byte Spill
	je	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movq	32(%rsp), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB3_4
.LBB3_3:                                # %Flow2
                                        #   in Loop: Header=BB3_1 Depth=1
	movb	3(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_14
	jmp	.LBB3_1
.LBB3_4:                                #   Parent Loop BB3_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	16(%rsp), %rax
	movq	8(%rax), %rcx
	movb	$1, %al
	cmpq	24(%rsp), %rcx
	movb	%al, 2(%rsp)                    # 1-byte Spill
	je	.LBB3_9
# %bb.5:                                #   in Loop: Header=BB3_4 Depth=2
	movq	16(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 8(%rsp)
	movq	16(%rsp), %rax
	movl	(%rax), %ecx
	movq	8(%rsp), %rdx
	movb	$1, %al
	cmpl	(%rdx), %ecx
	movb	%al, 1(%rsp)                    # 1-byte Spill
	jg	.LBB3_7
# %bb.6:                                # %._crit_edge
                                        #   in Loop: Header=BB3_4 Depth=2
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 1(%rsp)                    # 1-byte Spill
	jmp	.LBB3_7
.LBB3_7:                                # %Flow
                                        #   in Loop: Header=BB3_4 Depth=2
	movb	1(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_8
	jmp	.LBB3_10
.LBB3_8:                                #   in Loop: Header=BB3_4 Depth=2
	movq	16(%rsp), %rax
	movl	(%rax), %eax
	movl	%eax, 4(%rsp)
	movq	8(%rsp), %rax
	movl	(%rax), %ecx
	movq	16(%rsp), %rax
	movl	%ecx, (%rax)
	movl	4(%rsp), %ecx
	movq	8(%rsp), %rax
	movl	%ecx, (%rax)
	jmp	.LBB3_10
.LBB3_9:                                # %Flow1
                                        #   in Loop: Header=BB3_4 Depth=2
	movb	2(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_12
	jmp	.LBB3_4
.LBB3_10:                               #   in Loop: Header=BB3_4 Depth=2
	jmp	.LBB3_11
.LBB3_11:                               #   in Loop: Header=BB3_4 Depth=2
	movq	16(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 16(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 2(%rsp)                    # 1-byte Spill
	jmp	.LBB3_9
.LBB3_12:                               #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_13
.LBB3_13:                               #   in Loop: Header=BB3_1 Depth=1
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 3(%rsp)                    # 1-byte Spill
	jmp	.LBB3_3
.LBB3_14:
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movb	$1, %al
	cmpq	$0, 48(%rsp)
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jne	.LBB4_2
	jmp	.LBB4_3
.LBB4_1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_8
.LBB4_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	jmp	.LBB4_4
.LBB4_3:                                # %Flow1
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_1
	jmp	.LBB4_8
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movb	$1, %al
	cmpq	$0, 40(%rsp)
	movb	%al, 38(%rsp)                   # 1-byte Spill
	je	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 38(%rsp)                   # 1-byte Spill
.LBB4_6:                                # %Flow
                                        #   in Loop: Header=BB4_4 Depth=1
	movb	38(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_7
	jmp	.LBB4_4
.LBB4_7:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jmp	.LBB4_3
.LBB4_8:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	SortByExchangingLinks;
	.scl	2;
	.type	32;
	.endef
	.globl	SortByExchangingLinks           # -- Begin function SortByExchangingLinks
	.p2align	4
SortByExchangingLinks:                  # @SortByExchangingLinks
.seh_proc SortByExchangingLinks
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movq	$0, 40(%rsp)
.LBB5_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_4 Depth 2
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rdx
	movb	$1, %al
	cmpq	8(%rdx), %rcx
	movb	%al, 7(%rsp)                    # 1-byte Spill
	je	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	movq	48(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	%rax, 32(%rsp)
	jmp	.LBB5_4
.LBB5_3:                                # %Flow4
                                        #   in Loop: Header=BB5_1 Depth=1
	movb	7(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_19
	jmp	.LBB5_1
.LBB5_4:                                #   Parent Loop BB5_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	24(%rsp), %rax
	movq	8(%rax), %rcx
	movb	$1, %al
	cmpq	40(%rsp), %rcx
	movb	%al, 6(%rsp)                    # 1-byte Spill
	je	.LBB5_14
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=2
	movq	24(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 16(%rsp)
	movq	24(%rsp), %rax
	movl	(%rax), %ecx
	movq	16(%rsp), %rdx
	movb	$1, %al
	cmpl	(%rdx), %ecx
	movb	%al, 5(%rsp)                    # 1-byte Spill
	jg	.LBB5_7
# %bb.6:                                # %._crit_edge
                                        #   in Loop: Header=BB5_4 Depth=2
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 5(%rsp)                    # 1-byte Spill
	jmp	.LBB5_7
.LBB5_7:                                # %Flow1
                                        #   in Loop: Header=BB5_4 Depth=2
	movb	5(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_8
	jmp	.LBB5_12
.LBB5_8:                                #   in Loop: Header=BB5_4 Depth=2
	movq	16(%rsp), %rax
	movq	8(%rax), %rcx
	movq	24(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	24(%rsp), %rcx
	movq	16(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	24(%rsp), %rcx
	movb	$1, %al
	cmpq	48(%rsp), %rcx
	movb	%al, 4(%rsp)                    # 1-byte Spill
	je	.LBB5_11
.LBB5_9:                                # %Flow
                                        #   in Loop: Header=BB5_4 Depth=2
	movb	4(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_10
	jmp	.LBB5_13
.LBB5_10:                               #   in Loop: Header=BB5_4 Depth=2
	movq	16(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	jmp	.LBB5_13
.LBB5_11:                               #   in Loop: Header=BB5_4 Depth=2
	movq	16(%rsp), %rax
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 4(%rsp)                    # 1-byte Spill
	jmp	.LBB5_9
.LBB5_12:                               # %Flow2
                                        #   in Loop: Header=BB5_4 Depth=2
	jmp	.LBB5_15
.LBB5_13:                               #   in Loop: Header=BB5_4 Depth=2
	movq	24(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	jmp	.LBB5_12
.LBB5_14:                               # %Flow3
                                        #   in Loop: Header=BB5_4 Depth=2
	movb	6(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_17
	jmp	.LBB5_4
.LBB5_15:                               #   in Loop: Header=BB5_4 Depth=2
	jmp	.LBB5_16
.LBB5_16:                               #   in Loop: Header=BB5_4 Depth=2
	movq	24(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	24(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 6(%rsp)                    # 1-byte Spill
	jmp	.LBB5_14
.LBB5_17:                               #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_18
.LBB5_18:                               #   in Loop: Header=BB5_1 Depth=1
	movq	24(%rsp), %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 7(%rsp)                    # 1-byte Spill
	jmp	.LBB5_3
.LBB5_19:
	movq	48(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.seh_proc insertInBeginning
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.seh_proc insertAtEnd
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	68(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 8(%rcx)
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB7_3
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 39(%rsp)                   # 1-byte Spill
.LBB7_3:                                # %Flow
                                        #   in Loop: Header=BB7_1 Depth=1
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB7_4
	jmp	.LBB7_1
.LBB7_4:
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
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
	.section	.rdata,"dr",discard,"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@"
	.globl	"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@" # @"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@"
"??_C@_0BE@CJHNGKDM@Create?5first?5list?5?6?$AA@":
	.asciz	"Create first list \n"

	.section	.rdata,"dr",discard,"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@"
	.globl	"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@" # @"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@"
"??_C@_0BF@GAHDOIAD@Create?5second?5list?5?6?$AA@":
	.asciz	"Create second list \n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
	.globl	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" # @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@":
	.asciz	"Enter the first element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
	.globl	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" # @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@":
	.asciz	"Enter the next element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_twirfa0z\\opt.s" # Object name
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
