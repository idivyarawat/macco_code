	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"doubly-linked-list.c"
	.def	sprintf;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf
	.globl	sprintf                         # -- Begin function sprintf
	.p2align	4
sprintf:                                # @sprintf
.Lfunc_begin0:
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
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
	.pseudoprobe	16268087026095011452 1 0 0 sprintf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end0:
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
.Lfunc_begin1:
.seh_proc vsprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	movq	%rdx, %r8
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rcx, 48(%rsp)
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
	movq	$-1, %rdx
	callq	_vsnprintf_l
	.pseudoprobe	12413222508044648726 1 0 0 vsprintf
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end1:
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
.Lfunc_begin2:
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
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	.pseudoprobe	1240600777177905098 1 0 0 _snprintf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end2:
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
.Lfunc_begin3:
.seh_proc _vsnprintf
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%r9, 64(%rsp)
	movq	%r8, 56(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%rsp, %rax
	movq	%r9, 32(%rax)
	xorl	%eax, %eax
	movl	%eax, %r9d
	callq	_vsnprintf_l
	.pseudoprobe	5230459023540845933 1 0 0 _vsnprintf
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end3:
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
.Lfunc_begin4:
.seh_proc main
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	$0, 68(%rsp)
	movq	$0, 48(%rsp)
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	createList
	.pseudoprobe	15822663052811949562 1 0 0 main
	movq	%rax, 48(%rsp)
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_07IGAEAOGD@9?4Quit?6?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_0BF@IOMCILLK@Enter?5your?5choice?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	movl	64(%rsp), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	.pseudoprobe	15822663052811949562 3 0 0 main
	cmpl	$9, %eax
	jne	.LBB4_3
# %bb.2:
	.pseudoprobe	15822663052811949562 16 0 0 main
	jmp	.LBB4_25
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 17 0 0 main
	movl	%eax, 44(%rsp)
# %bb.4:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 18 0 0 main
	cmpl	$5, %eax
	jl	.LBB4_10
# %bb.5:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 19 0 0 main
	cmpl	$7, %eax
	jb	.LBB4_9
# %bb.6:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 20 0 0 main
	cmpl	$8, %eax
	jb	.LBB4_21
# %bb.7:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 21 0 0 main
	cmpl	$8, %eax
	je	.LBB4_22
# %bb.8:                                # %._crit_edge
                                        #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 22 0 0 main
	jmp	.LBB4_23
.LBB4_9:                                #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 23 0 0 main
	cmpl	$6, %eax
	jb	.LBB4_19
	jmp	.LBB4_20
.LBB4_10:                               #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 24 0 0 main
	cmpl	$3, %eax
	jl	.LBB4_12
# %bb.11:                               #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 25 0 0 main
	cmpl	$4, %eax
	jb	.LBB4_17
	jmp	.LBB4_18
.LBB4_12:                               #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 26 0 0 main
	cmpl	$2, %eax
	jge	.LBB4_16
# %bb.13:                               #   in Loop: Header=BB4_1 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	.pseudoprobe	15822663052811949562 27 0 0 main
	cmpl	$1, %eax
	je	.LBB4_15
# %bb.14:                               # %._crit_edge15
                                        #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 28 0 0 main
	jmp	.LBB4_23
.LBB4_15:                               #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 29 0 0 main
	jmp	.LBB4_24
.LBB4_16:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInEmptyList
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 31 0 0 main
	jmp	.LBB4_24
.LBB4_17:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 35 0 0 main
	jmp	.LBB4_24
.LBB4_18:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAtEnd
	.pseudoprobe	15822663052811949562 39 0 0 main
	jmp	.LBB4_24
.LBB4_19:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	56(%rsp), %r8d
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertAfter
	.pseudoprobe	15822663052811949562 43 0 0 main
	jmp	.LBB4_24
.LBB4_20:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	56(%rsp), %rdx
	callq	scanf
	movl	56(%rsp), %r8d
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	insertBefore
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 49 0 0 main
	jmp	.LBB4_24
.LBB4_21:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	movq	48(%rsp), %rcx
	callq	deleteNode
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 55 0 0 main
	jmp	.LBB4_24
.LBB4_22:                               #   in Loop: Header=BB4_1 Depth=1
	movq	48(%rsp), %rcx
	callq	reverseList
	movq	%rax, 48(%rsp)
	.pseudoprobe	15822663052811949562 59 0 0 main
	jmp	.LBB4_24
.LBB4_23:                               #   in Loop: Header=BB4_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	.pseudoprobe	15822663052811949562 61 0 0 main
	callq	printf
.LBB4_24:                               #   in Loop: Header=BB4_1 Depth=1
	.pseudoprobe	15822663052811949562 63 0 0 main
	jmp	.LBB4_1
.LBB4_25:
	movl	68(%rsp), %eax
	.pseudoprobe	15822663052811949562 64 0 0 main
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end4:
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
.Lfunc_begin5:
.seh_proc createList
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%rcx, 72(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	64(%rsp), %rdx
	callq	scanf
	movq	$0, 72(%rsp)
	movl	64(%rsp), %eax
	.pseudoprobe	17866947234910746230 1 0 0 createList
	cmpl	$0, %eax
	jne	.LBB5_2
# %bb.1:
	movq	$0, 80(%rsp)
	.pseudoprobe	17866947234910746230 4 0 0 createList
	jmp	.LBB5_7
.LBB5_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movl	60(%rsp), %edx
	xorl	%eax, %eax
	movl	%eax, %ecx
	callq	insertInEmptyList
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 72(%rsp)
	.pseudoprobe	17866947234910746230 5 0 0 createList
	movl	$2, 68(%rsp)
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movl	64(%rsp), %ecx
	.pseudoprobe	17866947234910746230 9 0 0 createList
	cmpl	%ecx, %eax
	jg	.LBB5_6
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	60(%rsp), %rdx
	callq	scanf
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	60(%rsp), %edx
	.pseudoprobe	17866947234910746230 10 0 0 createList
	callq	insertAtEnd
# %bb.5:                                #   in Loop: Header=BB5_3 Depth=1
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 68(%rsp)
	.pseudoprobe	17866947234910746230 14 0 0 createList
	jmp	.LBB5_3
.LBB5_6:
	movq	48(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	17866947234910746230 15 0 0 createList
	movq	%rax, 80(%rsp)
.LBB5_7:
	movq	80(%rsp), %rax
	.pseudoprobe	17866947234910746230 16 0 0 createList
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end5:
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
.Lfunc_begin6:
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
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
.Lfunc_begin7:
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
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
.Lfunc_begin8:
.seh_proc displayList
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 64(%rsp)
	.pseudoprobe	3153621217108028480 1 0 0 displayList
	cmpq	$0, %rcx
	jne	.LBB8_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB8_6
.LBB8_2:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 56(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	callq	printf
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	cmpq	$0, %rax
	je	.LBB8_5
# %bb.4:                                #   in Loop: Header=BB8_3 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 56(%rsp)
	.pseudoprobe	3153621217108028480 7 0 0 displayList
	jmp	.LBB8_3
.LBB8_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 9 0 0 displayList
	callq	printf
.LBB8_6:
	.pseudoprobe	3153621217108028480 11 0 0 displayList
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end8:
	.seh_endproc
                                        # -- End function
	.def	insertInEmptyList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInEmptyList               # -- Begin function insertInEmptyList
	.p2align	4
insertInEmptyList:                      # @insertInEmptyList
.Lfunc_begin9:
.seh_proc insertInEmptyList
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$24, %ecx
	callq	malloc
	movl	44(%rsp), %edx                  # 4-byte Reload
	movq	%rax, 48(%rsp)
	movl	%edx, 8(%rax)
	movq	$0, (%rax)
	movq	$0, 16(%rax)
	movq	%rax, 56(%rsp)
	.pseudoprobe	6218662787341196528 1 0 0 insertInEmptyList
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.Lfunc_begin10:
.seh_proc insertInBeginning
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$24, %ecx
	callq	malloc
	movl	36(%rsp), %edx                  # 4-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 48(%rsp)
	movl	%edx, 8(%rax)
	movq	$0, (%rax)
	movq	%rcx, 16(%rax)
	movq	%rax, (%rcx)
	movq	%rax, 56(%rsp)
	.pseudoprobe	9614157669005614193 1 0 0 insertInBeginning
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end10:
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.Lfunc_begin11:
.seh_proc insertAtEnd
# %bb.0:
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movl	%edx, 116(%rsp)
	movq	%rcx, 104(%rsp)
	movl	$24, %ecx
	callq	malloc
	movl	68(%rsp), %edx                  # 4-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)
	movl	%edx, 8(%rax)
	.pseudoprobe	2513028884163909665 1 0 0 insertAtEnd
	movq	%rcx, 88(%rsp)
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	addq	$16, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	16(%rax), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	.pseudoprobe	2513028884163909665 3 0 0 insertAtEnd
	cmpq	$0, %rax
	je	.LBB11_3
# %bb.2:                                #   in Loop: Header=BB11_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 88(%rsp)
	.pseudoprobe	2513028884163909665 4 0 0 insertAtEnd
	jmp	.LBB11_1
.LBB11_3:
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rax, (%rdx)
	movq	$0, 16(%rax)
	movq	%rcx, (%rax)
	.pseudoprobe	2513028884163909665 5 0 0 insertAtEnd
	.seh_startepilogue
	addq	$120, %rsp
	.seh_endepilogue
	retq
.Lfunc_end11:
	.seh_endproc
                                        # -- End function
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.Lfunc_begin12:
.seh_proc insertAfter
# %bb.0:
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%r8d, 64(%rsp)                  # 4-byte Spill
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movl	%r8d, 116(%rsp)
	movl	%edx, 112(%rsp)
	movq	%rcx, 104(%rsp)
	movl	$24, %ecx
	callq	malloc
	movl	68(%rsp), %edx                  # 4-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)
	movl	%edx, 8(%rax)
	.pseudoprobe	9431261934422497842 1 0 0 insertAfter
	movq	%rcx, 88(%rsp)
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	.pseudoprobe	9431261934422497842 3 0 0 insertAfter
	cmpq	$0, %rax
	jne	.LBB12_3
# %bb.2:                                # %._crit_edge
	.pseudoprobe	9431261934422497842 4 0 0 insertAfter
	jmp	.LBB12_6
.LBB12_3:                               #   in Loop: Header=BB12_1 Depth=1
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	9431261934422497842 5 0 0 insertAfter
	cmpl	%ecx, %eax
	jne	.LBB12_5
# %bb.4:
	.pseudoprobe	9431261934422497842 6 0 0 insertAfter
	jmp	.LBB12_6
.LBB12_5:                               #   in Loop: Header=BB12_1 Depth=1
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 88(%rsp)
	.pseudoprobe	9431261934422497842 7 0 0 insertAfter
	jmp	.LBB12_1
.LBB12_6:
	movq	56(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	9431261934422497842 8 0 0 insertAfter
	cmpq	$0, %rax
	jne	.LBB12_8
# %bb.7:
	movl	64(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9431261934422497842 9 0 0 insertAfter
	jmp	.LBB12_12
.LBB12_8:
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, (%rcx)
	movq	%rax, %rdx
	addq	$16, %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	16(%rax), %rdx
	movq	%rdx, 16(%rcx)
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	.pseudoprobe	9431261934422497842 11 0 0 insertAfter
	cmpq	$0, %rax
	jne	.LBB12_10
# %bb.9:                                # %._crit_edge1
	.pseudoprobe	9431261934422497842 12 0 0 insertAfter
	jmp	.LBB12_11
.LBB12_10:
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	.pseudoprobe	9431261934422497842 13 0 0 insertAfter
	movq	%rcx, (%rax)
.LBB12_11:
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	.pseudoprobe	9431261934422497842 14 0 0 insertAfter
	movq	%rcx, (%rax)
.LBB12_12:
	.pseudoprobe	9431261934422497842 15 0 0 insertAfter
	.seh_startepilogue
	addq	$120, %rsp
	.seh_endepilogue
	retq
.Lfunc_end12:
	.seh_endproc
                                        # -- End function
	.def	insertBefore;
	.scl	2;
	.type	32;
	.endef
	.globl	insertBefore                    # -- Begin function insertBefore
	.p2align	4
insertBefore:                           # @insertBefore
.Lfunc_begin13:
.seh_proc insertBefore
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movl	%r8d, 48(%rsp)                  # 4-byte Spill
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movl	%r8d, 92(%rsp)
	movl	%edx, 88(%rsp)
	movq	%rcx, 80(%rsp)
	.pseudoprobe	9760163803766093097 1 0 0 insertBefore
	cmpq	$0, %rcx
	jne	.LBB13_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 96(%rsp)
	.pseudoprobe	9760163803766093097 2 0 0 insertBefore
	jmp	.LBB13_14
.LBB13_2:
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	9760163803766093097 4 0 0 insertBefore
	cmpl	%ecx, %eax
	jne	.LBB13_4
# %bb.3:
	movl	$24, %ecx
	callq	malloc
	movl	52(%rsp), %edx                  # 4-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	%rax, 72(%rsp)
	movl	%edx, 8(%rax)
	movq	$0, (%rax)
	movq	%rcx, 16(%rax)
	movq	%rax, (%rcx)
	movq	%rax, 80(%rsp)
	movq	%rax, 96(%rsp)
	.pseudoprobe	9760163803766093097 5 0 0 insertBefore
	jmp	.LBB13_14
.LBB13_4:
	movq	56(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	9760163803766093097 7 0 0 insertBefore
	movq	%rax, 64(%rsp)
.LBB13_5:                               # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	.pseudoprobe	9760163803766093097 8 0 0 insertBefore
	cmpq	$0, %rax
	jne	.LBB13_7
# %bb.6:                                # %._crit_edge
	.pseudoprobe	9760163803766093097 9 0 0 insertBefore
	jmp	.LBB13_10
.LBB13_7:                               #   in Loop: Header=BB13_5 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	9760163803766093097 10 0 0 insertBefore
	cmpl	%ecx, %eax
	jne	.LBB13_9
# %bb.8:
	.pseudoprobe	9760163803766093097 11 0 0 insertBefore
	jmp	.LBB13_10
.LBB13_9:                               #   in Loop: Header=BB13_5 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 64(%rsp)
	.pseudoprobe	9760163803766093097 12 0 0 insertBefore
	jmp	.LBB13_5
.LBB13_10:
	movq	40(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	9760163803766093097 13 0 0 insertBefore
	cmpq	$0, %rax
	jne	.LBB13_12
# %bb.11:
	movl	48(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	9760163803766093097 14 0 0 insertBefore
	jmp	.LBB13_13
.LBB13_12:
	movl	$24, %ecx
	callq	malloc
	movl	52(%rsp), %edx                  # 4-byte Reload
	movq	%rax, %rcx
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rcx, 72(%rsp)
	movl	%edx, 8(%rcx)
	movq	(%rax), %rdx
	movq	%rdx, (%rcx)
	movq	%rax, 16(%rcx)
	movq	(%rax), %rdx
	movq	%rcx, 16(%rdx)
	.pseudoprobe	9760163803766093097 16 0 0 insertBefore
	movq	%rcx, (%rax)
.LBB13_13:
	movq	56(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	9760163803766093097 18 0 0 insertBefore
	movq	%rax, 96(%rsp)
.LBB13_14:
	movq	96(%rsp), %rax
	.pseudoprobe	9760163803766093097 19 0 0 insertBefore
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end13:
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.Lfunc_begin14:
.seh_proc deleteNode
# %bb.0:
	subq	$120, %rsp
	.seh_stackalloc 120
	.seh_endprologue
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movl	%edx, 108(%rsp)
	movq	%rcx, 96(%rsp)
	.pseudoprobe	8137270386883048695 1 0 0 deleteNode
	cmpq	$0, %rcx
	jne	.LBB14_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
                                        # kill: def $ecx killed $eax
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 112(%rsp)
	.pseudoprobe	8137270386883048695 2 0 0 deleteNode
	jmp	.LBB14_22
.LBB14_2:
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	16(%rax), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	.pseudoprobe	8137270386883048695 4 0 0 deleteNode
	cmpq	$0, %rax
	jne	.LBB14_7
# %bb.3:
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	8137270386883048695 5 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB14_5
# %bb.4:
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 88(%rsp)
	movq	$0, 96(%rsp)
	callq	free
	.pseudoprobe	8137270386883048695 6 0 0 deleteNode
	jmp	.LBB14_6
.LBB14_5:
	movl	76(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	.pseudoprobe	8137270386883048695 8 0 0 deleteNode
	callq	printf
.LBB14_6:
	movq	96(%rsp), %rax
	movq	%rax, 112(%rsp)
	.pseudoprobe	8137270386883048695 10 0 0 deleteNode
	jmp	.LBB14_22
.LBB14_7:
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	8137270386883048695 11 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB14_9
# %bb.8:
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 88(%rsp)
	movq	%rax, 96(%rsp)
	movq	$0, (%rax)
	callq	free
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 112(%rsp)
	.pseudoprobe	8137270386883048695 12 0 0 deleteNode
	jmp	.LBB14_22
.LBB14_9:
	movq	64(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	8137270386883048695 14 0 0 deleteNode
	movq	%rax, 88(%rsp)
.LBB14_10:                              # =>This Inner Loop Header: Depth=1
	movq	88(%rsp), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	addq	$16, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmpq	$0, %rax
	setne	%al
	movb	%al, 63(%rsp)                   # 1-byte Spill
	.pseudoprobe	8137270386883048695 15 0 0 deleteNode
	testb	$1, %al
	jne	.LBB14_12
# %bb.11:                               # %._crit_edge
	.pseudoprobe	8137270386883048695 16 0 0 deleteNode
	jmp	.LBB14_15
.LBB14_12:                              #   in Loop: Header=BB14_10 Depth=1
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	8137270386883048695 17 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB14_14
# %bb.13:
	.pseudoprobe	8137270386883048695 18 0 0 deleteNode
	jmp	.LBB14_15
.LBB14_14:                              #   in Loop: Header=BB14_10 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 88(%rsp)
	.pseudoprobe	8137270386883048695 19 0 0 deleteNode
	jmp	.LBB14_10
.LBB14_15:
	movb	63(%rsp), %al                   # 1-byte Reload
	.pseudoprobe	8137270386883048695 20 0 0 deleteNode
	testb	$1, %al
	jne	.LBB14_16
	jmp	.LBB14_17
.LBB14_16:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	(%rcx), %rdx
	movq	%r8, 16(%rdx)
	movq	(%rcx), %rdx
	movq	(%rax), %rax
	movq	%rdx, (%rax)
	callq	free
	.pseudoprobe	8137270386883048695 21 0 0 deleteNode
	jmp	.LBB14_21
.LBB14_17:
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	8(%rax), %eax
	.pseudoprobe	8137270386883048695 23 0 0 deleteNode
	cmpl	%ecx, %eax
	jne	.LBB14_19
# %bb.18:
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	(%rcx), %rax
	movq	$0, 16(%rax)
	callq	free
	.pseudoprobe	8137270386883048695 24 0 0 deleteNode
	jmp	.LBB14_20
.LBB14_19:
	movl	76(%rsp), %edx                  # 4-byte Reload
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	.pseudoprobe	8137270386883048695 26 0 0 deleteNode
	callq	printf
.LBB14_20:
.LBB14_21:
	movq	80(%rsp), %rax                  # 8-byte Reload
	.pseudoprobe	8137270386883048695 29 0 0 deleteNode
	movq	%rax, 112(%rsp)
.LBB14_22:
	movq	112(%rsp), %rax
	.pseudoprobe	8137270386883048695 30 0 0 deleteNode
	.seh_startepilogue
	addq	$120, %rsp
	.seh_endepilogue
	retq
.Lfunc_end14:
	.seh_endproc
                                        # -- End function
	.def	reverseList;
	.scl	2;
	.type	32;
	.endef
	.globl	reverseList                     # -- Begin function reverseList
	.p2align	4
reverseList:                            # @reverseList
.Lfunc_begin15:
.seh_proc reverseList
# %bb.0:
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, 32(%rsp)
	.pseudoprobe	8973317739345246896 1 0 0 reverseList
	cmpq	$0, %rcx
	jne	.LBB15_2
# %bb.1:
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	%rax, 40(%rsp)
	.pseudoprobe	8973317739345246896 2 0 0 reverseList
	jmp	.LBB15_6
.LBB15_2:
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	%rax, 24(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 16(%rsp)
	movq	$0, 16(%rax)
	.pseudoprobe	8973317739345246896 3 0 0 reverseList
	movq	%rcx, (%rax)
.LBB15_3:                               # =>This Inner Loop Header: Depth=1
	movq	16(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	.pseudoprobe	8973317739345246896 4 0 0 reverseList
	cmpq	$0, %rax
	je	.LBB15_5
# %bb.4:                                #   in Loop: Header=BB15_3 Depth=1
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	16(%rax), %rcx
	movq	%rcx, (%rax)
	movq	24(%rsp), %rcx
	movq	%rcx, 16(%rax)
	movq	%rax, 24(%rsp)
	movq	(%rax), %rax
	movq	%rax, 16(%rsp)
	.pseudoprobe	8973317739345246896 5 0 0 reverseList
	jmp	.LBB15_3
.LBB15_5:
	movq	24(%rsp), %rax
	movq	%rax, 32(%rsp)
	.pseudoprobe	8973317739345246896 6 0 0 reverseList
	movq	%rax, 40(%rsp)
.LBB15_6:
	movq	40(%rsp), %rax
	.pseudoprobe	8973317739345246896 7 0 0 reverseList
	.seh_startepilogue
	addq	$48, %rsp
	.seh_endepilogue
	retq
.Lfunc_end15:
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
.Lfunc_begin16:
.seh_proc _vsprintf_l
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 80(%rsp)
	movq	%r9, 72(%rsp)
	movq	%r8, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rsp, %rax
	movq	%rdx, 32(%rax)
	movq	$-1, %rdx
	callq	_vsnprintf_l
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
	nop
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end16:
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
.Lfunc_begin17:
.seh_proc _vsnprintf_l
# %bb.0:
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%r9, 128(%rsp)
	movq	%r8, 120(%rsp)
	movq	%rdx, 112(%rsp)
	movq	%rcx, 104(%rsp)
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
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB17_2
# %bb.1:
	movl	$-1, 92(%rsp)
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	jmp	.LBB17_3
.LBB17_2:
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 96(%rsp)
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 92(%rsp)
.LBB17_3:
	movl	92(%rsp), %eax
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
	.seh_startepilogue
	addq	$136, %rsp
	.seh_endepilogue
	retq
.Lfunc_end17:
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
.Lfunc_begin18:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__unnamed_1(%rip), %rax
	retq
.Lfunc_end18:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin19:
.seh_proc _vfprintf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	callq	__local_stdio_printf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
	callq	__stdio_common_vfprintf
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end19:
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
.Lfunc_begin20:
.seh_proc _vfscanf_l
# %bb.0:
	subq	$104, %rsp
	.seh_stackalloc 104
	.seh_endprologue
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%r9, 96(%rsp)
	movq	%r8, 88(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 72(%rsp)
	callq	__local_stdio_scanf_options
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movq	(%rax), %rcx
	movq	%rsp, %rax
	movq	%r10, 32(%rax)
	callq	__stdio_common_vfscanf
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end20:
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
.Lfunc_begin21:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__unnamed_2(%rip), %rax
	retq
.Lfunc_end21:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

	.section	.rdata,"dr",discard,"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
	.globl	"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@" # @"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@"
"??_C@_0BA@JFEDNFPJ@1?4Display?5List?6?$AA@":
	.asciz	"1.Display List\n"

	.section	.rdata,"dr",discard,"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@"
	.globl	"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@" # @"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@"
"??_C@_0BI@DBFHHGEL@2?4Insert?5in?5empty?5list?6?$AA@":
	.asciz	"2.Insert in empty list\n"

	.section	.rdata,"dr",discard,"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@"
	.globl	"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@" # @"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@"
"??_C@_0CK@FAILBPGJ@3?4Insert?5a?5node?5in?5beginning?5of?5@":
	.asciz	"3.Insert a node in beginning of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@"
	.globl	"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@" # @"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@"
"??_C@_0CI@GMDHFGNE@4?4Insert?5a?5node?5at?5the?5end?5of?5th@":
	.asciz	"4.Insert a node at the end of the list\n"

	.section	.rdata,"dr",discard,"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@"
	.globl	"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@" # @"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@"
"??_C@_0CI@DDHKCKLI@5?4Insert?5a?5node?5after?5a?5specifie@":
	.asciz	"5.Insert a node after a specified node\n"

	.section	.rdata,"dr",discard,"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@"
	.globl	"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@" # @"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@"
"??_C@_0CJ@IMCCCKDE@6?4Insert?5a?5node?5before?5a?5specifi@":
	.asciz	"6.Insert a node before a specified node\n"

	.section	.rdata,"dr",discard,"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@"
	.globl	"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@" # @"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@"
"??_C@_0BB@HFJPCJED@7?4Delete?5a?5node?6?$AA@":
	.asciz	"7.Delete a node\n"

	.section	.rdata,"dr",discard,"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@"
	.globl	"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@" # @"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@"
"??_C@_0BE@IALJGLJJ@8?4Reverse?5the?5list?6?$AA@":
	.asciz	"8.Reverse the list\n"

	.section	.rdata,"dr",discard,"??_C@_07IGAEAOGD@9?4Quit?6?$AA@"
	.globl	"??_C@_07IGAEAOGD@9?4Quit?6?$AA@" # @"??_C@_07IGAEAOGD@9?4Quit?6?$AA@"
"??_C@_07IGAEAOGD@9?4Quit?6?$AA@":
	.asciz	"9.Quit\n"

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

	.section	.rdata,"dr",discard,"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
	.globl	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@" # @"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"
"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@":
	.asciz	"Enter the element after which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"
	.globl	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@" # @"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"
"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@":
	.asciz	"Enter the element before which to insert : "

	.section	.rdata,"dr",discard,"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
	.globl	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@" # @"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"
"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@":
	.asciz	"Enter the element to be deleted : "

	.section	.rdata,"dr",discard,"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
	.globl	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@" # @"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"
"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@":
	.asciz	"Wrong choice\n"

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"
	.globl	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@" # @"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"
"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@":
	.asciz	"List is :\n"

	.section	.rdata,"dr",discard,"??_C@_03JDANDILB@?$CFd?5?$AA@"
	.globl	"??_C@_03JDANDILB@?$CFd?5?$AA@" # @"??_C@_03JDANDILB@?$CFd?5?$AA@"
"??_C@_03JDANDILB@?$CFd?5?$AA@":
	.asciz	"%d "

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
	.globl	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" # @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@":
	.asciz	"Enter the first element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
	.globl	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" # @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@":
	.asciz	"Enter the next element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
	.globl	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@" # @"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"
"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@":
	.asciz	"%d not present in the list\n"

	.section	.rdata,"dr",discard,"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"
	.globl	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@" # @"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"
"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@":
	.asciz	"Element %d not found\n"

	.lcomm	__unnamed_1,8,8                 # @0
	.lcomm	__unnamed_2,8,8                 # @1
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_oufqafbq\\opt.s" # Object name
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
