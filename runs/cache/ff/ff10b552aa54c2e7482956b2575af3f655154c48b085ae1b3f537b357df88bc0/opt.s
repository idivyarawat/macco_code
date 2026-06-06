	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"merging-sorted-lists.c"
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
	movl	$1, %ecx
	xorl	%eax, %eax
                                        # kill: def $rax killed $eax
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	cmpl	84(%rsp), %ecx
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jg	.LBB1_4
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	80(%rsp), %rdx
	callq	scanf
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	80(%rsp), %edx
	callq	insertInOrder
	movq	%rax, 32(%rsp)                  # 8-byte Spill
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB1_1
.LBB1_4:
	movq	56(%rsp), %rax                  # 8-byte Reload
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
	cmpq	$0, %rcx
	jne	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_6
.LBB3_2:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB3_3
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_5
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB3_3
.LBB3_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB3_6:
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
	cmpl	%ecx, %eax
	jg	.LBB4_2
# %bb.1:
	movq	256(%rsp), %rax                 # 8-byte Reload
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movq	264(%rsp), %rdx                 # 8-byte Reload
	movl	272(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, (%rdx)
	movq	8(%rcx), %rcx
	movq	%rcx, 232(%rsp)                 # 8-byte Spill
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	jmp	.LBB4_3
.LBB4_2:
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movq	256(%rsp), %rax                 # 8-byte Reload
	movq	264(%rsp), %rdx                 # 8-byte Reload
	movl	276(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, (%rdx)
	movq	8(%rax), %rax
	movq	%rcx, 232(%rsp)                 # 8-byte Spill
	movq	%rax, 240(%rsp)                 # 8-byte Spill
.LBB4_3:
	movq	264(%rsp), %rdx                 # 8-byte Reload
	movq	232(%rsp), %rcx                 # 8-byte Reload
	movq	240(%rsp), %rax                 # 8-byte Reload
	movq	%rdx, 208(%rsp)                 # 8-byte Spill
	movq	%rcx, 216(%rsp)                 # 8-byte Spill
	movq	%rax, 224(%rsp)                 # 8-byte Spill
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movq	208(%rsp), %rcx                 # 8-byte Reload
	movq	216(%rsp), %rax                 # 8-byte Reload
	movq	224(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 183(%rsp)                  # 1-byte Spill
	jmp	.LBB4_7
.LBB4_6:                                #   in Loop: Header=BB4_4 Depth=1
	movq	184(%rsp), %rax                 # 8-byte Reload
	cmpq	$0, %rax
	setne	%al
	movb	%al, 183(%rsp)                  # 1-byte Spill
.LBB4_7:                                #   in Loop: Header=BB4_4 Depth=1
	movq	184(%rsp), %rax                 # 8-byte Reload
	movq	192(%rsp), %rcx                 # 8-byte Reload
	movq	200(%rsp), %rdx                 # 8-byte Reload
	movb	183(%rsp), %r8b                 # 1-byte Reload
	testb	$1, %r8b
	movq	%rdx, 152(%rsp)                 # 8-byte Spill
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	jne	.LBB4_8
	jmp	.LBB4_12
.LBB4_8:                                #   in Loop: Header=BB4_4 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	184(%rsp), %rcx                 # 8-byte Reload
	movq	%rax, %rdx
	movq	192(%rsp), %rax                 # 8-byte Reload
	movq	%rdx, 136(%rsp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	movl	(%rcx), %ecx
	movl	%ecx, 148(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jg	.LBB4_10
# %bb.9:                                #   in Loop: Header=BB4_4 Depth=1
	movq	184(%rsp), %rax                 # 8-byte Reload
	movq	192(%rsp), %rcx                 # 8-byte Reload
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movl	144(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, (%rdx)
	movq	8(%rcx), %rcx
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jmp	.LBB4_11
.LBB4_10:                               #   in Loop: Header=BB4_4 Depth=1
	movq	192(%rsp), %rcx                 # 8-byte Reload
	movq	184(%rsp), %rax                 # 8-byte Reload
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movl	148(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, (%rdx)
	movq	8(%rax), %rax
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
.LBB4_11:                               #   in Loop: Header=BB4_4 Depth=1
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	200(%rsp), %r8                  # 8-byte Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	movq	$0, 8(%rdx)
	movq	%rdx, 8(%r8)
	movq	%rdx, 208(%rsp)                 # 8-byte Spill
	movq	%rcx, 216(%rsp)                 # 8-byte Spill
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	jmp	.LBB4_4
.LBB4_12:
	movq	152(%rsp), %rcx                 # 8-byte Reload
	movq	160(%rsp), %rax                 # 8-byte Reload
	movq	168(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
.LBB4_13:                               # =>This Inner Loop Header: Depth=1
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	cmpq	$0, %rcx
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	je	.LBB4_15
# %bb.14:                               #   in Loop: Header=BB4_13 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	%rax, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %r8d
	movl	%r8d, (%rcx)
	movq	$0, 8(%rcx)
	movq	%rcx, 8(%rdx)
	movq	8(%rax), %rax
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jmp	.LBB4_13
.LBB4_15:
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
.LBB4_16:                               # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB4_18
# %bb.17:                               #   in Loop: Header=BB4_16 Depth=1
	movl	$16, %ecx
	callq	malloc
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rax, %rcx
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %r8d
	movl	%r8d, (%rcx)
	movq	$0, 8(%rcx)
	movq	%rcx, 8(%rdx)
	movq	8(%rax), %rax
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB4_16
.LBB4_18:
	movq	264(%rsp), %rax                 # 8-byte Reload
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 100(%rsp)                 # 4-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movl	$16, %ecx
	callq	malloc
	movl	100(%rsp), %edx                 # 4-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movl	%edx, (%rax)
	cmpq	$0, %rcx
	jne	.LBB6_2
# %bb.1:
	jmp	.LBB6_4
.LBB6_2:
	movl	100(%rsp), %eax                 # 4-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	cmpl	(%rcx), %eax
	jge	.LBB6_5
# %bb.3:
	jmp	.LBB6_4
.LBB6_4:
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 8(%rax)
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jmp	.LBB6_13
.LBB6_5:
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB6_6
.LBB6_6:                                # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rcx
	addq	$8, %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	8(%rax), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	jne	.LBB6_8
# %bb.7:                                #   in Loop: Header=BB6_6 Depth=1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 63(%rsp)                   # 1-byte Spill
	jmp	.LBB6_9
.LBB6_8:                                #   in Loop: Header=BB6_6 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, (%rax)
	setl	%al
	movb	%al, 63(%rsp)                   # 1-byte Spill
.LBB6_9:                                #   in Loop: Header=BB6_6 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movb	63(%rsp), %dl                   # 1-byte Reload
	testb	$1, %dl
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB6_10
	jmp	.LBB6_11
.LBB6_10:                               #   in Loop: Header=BB6_6 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jmp	.LBB6_6
.LBB6_11:
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 8(%rcx)
	movq	%rcx, (%rax)
# %bb.12:
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jmp	.LBB6_13
.LBB6_13:
	movq	88(%rsp), %rax                  # 8-byte Reload
	.seh_startepilogue
	addq	$120, %rsp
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
	leaq	__unnamed_1(%rip), %rax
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
	leaq	__unnamed_2(%rip), %rax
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

	.lcomm	__unnamed_1,8,8                 # @0
	.lcomm	__unnamed_2,8,8                 # @1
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco__m3qjg16\\opt.s" # Object name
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
