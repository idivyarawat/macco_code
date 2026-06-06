	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"linked-list.c"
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 52(%rsp)
	movq	$0, 40(%rsp)
	movq	40(%rsp), %rcx
	callq	createList
	movq	%rax, 40(%rsp)
# %bb.1:                                # %codeRepl
	leaq	36(%rsp), %rcx
	leaq	40(%rsp), %rdx
	leaq	32(%rsp), %r8
	callq	main.extracted
# %bb.2:
	jmp	.LBB4_3
.LBB4_3:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 64(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	$1, 60(%rsp)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	movl	60(%rsp), %eax
	cmpl	56(%rsp), %eax
	jg	.LBB5_9
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	52(%rsp), %rdx
	callq	scanf
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, (%rax)
	movq	32(%rsp), %rax
	movq	$0, 8(%rax)
	cmpq	$0, 64(%rsp)
	jne	.LBB5_4
# %bb.3:                                #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB5_7
.LBB5_4:                                #   in Loop: Header=BB5_1 Depth=1
	movq	64(%rsp), %rax
	movq	%rax, 40(%rsp)
# %bb.5:                                # %codeRepl
                                        #   in Loop: Header=BB5_1 Depth=1
	leaq	40(%rsp), %rcx
	callq	createList.extracted
# %bb.6:                                #   in Loop: Header=BB5_1 Depth=1
	movq	32(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
.LBB5_7:                                #   in Loop: Header=BB5_1 Depth=1
	jmp	.LBB5_8
.LBB5_8:                                #   in Loop: Header=BB5_1 Depth=1
	movl	60(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 60(%rsp)
	jmp	.LBB5_1
.LBB5_9:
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB8_2
# %bb.1:
	jmp	.LBB8_3
.LBB8_2:
	movq	32(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	32(%rsp), %rax
	movq	8(%rax), %rcx
	callq	displayList
.LBB8_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	displayListR;
	.scl	2;
	.type	32;
	.endef
	.globl	displayListR                    # -- Begin function displayListR
	.p2align	4
displayListR:                           # @displayListR
.seh_proc displayListR
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)
	cmpq	$0, 32(%rsp)
	jne	.LBB9_2
# %bb.1:
	jmp	.LBB9_3
.LBB9_2:
	movq	32(%rsp), %rax
	movq	8(%rax), %rcx
	callq	displayListR
	movq	32(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
.LBB9_3:
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	countNodes;
	.scl	2;
	.type	32;
	.endef
	.globl	countNodes                      # -- Begin function countNodes
	.p2align	4
countNodes:                             # @countNodes
.seh_proc countNodes
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB10_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB10_3
.LBB10_2:
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	countNodes
	addl	$1, %eax
	movl	%eax, 52(%rsp)
.LBB10_3:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	sum;
	.scl	2;
	.type	32;
	.endef
	.globl	sum                             # -- Begin function sum
	.p2align	4
sum:                                    # @sum
.seh_proc sum
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB11_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB11_3
.LBB11_2:
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	sum
	movl	%eax, %ecx
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)
.LBB11_3:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	cmpq	$0, 40(%rsp)
	jne	.LBB12_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB12_5
.LBB12_2:
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	cmpl	48(%rsp), %eax
	jne	.LBB12_4
# %bb.3:
	movl	$1, 52(%rsp)
	jmp	.LBB12_5
.LBB12_4:
	movl	48(%rsp), %edx
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	search
	movl	%eax, 52(%rsp)
.LBB12_5:
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertLast;
	.scl	2;
	.type	32;
	.endef
	.globl	insertLast                      # -- Begin function insertLast
	.p2align	4
insertLast:                             # @insertLast
.seh_proc insertLast
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 60(%rsp)
	movq	%rcx, 48(%rsp)
	cmpq	$0, 48(%rsp)
	jne	.LBB13_2
# %bb.1:
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	60(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB13_3
.LBB13_2:
	movl	60(%rsp), %edx
	movq	48(%rsp), %rax
	movq	8(%rax), %rcx
	callq	insertLast
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	48(%rsp), %rax
	movq	%rax, 64(%rsp)
.LBB13_3:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	delLast;
	.scl	2;
	.type	32;
	.endef
	.globl	delLast                         # -- Begin function delLast
	.p2align	4
delLast:                                # @delLast
.seh_proc delLast
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 40(%rsp)
	movq	40(%rsp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB14_2
# %bb.1:
	movq	40(%rsp), %rcx
	callq	free
	movq	$0, 48(%rsp)
	jmp	.LBB14_3
.LBB14_2:
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	callq	delLast
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, 48(%rsp)
.LBB14_3:
	movq	48(%rsp), %rax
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
	jge	.LBB16_2
# %bb.1:
	movl	$4294967295, %eax               # imm = 0xFFFFFFFF
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB16_3
.LBB16_2:
	movl	100(%rsp), %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
.LBB16_3:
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
	.def	main.extracted;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function main.extracted
main.extracted:                         # @main.extracted
.seh_proc main.extracted
# %bb.0:                                # %newFuncRoot
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB21_1
.LBB21_1:                               # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07EKKOAOPN@8?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	cmpl	$8, (%rax)
	je	.LBB21_15
# %bb.2:                                #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	subl	$6, %eax
	ja	.LBB21_13
# %bb.16:                               #   in Loop: Header=BB21_1 Depth=1
	movq	40(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI21_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB21_3:                               #   in Loop: Header=BB21_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	delLast
	movq	%rax, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	leaq	"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB21_14
.LBB21_4:                               #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	48(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	insertLast
	movq	%rax, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, (%rax)
	jmp	.LBB21_14
.LBB21_5:                               #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	movq	48(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rcx), %edx
	movq	(%rax), %rcx
	callq	search
	cmpl	$1, %eax
	je	.LBB21_7
# %bb.6:                                #   in Loop: Header=BB21_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB21_8
.LBB21_7:                               #   in Loop: Header=BB21_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edx
	leaq	"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"(%rip), %rcx
	callq	printf
.LBB21_8:                               #   in Loop: Header=BB21_1 Depth=1
	jmp	.LBB21_14
.LBB21_9:                               #   in Loop: Header=BB21_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	sum
	movl	%eax, %edx
	leaq	"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB21_14
.LBB21_10:                              #   in Loop: Header=BB21_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	countNodes
	movl	%eax, %edx
	leaq	"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB21_14
.LBB21_11:                              #   in Loop: Header=BB21_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	displayListR
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB21_14
.LBB21_12:                              #   in Loop: Header=BB21_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	callq	displayList
	leaq	"??_C@_02PHMGELLB@?6?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB21_14
.LBB21_13:                              #   in Loop: Header=BB21_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB21_14:                              #   in Loop: Header=BB21_1 Depth=1
	jmp	.LBB21_1
.LBB21_15:                              # %.exitStub
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI21_0:
	.long	.LBB21_12-.LJTI21_0
	.long	.LBB21_11-.LJTI21_0
	.long	.LBB21_10-.LJTI21_0
	.long	.LBB21_9-.LJTI21_0
	.long	.LBB21_5-.LJTI21_0
	.long	.LBB21_4-.LJTI21_0
	.long	.LBB21_3-.LJTI21_0
	.text
	.seh_endproc
                                        # -- End function
	.def	createList.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function createList.extracted
createList.extracted:                   # @createList.extracted
.seh_proc createList.extracted
# %bb.0:                                # %newFuncRoot
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	movq	%rcx, (%rsp)                    # 8-byte Spill
	jmp	.LBB22_1
.LBB22_1:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rax
	cmpq	$0, 8(%rax)
	je	.LBB22_3
# %bb.2:                                #   in Loop: Header=BB22_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
	jmp	.LBB22_1
.LBB22_3:                               # %.exitStub
	.seh_startepilogue
	popq	%rax
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
	.globl	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" # @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@":
	.asciz	"1.Display List\n"

	.section	.rdata,"dr",discard,"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@"
	.globl	"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@" # @"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@"
"??_C@_0CB@HPBFFOOI@2?4Display?5List?5in?5reverse?5order?6@":
	.asciz	"2.Display List in reverse order\n"

	.section	.rdata,"dr",discard,"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@"
	.globl	"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@" # @"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@"
"??_C@_0P@FDNDEMAB@3?4Count?5nodes?6?$AA@":
	.asciz	"3.Count nodes\n"

	.section	.rdata,"dr",discard,"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@"
	.globl	"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@" # @"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@"
"??_C@_0BP@CAEGLPKI@4?4Sum?5of?5elements?5of?5the?5list?6?$AA@":
	.asciz	"4.Sum of elements of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@"
	.globl	"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@" # @"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@"
"??_C@_0BJ@ENLJCCEN@5?4Search?5for?5an?5element?6?$AA@":
	.asciz	"5.Search for an element\n"

	.section	.rdata,"dr",discard,"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@"
	.globl	"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@" # @"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@"
"??_C@_0CB@MFJEIBIA@6?4Insert?5at?5the?5end?5of?5the?5list?6@":
	.asciz	"6.Insert at the end of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@"
	.globl	"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@" # @"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@"
"??_C@_0CE@PGDCLPKJ@7?4Delete?5the?5last?5node?5of?5the?5li@":
	.asciz	"7.Delete the last node of the list\n"

	.section	.rdata,"dr",discard,"??_C@_07EKKOAOPN@8?4Quit?6?$AA@"
	.globl	"??_C@_07EKKOAOPN@8?4Quit?6?$AA@" # @"??_C@_07EKKOAOPN@8?4Quit?6?$AA@"
"??_C@_07EKKOAOPN@8?4Quit?6?$AA@":
	.asciz	"8.Quit\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
	.globl	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@" # @"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"
"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@":
	.asciz	"Enter your choice : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_02PHMGELLB@?6?6?$AA@"
	.globl	"??_C@_02PHMGELLB@?6?6?$AA@"    # @"??_C@_02PHMGELLB@?6?6?$AA@"
"??_C@_02PHMGELLB@?6?6?$AA@":
	.asciz	"\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"
	.globl	"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@" # @"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@"
"??_C@_0BF@GMLAEAAN@Number?5of?5nodes?$DN?$CFd?6?6?$AA@":
	.asciz	"Number of nodes=%d\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"
	.globl	"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@" # @"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@"
"??_C@_0BH@JNHABIHL@Sum?5of?5elements?5?$DN?5?$CFd?6?6?$AA@":
	.asciz	"Sum of elements = %d\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
	.globl	"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@" # @"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@"
"??_C@_0CE@DGFAKAOH@Enter?5the?5element?5to?5be?5searched@":
	.asciz	"Enter the element to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"
	.globl	"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@" # @"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@"
"??_C@_0BF@BNIAHCMG@?$CFd?5present?5in?5list?6?6?$AA@":
	.asciz	"%d present in list\n\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"
	.globl	"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@" # @"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@"
"??_C@_0BN@NKPJOJDK@?$CFd?5not?5present?5in?5the?5list?6?6?$AA@":
	.asciz	"%d not present in the list\n\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
	.globl	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@" # @"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"
"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@":
	.asciz	"Enter the element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@"
	.globl	"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@" # @"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@"
"??_C@_0BJ@DFENEGDH@Last?5node?5deleted?4?4?4?4?4?4?6?$AA@":
	.asciz	"Last node deleted......\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_7_e5ncz_\\opt.s" # Object name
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
