	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"circular-linked-list.c"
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 48(%rsp)
	movq	48(%rsp), %rcx
	callq	createList
	movq	%rax, 48(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07JDIOBMFB@7?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	cmpl	$7, 64(%rsp)
	jne	.LBB4_3
# %bb.2:
	jmp	.LBB4_12
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	64(%rsp), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$5, %eax
	ja	.LBB4_10
# %bb.13:                               #   in Loop: Header=BB4_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI4_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB4_4:                                #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rcx
	callq	displayList
	jmp	.LBB4_11
.LBB4_5:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInEmptyList
	movq	%rax, 48(%rsp)
	jmp	.LBB4_11
.LBB4_6:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 48(%rsp)
	jmp	.LBB4_11
.LBB4_7:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAtEnd
	movq	%rax, 48(%rsp)
	jmp	.LBB4_11
.LBB4_8:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	56(%rsp), %r8d
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAfter
	movq	%rax, 48(%rsp)
	jmp	.LBB4_11
.LBB4_9:                                #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	deleteNode
	movq	%rax, 48(%rsp)
	jmp	.LBB4_11
.LBB4_10:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB4_11:                               #   in Loop: Header=BB4_1 Depth=1
	jmp	.LBB4_1
.LBB4_12:
	movl	68(%rsp), %eax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI4_0:
	.long	.LBB4_4-.LJTI4_0
	.long	.LBB4_5-.LJTI4_0
	.long	.LBB4_6-.LJTI4_0
	.long	.LBB4_7-.LJTI4_0
	.long	.LBB4_8-.LJTI4_0
	.long	.LBB4_9-.LJTI4_0
	.text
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movq	$0, 56(%rsp)
	cmpl	$0, 48(%rsp)
	jne	.LBB5_2
# %bb.1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB5_7
.LBB5_2:
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInEmptyList
	movq	%rax, 56(%rsp)
	movl	$2, 52(%rsp)
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	cmpl	48(%rsp), %eax
	jg	.LBB5_6
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	movq	%rax, 56(%rsp)
# %bb.5:                                #   in Loop: Header=BB5_3 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	jmp	.LBB5_3
.LBB5_6:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB5_7:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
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
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB8_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_7
.LBB8_2:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
# %bb.4:                                #   in Loop: Header=BB8_3 Depth=1
	movq	40(%rsp), %rax
	movq	48(%rsp), %rcx
	cmpq	8(%rcx), %rax
	je	.LBB8_6
# %bb.5:                                # %._crit_edge
                                        #   in Loop: Header=BB8_3 Depth=1
	jmp	.LBB8_3
.LBB8_6:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB8_7:
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInEmptyList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInEmptyList               # -- Begin function insertInEmptyList
	.p2align	4
insertInEmptyList:                      # @insertInEmptyList
.seh_proc insertInEmptyList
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
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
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
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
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
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rcx
	movq	40(%rsp), %rax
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
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.seh_proc insertAfter
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	56(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB12_3
# %bb.2:
	jmp	.LBB12_7
.LBB12_3:                               #   in Loop: Header=BB12_1 Depth=1
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
# %bb.4:                                #   in Loop: Header=BB12_1 Depth=1
	movq	40(%rsp), %rax
	movq	56(%rsp), %rcx
	cmpq	8(%rcx), %rax
	jne	.LBB12_6
# %bb.5:                                # %._crit_edge1
	jmp	.LBB12_7
.LBB12_6:                               # %._crit_edge
                                        #   in Loop: Header=BB12_1 Depth=1
	jmp	.LBB12_1
.LBB12_7:
	movq	40(%rsp), %rax
	movq	56(%rsp), %rcx
	cmpq	8(%rcx), %rax
	je	.LBB12_9
# %bb.8:                                # %._crit_edge2
	jmp	.LBB12_12
.LBB12_9:
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	cmpl	68(%rsp), %eax
	jne	.LBB12_11
# %bb.10:                               # %._crit_edge3
	jmp	.LBB12_12
.LBB12_11:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB12_16
.LBB12_12:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	64(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	cmpq	56(%rsp), %rax
	je	.LBB12_14
# %bb.13:                               # %._crit_edge4
	jmp	.LBB12_15
.LBB12_14:
	movq	48(%rsp), %rax
	movq	%rax, 56(%rsp)
.LBB12_15:
	jmp	.LBB12_16
.LBB12_16:
	movq	56(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.seh_proc deleteNode
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 60(%rsp)
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB13_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB13_22
.LBB13_2:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	cmpq	48(%rsp), %rax
	je	.LBB13_4
# %bb.3:                                # %._crit_edge
	jmp	.LBB13_7
.LBB13_4:
	movq	48(%rsp), %rax
	movl	(%rax), %eax
	cmpl	60(%rsp), %eax
	je	.LBB13_6
# %bb.5:                                # %._crit_edge1
	jmp	.LBB13_7
.LBB13_6:
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	$0, 48(%rsp)
	movq	40(%rsp), %rcx
	callq	free
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB13_22
.LBB13_7:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	60(%rsp), %eax
	jne	.LBB13_9
# %bb.8:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rcx
	callq	free
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB13_22
.LBB13_9:
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
.LBB13_10:                              # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	cmpq	48(%rsp), %rax
	jne	.LBB13_12
# %bb.11:                               # %._crit_edge2
	jmp	.LBB13_15
.LBB13_12:                              #   in Loop: Header=BB13_10 Depth=1
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	cmpl	60(%rsp), %eax
	jne	.LBB13_14
# %bb.13:
	jmp	.LBB13_15
.LBB13_14:                              #   in Loop: Header=BB13_10 Depth=1
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB13_10
.LBB13_15:
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	cmpq	48(%rsp), %rax
	je	.LBB13_17
# %bb.16:
	movq	32(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rcx
	callq	free
	jmp	.LBB13_21
.LBB13_17:
	movq	48(%rsp), %rax
	movl	(%rax), %eax
	cmpl	60(%rsp), %eax
	jne	.LBB13_19
# %bb.18:
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	40(%rsp), %rcx
	callq	free
	jmp	.LBB13_20
.LBB13_19:
	movl	60(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
.LBB13_20:
	jmp	.LBB13_21
.LBB13_21:
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB13_22:
	movq	64(%rsp), %rax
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
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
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
	movl	%eax, 100(%rsp)
	cmpl	$0, 100(%rsp)
	jge	.LBB15_2
# %bb.1:
	movl	$-1, 92(%rsp)
	jmp	.LBB15_3
.LBB15_2:
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	movl	%eax, 92(%rsp)
.LBB15_3:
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
	.section	.rdata,"dr",discard,"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
	.globl	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" # @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@":
	.asciz	"1.Display List\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@"
	.globl	"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@" # @"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@"
"??_C@_0BJ@FAFPCJNA@2?4Insert?5in?5?5empty?5list?6?$AA@":
	.asciz	"2.Insert in  empty list\n"

	.section	.rdata,"dr",discard,"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@"
	.globl	"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@" # @"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@"
"??_C@_0BL@BAAPEIMB@3?4Insert?5in?5the?5beginning?6?$AA@":
	.asciz	"3.Insert in the beginning\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@"
	.globl	"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@" # @"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@"
"??_C@_0BF@HJPONOFF@4?4Insert?5at?5the?5end?6?$AA@":
	.asciz	"4.Insert at the end\n"

	.section	.rdata,"dr",discard,"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@"
	.globl	"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@" # @"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@"
"??_C@_0BH@PGNNDDKF@5?4Insert?5after?5a?5node?6?$AA@":
	.asciz	"5.Insert after a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@"
	.globl	"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@" # @"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@"
"??_C@_0BB@PCDJOCAA@6?4Delete?5a?5node?6?$AA@":
	.asciz	"6.Delete a node\n"

	.section	.rdata,"dr",discard,"??_C@_07JDIOBMFB@7?4Quit?6?$AA@"
	.globl	"??_C@_07JDIOBMFB@7?4Quit?6?$AA@" # @"??_C@_07JDIOBMFB@7?4Quit?6?$AA@"
"??_C@_07JDIOBMFB@7?4Quit?6?$AA@":
	.asciz	"7.Quit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
	.globl	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" # @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@":
	.asciz	"Enter the element after which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
	.globl	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" # @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@":
	.asciz	"Enter the element to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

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

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" # @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@":
	.asciz	"%d not present in the list\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" # @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"
"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@":
	.asciz	"Element %d not found\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco__b9f29pe\\opt.s" # Object name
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
