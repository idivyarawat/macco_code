	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merge-sort-linked-list.c"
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
	.pseudoprobe	16268087026095011452 1 0 0 sprintf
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
	.pseudoprobe	12413222508044648726 1 0 0 vsprintf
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
	.pseudoprobe	1240600777177905098 1 0 0 _snprintf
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
	.pseudoprobe	5230459023540845933 1 0 0 _vsnprintf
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	createList
	movq	%rax, %rcx
	callq	mergeSort
	movq	%rax, %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 1 0 0 main
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.seh_proc createList
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	84(%rsp), %rdx
	callq	scanf
	movl	84(%rsp), %eax
	.pseudoprobe	17866947234910746230 1 0 0 createList
	cmpl	$0, %eax
	jg	.LBB5_2
# %bb.1:
	movq	72(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	17866947234910746230 4 0 0 createList
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB5_7
.LBB5_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	insertInBeginning
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	.pseudoprobe	17866947234910746230 5 0 0 createList
	movl	$2, %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movl	84(%rsp), %ecx
	.pseudoprobe	17866947234910746230 9 0 0 createList
	cmpl	%ecx, %eax
	jg	.LBB5_6
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	.pseudoprobe	17866947234910746230 10 0 0 createList
	callq	insertAtEnd
# %bb.5:                                #   in Loop: Header=BB5_3 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	.pseudoprobe	17866947234910746230 14 0 0 createList
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jmp	.LBB5_3
.LBB5_6:
	movq	48(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	17866947234910746230 15 0 0 createList
	movq	%rax, 64(%rsp)                  # 8-byte Spill
.LBB5_7:
	movq	64(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	17866947234910746230 16 0 0 createList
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
	.globl	mergeSort                       # -- Begin function mergeSort
	.p2align	4
mergeSort:                              # @mergeSort
.seh_proc mergeSort
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	.pseudoprobe	2840871055082304814 1 0 0 mergeSort
	cmpq	$0, %rcx
	jne	.LBB6_2
# %bb.1:                                # %._crit_edge
	.pseudoprobe	2840871055082304814 2 0 0 mergeSort
	jmp	.LBB6_4
.LBB6_2:
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	.pseudoprobe	2840871055082304814 3 0 0 mergeSort
	cmpq	$0, %rax
	jne	.LBB6_5
# %bb.3:                                # %._crit_edge1
.LBB6_4:
	movq	64(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	2840871055082304814 5 0 0 mergeSort
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB6_6
.LBB6_5:
	movq	64(%rsp), %rcx                  # 8-byte Reload
	callq	divideList
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	callq	mergeSort
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	callq	mergeSort
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, %rdx
	callq	merge
	.pseudoprobe	2840871055082304814 6 0 0 mergeSort
	movq	%rax, 56(%rsp)                  # 8-byte Spill
.LBB6_6:
	movq	56(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	2840871055082304814 11 0 0 mergeSort
	.seh_startepilogue
	addq	$72, %rsp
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
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	.pseudoprobe	3153621217108028480 1 0 0 displayList
	cmpq	$0, %rcx
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB7_6
.LBB7_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB7_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	cmpq	$0, %rax
	je	.LBB7_5
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	.pseudoprobe	3153621217108028480 7 0 0 displayList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB7_3
.LBB7_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 9 0 0 displayList
	callq	printf
.LBB7_6:
	.pseudoprobe	3153621217108028480 11 0 0 displayList
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	divideList;
	.scl	2;
	.type	32;
	.endef
	.globl	divideList                      # -- Begin function divideList
	.p2align	4
divideList:                             # @divideList
.seh_proc divideList
# %bb.0:
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	8(%rax), %rax
	.pseudoprobe	17876960576938042026 1 0 0 divideList
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	.pseudoprobe	17876960576938042026 2 0 0 divideList
	cmpq	$0, %rax
	jne	.LBB8_3
# %bb.2:                                # %._crit_edge
                                        #   in Loop: Header=BB8_1 Depth=1
	.pseudoprobe	17876960576938042026 3 0 0 divideList
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 15(%rsp)                   # 1-byte Spill
	jmp	.LBB8_4
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, 8(%rax)
	setne	%al
	.pseudoprobe	17876960576938042026 4 0 0 divideList
	movb	%al, 15(%rsp)                   # 1-byte Spill
.LBB8_4:                                #   in Loop: Header=BB8_1 Depth=1
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movb	15(%rsp), %al                   # 1-byte Reload
	movq	8(%rcx), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	.pseudoprobe	17876960576938042026 5 0 0 divideList
	testb	$1, %al
	jne	.LBB8_5
	jmp	.LBB8_6
.LBB8_5:                                #   in Loop: Header=BB8_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	8(%rcx), %rcx
	movq	8(%rcx), %rcx
	.pseudoprobe	17876960576938042026 6 0 0 divideList
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB8_1
.LBB8_6:
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	$0, 8(%rcx)
	.pseudoprobe	17876960576938042026 7 0 0 divideList
	.seh_startepilogue
	addq	$48, %rsp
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
	subq	$128, %rsp
	.seh_stackalloc 128
	.seh_endprologue
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movl	(%rcx), %eax
	movl	(%rdx), %ecx
	.pseudoprobe	336897725151594085 1 0 0 merge
	cmpl	%ecx, %eax
	jg	.LBB9_2
# %bb.1:
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	120(%rsp), %rdx                 # 8-byte Reload
	movq	8(%rdx), %rcx
	.pseudoprobe	336897725151594085 2 0 0 merge
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	jmp	.LBB9_3
.LBB9_2:
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	112(%rsp), %rdx                 # 8-byte Reload
	movq	8(%rdx), %rax
	.pseudoprobe	336897725151594085 3 0 0 merge
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
.LBB9_3:
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	.pseudoprobe	336897725151594085 4 0 0 merge
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
.LBB9_4:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	.pseudoprobe	336897725151594085 5 0 0 merge
	cmpq	$0, %rax
	jne	.LBB9_6
# %bb.5:                                # %._crit_edge
                                        #   in Loop: Header=BB9_4 Depth=1
	.pseudoprobe	336897725151594085 6 0 0 merge
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 31(%rsp)                   # 1-byte Spill
	jmp	.LBB9_7
.LBB9_6:                                #   in Loop: Header=BB9_4 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, %rax
	setne	%al
	.pseudoprobe	336897725151594085 7 0 0 merge
	movb	%al, 31(%rsp)                   # 1-byte Spill
.LBB9_7:                                #   in Loop: Header=BB9_4 Depth=1
	movb	31(%rsp), %al                   # 1-byte Reload
	.pseudoprobe	336897725151594085 8 0 0 merge
	testb	$1, %al
	jne	.LBB9_8
	jmp	.LBB9_12
.LBB9_8:                                #   in Loop: Header=BB9_4 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rcx), %ecx
	.pseudoprobe	336897725151594085 9 0 0 merge
	cmpl	%ecx, %eax
	jg	.LBB9_10
# %bb.9:                                #   in Loop: Header=BB9_4 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rcx, 8(%rdx)
	movq	8(%rdx), %rdx
	movq	8(%rcx), %rcx
	.pseudoprobe	336897725151594085 10 0 0 merge
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB9_11
.LBB9_10:                               #   in Loop: Header=BB9_4 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rax, 8(%rdx)
	movq	8(%rdx), %rdx
	movq	8(%rax), %rax
	.pseudoprobe	336897725151594085 11 0 0 merge
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rax, 16(%rsp)                  # 8-byte Spill
.LBB9_11:                               #   in Loop: Header=BB9_4 Depth=1
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	336897725151594085 12 0 0 merge
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB9_4
.LBB9_12:
	movq	40(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	336897725151594085 13 0 0 merge
	cmpq	$0, %rax
	jne	.LBB9_14
# %bb.13:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 8(%rax)
	.pseudoprobe	336897725151594085 14 0 0 merge
	jmp	.LBB9_15
.LBB9_14:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	.pseudoprobe	336897725151594085 15 0 0 merge
	movq	%rcx, 8(%rax)
.LBB9_15:
	movq	56(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	336897725151594085 16 0 0 merge
	.seh_startepilogue
	addq	$128, %rsp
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.seh_proc insertInBeginning
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	$16, %ecx
	callq	malloc
	movl	44(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	%edx, (%rax)
	movq	%rcx, 8(%rax)
	.pseudoprobe	9614157669005614193 1 0 0 insertInBeginning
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
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	$16, %ecx
	callq	malloc
	movl	44(%rsp), %edx                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movl	%edx, (%rax)
	.pseudoprobe	2513028884163909665 1 0 0 insertAtEnd
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	8(%rax), %rax
	.pseudoprobe	2513028884163909665 3 0 0 insertAtEnd
	cmpq	$0, %rax
	je	.LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	.pseudoprobe	2513028884163909665 4 0 0 insertAtEnd
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB13_1
.LBB13_3:
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 8(%rcx)
	movq	$0, 8(%rax)
	.pseudoprobe	2513028884163909665 5 0 0 insertAtEnd
	.seh_startepilogue
	addq	$72, %rsp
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
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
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
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB15_2
# %bb.1:
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB15_3
.LBB15_2:
	movl	100(%rsp), %eax                 # 4-byte Reload
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB15_3:
	movl	52(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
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
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.def	_vfprintf_l.Tgm;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function _vfprintf_l.Tgm
_vfprintf_l.Tgm:                        # @_vfprintf_l.Tgm
.seh_proc _vfprintf_l.Tgm
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	callq	*%rax
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%r10, 32(%rsp)
	callq	*%rax
	.pseudoprobe	16114001541199604661 1 0 0 _vfprintf_l.Tgm
	nop
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	__stdio_common_vfprintf(%rip), %r10
	movq	%rsp, %rax
	movq	%r10, 40(%rax)
	leaq	__local_stdio_printf_options(%rip), %r10
	movq	%r10, 32(%rax)
	callq	_vfprintf_l.Tgm
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	_vfscanf_l.Tgm;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function _vfscanf_l.Tgm
_vfscanf_l.Tgm:                         # @_vfscanf_l.Tgm
.seh_proc _vfscanf_l.Tgm
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	callq	*%rax
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	movq	%rax, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	(%rcx), %rcx
	movq	%r10, 32(%rsp)
	callq	*%rax
	.pseudoprobe	5611828260161732823 1 0 0 _vfscanf_l.Tgm
	nop
	.seh_startepilogue
	addq	$88, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	__stdio_common_vfscanf(%rip), %r10
	movq	%rsp, %rax
	movq	%r10, 40(%rax)
	leaq	__local_stdio_scanf_options(%rip), %r10
	movq	%r10, 32(%rax)
	callq	_vfscanf_l.Tgm
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_r57giak4\\opt.s" # Object name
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
