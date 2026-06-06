	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"linear-probing.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	main                            # -- Begin function main
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$632, %rsp                      # imm = 0x278
	.seh_stackalloc 632
	.seh_endprologue
	movl	$24, %eax
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$556, %rax                      # imm = 0x22C
	je	.LBB0_2
# %bb.14:                               #   in Loop: Header=BB0_1 Depth=1
	andl	$0, 96(%rsp,%rax)
	addq	$28, %rax
	jmp	.LBB0_1
.LBB0_2:
	leaq	.Lstr(%rip), %rdi
	leaq	.Lstr.1(%rip), %r14
	leaq	.Lstr.2(%rip), %r15
	leaq	.Lstr.3(%rip), %r12
	leaq	.Lstr.4(%rip), %r13
	leaq	.Lstr.5(%rip), %rsi
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rbp
.LBB0_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	leaq	32(%rsp), %rbx
.LBB0_4:                                #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rdi, %rcx
	callq	puts
	movq	%r14, %rcx
	callq	puts
	movq	%r15, %rcx
	callq	puts
	movq	%r12, %rcx
	callq	puts
	movq	%r13, %rcx
	callq	puts
	movq	%rsi, %rcx
	callq	puts
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	callq	scanf
	movl	32(%rsp), %eax
	decl	%eax
	cmpl	$4, %eax
	ja	.LBB0_4
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
	leaq	.LJTI0_0(%rip), %rcx
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmpq	*%rax
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=2
	leaq	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rcx
	leaq	40(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DKCKIIND@?$CFs?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movq	56(%rsp), %rax
	movq	%rax, 80(%rsp)
	movups	40(%rsp), %xmm0
	movaps	%xmm0, 64(%rsp)
	leaq	64(%rsp), %rcx
	leaq	96(%rsp), %rdx
	callq	insert
	jmp	.LBB0_4
.LBB0_11:                               #   in Loop: Header=BB0_4 Depth=2
	leaq	.Lstr.6(%rip), %rcx
	callq	puts
	movq	%rbp, %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %ecx
	leaq	96(%rsp), %rdx
	callq	del
	jmp	.LBB0_4
.LBB0_12:                               #   in Loop: Header=BB0_4 Depth=2
	leaq	96(%rsp), %rcx
	callq	displayTable
	jmp	.LBB0_4
.LBB0_7:                                #   in Loop: Header=BB0_3 Depth=1
	movq	%r12, %rsi
	movq	%r15, %r12
	movq	%r14, %r15
	movq	%rdi, %r14
	leaq	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	%rbp, %rbx
	movq	%rbp, %rcx
	leaq	36(%rsp), %rdx
	callq	scanf
	movl	36(%rsp), %ecx
	leaq	96(%rsp), %rdx
	callq	search
	cmpl	$-1, %eax
	je	.LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_3 Depth=1
	movl	%eax, %edi
	leaq	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"(%rip), %rcx
	movl	%eax, %edx
	callq	printf
	movslq	%edi, %rax
	imulq	$28, %rax, %rax
	leaq	(%rsp,%rax), %r8
	addq	$100, %r8
	movl	-4(%r8), %edx
	leaq	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	leaq	.Lstr.11(%rip), %rcx
	callq	puts
.LBB0_9:                                #   in Loop: Header=BB0_3 Depth=1
	movq	%r14, %rdi
	movq	%r15, %r14
	movq	%r12, %r15
	movq	%rsi, %r12
	leaq	.Lstr.5(%rip), %rsi
	movq	%rbx, %rbp
	jmp	.LBB0_3
.LBB0_13:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$632, %rsp                      # imm = 0x278
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.section	.rdata,"dr"
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_12-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
	.text
	.seh_endproc
                                        # -- End function
	.def	printf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,printf
	.globl	printf                          # -- Begin function printf
printf:                                 # @printf
.seh_proc printf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfprintf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	72(%rsp), %rdi
	movq	%rdx, (%rdi)
	movq	%r8, 8(%rdi)
	movq	%r9, 16(%rdi)
	movq	%rdi, 32(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rcx
	movq	%rsi, %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	callq	_vfscanf_l
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
insert:                                 # @insert
.seh_proc insert
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	.seh_endprologue
	movq	%rdx, %r8
	movl	(%rcx), %r10d
	movl	$19, %esi
	movl	%r10d, %eax
	cltd
	idivl	%esi
	movl	%edx, %r11d
	movl	$1, %edi
	leaq	.Lstr.8(%rip), %r9
	leaq	.Lstr.9(%rip), %rbx
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$19, %edi
	je	.LBB3_6
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	movslq	%edx, %rax
	imulq	$28, %rax, %rdx
	leaq	(%r8,%rdx), %rax
	cmpl	$1, 24(%r8,%rdx)
	jbe	.LBB3_3
# %bb.4:                                #   in Loop: Header=BB3_1 Depth=1
	cmpl	%r10d, (%rax)
	je	.LBB3_5
# %bb.7:                                #   in Loop: Header=BB3_1 Depth=1
	leal	(%r11,%rdi), %eax
	cltd
	idivl	%esi
	incl	%edi
	jmp	.LBB3_1
.LBB3_3:
	movq	16(%rcx), %rdx
	movq	%rdx, 16(%rax)
	movups	(%rcx), %xmm0
	movups	%xmm0, (%rax)
	movl	$2, 24(%rax)
	leaq	.Lstr.10(%rip), %r9
	jmp	.LBB3_6
.LBB3_5:
	movq	%rbx, %r9
.LBB3_6:
	movq	%r9, %rcx
	.seh_startepilogue
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	search;
	.scl	2;
	.type	32;
	.endef
	.globl	search                          # -- Begin function search
search:                                 # @search
.seh_proc search
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
	movq	%rdx, %r8
	movl	$19, %r10d
	movl	%ecx, %eax
	cltd
	idivl	%r10d
	movl	%edx, %r9d
	movl	$1, %r11d
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	movl	$-1, %eax
	cmpl	$19, %r11d
	je	.LBB4_5
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	movslq	%edx, %rsi
	imulq	$28, %rsi, %rsi
	cmpl	$0, 24(%r8,%rsi)
	je	.LBB4_5
# %bb.3:                                #   in Loop: Header=BB4_1 Depth=1
	addq	%r8, %rsi
	movl	%edx, %eax
	cmpl	%ecx, (%rsi)
	je	.LBB4_5
# %bb.4:                                #   in Loop: Header=BB4_1 Depth=1
	leal	(%r9,%r11), %eax
	cltd
	idivl	%r10d
	incl	%r11d
	jmp	.LBB4_1
.LBB4_5:
	.seh_startepilogue
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	del;
	.scl	2;
	.type	32;
	.endef
	.globl	del                             # -- Begin function del
del:                                    # @del
.seh_proc del
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, %rsi
	callq	search
	cmpl	$-1, %eax
	je	.LBB5_2
# %bb.1:
	cltq
	imulq	$28, %rax, %rax
	movl	$1, 24(%rsi,%rax)
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
.LBB5_2:
	leaq	.Lstr.11(%rip), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	displayTable;
	.scl	2;
	.type	32;
	.endef
	.globl	displayTable                    # -- Begin function displayTable
displayTable:                           # @displayTable
.seh_proc displayTable
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, %rsi
	xorl	%edi, %edi
	leaq	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"(%rip), %rbx
	leaq	.Lstr.13(%rip), %r14
	leaq	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"(%rip), %r15
	leaq	.Lstr.12(%rip), %r12
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	cmpq	$19, %rdi
	je	.LBB6_9
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movl	24(%rsi), %eax
	cmpl	$1, %eax
	je	.LBB6_5
# %bb.3:                                #   in Loop: Header=BB6_1 Depth=1
	cmpl	$2, %eax
	jne	.LBB6_6
# %bb.4:                                #   in Loop: Header=BB6_1 Depth=1
	leaq	4(%rsi), %r8
	movl	(%rsi), %edx
	movq	%r15, %rcx
	callq	printf
	jmp	.LBB6_8
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	movq	%r14, %rcx
	jmp	.LBB6_7
.LBB6_6:                                #   in Loop: Header=BB6_1 Depth=1
	movq	%r12, %rcx
.LBB6_7:                                #   in Loop: Header=BB6_1 Depth=1
	callq	puts
.LBB6_8:                                #   in Loop: Header=BB6_1 Depth=1
	incq	%rdi
	addq	$28, %rsi
	jmp	.LBB6_1
.LBB6_9:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	hash;
	.scl	2;
	.type	32;
	.endef
	.globl	hash                            # -- Begin function hash
hash:                                   # @hash
# %bb.0:
	movl	%ecx, %eax
	movl	$19, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	retq
                                        # -- End function
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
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
_vfprintf_l:                            # @_vfprintf_l
.seh_proc _vfprintf_l
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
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
_vfscanf_l:                             # @_vfscanf_l
.seh_proc _vfscanf_l
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r14
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rsi, 32(%rsp)
	movq	%r14, %rdx
	movq	%rbx, %r8
	movq	%rdi, %r9
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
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
__local_stdio_scanf_options:            # @__local_stdio_scanf_options
# %bb.0:
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"
	.globl	"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@" # @"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@"
"??_C@_0BE@CAIOOIHL@Enter?5studentId?5?5?3?5?$AA@":
	.asciz	"Enter studentId  : "

	.section	.rdata,"dr",discard,"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"
	.globl	"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@" # @"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@"
"??_C@_0BG@FEJLLKEP@Enter?5student?5name?5?3?5?$AA@":
	.asciz	"Enter student name : "

	.section	.rdata,"dr",discard,"??_C@_02DKCKIIND@?$CFs?$AA@"
	.globl	"??_C@_02DKCKIIND@?$CFs?$AA@"   # @"??_C@_02DKCKIIND@?$CFs?$AA@"
"??_C@_02DKCKIIND@?$CFs?$AA@":
	.asciz	"%s"

	.section	.rdata,"dr",discard,"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"
	.globl	"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@" # @"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@"
"??_C@_0BO@KNOIDMOG@Enter?5a?5key?5to?5be?5searched?5?3?5?$AA@":
	.asciz	"Enter a key to be searched : "

	.section	.rdata,"dr",discard,"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"
	.globl	"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@" # @"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@"
"??_C@_0BH@FGDHFIDE@Key?5found?5at?5index?5?$CFd?6?$AA@":
	.asciz	"Key found at index %d\n"

	.section	.rdata,"dr",discard,"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"
	.globl	"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@" # @"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@"
"??_C@_05OPEIBKFE@?$CFd?5?$CFs?$AA@":
	.asciz	"%d %s"

	.section	.rdata,"dr",discard,"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"
	.globl	"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@" # @"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@"
"??_C@_08EKAFOPMJ@?$FL?$CFd?$FN?5?5?3?5?$AA@":
	.asciz	"[%d]  : "

	.section	.rdata,"dr",discard,"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"
	.globl	"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@" # @"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@"
"??_C@_0BE@PCNEPPDI@Occupied?5?3?5?$CFd?5?5?5?$CFs?6?$AA@":
	.asciz	"Occupied : %d   %s\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"1. Insert a record"

.Lstr.1:                                # @str.1
	.asciz	"2. Search a record"

.Lstr.2:                                # @str.2
	.asciz	"3. Delete a record"

.Lstr.3:                                # @str.3
	.asciz	"4. Display table"

.Lstr.4:                                # @str.4
	.asciz	"5. Exit"

.Lstr.5:                                # @str.5
	.asciz	"Enter your choice"

.Lstr.6:                                # @str.6
	.asciz	"Enter a key to be deleted"

.Lstr.8:                                # @str.8
	.asciz	"Record can't be inserted : Table overFlow\n"

.Lstr.9:                                # @str.9
	.asciz	"Duplicate key\n"

.Lstr.10:                               # @str.10
	.asciz	"Record inserted\n"

.Lstr.11:                               # @str.11
	.asciz	"Key not found"

.Lstr.12:                               # @str.12
	.asciz	"Empty"

.Lstr.13:                               # @str.13
	.asciz	"Deleted"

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
	.byte	0                               # Object name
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
	.addrsig
	.addrsig_sym __local_stdio_printf_options._OptionsStorage
	.addrsig_sym __local_stdio_scanf_options._OptionsStorage
