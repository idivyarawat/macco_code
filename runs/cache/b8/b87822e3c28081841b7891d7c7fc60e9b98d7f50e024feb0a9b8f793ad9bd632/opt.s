	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"recursive-binary-search.c"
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
	subq	$472, %rsp                      # imm = 0x1D8
	.seh_stackalloc 472
	.seh_endprologue
	movl	$0, 468(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	460(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CH@MAADHMHE@Enter?5the?5elements?5in?5sorted?5ord@"(%rip), %rcx
	callq	printf
	movl	$0, 464(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	464(%rsp), %eax
	cmpl	460(%rsp), %eax
	jge	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	464(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	464(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 464(%rsp)
	jmp	.LBB0_1
.LBB0_4:
	leaq	"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	456(%rsp), %rdx
	callq	scanf
	movl	456(%rsp), %r8d
	movl	460(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	Search
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
	movl	456(%rsp), %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	cmpl	$-1, %eax
	jne	.LBB0_6
# %bb.5:
	movl	40(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_7
.LBB0_6:
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %r8d
	leaq	"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_7:
	movl	468(%rsp), %eax
	.seh_startepilogue
	addq	$472, %rsp                      # imm = 0x1D8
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
	.def	Search;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	Search                          # -- Begin function Search
	.p2align	4
Search:                                 # @Search
.seh_proc Search
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%r8d, 52(%rsp)
	movl	%edx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movl	52(%rsp), %r9d
	movl	48(%rsp), %r8d
	subl	$1, %r8d
	movq	40(%rsp), %rcx
	xorl	%edx, %edx
	callq	SearchR
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	SearchR;
	.scl	2;
	.type	32;
	.endef
	.globl	SearchR                         # -- Begin function SearchR
	.p2align	4
SearchR:                                # @SearchR
.seh_proc SearchR
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%r9d, 80(%rsp)
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	movl	72(%rsp), %eax
	cmpl	76(%rsp), %eax
	jle	.LBB4_2
# %bb.1:
	movl	$-1, 84(%rsp)
	jmp	.LBB4_7
.LBB4_2:
	movl	72(%rsp), %eax
	addl	76(%rsp), %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, 60(%rsp)
	movl	80(%rsp), %eax
	movq	64(%rsp), %rcx
	movslq	60(%rsp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	movl	80(%rsp), %edx
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	64(%rsp), %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movl	60(%rsp), %edx
	movl	%edx, 56(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jle	.LBB4_4
# %bb.3:
	movl	44(%rsp), %r9d                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	76(%rsp), %r8d
	addl	$1, %edx
	callq	SearchR
	movl	%eax, 84(%rsp)
	jmp	.LBB4_7
.LBB4_4:
	movl	44(%rsp), %eax                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movslq	%edx, %rdx
	movl	(%rcx,%rdx,4), %ecx
	movl	60(%rsp), %edx
	movl	%edx, 40(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB4_6
# %bb.5:
	movl	40(%rsp), %r8d                  # 4-byte Reload
	movl	80(%rsp), %r9d
	subl	$1, %r8d
	movl	72(%rsp), %edx
	movq	64(%rsp), %rcx
	callq	SearchR
	movl	%eax, 84(%rsp)
	jmp	.LBB4_7
.LBB4_6:
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 84(%rsp)
.LBB4_7:
	movl	84(%rsp), %eax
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
	.section	.rdata,"dr",discard,"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
	.globl	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@" # @"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"
"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@":
	.asciz	"Enter the number of elements : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CH@MAADHMHE@Enter?5the?5elements?5in?5sorted?5ord@"
	.globl	"??_C@_0CH@MAADHMHE@Enter?5the?5elements?5in?5sorted?5ord@" # @"??_C@_0CH@MAADHMHE@Enter?5the?5elements?5in?5sorted?5ord@"
"??_C@_0CH@MAADHMHE@Enter?5the?5elements?5in?5sorted?5ord@":
	.asciz	"Enter the elements in sorted order : \n"

	.section	.rdata,"dr",discard,"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@"
	.globl	"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@" # @"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@"
"??_C@_0CB@OAKHGHEJ@Enter?5the?5item?5to?5be?5searched?5?3?5@":
	.asciz	"Enter the item to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"
	.globl	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@" # @"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"
"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@":
	.asciz	"%d not found in array\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"
	.globl	"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@" # @"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"
"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@":
	.asciz	"%d found at index %d\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_sx2jv_3d\\opt.s" # Object name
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
