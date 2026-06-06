	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sorted-linked-list.c"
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
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_09CKHCFEL@3?4Search?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	movl	64(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	$4, %eax
	jne	.LBB0_3
# %bb.2:
	jmp	.LBB0_9
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	je	.LBB0_4
	jmp	.LBB0_10
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	subl	$2, %eax
	je	.LBB0_5
	jmp	.LBB0_11
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	je	.LBB0_6
	jmp	.LBB0_7
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rcx
	callq	displayList
	jmp	.LBB0_8
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInOrder
	movq	%rax, 48(%rsp)
	jmp	.LBB0_8
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	search
	jmp	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	jmp	.LBB0_1
.LBB0_9:
	xorl	%eax, %eax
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)
	cmpq	$0, %rcx
	jne	.LBB3_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB3_6
.LBB3_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB3_5
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	8(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB3_3
.LBB3_5:
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB3_6:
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
	.globl	insertInOrder                   # -- Begin function insertInOrder
	.p2align	4
insertInOrder:                          # @insertInOrder
.seh_proc insertInOrder
# %bb.0:
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movl	%edx, 108(%rsp)
	movq	%rcx, 96(%rsp)
	movl	$16, %ecx
	callq	malloc
	movl	60(%rsp), %edx                  # 4-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)
	movl	%edx, (%rax)
	cmpq	$0, %rcx
	je	.LBB4_2
# %bb.1:
	movl	60(%rsp), %eax                  # 4-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	cmpl	(%rcx), %eax
	jge	.LBB4_3
.LBB4_2:
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 8(%rax)
	movq	%rax, 96(%rsp)
	movq	%rax, 112(%rsp)
	jmp	.LBB4_9
.LBB4_3:
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 88(%rsp)
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rax
	movq	%rax, %rcx
	addq	$8, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	8(%rax), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 59(%rsp)                   # 1-byte Spill
	je	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, (%rax)
	setle	%al
	movb	%al, 59(%rsp)                   # 1-byte Spill
.LBB4_6:                                #   in Loop: Header=BB4_4 Depth=1
	movb	59(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_7
	jmp	.LBB4_8
.LBB4_7:                                #   in Loop: Header=BB4_4 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 88(%rsp)
	jmp	.LBB4_4
.LBB4_8:
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	%r8, 8(%rdx)
	movq	%rdx, (%rcx)
	movq	%rax, 112(%rsp)
.LBB4_9:
	movq	112(%rsp), %rax
	.seh_startepilogue
	addq	$120, %rsp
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
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movl	%edx, 84(%rsp)
	movq	%rcx, 72(%rsp)
	cmpq	$0, %rcx
	jne	.LBB5_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB5_14
.LBB5_2:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 64(%rsp)
	movl	$1, 60(%rsp)
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	cmpq	$0, %rcx
	movb	%al, 43(%rsp)                   # 1-byte Spill
	je	.LBB5_5
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, (%rax)
	setle	%al
	movb	%al, 43(%rsp)                   # 1-byte Spill
.LBB5_5:                                #   in Loop: Header=BB5_3 Depth=1
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB5_6
	jmp	.LBB5_9
.LBB5_6:                                #   in Loop: Header=BB5_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, (%rax)
	jne	.LBB5_8
# %bb.7:
	jmp	.LBB5_10
.LBB5_8:                                #   in Loop: Header=BB5_3 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 60(%rsp)
	movq	8(%rax), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB5_3
.LBB5_9:
	jmp	.LBB5_10
.LBB5_10:
	movq	32(%rsp), %rax                  # 8-byte Reload
	cmpq	$0, %rax
	je	.LBB5_12
# %bb.11:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, (%rax)
	je	.LBB5_13
.LBB5_12:
	movl	44(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB5_14
.LBB5_13:
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %r8d
	leaq	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB5_14:
	nop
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
	leaq	__unnamed_2(%rip), %rax
	retq
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
	.globl	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" # @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@":
	.asciz	"1.Display List\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@"
	.globl	"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@" # @"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@"
"??_C@_0BF@NOFJJEKD@2?4Insert?5a?5new?5node?6?$AA@":
	.asciz	"2.Insert a new node\n"

	.section	.rdata,"dr",discard,"??_C@_09CKHCFEL@3?4Search?6?$AA@"
	.globl	"??_C@_09CKHCFEL@3?4Search?6?$AA@" # @"??_C@_09CKHCFEL@3?4Search?6?$AA@"
"??_C@_09CKHCFEL@3?4Search?6?$AA@":
	.asciz	"3.Search\n"

	.section	.rdata,"dr",discard,"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
	.globl	"??_C@_07HNNGJPIO@4?4Exit?6?$AA@" # @"??_C@_07HNNGJPIO@4?4Exit?6?$AA@"
"??_C@_07HNNGJPIO@4?4Exit?6?$AA@":
	.asciz	"4.Exit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
	.globl	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" # @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@":
	.asciz	"Enter the element to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"
	.globl	"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@" # @"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@"
"??_C@_0BG@KDNKBIHA@?$CFd?5not?5found?5in?5list?6?$AA@":
	.asciz	"%d not found in list\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@" # @"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@"
"??_C@_0BG@PFPEKEBB@?$CFd?5is?5at?5position?5?$CFd?6?$AA@":
	.asciz	"%d is at position %d\n"

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_02PHMGELLB@?6?6?$AA@"
	.globl	"??_C@_02PHMGELLB@?6?6?$AA@"    # @"??_C@_02PHMGELLB@?6?6?$AA@"
"??_C@_02PHMGELLB@?6?6?$AA@":
	.asciz	"\n\n"

	.lcomm	__unnamed_1,8,8                 # @0
	.lcomm	__unnamed_2,8,8                 # @1
