	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"concatenate-linked-lists.c"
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
	movq	64(%rsp), %rdx
	movq	56(%rsp), %rcx
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	_vsprintf_l
	movl	%eax, 52(%rsp)
	movl	52(%rsp), %eax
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
	movq	64(%rsp), %r8
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	_vsnprintf
	movl	%eax, 44(%rsp)
	movl	44(%rsp), %eax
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
	movq	64(%rsp), %rax
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
	xorl	%r9d, %r9d
                                        # kill: def $r9 killed $r9d
	movq	%rax, 32(%rsp)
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
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	$0, 48(%rsp)
	movq	$0, 40(%rsp)
	movq	48(%rsp), %rcx
	callq	createList
	movq	%rax, 48(%rsp)
	movq	40(%rsp), %rcx
	callq	createList
	movq	%rax, 40(%rsp)
	leaq	"??_C@_0BC@DAIJILCH@First?5list?5is?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx
	callq	displayList
	leaq	"??_C@_0BD@MENJMLGN@Second?5list?5is?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rcx
	callq	displayList
	movq	40(%rsp), %rdx
	movq	48(%rsp), %rcx
	callq	concatenate
	movq	%rax, 48(%rsp)
	leaq	"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rcx
	callq	displayList
	.pseudoprobe	15822663052811949562 1 0 0 main
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movq	%rcx, 56(%rsp)
	leaq	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	48(%rsp), %rdx
	callq	scanf
	movl	48(%rsp), %eax
	.pseudoprobe	17866947234910746230 1 0 0 createList
	cmpl	$0, %eax
	jne	.LBB5_2
# %bb.1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	.pseudoprobe	17866947234910746230 4 0 0 createList
	jmp	.LBB5_7
.LBB5_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInBeginning
	movq	%rax, 56(%rsp)
	.pseudoprobe	17866947234910746230 5 0 0 createList
	movl	$2, 52(%rsp)
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %eax
	movl	48(%rsp), %ecx
	.pseudoprobe	17866947234910746230 9 0 0 createList
	cmpl	%ecx, %eax
	jg	.LBB5_6
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	.pseudoprobe	17866947234910746230 10 0 0 createList
	callq	insertAtEnd
# %bb.5:                                #   in Loop: Header=BB5_3 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	.pseudoprobe	17866947234910746230 14 0 0 createList
	jmp	.LBB5_3
.LBB5_6:
	movq	56(%rsp), %rax
	.pseudoprobe	17866947234910746230 15 0 0 createList
	movq	%rax, 64(%rsp)
.LBB5_7:
	movq	64(%rsp), %rax
	.pseudoprobe	17866947234910746230 16 0 0 createList
	.seh_startepilogue
	addq	$72, %rsp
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
	.pseudoprobe	7383291119112528047 1 0 0 printf
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end6:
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
.Lfunc_begin7:
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movq	48(%rsp), %rax
	.pseudoprobe	3153621217108028480 1 0 0 displayList
	cmpq	$0, %rax
	jne	.LBB7_2
# %bb.1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	.pseudoprobe	3153621217108028480 2 0 0 displayList
	jmp	.LBB7_6
.LBB7_2:
	leaq	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	48(%rsp), %rax
	.pseudoprobe	3153621217108028480 4 0 0 displayList
	movq	%rax, 40(%rsp)
.LBB7_3:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax
	.pseudoprobe	3153621217108028480 6 0 0 displayList
	cmpq	$0, %rax
	je	.LBB7_5
# %bb.4:                                #   in Loop: Header=BB7_3 Depth=1
	movq	40(%rsp), %rax
	movl	(%rax), %edx
	leaq	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 40(%rsp)
	.pseudoprobe	3153621217108028480 7 0 0 displayList
	jmp	.LBB7_3
.LBB7_5:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	.pseudoprobe	3153621217108028480 9 0 0 displayList
	callq	printf
.LBB7_6:
	.pseudoprobe	3153621217108028480 11 0 0 displayList
	nop
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
.Lfunc_end7:
	.seh_endproc
                                        # -- End function
	.def	concatenate;
	.scl	2;
	.type	32;
	.endef
	.globl	concatenate                     # -- Begin function concatenate
	.p2align	4
concatenate:                            # @concatenate
.Lfunc_begin8:
.seh_proc concatenate
# %bb.0:
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, 16(%rsp)
	movq	%rcx, 8(%rsp)
	movq	8(%rsp), %rax
	.pseudoprobe	5430730767115568344 1 0 0 concatenate
	cmpq	$0, %rax
	jne	.LBB8_2
# %bb.1:
	movq	16(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 24(%rsp)
	.pseudoprobe	5430730767115568344 2 0 0 concatenate
	jmp	.LBB8_8
.LBB8_2:
	movq	16(%rsp), %rax
	.pseudoprobe	5430730767115568344 3 0 0 concatenate
	cmpq	$0, %rax
	jne	.LBB8_4
# %bb.3:
	movq	8(%rsp), %rax
	movq	%rax, 24(%rsp)
	.pseudoprobe	5430730767115568344 4 0 0 concatenate
	jmp	.LBB8_8
.LBB8_4:
	movq	8(%rsp), %rax
	.pseudoprobe	5430730767115568344 5 0 0 concatenate
	movq	%rax, (%rsp)
.LBB8_5:                                # =>This Inner Loop Header: Depth=1
	movq	(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	5430730767115568344 6 0 0 concatenate
	cmpq	$0, %rax
	je	.LBB8_7
# %bb.6:                                #   in Loop: Header=BB8_5 Depth=1
	movq	(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, (%rsp)
	.pseudoprobe	5430730767115568344 7 0 0 concatenate
	jmp	.LBB8_5
.LBB8_7:
	movq	16(%rsp), %rcx
	movq	(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	8(%rsp), %rax
	.pseudoprobe	5430730767115568344 8 0 0 concatenate
	movq	%rax, 24(%rsp)
.LBB8_8:
	movq	24(%rsp), %rax
	.pseudoprobe	5430730767115568344 9 0 0 concatenate
	.seh_startepilogue
	addq	$32, %rsp
	.seh_endepilogue
	retq
.Lfunc_end8:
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
.Lfunc_begin9:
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
	.pseudoprobe	4001416940554001468 1 0 0 scanf
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.Lfunc_end9:
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.Lfunc_begin10:
.seh_proc insertInBeginning
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, (%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.pseudoprobe	9614157669005614193 1 0 0 insertInBeginning
	.seh_startepilogue
	addq	$56, %rsp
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
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$16, %ecx
	callq	malloc
	movq	%rax, 40(%rsp)
	movl	68(%rsp), %ecx
	movq	40(%rsp), %rax
	movl	%ecx, (%rax)
	movq	56(%rsp), %rax
	.pseudoprobe	2513028884163909665 1 0 0 insertAtEnd
	movq	%rax, 48(%rsp)
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	.pseudoprobe	2513028884163909665 3 0 0 insertAtEnd
	cmpq	$0, %rax
	je	.LBB11_3
# %bb.2:                                #   in Loop: Header=BB11_1 Depth=1
	movq	48(%rsp), %rax
	movq	8(%rax), %rax
	movq	%rax, 48(%rsp)
	.pseudoprobe	2513028884163909665 4 0 0 insertAtEnd
	jmp	.LBB11_1
.LBB11_3:
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
	movq	40(%rsp), %rax
	movq	$0, 8(%rax)
	.pseudoprobe	2513028884163909665 5 0 0 insertAtEnd
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end11:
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
.Lfunc_begin12:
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
	.pseudoprobe	4600520502581911801 1 0 0 _vsprintf_l
	nop
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.Lfunc_end12:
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
.Lfunc_begin13:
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
	movl	100(%rsp), %eax
	.pseudoprobe	1897431810639763529 1 0 0 _vsnprintf_l
	cmpl	$0, %eax
	jge	.LBB13_2
# %bb.1:
	movl	$-1, 92(%rsp)
	.pseudoprobe	1897431810639763529 4 0 0 _vsnprintf_l
	jmp	.LBB13_3
.LBB13_2:
	movl	100(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	96(%rsp), %eax
	.pseudoprobe	1897431810639763529 5 0 0 _vsnprintf_l
	movl	%eax, 92(%rsp)
.LBB13_3:
	movl	92(%rsp), %eax
	.pseudoprobe	1897431810639763529 6 0 0 _vsnprintf_l
	.seh_startepilogue
	addq	$136, %rsp
	.seh_endepilogue
	retq
.Lfunc_end13:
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
.Lfunc_begin14:
# %bb.0:
	.pseudoprobe	15708751386680264360 1 0 0 __local_stdio_printf_options
	leaq	__local_stdio_printf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end14:
                                        # -- End function
	.def	_vfprintf_l;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,_vfprintf_l
	.globl	_vfprintf_l                     # -- Begin function _vfprintf_l
	.p2align	4
_vfprintf_l:                            # @_vfprintf_l
.Lfunc_begin15:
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
	.pseudoprobe	3267398248104778570 1 0 0 _vfprintf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end15:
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
.Lfunc_begin16:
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
	.pseudoprobe	4531308752831133499 1 0 0 _vfscanf_l
	nop
	.seh_startepilogue
	addq	$104, %rsp
	.seh_endepilogue
	retq
.Lfunc_end16:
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
.Lfunc_begin17:
# %bb.0:
	.pseudoprobe	16032257784834611375 1 0 0 __local_stdio_scanf_options
	leaq	__local_stdio_scanf_options._OptionsStorage(%rip), %rax
	retq
.Lfunc_end17:
                                        # -- End function
	.section	.rdata,"dr",discard,"??_C@_0BC@DAIJILCH@First?5list?5is?5?5?3?5?$AA@"
	.globl	"??_C@_0BC@DAIJILCH@First?5list?5is?5?5?3?5?$AA@" # @"??_C@_0BC@DAIJILCH@First?5list?5is?5?5?3?5?$AA@"
"??_C@_0BC@DAIJILCH@First?5list?5is?5?5?3?5?$AA@":
	.asciz	"First list is  : "

	.section	.rdata,"dr",discard,"??_C@_0BD@MENJMLGN@Second?5list?5is?5?5?3?5?$AA@"
	.globl	"??_C@_0BD@MENJMLGN@Second?5list?5is?5?5?3?5?$AA@" # @"??_C@_0BD@MENJMLGN@Second?5list?5is?5?5?3?5?$AA@"
"??_C@_0BD@MENJMLGN@Second?5list?5is?5?5?3?5?$AA@":
	.asciz	"Second list is  : "

	.section	.rdata,"dr",discard,"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"
	.globl	"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@" # @"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@"
"??_C@_0BJ@ENBBFLDO@Concatenated?5list?5is?5?5?3?5?$AA@":
	.asciz	"Concatenated list is  : "

	.section	.rdata,"dr",discard,"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
	.globl	"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@" # @"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@"
"??_C@_0BN@HOPHGHA@Enter?5the?5number?5of?5nodes?5?3?5?$AA@":
	.asciz	"Enter the number of nodes : "

	.section	.rdata,"dr",discard,"??_C@_02DPKJAMEF@?$CFd?$AA@"
	.globl	"??_C@_02DPKJAMEF@?$CFd?$AA@"   # @"??_C@_02DPKJAMEF@?$CFd?$AA@"
"??_C@_02DPKJAMEF@?$CFd?$AA@":
	.asciz	"%d"

	.section	.rdata,"dr",discard,"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
	.globl	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@" # @"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"
"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@":
	.asciz	"Enter the first element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
	.globl	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@" # @"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"
"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@":
	.asciz	"Enter the next element to be inserted : "

	.section	.rdata,"dr",discard,"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
	.globl	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@" # @"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"
"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@":
	.asciz	"List is empty\n"

	.section	.rdata,"dr",discard,"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
	.globl	"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@" # @"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@"
"??_C@_0N@ILDGENEM@List?5is?5?3?5?5?5?$AA@":
	.asciz	"List is :   "

	.section	.rdata,"dr",discard,"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
	.globl	"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@" # @"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@"
"??_C@_04CJHBKKIA@?$CFd?5?5?$AA@":
	.asciz	"%d  "

	.section	.rdata,"dr",discard,"??_C@_01EEMJAFIK@?6?$AA@"
	.globl	"??_C@_01EEMJAFIK@?6?$AA@"      # @"??_C@_01EEMJAFIK@?6?$AA@"
"??_C@_01EEMJAFIK@?6?$AA@":
	.asciz	"\n"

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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_uogfm70i\\opt.s" # Object name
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
