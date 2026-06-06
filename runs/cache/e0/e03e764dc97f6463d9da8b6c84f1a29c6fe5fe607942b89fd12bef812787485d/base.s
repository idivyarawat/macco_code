	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"address-calculation-sort.c"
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
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	.seh_endprologue
	leaq	"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	testl	%edx, %edx
	jle	.LBB0_3
# %bb.1:                                # %.preheader1
	leaq	48(%rsp), %rsi
	xorl	%edi, %edi
	leaq	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"(%rip), %rbx
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %r14
	.p2align	4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	incq	%rdi
	movq	%rbx, %rcx
	movl	%edi, %edx
	callq	printf
	movq	%r14, %rcx
	movq	%rsi, %rdx
	callq	scanf
	movslq	44(%rsp), %rdx
	addq	$4, %rsi
	cmpq	%rdx, %rdi
	jl	.LBB0_2
.LBB0_3:
	leaq	48(%rsp), %rcx
                                        # kill: def $edx killed $edx killed $rdx
	callq	addrCalSort
	leaq	.Lstr(%rip), %rcx
	callq	puts
	cmpl	$0, 44(%rsp)
	jle	.LBB0_6
# %bb.4:                                # %.preheader
	xorl	%edi, %edi
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movl	48(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	movslq	44(%rsp), %rax
	cmpq	%rax, %rdi
	jl	.LBB0_5
.LBB0_6:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	movl	$1, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfprintf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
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
	.p2align	4
scanf:                                  # @scanf
.seh_proc scanf
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, %rsi
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rbx
	movq	%rbx, 40(%rsp)
	xorl	%ecx, %ecx
	callq	__acrt_iob_func
	movq	%rax, %rdi
	callq	__local_stdio_scanf_options
	movq	(%rax), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rsi, %r8
	xorl	%r9d, %r9d
	callq	__stdio_common_vfscanf
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	addrCalSort;
	.scl	2;
	.type	32;
	.endef
	.globl	__real@40a00000                 # -- Begin function addrCalSort
	.section	.rdata,"dr",discard,__real@40a00000
	.p2align	2, 0x0
__real@40a00000:
	.long	0x40a00000                      # float 5
	.text
	.globl	addrCalSort
	.p2align	4
addrCalSort:                            # @addrCalSort
.seh_proc addrCalSort
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$72, %rsp
	.seh_stackalloc 72
	movaps	%xmm7, 48(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 48
	movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 32
	.seh_endprologue
	movq	%rcx, %rsi
	xorps	%xmm0, %xmm0
	movaps	%xmm0, start+32(%rip)
	movaps	%xmm0, start+16(%rip)
	movaps	%xmm0, start(%rip)
	movl	%edx, %edi
	testl	%edx, %edx
	jle	.LBB3_1
# %bb.8:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	.p2align	4
.LBB3_9:                                # =>This Inner Loop Header: Depth=1
	movl	(%rsi,%rax,4), %r8d
	cmpl	%ecx, %r8d
	cmovgl	%r8d, %ecx
	incq	%rax
	cmpq	%rax, %rdi
	jne	.LBB3_9
# %bb.2:
	xorps	%xmm6, %xmm6
	cvtsi2ss	%ecx, %xmm6
	testl	%edx, %edx
	jg	.LBB3_4
	jmp	.LBB3_14
.LBB3_1:
	xorps	%xmm6, %xmm6
	testl	%edx, %edx
	jle	.LBB3_14
.LBB3_4:
	xorl	%ebx, %ebx
	movss	__real@40a00000(%rip), %xmm7    # xmm7 = [5.0E+0,0.0E+0,0.0E+0,0.0E+0]
	leaq	start(%rip), %r14
	jmp	.LBB3_5
	.p2align	4
.LBB3_7:                                #   in Loop: Header=BB3_5 Depth=1
	movq	%rcx, 8(%rax)
	movq	%rax, (%r14,%rdx,8)
.LBB3_13:                               #   in Loop: Header=BB3_5 Depth=1
	incq	%rbx
	cmpq	%rdi, %rbx
	je	.LBB3_14
.LBB3_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_10 Depth 2
	movl	(%rsi,%rbx,4), %ebp
	xorps	%xmm0, %xmm0
	cvtsi2ss	%ebp, %xmm0
	divss	%xmm6, %xmm0
	mulss	%xmm7, %xmm0
	cvttss2si	%xmm0, %r15d
	movl	$16, %ecx
	callq	malloc
	movl	%ebp, (%rax)
	movslq	%r15d, %rdx
	movq	(%r14,%rdx,8), %rcx
	testq	%rcx, %rcx
	je	.LBB3_7
# %bb.6:                                #   in Loop: Header=BB3_5 Depth=1
	cmpl	(%rcx), %ebp
	jl	.LBB3_7
	.p2align	4
.LBB3_10:                               #   Parent Loop BB3_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_12
# %bb.11:                               #   in Loop: Header=BB3_10 Depth=2
	cmpl	%ebp, (%rcx)
	jl	.LBB3_10
.LBB3_12:                               #   in Loop: Header=BB3_5 Depth=1
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
	jmp	.LBB3_13
.LBB3_14:
	xorl	%eax, %eax
	leaq	start(%rip), %rcx
	xorl	%edx, %edx
	jmp	.LBB3_15
	.p2align	4
.LBB3_18:                               #   in Loop: Header=BB3_15 Depth=1
	incq	%rax
	cmpq	$6, %rax
	je	.LBB3_19
.LBB3_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_17 Depth 2
	movq	(%rcx,%rax,8), %r8
	testq	%r8, %r8
	je	.LBB3_18
# %bb.16:                               #   in Loop: Header=BB3_15 Depth=1
	movslq	%edx, %r9
	leaq	(%rsi,%r9,4), %r9
	.p2align	4
.LBB3_17:                               #   Parent Loop BB3_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	(%r8), %r10d
	movl	%r10d, (%r9)
	movq	8(%r8), %r8
	addq	$4, %r9
	incl	%edx
	testq	%r8, %r8
	jne	.LBB3_17
	jmp	.LBB3_18
.LBB3_19:
	movaps	32(%rsp), %xmm6                 # 16-byte Reload
	movaps	48(%rsp), %xmm7                 # 16-byte Reload
	.seh_startepilogue
	addq	$72, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	hashFn;
	.scl	2;
	.type	32;
	.endef
	.globl	hashFn                          # -- Begin function hashFn
	.p2align	4
hashFn:                                 # @hashFn
# %bb.0:
	cvtsi2ss	%ecx, %xmm0
	cvtsi2ss	%edx, %xmm1
	divss	%xmm1, %xmm0
	mulss	__real@40a00000(%rip), %xmm0
	cvttss2si	%xmm0, %eax
	retq
                                        # -- End function
	.def	insertInList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInList                    # -- Begin function insertInList
	.p2align	4
insertInList:                           # @insertInList
.seh_proc insertInList
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	%edx, %edi
	movl	%ecx, %esi
	movl	$16, %ecx
	callq	malloc
	movl	%esi, (%rax)
	movslq	%edi, %rdx
	leaq	start(%rip), %r8
	movq	(%r8,%rdx,8), %rcx
	testq	%rcx, %rcx
	je	.LBB5_2
# %bb.1:
	cmpl	(%rcx), %esi
	jge	.LBB5_3
.LBB5_2:
	movq	%rcx, 8(%rax)
	movq	%rax, (%r8,%rdx,8)
	jmp	.LBB5_6
	.p2align	4
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rdx
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB5_5
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	cmpl	%esi, (%rcx)
	jl	.LBB5_3
.LBB5_5:
	movq	%rcx, 8(%rax)
	movq	%rax, 8(%rdx)
.LBB5_6:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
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
	.section	.rdata,"dr",discard,"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@"
	.globl	"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@" # @"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@"
"??_C@_0CM@ILPKHPKP@Enter?5the?5number?5of?5elements?5in?5@":
	.asciz	"Enter the number of elements in the list : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
	.globl	"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@" # @"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@"
"??_C@_0BE@FAPGBHBJ@Enter?5element?5?$CFd?5?3?5?$AA@":
	.asciz	"Enter element %d : "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.bss
	.globl	start                           # @start
	.p2align	4, 0x0
start:
	.zero	48

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Sorted list is :"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_lk7ac7a5\\base.s" # Object name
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
	.globl	_fltused
