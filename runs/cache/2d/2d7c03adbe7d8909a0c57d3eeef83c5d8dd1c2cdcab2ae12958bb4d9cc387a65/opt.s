	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sequential-search-sentinel.c"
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
	leaq	"??_C@_0BH@PFIDOEOH@Enter?5the?5elements?5?3?5?6?$AA@"(%rip), %rcx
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
	leaq	"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	456(%rsp), %rdx
	callq	scanf
	movl	456(%rsp), %r8d
	movl	460(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	Search
	movl	%eax, 44(%rsp)
	cmpl	$-1, 44(%rsp)
	jne	.LBB0_6
# %bb.5:
	movl	456(%rsp), %edx
	leaq	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_7
.LBB0_6:
	movl	44(%rsp), %r8d
	movl	456(%rsp), %edx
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
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movl	%r8d, 24(%rsp)
	movl	%edx, 20(%rsp)
	movq	%rcx, 8(%rsp)
	movl	$0, 4(%rsp)
	movl	24(%rsp), %edx
	movq	8(%rsp), %rax
	movslq	20(%rsp), %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	24(%rsp), %eax
	movq	8(%rsp), %rcx
	movslq	4(%rsp), %rdx
	cmpl	(%rcx,%rdx,4), %eax
	je	.LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movl	4(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 4(%rsp)
	jmp	.LBB3_1
.LBB3_3:
	movl	4(%rsp), %eax
	cmpl	20(%rsp), %eax
	jge	.LBB3_5
# %bb.4:
	movl	4(%rsp), %eax
	movl	%eax, 28(%rsp)
	jmp	.LBB3_6
.LBB3_5:
	movl	$-1, 28(%rsp)
.LBB3_6:
	movl	28(%rsp), %eax
	.seh_startepilogue
	addq	$32, %rsp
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
	.def	_vfprintf_l.Tgm;
	.scl	3;
	.type	32;
	.endef
	.text
	.p2align	4                               # -- Begin function _vfprintf_l.Tgm
_vfprintf_l.Tgm:                        # @_vfprintf_l.Tgm
.seh_proc _vfprintf_l.Tgm
# %bb.0:
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movq	168(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	160(%rsp), %rax
	movq	%r9, 112(%rsp)
	movq	%r8, 104(%rsp)
	movq	%rdx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movq	112(%rsp), %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	nop
	.seh_startepilogue
	addq	$120, %rsp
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
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movq	168(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	160(%rsp), %rax
	movq	%r9, 112(%rsp)
	movq	%r8, 104(%rsp)
	movq	%rdx, 96(%rsp)
	movq	%rcx, 88(%rsp)
	movq	112(%rsp), %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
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
	nop
	.seh_startepilogue
	addq	$120, %rsp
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

	.section	.rdata,"dr",discard,"??_C@_0BH@PFIDOEOH@Enter?5the?5elements?5?3?5?6?$AA@"
	.globl	"??_C@_0BH@PFIDOEOH@Enter?5the?5elements?5?3?5?6?$AA@" # @"??_C@_0BH@PFIDOEOH@Enter?5the?5elements?5?3?5?6?$AA@"
"??_C@_0BH@PFIDOEOH@Enter?5the?5elements?5?3?5?6?$AA@":
	.asciz	"Enter the elements : \n"

	.section	.rdata,"dr",discard,"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"
	.globl	"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@" # @"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"
"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@":
	.asciz	"Enter the value to be searched : "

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_cctdsf_f\\opt.s" # Object name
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
