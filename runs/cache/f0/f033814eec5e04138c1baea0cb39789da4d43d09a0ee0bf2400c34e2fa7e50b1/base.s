	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"factorial-tail-recursive.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.globl	__xmm@fffffffdfffffffeffffffff00000000 # -- Begin function main
	.section	.rdata,"dr",discard,__xmm@fffffffdfffffffeffffffff00000000
	.p2align	4, 0x0
__xmm@fffffffdfffffffeffffffff00000000:
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	4294967294                      # 0xfffffffe
	.long	4294967293                      # 0xfffffffd
	.globl	__xmm@00000001000000010000000100000001
	.section	.rdata,"dr",discard,__xmm@00000001000000010000000100000001
	.p2align	4, 0x0
__xmm@00000001000000010000000100000001:
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.globl	__xmm@fffffffcfffffffcfffffffcfffffffc
	.section	.rdata,"dr",discard,__xmm@fffffffcfffffffcfffffffcfffffffc
	.p2align	4, 0x0
__xmm@fffffffcfffffffcfffffffcfffffffc:
	.long	4294967292                      # 0xfffffffc
	.long	4294967292                      # 0xfffffffc
	.long	4294967292                      # 0xfffffffc
	.long	4294967292                      # 0xfffffffc
	.globl	__xmm@fffffff8fffffff8fffffff8fffffff8
	.section	.rdata,"dr",discard,__xmm@fffffff8fffffff8fffffff8fffffff8
	.p2align	4, 0x0
__xmm@fffffff8fffffff8fffffff8fffffff8:
	.long	4294967288                      # 0xfffffff8
	.long	4294967288                      # 0xfffffff8
	.long	4294967288                      # 0xfffffff8
	.long	4294967288                      # 0xfffffff8
	.text
	.globl	main
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	movdqa	%xmm7, 64(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 64
	movdqa	%xmm6, 48(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 48
	.seh_endprologue
	leaq	"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	testl	%edx, %edx
	jns	.LBB0_2
# %bb.1:
	leaq	.Lstr(%rip), %rcx
	callq	puts
	movl	44(%rsp), %edx
.LBB0_2:
	movl	$1, %r8d
	testl	%edx, %edx
	je	.LBB0_8
# %bb.3:
	movl	%edx, %eax
	cmpl	$8, %edx
	jb	.LBB0_7
# %bb.4:
	movl	%edx, %ecx
	andl	$-8, %ecx
	movl	%edx, %eax
	andl	$7, %eax
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	paddd	__xmm@fffffffdfffffffeffffffff00000000(%rip), %xmm0
	movdqa	__xmm@00000001000000010000000100000001(%rip), %xmm1 # xmm1 = [1,1,1,1]
	movdqa	__xmm@fffffffcfffffffcfffffffcfffffffc(%rip), %xmm3 # xmm3 = [4294967292,4294967292,4294967292,4294967292]
	movdqa	__xmm@fffffff8fffffff8fffffff8fffffff8(%rip), %xmm4 # xmm4 = [4294967288,4294967288,4294967288,4294967288]
	movl	%ecx, %r8d
	movdqa	%xmm1, %xmm2
	.p2align	4
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm0, %xmm5
	paddd	%xmm3, %xmm5
	movdqa	%xmm0, %xmm6
	pmuludq	%xmm1, %xmm6
	pshufd	$245, %xmm1, %xmm1              # xmm1 = xmm1[1,1,3,3]
	pshufd	$232, %xmm6, %xmm6              # xmm6 = xmm6[0,2,2,3]
	pshufd	$245, %xmm0, %xmm7              # xmm7 = xmm0[1,1,3,3]
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm7              # xmm7 = xmm7[0,2,2,3]
	movdqa	%xmm6, %xmm1
	punpckldq	%xmm7, %xmm1            # xmm1 = xmm1[0],xmm7[0],xmm1[1],xmm7[1]
	pshufd	$245, %xmm5, %xmm6              # xmm6 = xmm5[1,1,3,3]
	pmuludq	%xmm2, %xmm5
	pshufd	$245, %xmm2, %xmm2              # xmm2 = xmm2[1,1,3,3]
	pshufd	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3]
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm6              # xmm6 = xmm2[0,2,2,3]
	movdqa	%xmm5, %xmm2
	punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
	paddd	%xmm4, %xmm0
	addl	$-8, %r8d
	jne	.LBB0_5
# %bb.6:
	pshufd	$245, %xmm1, %xmm0              # xmm0 = xmm1[1,1,3,3]
	pshufd	$245, %xmm2, %xmm3              # xmm3 = xmm2[1,1,3,3]
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$238, %xmm2, %xmm0              # xmm0 = xmm2[2,3,2,3]
	pmuludq	%xmm2, %xmm0
	pshufd	$170, %xmm3, %xmm1              # xmm1 = xmm3[2,2,2,2]
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %r8d
	cmpl	%ecx, %edx
	je	.LBB0_8
	.p2align	4
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	imull	%eax, %r8d
	decl	%eax
	jne	.LBB0_7
.LBB0_8:
	leaq	"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
	movaps	48(%rsp), %xmm6                 # 16-byte Reload
	movaps	64(%rsp), %xmm7                 # 16-byte Reload
	.seh_startepilogue
	addq	$88, %rsp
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
	.def	TailRecursiveFact;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	TailRecursiveFact               # -- Begin function TailRecursiveFact
	.p2align	4
TailRecursiveFact:                      # @TailRecursiveFact
.seh_proc TailRecursiveFact
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	movdqa	%xmm7, 16(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 16
	movdqa	%xmm6, (%rsp)                   # 16-byte Spill
	.seh_savexmm %xmm6, 0
	.seh_endprologue
	movl	$1, %eax
	testl	%ecx, %ecx
	je	.LBB3_7
# %bb.1:
	cmpl	$8, %ecx
	jae	.LBB3_3
# %bb.2:
	movl	%ecx, %edx
	jmp	.LBB3_6
.LBB3_3:
	movl	%ecx, %r8d
	andl	$-8, %r8d
	movl	%ecx, %edx
	andl	$7, %edx
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	paddd	__xmm@fffffffdfffffffeffffffff00000000(%rip), %xmm0
	movdqa	__xmm@00000001000000010000000100000001(%rip), %xmm1 # xmm1 = [1,1,1,1]
	movdqa	__xmm@fffffffcfffffffcfffffffcfffffffc(%rip), %xmm3 # xmm3 = [4294967292,4294967292,4294967292,4294967292]
	movdqa	__xmm@fffffff8fffffff8fffffff8fffffff8(%rip), %xmm4 # xmm4 = [4294967288,4294967288,4294967288,4294967288]
	movl	%r8d, %eax
	movdqa	%xmm1, %xmm2
	.p2align	4
.LBB3_4:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm0, %xmm5
	paddd	%xmm3, %xmm5
	movdqa	%xmm0, %xmm6
	pmuludq	%xmm1, %xmm6
	pshufd	$245, %xmm1, %xmm1              # xmm1 = xmm1[1,1,3,3]
	pshufd	$232, %xmm6, %xmm6              # xmm6 = xmm6[0,2,2,3]
	pshufd	$245, %xmm0, %xmm7              # xmm7 = xmm0[1,1,3,3]
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm7              # xmm7 = xmm7[0,2,2,3]
	movdqa	%xmm6, %xmm1
	punpckldq	%xmm7, %xmm1            # xmm1 = xmm1[0],xmm7[0],xmm1[1],xmm7[1]
	pshufd	$245, %xmm5, %xmm6              # xmm6 = xmm5[1,1,3,3]
	pmuludq	%xmm2, %xmm5
	pshufd	$245, %xmm2, %xmm2              # xmm2 = xmm2[1,1,3,3]
	pshufd	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3]
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm6              # xmm6 = xmm2[0,2,2,3]
	movdqa	%xmm5, %xmm2
	punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
	paddd	%xmm4, %xmm0
	addl	$-8, %eax
	jne	.LBB3_4
# %bb.5:
	pshufd	$245, %xmm1, %xmm0              # xmm0 = xmm1[1,1,3,3]
	pshufd	$245, %xmm2, %xmm3              # xmm3 = xmm2[1,1,3,3]
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$238, %xmm2, %xmm0              # xmm0 = xmm2[2,3,2,3]
	pmuludq	%xmm2, %xmm0
	pshufd	$170, %xmm3, %xmm1              # xmm1 = xmm3[2,2,2,2]
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %ecx
	je	.LBB3_7
	.p2align	4
.LBB3_6:                                # =>This Inner Loop Header: Depth=1
	imull	%edx, %eax
	decl	%edx
	jne	.LBB3_6
.LBB3_7:
	movaps	(%rsp), %xmm6                   # 16-byte Reload
	movaps	16(%rsp), %xmm7                 # 16-byte Reload
	.seh_startepilogue
	addq	$40, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	TRfact;
	.scl	2;
	.type	32;
	.endef
	.globl	__xmm@00000001000000010000000100000000 # -- Begin function TRfact
	.section	.rdata,"dr",discard,__xmm@00000001000000010000000100000000
	.p2align	4, 0x0
__xmm@00000001000000010000000100000000:
	.zero	4
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.text
	.globl	TRfact
	.p2align	4
TRfact:                                 # @TRfact
.seh_proc TRfact
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	movdqa	%xmm7, 16(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 16
	movdqa	%xmm6, (%rsp)                   # 16-byte Spill
	.seh_savexmm %xmm6, 0
	.seh_endprologue
	movl	%edx, %eax
	testl	%ecx, %ecx
	je	.LBB4_7
# %bb.1:
	cmpl	$8, %ecx
	jae	.LBB4_3
# %bb.2:
	movl	%ecx, %edx
	jmp	.LBB4_6
.LBB4_3:
	movl	%ecx, %r8d
	andl	$-8, %r8d
	movl	%ecx, %edx
	andl	$7, %edx
	movd	%eax, %xmm1
	movaps	__xmm@00000001000000010000000100000000(%rip), %xmm0 # xmm0 = [u,1,1,1]
	movss	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1,2,3]
	movd	%ecx, %xmm1
	pshufd	$0, %xmm1, %xmm2                # xmm2 = xmm1[0,0,0,0]
	paddd	__xmm@fffffffdfffffffeffffffff00000000(%rip), %xmm2
	movdqa	__xmm@00000001000000010000000100000001(%rip), %xmm1 # xmm1 = [1,1,1,1]
	movdqa	__xmm@fffffffcfffffffcfffffffcfffffffc(%rip), %xmm3 # xmm3 = [4294967292,4294967292,4294967292,4294967292]
	movdqa	__xmm@fffffff8fffffff8fffffff8fffffff8(%rip), %xmm4 # xmm4 = [4294967288,4294967288,4294967288,4294967288]
	movl	%r8d, %eax
	.p2align	4
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm2, %xmm5
	paddd	%xmm3, %xmm5
	pshufd	$245, %xmm0, %xmm6              # xmm6 = xmm0[1,1,3,3]
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
	pshufd	$245, %xmm2, %xmm7              # xmm7 = xmm2[1,1,3,3]
	pmuludq	%xmm6, %xmm7
	pshufd	$232, %xmm7, %xmm6              # xmm6 = xmm7[0,2,2,3]
	punpckldq	%xmm6, %xmm0            # xmm0 = xmm0[0],xmm6[0],xmm0[1],xmm6[1]
	pshufd	$245, %xmm1, %xmm6              # xmm6 = xmm1[1,1,3,3]
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
	pshufd	$245, %xmm5, %xmm5              # xmm5 = xmm5[1,1,3,3]
	pmuludq	%xmm6, %xmm5
	pshufd	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3]
	punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
	paddd	%xmm4, %xmm2
	addl	$-8, %eax
	jne	.LBB4_4
# %bb.5:
	pshufd	$245, %xmm0, %xmm2              # xmm2 = xmm0[1,1,3,3]
	pshufd	$245, %xmm1, %xmm3              # xmm3 = xmm1[1,1,3,3]
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0              # xmm0 = xmm1[2,3,2,3]
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1              # xmm1 = xmm3[2,2,2,2]
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %ecx
	je	.LBB4_7
	.p2align	4
.LBB4_6:                                # =>This Inner Loop Header: Depth=1
	imull	%edx, %eax
	decl	%edx
	jne	.LBB4_6
.LBB4_7:
	movaps	(%rsp), %xmm6                   # 16-byte Reload
	movaps	16(%rsp), %xmm7                 # 16-byte Reload
	.seh_startepilogue
	addq	$40, %rsp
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
	.section	.rdata,"dr",discard,"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@"
	.globl	"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@" # @"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@"
"??_C@_0BC@OGBEIFJF@Enter?5a?5number?5?3?5?$AA@":
	.asciz	"Enter a number : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@"
	.globl	"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@" # @"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@"
"??_C@_0BI@KMOCPMJH@Factorial?5of?5?$CFd?5is?5?$CFld?6?$AA@":
	.asciz	"Factorial of %d is %ld\n"

	.lcomm	__local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
	.lcomm	__local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage
	.section	.rdata,"dr"
.Lstr:                                  # @str
	.asciz	"No factorial for negative number"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_base_kspxgvhf\\base.s" # Object name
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
