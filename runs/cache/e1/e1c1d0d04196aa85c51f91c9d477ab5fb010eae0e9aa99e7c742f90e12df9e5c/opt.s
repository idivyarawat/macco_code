	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"sequential-search-sorted-array.c"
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
	subq	$264, %rsp                      # imm = 0x108
	.seh_stackalloc 264
	.seh_endprologue
	movl	$0, 260(%rsp)
	leaq	"??_C@_0CA@FJAAEBLC@Enter?5the?5number?5of?5elements?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	252(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@"(%rip), %rcx
	callq	printf
	movl	$0, 256(%rsp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	256(%rsp), %ecx
	movb	$1, %al
	cmpl	252(%rsp), %ecx
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jge	.LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movslq	256(%rsp), %rax
	leaq	48(%rsp), %rdx
	shlq	$2, %rax
	addq	%rax, %rdx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	callq	scanf
	jmp	.LBB0_4
.LBB0_3:                                # %Flow1
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_5
	jmp	.LBB0_1
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movl	256(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 256(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB0_3
.LBB0_5:
	leaq	"??_C@_0CC@KOAGMBMK@Enter?5the?5value?5to?5be?5searched?5?3@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	248(%rsp), %rdx
	callq	scanf
	movl	248(%rsp), %r8d
	movl	252(%rsp), %edx
	leaq	48(%rsp), %rcx
	callq	Search
	movl	%eax, 44(%rsp)
	movb	$1, %al
	cmpl	$-1, 44(%rsp)
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jne	.LBB0_8
.LBB0_6:                                # %Flow
	movb	42(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_7
	jmp	.LBB0_9
.LBB0_7:
	movl	248(%rsp), %edx
	leaq	"??_C@_0BH@KOJPIICC@?$CFd?5not?5found?5in?5array?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_9
.LBB0_8:
	movl	44(%rsp), %r8d
	movl	248(%rsp), %edx
	leaq	"??_C@_0BG@NGFDBBMD@?$CFd?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jmp	.LBB0_6
.LBB0_9:
	movl	260(%rsp), %eax
	.seh_startepilogue
	addq	$264, %rsp                      # imm = 0x108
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
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%r8d, 32(%rsp)
	movl	%edx, 28(%rsp)
	movq	%rcx, 16(%rsp)
	movl	$0, 12(%rsp)
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	movl	12(%rsp), %ecx
	movb	$1, %al
	cmpl	28(%rsp), %ecx
	movb	%al, %cl
	movb	%cl, 10(%rsp)                   # 1-byte Spill
	movb	%al, 11(%rsp)                   # 1-byte Spill
	jl	.LBB3_4
	jmp	.LBB3_6
.LBB3_2:                                # %Flow1
	movb	9(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_3
	jmp	.LBB3_10
.LBB3_3:                                # %._crit_edge
	jmp	.LBB3_10
.LBB3_4:                                #   in Loop: Header=BB3_1 Depth=1
	movq	16(%rsp), %rax
	movslq	12(%rsp), %rcx
	movl	(%rax,%rcx,4), %ecx
	movb	$1, %al
	cmpl	32(%rsp), %ecx
	movb	%al, 8(%rsp)                    # 1-byte Spill
	jl	.LBB3_7
	jmp	.LBB3_8
.LBB3_5:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 9(%rsp)                    # 1-byte Spill
	jmp	.LBB3_2
.LBB3_6:                                # %Flow2
                                        #   in Loop: Header=BB3_1 Depth=1
	movb	10(%rsp), %cl                   # 1-byte Reload
	movb	11(%rsp), %al                   # 1-byte Reload
	movb	%cl, 7(%rsp)                    # 1-byte Spill
	testb	$1, %al
	jne	.LBB3_15
	jmp	.LBB3_1
.LBB3_7:                                #   in Loop: Header=BB3_1 Depth=1
	jmp	.LBB3_9
.LBB3_8:                                # %Flow3
                                        #   in Loop: Header=BB3_1 Depth=1
	movb	8(%rsp), %al                    # 1-byte Reload
	xorl	%ecx, %ecx
                                        # kill: def $cl killed $cl killed $ecx
	movb	%cl, 10(%rsp)                   # 1-byte Spill
	movb	%al, 11(%rsp)                   # 1-byte Spill
	jmp	.LBB3_6
.LBB3_9:                                #   in Loop: Header=BB3_1 Depth=1
	movl	12(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 12(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 8(%rsp)                    # 1-byte Spill
	jmp	.LBB3_8
.LBB3_10:
	movq	16(%rsp), %rax
	movslq	12(%rsp), %rcx
	movl	(%rax,%rcx,4), %ecx
	movb	$1, %al
	cmpl	32(%rsp), %ecx
	movb	%al, 6(%rsp)                    # 1-byte Spill
	jne	.LBB3_13
.LBB3_11:                               # %Flow
	movb	6(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB3_12
	jmp	.LBB3_14
.LBB3_12:
	movl	12(%rsp), %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB3_14
.LBB3_13:
	movl	$-1, 36(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 6(%rsp)                    # 1-byte Spill
	jmp	.LBB3_11
.LBB3_14:
	movl	36(%rsp), %eax
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
.LBB3_15:                               # %loop.exit.guard
	movb	7(%rsp), %cl                    # 1-byte Reload
	xorb	$-1, %cl
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 9(%rsp)                    # 1-byte Spill
	jne	.LBB3_5
	jmp	.LBB3_2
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

	.section	.rdata,"dr",discard,"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@"
	.globl	"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@" # @"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@"
"??_C@_0CI@BDCFNCPF@Enter?5the?5elements?$CIin?5sorted?5ord@":
	.asciz	"Enter the elements(in sorted order) : \n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_y1hz9byc\\opt.s" # Object name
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
