	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"doubly-linked-list.c"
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
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$136, %rsp
	.seh_stackalloc 136
	.seh_endprologue
	movl	$0, 132(%rsp)
	movq	$0, 112(%rsp)
	movq	112(%rsp), %rcx
	callq	createList
	movq	%rax, 112(%rsp)
                                        # implicit-def: $al
                                        # implicit-def: $al
                                        # implicit-def: $al
                                        # implicit-def: $al
                                        # implicit-def: $al
                                        # implicit-def: $al
                                        # implicit-def: $al
                                        # implicit-def: $al
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movb	102(%rsp), %al                  # 1-byte Reload
	movb	101(%rsp), %cl                  # 1-byte Reload
	movb	100(%rsp), %dl                  # 1-byte Reload
	movb	99(%rsp), %r8b                  # 1-byte Reload
	movb	98(%rsp), %r9b                  # 1-byte Reload
	movb	97(%rsp), %r10b                 # 1-byte Reload
	movb	96(%rsp), %r11b                 # 1-byte Reload
	movb	95(%rsp), %bl                   # 1-byte Reload
	movb	%bl, 103(%rsp)                  # 1-byte Spill
	movb	%r11b, 104(%rsp)                # 1-byte Spill
	movb	%r10b, 105(%rsp)                # 1-byte Spill
	movb	%r9b, 106(%rsp)                 # 1-byte Spill
	movb	%r8b, 107(%rsp)                 # 1-byte Spill
	movb	%dl, 108(%rsp)                  # 1-byte Spill
	movb	%cl, 109(%rsp)                  # 1-byte Spill
	movb	%al, 110(%rsp)                  # 1-byte Spill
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
	leaq	128(%rsp), %rdx
	callq	scanf
	movb	$1, %al
	cmpl	$9, 128(%rsp)
                                        # implicit-def: $cl
                                        # implicit-def: $cl
                                        # implicit-def: $cl
                                        # implicit-def: $cl
                                        # implicit-def: $cl
                                        # implicit-def: $cl
                                        # implicit-def: $cl
                                        # implicit-def: $cl
	movb	%al, 111(%rsp)                  # 1-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_22
.LBB0_2:
	jmp	.LBB0_24
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	movb	103(%rsp), %al                  # 1-byte Reload
	movb	104(%rsp), %cl                  # 1-byte Reload
	movb	105(%rsp), %dl                  # 1-byte Reload
	movb	106(%rsp), %r8b                 # 1-byte Reload
	movb	107(%rsp), %r9b                 # 1-byte Reload
	movb	108(%rsp), %r10b                # 1-byte Reload
	movb	109(%rsp), %r11b                # 1-byte Reload
	movb	110(%rsp), %bl                  # 1-byte Reload
	xorl	%esi, %esi
                                        # kill: def $sil killed $sil killed $esi
	testb	$1, %sil
	movb	%bl, 87(%rsp)                   # 1-byte Spill
	movb	%r11b, 88(%rsp)                 # 1-byte Spill
	movb	%r10b, 89(%rsp)                 # 1-byte Spill
	movb	%r9b, 90(%rsp)                  # 1-byte Spill
	movb	%r8b, 91(%rsp)                  # 1-byte Spill
	movb	%dl, 92(%rsp)                   # 1-byte Spill
	movb	%cl, 93(%rsp)                   # 1-byte Spill
	movb	%al, 94(%rsp)                   # 1-byte Spill
	jne	.LBB0_18
	jmp	.LBB0_16
.LBB0_4:                                # %Flow6
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	83(%rsp), %dl                   # 1-byte Reload
	movb	82(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%dl, 84(%rsp)                   # 1-byte Spill
	movb	%cl, 85(%rsp)                   # 1-byte Spill
	movb	%al, 86(%rsp)                   # 1-byte Spill
	jmp	.LBB0_6
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	movq	112(%rsp), %rcx
	callq	displayList
	movb	110(%rsp), %al                  # 1-byte Reload
	testb	$1, %al
	jne	.LBB0_20
	jmp	.LBB0_21
.LBB0_6:                                # %Flow5
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	84(%rsp), %r8b                  # 1-byte Reload
	movb	85(%rsp), %dl                   # 1-byte Reload
	movb	86(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%r8b, 78(%rsp)                  # 1-byte Spill
	movb	%dl, 79(%rsp)                   # 1-byte Spill
	movb	%cl, 80(%rsp)                   # 1-byte Spill
	movb	%al, 81(%rsp)                   # 1-byte Spill
	jmp	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	124(%rsp), %rdx
	callq	scanf
	movl	124(%rsp), %edx
	movq	112(%rsp), %rcx
	callq	insertInEmptyList
	movb	109(%rsp), %cl                  # 1-byte Reload
	movq	%rax, %rdx
	movb	110(%rsp), %al                  # 1-byte Reload
	movq	%rdx, 112(%rsp)
	testb	$1, %cl
	movb	%al, 77(%rsp)                   # 1-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_19
.LBB0_8:                                # %Flow4
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	78(%rsp), %r9b                  # 1-byte Reload
	movb	79(%rsp), %r8b                  # 1-byte Reload
	movb	80(%rsp), %dl                   # 1-byte Reload
	movb	81(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%r9b, 72(%rsp)                  # 1-byte Spill
	movb	%r8b, 73(%rsp)                  # 1-byte Spill
	movb	%dl, 74(%rsp)                   # 1-byte Spill
	movb	%cl, 75(%rsp)                   # 1-byte Spill
	movb	%al, 76(%rsp)                   # 1-byte Spill
	jmp	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	124(%rsp), %rdx
	callq	scanf
	movl	124(%rsp), %edx
	movq	112(%rsp), %rcx
	callq	insertInBeginning
	movb	108(%rsp), %dl                  # 1-byte Reload
	movb	110(%rsp), %cl                  # 1-byte Reload
	movq	%rax, %r8
	movb	109(%rsp), %al                  # 1-byte Reload
	movq	%r8, 112(%rsp)
	testb	$1, %dl
	movb	%cl, 83(%rsp)                   # 1-byte Spill
	movb	%al, 82(%rsp)                   # 1-byte Spill
	jne	.LBB0_7
	jmp	.LBB0_4
.LBB0_10:                               # %Flow3
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	72(%rsp), %r10b                 # 1-byte Reload
	movb	73(%rsp), %r9b                  # 1-byte Reload
	movb	74(%rsp), %r8b                  # 1-byte Reload
	movb	75(%rsp), %dl                   # 1-byte Reload
	movb	76(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%r10b, 66(%rsp)                 # 1-byte Spill
	movb	%r9b, 67(%rsp)                  # 1-byte Spill
	movb	%r8b, 68(%rsp)                  # 1-byte Spill
	movb	%dl, 69(%rsp)                   # 1-byte Spill
	movb	%cl, 70(%rsp)                   # 1-byte Spill
	movb	%al, 71(%rsp)                   # 1-byte Spill
	jmp	.LBB0_12
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	124(%rsp), %rdx
	callq	scanf
	movl	124(%rsp), %edx
	movq	112(%rsp), %rcx
	callq	insertAtEnd
	movb	107(%rsp), %r8b                 # 1-byte Reload
	movb	110(%rsp), %dl                  # 1-byte Reload
	movb	109(%rsp), %cl                  # 1-byte Reload
	movb	108(%rsp), %al                  # 1-byte Reload
	testb	$1, %r8b
	movb	%dl, 84(%rsp)                   # 1-byte Spill
	movb	%cl, 85(%rsp)                   # 1-byte Spill
	movb	%al, 86(%rsp)                   # 1-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_6
.LBB0_12:                               # %Flow2
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	66(%rsp), %r11b                 # 1-byte Reload
	movb	67(%rsp), %r10b                 # 1-byte Reload
	movb	68(%rsp), %r9b                  # 1-byte Reload
	movb	69(%rsp), %r8b                  # 1-byte Reload
	movb	70(%rsp), %dl                   # 1-byte Reload
	movb	71(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%r11b, 59(%rsp)                 # 1-byte Spill
	movb	%r10b, 60(%rsp)                 # 1-byte Spill
	movb	%r9b, 61(%rsp)                  # 1-byte Spill
	movb	%r8b, 62(%rsp)                  # 1-byte Spill
	movb	%dl, 63(%rsp)                   # 1-byte Spill
	movb	%cl, 64(%rsp)                   # 1-byte Spill
	movb	%al, 65(%rsp)                   # 1-byte Spill
	jmp	.LBB0_14
.LBB0_13:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	124(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CL@MNCEHGNI@Enter?5the?5element?5after?5which?5to@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	120(%rsp), %rdx
	callq	scanf
	movl	120(%rsp), %r8d
	movl	124(%rsp), %edx
	movq	112(%rsp), %rcx
	callq	insertAfter
	movb	106(%rsp), %r9b                 # 1-byte Reload
	movb	110(%rsp), %r8b                 # 1-byte Reload
	movb	109(%rsp), %dl                  # 1-byte Reload
	movb	108(%rsp), %cl                  # 1-byte Reload
	movb	107(%rsp), %al                  # 1-byte Reload
	testb	$1, %r9b
	movb	%r8b, 78(%rsp)                  # 1-byte Spill
	movb	%dl, 79(%rsp)                   # 1-byte Spill
	movb	%cl, 80(%rsp)                   # 1-byte Spill
	movb	%al, 81(%rsp)                   # 1-byte Spill
	jne	.LBB0_11
	jmp	.LBB0_8
.LBB0_14:                               # %Flow1
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	59(%rsp), %bl                   # 1-byte Reload
	movb	60(%rsp), %r11b                 # 1-byte Reload
	movb	61(%rsp), %r10b                 # 1-byte Reload
	movb	62(%rsp), %r9b                  # 1-byte Reload
	movb	63(%rsp), %r8b                  # 1-byte Reload
	movb	64(%rsp), %dl                   # 1-byte Reload
	movb	65(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%bl, 87(%rsp)                   # 1-byte Spill
	movb	%r11b, 88(%rsp)                 # 1-byte Spill
	movb	%r10b, 89(%rsp)                 # 1-byte Spill
	movb	%r9b, 90(%rsp)                  # 1-byte Spill
	movb	%r8b, 91(%rsp)                  # 1-byte Spill
	movb	%dl, 92(%rsp)                   # 1-byte Spill
	movb	%cl, 93(%rsp)                   # 1-byte Spill
	movb	%al, 94(%rsp)                   # 1-byte Spill
	jmp	.LBB0_16
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CE@IMLJLFM@Enter?5the?5element?5to?5be?5inserted@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	124(%rsp), %rdx
	callq	scanf
	leaq	"??_C@_0CM@BOIMHAMH@Enter?5the?5element?5before?5which?5t@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	120(%rsp), %rdx
	callq	scanf
	movl	120(%rsp), %r8d
	movl	124(%rsp), %edx
	movq	112(%rsp), %rcx
	callq	insertBefore
	movb	105(%rsp), %r10b                # 1-byte Reload
	movb	110(%rsp), %r9b                 # 1-byte Reload
	movb	109(%rsp), %r8b                 # 1-byte Reload
	movb	108(%rsp), %dl                  # 1-byte Reload
	movb	107(%rsp), %cl                  # 1-byte Reload
	movq	%rax, %r11
	movb	106(%rsp), %al                  # 1-byte Reload
	movq	%r11, 112(%rsp)
	testb	$1, %r10b
	movb	%r9b, 72(%rsp)                  # 1-byte Spill
	movb	%r8b, 73(%rsp)                  # 1-byte Spill
	movb	%dl, 74(%rsp)                   # 1-byte Spill
	movb	%cl, 75(%rsp)                   # 1-byte Spill
	movb	%al, 76(%rsp)                   # 1-byte Spill
	jne	.LBB0_13
	jmp	.LBB0_10
.LBB0_16:                               # %Flow
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	87(%rsp), %al                   # 1-byte Reload
	movb	88(%rsp), %cl                   # 1-byte Reload
	movb	89(%rsp), %dl                   # 1-byte Reload
	movb	90(%rsp), %r8b                  # 1-byte Reload
	movb	91(%rsp), %r9b                  # 1-byte Reload
	movb	92(%rsp), %r10b                 # 1-byte Reload
	movb	93(%rsp), %r11b                 # 1-byte Reload
	movb	94(%rsp), %bl                   # 1-byte Reload
	movb	%bl, 51(%rsp)                   # 1-byte Spill
	movb	%r11b, 52(%rsp)                 # 1-byte Spill
	movb	%r10b, 53(%rsp)                 # 1-byte Spill
	movb	%r9b, 54(%rsp)                  # 1-byte Spill
	movb	%r8b, 55(%rsp)                  # 1-byte Spill
	movb	%dl, 56(%rsp)                   # 1-byte Spill
	movb	%cl, 57(%rsp)                   # 1-byte Spill
	movb	%al, 58(%rsp)                   # 1-byte Spill
	jmp	.LBB0_23
.LBB0_17:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0CD@POBFLEHG@Enter?5the?5element?5to?5be?5deleted?5@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	124(%rsp), %rdx
	callq	scanf
	movl	124(%rsp), %edx
	movq	112(%rsp), %rcx
	callq	deleteNode
	movb	104(%rsp), %r11b                # 1-byte Reload
	movb	110(%rsp), %r10b                # 1-byte Reload
	movb	109(%rsp), %r9b                 # 1-byte Reload
	movb	108(%rsp), %r8b                 # 1-byte Reload
	movb	107(%rsp), %dl                  # 1-byte Reload
	movb	106(%rsp), %cl                  # 1-byte Reload
	movq	%rax, %rsi
	movb	105(%rsp), %al                  # 1-byte Reload
	movq	%rsi, 112(%rsp)
	testb	$1, %r11b
	movb	%r10b, 66(%rsp)                 # 1-byte Spill
	movb	%r9b, 67(%rsp)                  # 1-byte Spill
	movb	%r8b, 68(%rsp)                  # 1-byte Spill
	movb	%dl, 69(%rsp)                   # 1-byte Spill
	movb	%cl, 70(%rsp)                   # 1-byte Spill
	movb	%al, 71(%rsp)                   # 1-byte Spill
	jne	.LBB0_15
	jmp	.LBB0_12
.LBB0_18:                               #   in Loop: Header=BB0_1 Depth=1
	movb	103(%rsp), %bl                  # 1-byte Reload
	movq	112(%rsp), %rcx
	callq	reverseList
	movb	110(%rsp), %r11b                # 1-byte Reload
	movb	109(%rsp), %r10b                # 1-byte Reload
	movb	108(%rsp), %r9b                 # 1-byte Reload
	movb	107(%rsp), %r8b                 # 1-byte Reload
	movb	106(%rsp), %dl                  # 1-byte Reload
	movb	105(%rsp), %cl                  # 1-byte Reload
	movq	%rax, %rsi
	movb	104(%rsp), %al                  # 1-byte Reload
	movq	%rsi, 112(%rsp)
	testb	$1, %bl
	movb	%r11b, 59(%rsp)                 # 1-byte Spill
	movb	%r10b, 60(%rsp)                 # 1-byte Spill
	movb	%r9b, 61(%rsp)                  # 1-byte Spill
	movb	%r8b, 62(%rsp)                  # 1-byte Spill
	movb	%dl, 63(%rsp)                   # 1-byte Spill
	movb	%cl, 64(%rsp)                   # 1-byte Spill
	movb	%al, 65(%rsp)                   # 1-byte Spill
	jne	.LBB0_17
	jmp	.LBB0_14
.LBB0_19:                               # %Flow7
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	77(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%cl, 83(%rsp)                   # 1-byte Spill
	movb	%al, 82(%rsp)                   # 1-byte Spill
	jmp	.LBB0_4
.LBB0_20:                               #   in Loop: Header=BB0_1 Depth=1
	leaq	"??_C@_0O@EJFJEJIC@Wrong?5choice?6?$AA@"(%rip), %rcx
	callq	printf
.LBB0_21:                               # %Flow8
                                        #   in Loop: Header=BB0_1 Depth=1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 77(%rsp)                   # 1-byte Spill
	jmp	.LBB0_19
.LBB0_22:                               # %Flow9
                                        #   in Loop: Header=BB0_1 Depth=1
	movb	50(%rsp), %al                   # 1-byte Reload
	movb	49(%rsp), %cl                   # 1-byte Reload
	movb	48(%rsp), %dl                   # 1-byte Reload
	movb	47(%rsp), %r8b                  # 1-byte Reload
	movb	46(%rsp), %r9b                  # 1-byte Reload
	movb	45(%rsp), %r10b                 # 1-byte Reload
	movb	44(%rsp), %r11b                 # 1-byte Reload
	movb	43(%rsp), %bl                   # 1-byte Reload
	movb	111(%rsp), %sil                 # 1-byte Reload
	testb	$1, %sil
	movb	%bl, 102(%rsp)                  # 1-byte Spill
	movb	%r11b, 101(%rsp)                # 1-byte Spill
	movb	%r10b, 100(%rsp)                # 1-byte Spill
	movb	%r9b, 99(%rsp)                  # 1-byte Spill
	movb	%r8b, 98(%rsp)                  # 1-byte Spill
	movb	%dl, 97(%rsp)                   # 1-byte Spill
	movb	%cl, 96(%rsp)                   # 1-byte Spill
	movb	%al, 95(%rsp)                   # 1-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_1
.LBB0_23:                               #   in Loop: Header=BB0_1 Depth=1
	movb	58(%rsp), %cl                   # 1-byte Reload
	movb	57(%rsp), %dl                   # 1-byte Reload
	movb	56(%rsp), %r8b                  # 1-byte Reload
	movb	55(%rsp), %r9b                  # 1-byte Reload
	movb	54(%rsp), %r10b                 # 1-byte Reload
	movb	53(%rsp), %r11b                 # 1-byte Reload
	movb	52(%rsp), %bl                   # 1-byte Reload
	movb	51(%rsp), %sil                  # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%sil, 50(%rsp)                  # 1-byte Spill
	movb	%bl, 49(%rsp)                   # 1-byte Spill
	movb	%r11b, 48(%rsp)                 # 1-byte Spill
	movb	%r10b, 47(%rsp)                 # 1-byte Spill
	movb	%r9b, 46(%rsp)                  # 1-byte Spill
	movb	%r8b, 45(%rsp)                  # 1-byte Spill
	movb	%dl, 44(%rsp)                   # 1-byte Spill
	movb	%cl, 43(%rsp)                   # 1-byte Spill
	movb	%al, 111(%rsp)                  # 1-byte Spill
	jmp	.LBB0_22
.LBB0_24:
	movl	132(%rsp), %eax
	.seh_startepilogue
	addq	$136, %rsp
	popq	%rbx
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	createList;
	.scl	2;
	.type	32;
	.endef
	.globl	createList                      # -- Begin function createList
	.p2align	4
createList:                             # @createList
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
	movq	$0, 56(%rsp)
	movb	$1, %al
	cmpl	$0, 48(%rsp)
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB1_2
	jmp	.LBB1_3
.LBB1_1:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	jmp	.LBB1_9
.LBB1_2:
	leaq	"??_C@_0CK@OABAHJCK@Enter?5the?5first?5element?5to?5be?5in@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertInEmptyList
	movq	%rax, 56(%rsp)
	movl	$2, 52(%rsp)
	jmp	.LBB1_4
.LBB1_3:                                # %Flow1
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB1_1
	jmp	.LBB1_9
.LBB1_4:                                # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %ecx
	movb	$1, %al
	cmpl	48(%rsp), %ecx
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jg	.LBB1_6
# %bb.5:                                #   in Loop: Header=BB1_4 Depth=1
	leaq	"??_C@_0CJ@GDGKPHGI@Enter?5the?5next?5element?5to?5be?5ins@"(%rip), %rcx
	callq	printf
	leaq	"??_C@_02DPKJAMEF@?$CFd?$AA@"(%rip), %rcx
	leaq	44(%rsp), %rdx
	callq	scanf
	movl	44(%rsp), %edx
	movq	56(%rsp), %rcx
	callq	insertAtEnd
	jmp	.LBB1_7
.LBB1_6:                                # %Flow
                                        #   in Loop: Header=BB1_4 Depth=1
	movb	42(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB1_8
	jmp	.LBB1_4
.LBB1_7:                                #   in Loop: Header=BB1_4 Depth=1
	movl	52(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 52(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jmp	.LBB1_6
.LBB1_8:
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB1_3
.LBB1_9:
	movq	64(%rsp), %rax
	.seh_startepilogue
	addq	$72, %rsp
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
	.def	displayList;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	displayList                     # -- Begin function displayList
	.p2align	4
displayList:                            # @displayList
.seh_proc displayList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movq	%rcx, 48(%rsp)
	movb	$1, %al
	cmpq	$0, 48(%rsp)
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jne	.LBB4_2
	jmp	.LBB4_3
.LBB4_1:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_8
.LBB4_2:
	movq	48(%rsp), %rax
	movq	%rax, 40(%rsp)
	leaq	"??_C@_0L@KJPJFABI@List?5is?5?3?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB4_4
.LBB4_3:                                # %Flow1
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_1
	jmp	.LBB4_8
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	movb	$1, %al
	cmpq	$0, 40(%rsp)
	movb	%al, 38(%rsp)                   # 1-byte Spill
	je	.LBB4_6
# %bb.5:                                #   in Loop: Header=BB4_4 Depth=1
	movq	40(%rsp), %rax
	movl	8(%rax), %edx
	leaq	"??_C@_03JDANDILB@?$CFd?5?$AA@"(%rip), %rcx
	callq	printf
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 38(%rsp)                   # 1-byte Spill
.LBB4_6:                                # %Flow
                                        #   in Loop: Header=BB4_4 Depth=1
	movb	38(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB4_7
	jmp	.LBB4_4
.LBB4_7:
	leaq	"??_C@_01EEMJAFIK@?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jmp	.LBB4_3
.LBB4_8:
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInEmptyList;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInEmptyList               # -- Begin function insertInEmptyList
	.p2align	4
insertInEmptyList:                      # @insertInEmptyList
.seh_proc insertInEmptyList
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	32(%rsp), %rax
	movq	$0, (%rax)
	movq	32(%rsp), %rax
	movq	$0, 16(%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertInBeginning;
	.scl	2;
	.type	32;
	.endef
	.globl	insertInBeginning               # -- Begin function insertInBeginning
	.p2align	4
insertInBeginning:                      # @insertInBeginning
.seh_proc insertInBeginning
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	movl	%edx, 52(%rsp)
	movq	%rcx, 40(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 32(%rsp)
	movl	52(%rsp), %ecx
	movq	32(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	32(%rsp), %rax
	movq	$0, (%rax)
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	32(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, (%rax)
	movq	32(%rsp), %rax
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	.seh_startepilogue
	addq	$56, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAtEnd;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAtEnd                     # -- Begin function insertAtEnd
	.p2align	4
insertAtEnd:                            # @insertAtEnd
.seh_proc insertAtEnd
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%edx, 68(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	68(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 16(%rcx)
	movb	%al, 39(%rsp)                   # 1-byte Spill
	je	.LBB7_3
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 39(%rsp)                   # 1-byte Spill
.LBB7_3:                                # %Flow
                                        #   in Loop: Header=BB7_1 Depth=1
	movb	39(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB7_4
	jmp	.LBB7_1
.LBB7_4:
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	48(%rsp), %rax
	movq	$0, 16(%rax)
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	insertAfter;
	.scl	2;
	.type	32;
	.endef
	.globl	insertAfter                     # -- Begin function insertAfter
	.p2align	4
insertAfter:                            # @insertAfter
.seh_proc insertAfter
# %bb.0:
	subq	$72, %rsp
	.seh_stackalloc 72
	.seh_endprologue
	movl	%r8d, 68(%rsp)
	movl	%edx, 64(%rsp)
	movq	%rcx, 56(%rsp)
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 48(%rsp)
	movl	64(%rsp), %ecx
	movq	48(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	56(%rsp), %rax
	movq	%rax, 40(%rsp)
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	movb	$1, %al
	cmpq	$0, 40(%rsp)
	movb	%al, %cl
	movb	%cl, 38(%rsp)                   # 1-byte Spill
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jne	.LBB8_4
	jmp	.LBB8_6
.LBB8_2:                                # %Flow3
	movb	37(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB8_3
	jmp	.LBB8_8
.LBB8_3:                                # %._crit_edge
	jmp	.LBB8_8
.LBB8_4:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	68(%rsp), %ecx
	movb	%al, 36(%rsp)                   # 1-byte Spill
	jne	.LBB8_7
	jmp	.LBB8_17
.LBB8_5:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 37(%rsp)                   # 1-byte Spill
	jmp	.LBB8_2
.LBB8_6:                                # %Flow4
                                        #   in Loop: Header=BB8_1 Depth=1
	movb	38(%rsp), %al                   # 1-byte Reload
	movb	39(%rsp), %cl                   # 1-byte Reload
	testb	$1, %cl
	movb	%al, 35(%rsp)                   # 1-byte Spill
	jne	.LBB8_18
	jmp	.LBB8_1
.LBB8_7:                                #   in Loop: Header=BB8_1 Depth=1
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 36(%rsp)                   # 1-byte Spill
	jmp	.LBB8_17
.LBB8_8:
	movb	$1, %al
	cmpq	$0, 40(%rsp)
	movb	%al, 34(%rsp)                   # 1-byte Spill
	jne	.LBB8_10
	jmp	.LBB8_14
.LBB8_9:
	movl	68(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB8_16
.LBB8_10:
	movq	40(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	movq	40(%rsp), %rax
	movq	16(%rax), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	40(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 16(%rcx)
	movb	%al, 33(%rsp)                   # 1-byte Spill
	jne	.LBB8_12
# %bb.11:                               # %._crit_edge1
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 33(%rsp)                   # 1-byte Spill
	jmp	.LBB8_12
.LBB8_12:                               # %Flow
	movb	33(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB8_13
	jmp	.LBB8_15
.LBB8_13:
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rcx, (%rax)
	jmp	.LBB8_15
.LBB8_14:                               # %Flow2
	movb	34(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB8_9
	jmp	.LBB8_16
.LBB8_15:
	movq	48(%rsp), %rcx
	movq	40(%rsp), %rax
	movq	%rcx, 16(%rax)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 34(%rsp)                   # 1-byte Spill
	jmp	.LBB8_14
.LBB8_16:
	.seh_startepilogue
	addq	$72, %rsp
	.seh_endepilogue
	retq
.LBB8_17:                               # %Flow5
                                        #   in Loop: Header=BB8_1 Depth=1
	movb	36(%rsp), %al                   # 1-byte Reload
	xorl	%ecx, %ecx
                                        # kill: def $cl killed $cl killed $ecx
	movb	%cl, 38(%rsp)                   # 1-byte Spill
	movb	%al, 39(%rsp)                   # 1-byte Spill
	jmp	.LBB8_6
.LBB8_18:                               # %loop.exit.guard
	movb	35(%rsp), %cl                   # 1-byte Reload
	xorb	$-1, %cl
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 37(%rsp)                   # 1-byte Spill
	jne	.LBB8_5
	jmp	.LBB8_2
	.seh_endproc
                                        # -- End function
	.def	insertBefore;
	.scl	2;
	.type	32;
	.endef
	.globl	insertBefore                    # -- Begin function insertBefore
	.p2align	4
insertBefore:                           # @insertBefore
.seh_proc insertBefore
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%r8d, 76(%rsp)
	movl	%edx, 72(%rsp)
	movq	%rcx, 64(%rsp)
	movb	$1, %al
	cmpq	$0, 64(%rsp)
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB9_3
.LBB9_1:                                # %Flow6
	movb	47(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB9_2
	jmp	.LBB9_20
.LBB9_2:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB9_20
.LBB9_3:
	movq	64(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	76(%rsp), %ecx
	movb	%al, 46(%rsp)                   # 1-byte Spill
	jne	.LBB9_5
	jmp	.LBB9_6
.LBB9_4:
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	56(%rsp), %rax
	movq	$0, (%rax)
	movq	64(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rcx
	movq	64(%rsp), %rax
	movq	%rcx, (%rax)
	movq	56(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB9_19
.LBB9_5:
	movq	64(%rsp), %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB9_7
.LBB9_6:                                # %Flow4
	movb	46(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB9_4
	jmp	.LBB9_19
.LBB9_7:                                # =>This Inner Loop Header: Depth=1
	movb	$1, %al
	cmpq	$0, 48(%rsp)
	movb	%al, %cl
	movb	%cl, 44(%rsp)                   # 1-byte Spill
	movb	%al, 45(%rsp)                   # 1-byte Spill
	jne	.LBB9_10
	jmp	.LBB9_12
.LBB9_8:                                # %Flow1
	movb	43(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB9_9
	jmp	.LBB9_14
.LBB9_9:                                # %._crit_edge
	jmp	.LBB9_14
.LBB9_10:                               #   in Loop: Header=BB9_7 Depth=1
	movq	48(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	76(%rsp), %ecx
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jne	.LBB9_13
	jmp	.LBB9_21
.LBB9_11:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jmp	.LBB9_8
.LBB9_12:                               # %Flow2
                                        #   in Loop: Header=BB9_7 Depth=1
	movb	44(%rsp), %al                   # 1-byte Reload
	movb	45(%rsp), %cl                   # 1-byte Reload
	testb	$1, %cl
	movb	%al, 41(%rsp)                   # 1-byte Spill
	jne	.LBB9_22
	jmp	.LBB9_7
.LBB9_13:                               #   in Loop: Header=BB9_7 Depth=1
	movq	48(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 42(%rsp)                   # 1-byte Spill
	jmp	.LBB9_21
.LBB9_14:
	movb	$1, %al
	cmpq	$0, 48(%rsp)
	movb	%al, 40(%rsp)                   # 1-byte Spill
	jne	.LBB9_17
.LBB9_15:                               # %Flow
	movb	40(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB9_16
	jmp	.LBB9_18
.LBB9_16:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BM@HJIEADHF@?$CFd?5not?5present?5in?5the?5list?6?$AA@"(%rip), %rcx
	callq	printf
	jmp	.LBB9_18
.LBB9_17:
	movl	$24, %ecx
	callq	malloc
	movq	%rax, 56(%rsp)
	movl	72(%rsp), %ecx
	movq	56(%rsp), %rax
	movl	%ecx, 8(%rax)
	movq	48(%rsp), %rax
	movq	(%rax), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, (%rax)
	movq	48(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	(%rax), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rcx
	movq	48(%rsp), %rax
	movq	%rcx, (%rax)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 40(%rsp)                   # 1-byte Spill
	jmp	.LBB9_15
.LBB9_18:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 46(%rsp)                   # 1-byte Spill
	jmp	.LBB9_6
.LBB9_19:                               # %Flow5
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jmp	.LBB9_1
.LBB9_20:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.LBB9_21:                               # %Flow3
                                        #   in Loop: Header=BB9_7 Depth=1
	movb	42(%rsp), %al                   # 1-byte Reload
	xorl	%ecx, %ecx
                                        # kill: def $cl killed $cl killed $ecx
	movb	%cl, 44(%rsp)                   # 1-byte Spill
	movb	%al, 45(%rsp)                   # 1-byte Spill
	jmp	.LBB9_12
.LBB9_22:                               # %loop.exit.guard
	movb	41(%rsp), %cl                   # 1-byte Reload
	xorb	$-1, %cl
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 43(%rsp)                   # 1-byte Spill
	jne	.LBB9_11
	jmp	.LBB9_8
	.seh_endproc
                                        # -- End function
	.def	deleteNode;
	.scl	2;
	.type	32;
	.endef
	.globl	deleteNode                      # -- Begin function deleteNode
	.p2align	4
deleteNode:                             # @deleteNode
.seh_proc deleteNode
# %bb.0:
	subq	$88, %rsp
	.seh_stackalloc 88
	.seh_endprologue
	movl	%edx, 76(%rsp)
	movq	%rcx, 64(%rsp)
	movb	$1, %al
	cmpq	$0, 64(%rsp)
	movb	%al, 55(%rsp)                   # 1-byte Spill
	jne	.LBB10_3
.LBB10_1:                               # %Flow10
	movb	55(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_2
	jmp	.LBB10_32
.LBB10_2:
	leaq	"??_C@_0P@OPEJNKJF@List?5is?5empty?6?$AA@"(%rip), %rcx
	callq	printf
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB10_32
.LBB10_3:
	movq	64(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 16(%rcx)
	movb	%al, 54(%rsp)                   # 1-byte Spill
	jne	.LBB10_11
.LBB10_4:                               # %Flow8
	movb	54(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_5
	jmp	.LBB10_9
.LBB10_5:
	movq	64(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	76(%rsp), %ecx
	movb	%al, 53(%rsp)                   # 1-byte Spill
	jne	.LBB10_8
.LBB10_6:                               # %Flow7
	movb	53(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_7
	jmp	.LBB10_10
.LBB10_7:
	movq	64(%rsp), %rax
	movq	%rax, 56(%rsp)
	movq	$0, 64(%rsp)
	movq	56(%rsp), %rcx
	callq	free
	jmp	.LBB10_10
.LBB10_8:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 53(%rsp)                   # 1-byte Spill
	jmp	.LBB10_6
.LBB10_9:                               # %Flow9
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 55(%rsp)                   # 1-byte Spill
	jmp	.LBB10_1
.LBB10_10:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB10_9
.LBB10_11:
	movq	64(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	76(%rsp), %ecx
	movb	%al, 52(%rsp)                   # 1-byte Spill
	jne	.LBB10_13
	jmp	.LBB10_14
.LBB10_12:
	movq	64(%rsp), %rax
	movq	%rax, 56(%rsp)
	movq	64(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 64(%rsp)
	movq	64(%rsp), %rax
	movq	$0, (%rax)
	movq	56(%rsp), %rcx
	callq	free
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	jmp	.LBB10_31
.LBB10_13:
	movq	64(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 56(%rsp)
	jmp	.LBB10_15
.LBB10_14:                              # %Flow5
	movb	52(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_12
	jmp	.LBB10_31
.LBB10_15:                              # =>This Inner Loop Header: Depth=1
	movq	56(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 16(%rcx)
	movb	%al, %cl
	movb	%cl, 50(%rsp)                   # 1-byte Spill
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jne	.LBB10_18
	jmp	.LBB10_20
.LBB10_16:                              # %Flow2
	movb	49(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_17
	jmp	.LBB10_22
.LBB10_17:                              # %._crit_edge
	jmp	.LBB10_22
.LBB10_18:                              #   in Loop: Header=BB10_15 Depth=1
	movq	56(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	76(%rsp), %ecx
	movb	%al, 48(%rsp)                   # 1-byte Spill
	jne	.LBB10_21
	jmp	.LBB10_33
.LBB10_19:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 49(%rsp)                   # 1-byte Spill
	jmp	.LBB10_16
.LBB10_20:                              # %Flow3
                                        #   in Loop: Header=BB10_15 Depth=1
	movb	50(%rsp), %al                   # 1-byte Reload
	movb	51(%rsp), %cl                   # 1-byte Reload
	testb	$1, %cl
	movb	%al, 47(%rsp)                   # 1-byte Spill
	jne	.LBB10_34
	jmp	.LBB10_15
.LBB10_21:                              #   in Loop: Header=BB10_15 Depth=1
	movq	56(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 48(%rsp)                   # 1-byte Spill
	jmp	.LBB10_33
.LBB10_22:
	movq	56(%rsp), %rcx
	movb	$1, %al
	cmpq	$0, 16(%rcx)
	movb	%al, 46(%rsp)                   # 1-byte Spill
	je	.LBB10_24
	jmp	.LBB10_28
.LBB10_23:
	movq	56(%rsp), %rax
	movq	16(%rax), %rcx
	movq	56(%rsp), %rax
	movq	(%rax), %rax
	movq	%rcx, 16(%rax)
	movq	56(%rsp), %rax
	movq	(%rax), %rcx
	movq	56(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rcx, (%rax)
	movq	56(%rsp), %rcx
	callq	free
	jmp	.LBB10_30
.LBB10_24:
	movq	56(%rsp), %rax
	movl	8(%rax), %ecx
	movb	$1, %al
	cmpl	76(%rsp), %ecx
	movb	%al, 45(%rsp)                   # 1-byte Spill
	jne	.LBB10_27
.LBB10_25:                              # %Flow
	movb	45(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_26
	jmp	.LBB10_29
.LBB10_26:
	movq	56(%rsp), %rax
	movq	(%rax), %rax
	movq	$0, 16(%rax)
	movq	56(%rsp), %rcx
	callq	free
	jmp	.LBB10_29
.LBB10_27:
	movl	76(%rsp), %edx
	leaq	"??_C@_0BG@MPINNNLC@Element?5?$CFd?5not?5found?6?$AA@"(%rip), %rcx
	callq	printf
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 45(%rsp)                   # 1-byte Spill
	jmp	.LBB10_25
.LBB10_28:                              # %Flow1
	movb	46(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB10_23
	jmp	.LBB10_30
.LBB10_29:
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 46(%rsp)                   # 1-byte Spill
	jmp	.LBB10_28
.LBB10_30:
	movq	64(%rsp), %rax
	movq	%rax, 80(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 52(%rsp)                   # 1-byte Spill
	jmp	.LBB10_14
.LBB10_31:                              # %Flow6
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 54(%rsp)                   # 1-byte Spill
	jmp	.LBB10_4
.LBB10_32:
	movq	80(%rsp), %rax
	.seh_startepilogue
	addq	$88, %rsp
	.seh_endepilogue
	retq
.LBB10_33:                              # %Flow4
                                        #   in Loop: Header=BB10_15 Depth=1
	movb	48(%rsp), %al                   # 1-byte Reload
	xorl	%ecx, %ecx
                                        # kill: def $cl killed $cl killed $ecx
	movb	%cl, 50(%rsp)                   # 1-byte Spill
	movb	%al, 51(%rsp)                   # 1-byte Spill
	jmp	.LBB10_20
.LBB10_34:                              # %loop.exit.guard
	movb	47(%rsp), %cl                   # 1-byte Reload
	xorb	$-1, %cl
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 49(%rsp)                   # 1-byte Spill
	jne	.LBB10_19
	jmp	.LBB10_16
	.seh_endproc
                                        # -- End function
	.def	reverseList;
	.scl	2;
	.type	32;
	.endef
	.globl	reverseList                     # -- Begin function reverseList
	.p2align	4
reverseList:                            # @reverseList
.seh_proc reverseList
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movq	%rcx, 24(%rsp)
	movb	$1, %al
	cmpq	$0, 24(%rsp)
	movb	%al, 7(%rsp)                    # 1-byte Spill
	jne	.LBB11_2
	jmp	.LBB11_3
.LBB11_1:
	movq	24(%rsp), %rax
	movq	%rax, 32(%rsp)
	jmp	.LBB11_8
.LBB11_2:
	movq	24(%rsp), %rax
	movq	%rax, 16(%rsp)
	movq	16(%rsp), %rax
	movq	16(%rax), %rax
	movq	%rax, 8(%rsp)
	movq	16(%rsp), %rax
	movq	$0, 16(%rax)
	movq	8(%rsp), %rcx
	movq	16(%rsp), %rax
	movq	%rcx, (%rax)
	jmp	.LBB11_4
.LBB11_3:                               # %Flow1
	movb	7(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB11_1
	jmp	.LBB11_8
.LBB11_4:                               # =>This Inner Loop Header: Depth=1
	movb	$1, %al
	cmpq	$0, 8(%rsp)
	movb	%al, 6(%rsp)                    # 1-byte Spill
	je	.LBB11_6
# %bb.5:                                #   in Loop: Header=BB11_4 Depth=1
	movq	8(%rsp), %rax
	movq	16(%rax), %rcx
	movq	8(%rsp), %rax
	movq	%rcx, (%rax)
	movq	16(%rsp), %rcx
	movq	8(%rsp), %rax
	movq	%rcx, 16(%rax)
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	movq	8(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 6(%rsp)                    # 1-byte Spill
.LBB11_6:                               # %Flow
                                        #   in Loop: Header=BB11_4 Depth=1
	movb	6(%rsp), %al                    # 1-byte Reload
	testb	$1, %al
	jne	.LBB11_7
	jmp	.LBB11_4
.LBB11_7:
	movq	16(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	24(%rsp), %rax
	movq	%rax, 32(%rsp)
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	movb	%al, 7(%rsp)                    # 1-byte Spill
	jmp	.LBB11_3
.LBB11_8:
	movq	32(%rsp), %rax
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
	.asciz	"C:\\Users\\ROG\\AppData\\Local\\Temp\\macco_a2utl_z1\\opt.s" # Object name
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
