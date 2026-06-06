	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"queue-using-circular-linked-list.c"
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
	callq	initializeQueue
# %bb.1:                                # %codeRepl
	leaq	48(%rsp), %rcx
	leaq	44(%rsp), %rdx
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
	.def	insert;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insert                          # -- Begin function insert
	.p2align	4
insert:                                 # @insert
.seh_proc insert
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%ecx, 52(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	52(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	cmpq	$0, 40(%rsp)
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB7_5
.LBB7_2:
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB7_4
# %bb.3:
	movq	40(%rsp), %rax
	movq	%rax, rear(%rip)
	movq	rear(%rip), %rcx
	movq	rear(%rip), %rax
	movq	%rcx, 8(%rax)
	jmp	.LBB7_5
.LBB7_4:
	movq	rear(%rip), %rax
	movq	8(%rax), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rcx
	movq	rear(%rip), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	%rax, rear(%rip)
.LBB7_5:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	initializeQueue;
	.scl	2;
	.type	32;
	.endef
	.globl	initializeQueue                 # -- Begin function initializeQueue
	.p2align	4
initializeQueue:                        # @initializeQueue
# %bb.0:
	movq	$0, rear(%rip)
	retq
                                        # -- End function
	.def	isEmpty;
	.scl	2;
	.type	32;
	.endef
	.globl	isEmpty                         # -- Begin function isEmpty
	.p2align	4
isEmpty:                                # @isEmpty
.seh_proc isEmpty
# %bb.0:
	pushq	%rax
	.seh_stackalloc 8
	.seh_endprologue
	cmpq	$0, rear(%rip)
	jne	.LBB9_2
# %bb.1:
	movl	$1, 4(%rsp)
	jmp	.LBB9_3
.LBB9_2:
	movl	$0, 4(%rsp)
.LBB9_3:
	movl	4(%rsp), %eax
	.seh_startepilogue
	popq	%rcx
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	Delete;
	.scl	2;
	.type	32;
	.endef
	.globl	Delete                          # -- Begin function Delete
	.p2align	4
Delete:                                 # @Delete
.seh_proc Delete
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB10_2
# %bb.1:
	leaq	"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB10_2:
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	cmpq	rear(%rip), %rax
	jne	.LBB10_4
# %bb.3:
	movq	rear(%rip), %rax
	movq	%rax, 40(%rsp)
	movq	$0, rear(%rip)
	jmp	.LBB10_5
.LBB10_4:
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	movq	8(%rax), %rcx
	movq	rear(%rip), %rax
	movq	%rcx, 8(%rax)
.LBB10_5:
	movq	40(%rsp), %rax
	movl	(%rax), %eax
	movl	%eax, 52(%rsp)
	movq	40(%rsp), %rcx
	callq	free
	movl	52(%rsp), %eax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	peek;
	.scl	2;
	.type	32;
	.endef
	.globl	peek                            # -- Begin function peek
	.p2align	4
peek:                                   # @peek
.seh_proc peek
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB11_2
# %bb.1:
	leaq	"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@"(%rip), %rcx
	callq	printf
	movl	$1, %ecx
	callq	exit
.LBB11_2:
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movl	(%rax), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	display;
	.scl	2;
	.type	32;
	.endef
	.globl	display                         # -- Begin function display
	.p2align	4
display:                                # @display
.seh_proc display
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB12_2
# %bb.1:
	leaq	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB12_5
.LBB12_2:
	leaq	"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movq	%rax, 32(%rsp)
# %bb.3:                                # %codeRepl
	leaq	32(%rsp), %rcx
	callq	display.extracted
# %bb.4:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
.LBB12_5:
	nop
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	size;
	.scl	2;
	.type	32;
	.endef
	.globl	size                            # -- Begin function size
	.p2align	4
size:                                   # @size
.seh_proc size
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	$0, 36(%rsp)
	callq	isEmpty
	cmpl	$0, %eax
	je	.LBB13_2
# %bb.1:
	movl	$0, 52(%rsp)
	jmp	.LBB13_5
.LBB13_2:
	movq	rear(%rip), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
# %bb.3:                                # %codeRepl
	leaq	36(%rsp), %rcx
	leaq	40(%rsp), %rdx
	callq	size.extracted
# %bb.4:
	movl	36(%rsp), %eax
	movl	%eax, 52(%rsp)
.LBB13_5:
	movl	52(%rsp), %eax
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
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB20_1
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	48(%rsp), %rax                  # 8-byte Reload
	cmpl	$6, (%rax)
	je	.LBB20_10
# %bb.2:                                #   in Loop: Header=BB20_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	decl	%eax
	movl	%eax, %ecx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	subl	$4, %eax
	ja	.LBB20_8
# %bb.11:                               #   in Loop: Header=BB20_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	leaq	.LJTI20_0(%rip), %rax
	movslq	(%rax,%rcx,4), %rcx
	addq	%rcx, %rax
	jmpq	*%rax
.LBB20_3:                               #   in Loop: Header=BB20_1 Depth=1
	callq	size
	movl	%eax, %edx
	leaq	"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_9
.LBB20_4:                               #   in Loop: Header=BB20_1 Depth=1
	callq	display
	jmp	.LBB20_9
.LBB20_5:                               #   in Loop: Header=BB20_1 Depth=1
	callq	peek
	movl	%eax, %edx
	leaq	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_9
.LBB20_6:                               #   in Loop: Header=BB20_1 Depth=1
	callq	Delete
	movl	%eax, %ecx
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	%ecx, (%rax)
	movl	(%rax), %edx
	leaq	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_9
.LBB20_7:                               #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rdx                  # 8-byte Reload
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %ecx
	callq	insert
	jmp	.LBB20_9
.LBB20_8:                               #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB20_9:                               #   in Loop: Header=BB20_1 Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB20_1
.LBB20_10:                              # %.exitStub
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI20_0:
	.long	.LBB20_7-.LJTI20_0
	.long	.LBB20_6-.LJTI20_0
	.long	.LBB20_5-.LJTI20_0
	.long	.LBB20_4-.LJTI20_0
	.long	.LBB20_3-.LJTI20_0
	.text
	.seh_endproc
                                        # -- End function
	.def	display.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function display.extracted
display.extracted:                      # @display.extracted
.seh_proc display.extracted
# %bb.0:                                # %newFuncRoot
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	jmp	.LBB21_1
.LBB21_1:                               # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movl	(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
# %bb.2:                                #   in Loop: Header=BB21_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %rax
	movq	rear(%rip), %rcx
	cmpq	8(%rcx), %rax
	je	.LBB21_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB21_1 Depth=1
	jmp	.LBB21_1
.LBB21_4:                               # %.exitStub
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	size.extracted;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function size.extracted
size.extracted:                         # @size.extracted
.seh_proc size.extracted
# %bb.0:                                # %newFuncRoot
	subq	$16, %rsp
	.seh_stackalloc 16
	.seh_endprologue
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	jmp	.LBB22_1
.LBB22_1:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	(%rcx), %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movq	(%rax), %rcx
	movq	8(%rcx), %rcx
	movq	%rcx, (%rax)
# %bb.2:                                #   in Loop: Header=BB22_1 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	(%rax), %rax
	movq	rear(%rip), %rcx
	cmpq	8(%rcx), %rax
	je	.LBB22_4
# %bb.3:                                # %._crit_edge
                                        #   in Loop: Header=BB22_1 Depth=1
	jmp	.LBB22_1
.LBB22_4:                               # %.exitStub
	.seh_startepilogue
	addq	$16, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@"
	.globl	"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@" # @"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@"
"??_C@_0CC@GICJIBPJ@1?4Insert?5an?5element?5in?5the?5queue@":
	.asciz	"1.Insert an element in the queue\n"

	.section	.rdata,"dr",discard,"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@"
	.globl	"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@" # @"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@"
"??_C@_0CE@OIACCCAD@2?4Delete?5an?5element?5from?5the?5que@":
	.asciz	"2.Delete an element from the queue\n"

	.section	.rdata,"dr",discard,"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@"
	.globl	"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@" # @"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@"
"??_C@_0CA@NEBFCNDD@3?4Display?5element?5at?5the?5front?6?$AA@":
	.asciz	"3.Display element at the front\n"

	.section	.rdata,"dr",discard,"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@"
	.globl	"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@" # @"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@"
"??_C@_0CF@KDGNHDMH@4?4Display?5all?5elements?5of?5the?5qu@":
	.asciz	"4.Display all elements of the queue\n"

	.section	.rdata,"dr",discard,"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@"
	.globl	"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@" # @"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@"
"??_C@_0BN@HBCPNEEM@5?4Display?5size?5of?5the?5queue?6?$AA@":
	.asciz	"5.Display size of the queue\n"

	.section	.rdata,"dr",discard,"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
	.globl	"??_C@_07FPCEBMMP@6?4Quit?6?$AA@" # @"??_C@_07FPCEBMMP@6?4Quit?6?$AA@"
"??_C@_07FPCEBMMP@6?4Quit?6?$AA@":
	.asciz	"6.Quit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BJ@PEHHNLMH@Element?5Deleted?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Element Deleted is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"
	.globl	"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@" # @"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@"
"??_C@_0BO@KHOPINOA@Element?5at?5the?5front?5is?5?3?5?$CFd?6?$AA@":
	.asciz	"Element at the front is : %d\n"

	.section	.rdata,"dr",discard,"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"
	.globl	"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@" # @"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@"
"??_C@_0BJ@FCPHBLOL@Size?5of?5the?5queue?5is?5?$CFd?6?$AA@":
	.asciz	"Size of the queue is %d\n"

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.bss
	.globl	rear                            # @rear
	.p2align	3, 0x0
rear:
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"
	.globl	"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@" # @"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@"
"??_C@_0BG@LOBJCJAE@Memory?5not?5available?6?$AA@":
	.asciz	"Memory not available\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@"
	.globl	"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@" # @"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@"
"??_C@_0BB@KCFFLBHE@Queue?5underflow?6?$AA@":
	.asciz	"Queue underflow\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@"
	.globl	"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@" # @"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@"
"??_C@_0BA@NKNFKLJD@Queue?5is?5Empty?6?$AA@":
	.asciz	"Queue is Empty\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
	.globl	"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@" # @"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@"
"??_C@_0BA@BFGIJCAP@Queue?5is?5empty?6?$AA@":
	.asciz	"Queue is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"
	.globl	"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@" # @"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@"
"??_C@_0M@JEGFOMNA@Queue?5is?5?3?6?$AA@":
	.asciz	"Queue is :\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_ud55g44_\\opt.s" # Object name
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
