	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"build-heap.c"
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
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movaps	.L__const.main.a2+32(%rip), %xmm0
	movaps	%xmm0, 128(%rsp)
	movaps	.L__const.main.a2+16(%rip), %xmm1
	movaps	%xmm1, 112(%rsp)
	movaps	.L__const.main.a2(%rip), %xmm2
	movaps	%xmm2, 96(%rsp)
	movl	$12, 144(%rsp)
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm2, 32(%rsp)
	movl	$12, 80(%rsp)
	movl	$2, %eax
	jmp	.LBB0_3
	.p2align	4
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	movl	%eax, %r9d
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	movslq	%r9d, %rdx
	movl	%ecx, 96(%rsp,%rdx,4)
	incq	%rax
	cmpq	$13, %rax
	je	.LBB0_6
.LBB0_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_5 Depth 2
	movl	96(%rsp,%rax,4), %ecx
	movl	%eax, %edx
	shrl	%edx
	movl	96(%rsp,%rdx,4), %r8d
	cmpl	%ecx, %r8d
	jge	.LBB0_1
# %bb.4:                                # %.preheader3
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	%eax, %r10d
	.p2align	4
.LBB0_5:                                #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%edx, %r9d
	movslq	%r10d, %rdx
	movl	%r8d, 96(%rsp,%rdx,4)
	movl	%r9d, %edx
	shrl	%edx
	movl	96(%rsp,%rdx,4), %r8d
	movl	%r9d, %r10d
	cmpl	%ecx, %r8d
	jl	.LBB0_5
	jmp	.LBB0_2
.LBB0_6:                                # %.preheader2
	movl	$6, %eax
	jmp	.LBB0_9
	.p2align	4
.LBB0_7:                                #   in Loop: Header=BB0_9 Depth=1
	movl	%r8d, %edx
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	movslq	%edx, %rdx
	movl	%ecx, 32(%rsp,%rdx,4)
	cmpq	$1, %rax
	leaq	-1(%rax), %rax
	jbe	.LBB0_20
.LBB0_9:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
	movl	32(%rsp,%rax,4), %ecx
	leal	(%rax,%rax), %edx
	cmpl	$11, %edx
	jg	.LBB0_15
# %bb.10:                               # %.preheader
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	%eax, %r9d
	jmp	.LBB0_12
	.p2align	4
.LBB0_11:                               #   in Loop: Header=BB0_12 Depth=2
	movl	32(%rsp,%r8,4), %r11d
	cmpl	%r11d, %r10d
	movslq	%r9d, %r9
	cmovgl	%r10d, %r11d
	cmovgl	%edx, %r8d
	movl	%r11d, 32(%rsp,%r9,4)
	leal	(%r8,%r8), %edx
	movl	%r8d, %r9d
	cmpl	$6, %r8d
	jge	.LBB0_16
.LBB0_12:                               #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%edx, %r8d
	orl	$1, %r8d
	movslq	%edx, %r10
	movl	32(%rsp,%r10,4), %r10d
	movslq	%r8d, %r8
	cmpl	%r10d, %ecx
	jl	.LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	cmpl	32(%rsp,%r8,4), %ecx
	jl	.LBB0_11
# %bb.14:                               #   in Loop: Header=BB0_9 Depth=1
	movl	%r9d, %edx
	jmp	.LBB0_8
	.p2align	4
.LBB0_15:                               #   in Loop: Header=BB0_9 Depth=1
	movl	%eax, %r8d
.LBB0_16:                               #   in Loop: Header=BB0_9 Depth=1
	cmpl	$12, %edx
	jne	.LBB0_7
# %bb.17:                               #   in Loop: Header=BB0_9 Depth=1
	movl	%edx, %r9d
	movl	32(%rsp,%r9,4), %r9d
	cmpl	%r9d, %ecx
	jge	.LBB0_7
# %bb.18:                               #   in Loop: Header=BB0_9 Depth=1
	movslq	%r8d, %r8
	movl	%r9d, 32(%rsp,%r8,4)
	jmp	.LBB0_8
.LBB0_20:
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	movl	$12, %edx
	callq	printf
	movl	$1, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	movl	96(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	cmpq	$13, %rdi
	jne	.LBB0_21
# %bb.22:
	movl	$10, %ecx
	callq	putchar
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	movl	$12, %edx
	callq	printf
	movl	$1, %edi
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rsi
	.p2align	4
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	movl	32(%rsp,%rdi,4), %edx
	movq	%rsi, %rcx
	callq	printf
	incq	%rdi
	cmpq	$13, %rdi
	jne	.LBB0_23
# %bb.24:
	movl	$10, %ecx
	callq	putchar
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	buildHeap_TopDown;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_TopDown               # -- Begin function buildHeap_TopDown
	.p2align	4
buildHeap_TopDown:                      # @buildHeap_TopDown
.seh_proc buildHeap_TopDown
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
                                        # kill: def $edx killed $edx def $rdx
	cmpl	$2, %edx
	jge	.LBB1_1
.LBB1_6:
	.seh_startepilogue
	popq	%rsi
	.seh_endepilogue
	retq
.LBB1_1:
	incl	%edx
	movl	$2, %eax
	jmp	.LBB1_2
	.p2align	4
.LBB1_5:                                #   in Loop: Header=BB1_2 Depth=1
	movslq	%r11d, %r9
	movl	%r8d, (%rcx,%r9,4)
	incq	%rax
	cmpq	%rdx, %rax
	je	.LBB1_6
.LBB1_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_4 Depth 2
	movl	(%rcx,%rax,4), %r8d
	movl	%eax, %r9d
	shrl	%r9d
	movl	(%rcx,%r9,4), %r10d
	movl	%eax, %r11d
	cmpl	%r8d, %r10d
	jge	.LBB1_5
# %bb.3:                                #   in Loop: Header=BB1_2 Depth=1
	movl	%eax, %esi
	.p2align	4
.LBB1_4:                                #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%r9d, %r11d
	movslq	%esi, %r9
	movl	%r10d, (%rcx,%r9,4)
	movl	%r11d, %r9d
	shrl	%r9d
	movl	(%rcx,%r9,4), %r10d
	movl	%r11d, %esi
	cmpl	%r8d, %r10d
	jl	.LBB1_4
	jmp	.LBB1_5
	.seh_endproc
                                        # -- End function
	.def	buildHeap_BottomUp;
	.scl	2;
	.type	32;
	.endef
	.globl	buildHeap_BottomUp              # -- Begin function buildHeap_BottomUp
	.p2align	4
buildHeap_BottomUp:                     # @buildHeap_BottomUp
.seh_proc buildHeap_BottomUp
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	.seh_endprologue
	cmpl	$2, %edx
	jl	.LBB2_14
# %bb.1:
	movl	%edx, %eax
	shrl	%eax
	jmp	.LBB2_4
	.p2align	4
.LBB2_2:                                #   in Loop: Header=BB2_4 Depth=1
	movl	%r10d, %r9d
.LBB2_3:                                #   in Loop: Header=BB2_4 Depth=1
	movslq	%r9d, %r9
	movl	%r8d, (%rcx,%r9,4)
	cmpq	$1, %rax
	leaq	-1(%rax), %rax
	jle	.LBB2_14
.LBB2_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_7 Depth 2
	movl	(%rcx,%rax,4), %r8d
	leaq	(%rax,%rax), %r9
	movl	%eax, %r10d
	cmpl	%r9d, %edx
	jle	.LBB2_10
# %bb.5:                                #   in Loop: Header=BB2_4 Depth=1
	movl	%eax, %r11d
	jmp	.LBB2_7
	.p2align	4
.LBB2_6:                                #   in Loop: Header=BB2_7 Depth=2
	movl	(%rcx,%r10,4), %edi
	cmpl	%edi, %esi
	movslq	%r11d, %r11
	cmovgl	%esi, %edi
	cmovgl	%r9d, %r10d
	movl	%edi, (%rcx,%r11,4)
	leal	(%r10,%r10), %r9d
	movl	%r10d, %r11d
	cmpl	%edx, %r9d
	jge	.LBB2_10
.LBB2_7:                                #   Parent Loop BB2_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	%r9d, %r10d
	orl	$1, %r10d
	movslq	%r9d, %rsi
	movl	(%rcx,%rsi,4), %esi
	movslq	%r10d, %r10
	cmpl	%esi, %r8d
	jl	.LBB2_6
# %bb.8:                                #   in Loop: Header=BB2_7 Depth=2
	cmpl	(%rcx,%r10,4), %r8d
	jl	.LBB2_6
# %bb.9:                                #   in Loop: Header=BB2_4 Depth=1
	movl	%r11d, %r9d
	jmp	.LBB2_3
	.p2align	4
.LBB2_10:                               #   in Loop: Header=BB2_4 Depth=1
	cmpl	%edx, %r9d
	jne	.LBB2_2
# %bb.11:                               #   in Loop: Header=BB2_4 Depth=1
	movslq	%r9d, %r11
	movl	(%rcx,%r11,4), %r11d
	cmpl	%r11d, %r8d
	jge	.LBB2_2
# %bb.12:                               #   in Loop: Header=BB2_4 Depth=1
	movslq	%r10d, %r10
	movl	%r11d, (%rcx,%r10,4)
	jmp	.LBB2_3
.LBB2_14:
	.seh_startepilogue
	popq	%rdi
	popq	%rsi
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
	testl	%edx, %edx
	je	.LBB3_5
# %bb.1:
	movl	%edx, %esi
	movq	%rcx, %rdi
	leaq	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"(%rip), %rcx
	callq	printf
	testl	%esi, %esi
	jle	.LBB3_4
# %bb.2:
	incl	%esi
	movl	$1, %r14d
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rbx
	.p2align	4
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movl	(%rdi,%r14,4), %edx
	movq	%rbx, %rcx
	callq	printf
	incq	%r14
	cmpq	%r14, %rsi
	jne	.LBB3_3
.LBB3_4:
	movl	$10, %ecx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	putchar                         # TAILCALL
.LBB3_5:
	leaq	.Lstr(%rip), %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	jmp	puts                            # TAILCALL
	.seh_endproc
                                        # -- End function
	.def	restoreUp;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreUp                       # -- Begin function restoreUp
	.p2align	4
restoreUp:                              # @restoreUp
# %bb.0:
	movslq	%edx, %r9
	movl	(%rcx,%r9,4), %eax
	movl	%r9d, %r8d
	shrl	$31, %r8d
	addl	%r9d, %r8d
	sarl	%r8d
	movslq	%r8d, %r9
	movl	(%rcx,%r9,4), %r10d
	cmpl	%eax, %r10d
	jge	.LBB4_1
	.p2align	4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	movl	%r8d, %r9d
	movslq	%edx, %rdx
	movl	%r10d, (%rcx,%rdx,4)
	shrl	$31, %r8d
	addl	%r9d, %r8d
	sarl	%r8d
	movslq	%r8d, %rdx
	movl	(%rcx,%rdx,4), %r10d
	movl	%r9d, %edx
	cmpl	%eax, %r10d
	jl	.LBB4_2
	jmp	.LBB4_3
.LBB4_1:
	movl	%edx, %r9d
.LBB4_3:
	movslq	%r9d, %rdx
	movl	%eax, (%rcx,%rdx,4)
	retq
                                        # -- End function
	.def	restoreDown;
	.scl	2;
	.type	32;
	.endef
	.globl	restoreDown                     # -- Begin function restoreDown
	.p2align	4
restoreDown:                            # @restoreDown
.seh_proc restoreDown
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	.seh_endprologue
	movslq	%edx, %r9
	movl	(%rcx,%r9,4), %eax
	addl	%r9d, %r9d
	cmpl	%r8d, %r9d
	jl	.LBB5_6
# %bb.1:
	movl	%edx, %r10d
.LBB5_2:
	cmpl	%r8d, %r9d
	jne	.LBB5_10
# %bb.3:
	movslq	%r9d, %rdx
	movl	(%rcx,%rdx,4), %edx
	cmpl	%edx, %eax
	jge	.LBB5_10
# %bb.4:
	movslq	%r10d, %r8
	movl	%edx, (%rcx,%r8,4)
	jmp	.LBB5_11
	.p2align	4
.LBB5_5:                                #   in Loop: Header=BB5_6 Depth=1
	movl	(%rcx,%r10,4), %esi
	cmpl	%esi, %r11d
	movslq	%edx, %rdx
	cmovgl	%r11d, %esi
	cmovgl	%r9d, %r10d
	movl	%esi, (%rcx,%rdx,4)
	leal	(%r10,%r10), %r9d
	movl	%r10d, %edx
	cmpl	%r8d, %r9d
	jge	.LBB5_2
.LBB5_6:                                # =>This Inner Loop Header: Depth=1
	movl	%r9d, %r10d
	orl	$1, %r10d
	movslq	%r9d, %r11
	movl	(%rcx,%r11,4), %r11d
	movslq	%r10d, %r10
	cmpl	%r11d, %eax
	jl	.LBB5_5
# %bb.7:                                #   in Loop: Header=BB5_6 Depth=1
	cmpl	(%rcx,%r10,4), %eax
	jl	.LBB5_5
# %bb.8:
	movl	%edx, %r9d
	jmp	.LBB5_11
.LBB5_10:
	movl	%r10d, %r9d
.LBB5_11:
	movslq	%r9d, %rdx
	movl	%eax, (%rcx,%rdx,4)
	.seh_startepilogue
	popq	%rsi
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
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.a2
.L__const.main.a2:
	.long	99999                           # 0x1869f
	.long	20                              # 0x14
	.long	33                              # 0x21
	.long	15                              # 0xf
	.long	6                               # 0x6
	.long	40                              # 0x28
	.long	60                              # 0x3c
	.long	45                              # 0x2d
	.long	16                              # 0x10
	.long	75                              # 0x4b
	.long	10                              # 0xa
	.long	80                              # 0x50
	.long	12                              # 0xc

	.section	.rdata,"dr",discard,"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
	.globl	"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@" # @"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@"
"??_C@_0BA@KPHGMFBJ@Heap?5size?5?$DN?5?$CFd?6?$AA@":
	.asciz	"Heap size = %d\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"Heap is empty"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base__5chinrz\\base.s" # Object name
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
