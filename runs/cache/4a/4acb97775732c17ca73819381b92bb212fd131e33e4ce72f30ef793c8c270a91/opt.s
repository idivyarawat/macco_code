	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merging-sorted-lists.c"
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, %r8
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
	movq	$-1, %rdx
	callq	_vsnprintf_l
	.pseudoprobe	12413222508044648726 1 0 0 vsprintf
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	movq	%rsp, %rax
	movq	%r9, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	createSortedList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	createSortedList
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	leaq	"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rcx                  # 8-byte Reload
	callq	displayList
	leaq	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx                  # 8-byte Reload
	callq	displayList
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	callq	merge
	movq	%rax, %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 1 0 0 main
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	createSortedList;
	.scl	2;
	.type	32;
	.endef
	.globl	createSortedList                # -- Begin function createSortedList
	.p2align	4
createSortedList:                       # @createSortedList
.seh_proc createSortedList
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	84(%rsp), %rdx
	callq	scanf
	.pseudoprobe	16588384131427491321 1 0 0 createSortedList
	xorl	%eax, %eax
	movl	%eax, %ecx
	movl	$1, %eax
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movl	%eax, 76(%rsp)                  # 4-byte Spill
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movl	84(%rsp), %edx
	.pseudoprobe	16588384131427491321 4 0 0 createSortedList
	cmpl	%edx, %ecx
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jg	.LBB5_3
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	insertInOrder
	movq	%rax, %rcx
	movl	44(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	16588384131427491321 5 0 0 createSortedList
	addl	$1, %eax
	.pseudoprobe	16588384131427491321 9 0 0 createSortedList
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jmp	.LBB5_1
.LBB5_3:
	movq	56(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	16588384131427491321 10 0 0 createSortedList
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.text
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
	je	.LBB7_2
# %bb.1:                                # %.preheader.preheader
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB7_3
.LBB7_2:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB7_6
.LBB7_3:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	.pseudoprobe	3153621217108028480 5 0 0 displayList
	cmpq	$0, %rax
	je	.LBB7_5
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB7_3
.LBB7_5:
	movl	$10, %ecx
	.pseudoprobe	3153621217108028480 8 0 0 displayList
	callq	putchar
.LBB7_6:
	.pseudoprobe	3153621217108028480 10 0 0 displayList
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$280, %rsp                      # imm = 0x118
	.seh_stackalloc 280
	.seh_endprologue
	movq	%rdx, 256(%rsp)                 # 8-byte Spill
	movq	%rcx, 248(%rsp)                 # 8-byte Spill
	movl	$16, %ecx
	callq	malloc
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movq	256(%rsp), %rdx                 # 8-byte Reload
	movq	%rax, 264(%rsp)                 # 8-byte Spill
	movq	$0, 8(%rax)
	movl	(%rcx), %eax
	movl	%eax, 272(%rsp)                 # 4-byte Spill
	movl	(%rdx), %ecx
	movl	%ecx, 276(%rsp)                 # 4-byte Spill
	.pseudoprobe	336897725151594085 1 0 0 merge
	cmpl	%ecx, %eax
	jg	.LBB8_2
# %bb.1:
	movq	256(%rsp), %rax                 # 8-byte Reload
	movl	272(%rsp), %edx                 # 4-byte Reload
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rcx
	.pseudoprobe	336897725151594085 3 0 0 merge
	movl	%edx, 228(%rsp)                 # 4-byte Spill
	movq	%rcx, 232(%rsp)                 # 8-byte Spill
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	jmp	.LBB8_3
.LBB8_2:
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movl	276(%rsp), %edx                 # 4-byte Reload
	movq	256(%rsp), %rax                 # 8-byte Reload
	movq	8(%rax), %rax
	.pseudoprobe	336897725151594085 4 0 0 merge
	movl	%edx, 228(%rsp)                 # 4-byte Spill
	movq	%rcx, 232(%rsp)                 # 8-byte Spill
	movq	%rax, 240(%rsp)                 # 8-byte Spill
.LBB8_3:
	movq	264(%rsp), %rax                 # 8-byte Reload
	movl	228(%rsp), %r8d                 # 4-byte Reload
	movq	232(%rsp), %rdx                 # 8-byte Reload
	movq	240(%rsp), %rcx                 # 8-byte Reload
	movl	%r8d, (%rax)
	.pseudoprobe	336897725151594085 5 0 0 merge
	movq	%rdx, 200(%rsp)                 # 8-byte Spill
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	movq	%rax, 216(%rsp)                 # 8-byte Spill
.LBB8_4:                                # =>This Inner Loop Header: Depth=1
	movq	200(%rsp), %rdx                 # 8-byte Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	movq	216(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 152(%rsp)                 # 8-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	%rdx, 168(%rsp)                 # 8-byte Spill
	.pseudoprobe	336897725151594085 6 0 0 merge
	cmpq	$0, %rdx
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	je	.LBB8_10
# %bb.5:                                #   in Loop: Header=BB8_4 Depth=1
	movq	152(%rsp), %rcx                 # 8-byte Reload
	movq	168(%rsp), %rdx                 # 8-byte Reload
	movq	160(%rsp), %r8                  # 8-byte Reload
	.pseudoprobe	336897725151594085 7 0 0 merge
	.pseudoprobe	336897725151594085 8 0 0 merge
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	cmpq	$0, %r8
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	je	.LBB8_10
# %bb.6:                                #   in Loop: Header=BB8_4 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	160(%rsp), %rcx                 # 8-byte Reload
	movq	%rax, %rdx
	movq	168(%rsp), %rax                 # 8-byte Reload
	movq	%rdx, 136(%rsp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	movl	(%rcx), %ecx
	movl	%ecx, 148(%rsp)                 # 4-byte Spill
	.pseudoprobe	336897725151594085 9 0 0 merge
	cmpl	%ecx, %eax
	jg	.LBB8_8
# %bb.7:                                #   in Loop: Header=BB8_4 Depth=1
	movq	160(%rsp), %rax                 # 8-byte Reload
	movq	168(%rsp), %rcx                 # 8-byte Reload
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movl	144(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, (%rdx)
	movq	8(%rcx), %rcx
	.pseudoprobe	336897725151594085 11 0 0 merge
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jmp	.LBB8_9
.LBB8_8:                                #   in Loop: Header=BB8_4 Depth=1
	movq	168(%rsp), %rcx                 # 8-byte Reload
	movq	160(%rsp), %rax                 # 8-byte Reload
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movl	148(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, (%rdx)
	movq	8(%rax), %rax
	.pseudoprobe	336897725151594085 12 0 0 merge
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
.LBB8_9:                                #   in Loop: Header=BB8_4 Depth=1
	movq	136(%rsp), %rax                 # 8-byte Reload
	movq	152(%rsp), %r8                  # 8-byte Reload
	movq	120(%rsp), %rdx                 # 8-byte Reload
	movq	128(%rsp), %rcx                 # 8-byte Reload
	movq	$0, 8(%rax)
	movq	%rax, 8(%r8)
	.pseudoprobe	336897725151594085 13 0 0 merge
	movq	%rdx, 200(%rsp)                 # 8-byte Spill
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	jmp	.LBB8_4
.LBB8_10:                               # %.thread
	movq	176(%rsp), %rcx                 # 8-byte Reload
	movq	184(%rsp), %rax                 # 8-byte Reload
	movq	192(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	.pseudoprobe	336897725151594085 14 0 0 merge
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
.LBB8_11:                               # =>This Inner Loop Header: Depth=1
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	.pseudoprobe	336897725151594085 15 0 0 merge
	cmpq	$0, %rcx
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jne	.LBB8_13
# %bb.12:                               # %.preheader.preheader
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB8_14
.LBB8_13:                               #   in Loop: Header=BB8_11 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %r8d
	movl	%r8d, (%rax)
	movq	$0, 8(%rax)
	movq	%rax, 8(%rdx)
	movq	8(%rcx), %rcx
	.pseudoprobe	336897725151594085 16 0 0 merge
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB8_11
.LBB8_14:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	.pseudoprobe	336897725151594085 19 0 0 merge
	cmpq	$0, %rax
	je	.LBB8_16
# %bb.15:                               #   in Loop: Header=BB8_14 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %r8d
	movl	%r8d, (%rax)
	movq	$0, 8(%rax)
	movq	%rax, 8(%rdx)
	movq	8(%rcx), %rcx
	.pseudoprobe	336897725151594085 20 0 0 merge
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB8_14
.LBB8_16:
	movq	264(%rsp), %rax                 # 8-byte Reload
	.pseudoprobe	336897725151594085 22 0 0 merge
	.seh_startepilogue
	addq	$280, %rsp                      # imm = 0x118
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
	.def	insertInOrder;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInOrder                   # -- Begin function insertInOrder
	.p2align	4
insertInOrder:                          # @insertInOrder
.seh_proc insertInOrder
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movl	$16, %ecx
	callq	malloc
	movl	84(%rsp), %edx                  # 4-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movl	%edx, (%rax)
	.pseudoprobe	15742704419993018349 1 0 0 insertInOrder
	cmpq	$0, %rcx
	je	.LBB10_3
# %bb.1:
	movl	84(%rsp), %eax                  # 4-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %ecx
	.pseudoprobe	15742704419993018349 3 0 0 insertInOrder
	cmpl	%ecx, %eax
	jl	.LBB10_3
# %bb.2:                                # %.preheader.preheader
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB10_4
.LBB10_3:
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 8(%rax)
	.pseudoprobe	15742704419993018349 4 0 0 insertInOrder
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB10_7
.LBB10_4:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	8(%rcx), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	.pseudoprobe	15742704419993018349 6 0 0 insertInOrder
	cmpq	$0, %rax
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	je	.LBB10_6
# %bb.5:                                #   in Loop: Header=BB10_4 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	84(%rsp), %r8d                  # 4-byte Reload
	movl	(%rax), %edx
	.pseudoprobe	15742704419993018349 7 0 0 insertInOrder
	.pseudoprobe	15742704419993018349 8 0 0 insertInOrder
	cmpl	%r8d, %edx
	movq	%rax, %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jl	.LBB10_4
.LBB10_6:                               # %.thread
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	%r8, 8(%rdx)
	movq	%rdx, 8(%rcx)
	.pseudoprobe	15742704419993018349 10 0 0 insertInOrder
	.pseudoprobe	15742704419993018349 11 0 0 insertInOrder
	movq	%rax, 64(%rsp)                  # 8-byte Spill
.LBB10_7:
	movq	64(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	15742704419993018349 12 0 0 insertInOrder
	.seh_startepilogue
	addq	$104, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	movq	$-1, %rdx
	callq	_vsnprintf_l
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
	nop
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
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
	movl	%eax, %ecx
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	testl	%ecx, %ecx
	movl	$-1, %eax
	cmovnsl	%ecx, %eax
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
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
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_printf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
	callq	__stdio_common_vfprintf
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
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
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
	callq	__stdio_common_vfscanf
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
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
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"
	.globl	"??_C@_08CDMMFPFP@List1?5?3?5?$AA@" # @"??_C@_08CDMMFPFP@List1?5?3?5?$AA@"
"??_C@_08CDMMFPFP@List1?5?3?5?$AA@":
	.asciz	"List1 : "

	.section	.rdata,"dr",discard,"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"
	.globl	"??_C@_08GEGMCFIP@List2?5?3?5?$AA@" # @"??_C@_08GEGMCFIP@List2?5?3?5?$AA@"
"??_C@_08GEGMCFIP@List2?5?3?5?$AA@":
	.asciz	"List2 : "

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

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
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"List is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_md0labk2\\opt.s" # Object name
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
