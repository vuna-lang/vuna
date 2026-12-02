.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "_"
.Llit_1:
  .quad 0
  .ascii ""
.Llit_2:
  .quad 6
  .ascii "@vuna@"
.Llit_3:
  .quad 14
  .ascii "@vuna@list@nil"
.Llit_4:
  .quad 15
  .ascii "@vuna@list@cons"
.Llit_5:
  .quad 16
  .ascii "@vuna@tuple@pair"
.Llit_6:
  .quad 16
  .ascii "@vuna@tuple@unit"
.Llit_7:
  .quad 13
  .ascii "@vuna@ascribe"
.Llit_8:
  .quad 13
  .ascii "@vuna@perform"
.Llit_9:
  .quad 12
  .ascii "@vuna@handle"
.Llit_10:
  .quad 18
  .ascii "@vuna@handle@noret"
.Llit_11:
  .quad 12
  .ascii "@vuna@row@at"
.Llit_12:
  .quad 12
  .ascii "@vuna@app@at"
.Llit_13:
  .quad 14
  .ascii "@vuna@inst@arg"
.Llit_14:
  .quad 11
  .ascii "@vuna@ctor@"
.Llit_15:
  .quad 12
  .ascii "@vuna@value@"
.Llit_16:
  .quad 12
  .ascii "@vuna@macro@"
.Llit_17:
  .quad 14
  .ascii "@vuna@do@bind@"
.Llit_18:
  .quad 16
  .ascii "@vuna@do@ignore@"
.Llit_19:
  .quad 13
  .ascii "@vuna@select@"
.Llit_20:
  .quad 1
  .ascii "@"
.Llit_21:
  .quad 12
  .ascii "@vuna@do@pat"
.Llit_22:
  .quad 14
  .ascii "@vuna@handle@o"
.Llit_23:
  .quad 15
  .ascii "@vuna@handle@ix"
.Llit_24:
  .quad 16
  .ascii "@vuna@handle@sig"
.Llit_25:
  .quad 16
  .ascii "@vuna@handle@ret"
.Llit_26:
  .quad 17
  .ascii "@vuna@record@proj"
.Llit_27:
  .quad 16
  .ascii "@vuna@record@arg"
.Llit_28:
  .quad 15
  .ascii "@vuna@record@hf"
.Llit_29:
  .quad 8
  .ascii "#section"
.Llit_30:
  .quad 5
  .ascii "#dict"
.Llit_31:
  .quad 4
  .ascii "#eta"
.Llit_32:
  .quad 5
  .ascii "#tele"
.Llit_33:
  .quad 3
  .ascii "#ov"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNamed
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 63
  jne .L3
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L5
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L6
  .L5:
  mov rax, 0
  .L6:
  jmp .L4
  .L3:
  mov rax, 0
  .L4:
  jmp .L2
  .L1:
  mov rax, 0
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isHoleName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isHoleName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L8
  mov rax, 1
  jmp .L9
  .L8:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNamed
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNameOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L10:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNamed
  test rax, rax
  je .L11
  mov rax, [rbp-16]
  jmp .L12
  .L11:
  lea rax, [rip + .Llit_1]
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_internalNamePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_internalNamePrefix:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L13:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_internalNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText:
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairText:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText:
  lea rax, [rip + .Llit_8]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText:
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText:
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText:
  lea rax, [rip + .Llit_13]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix:
  lea rax, [rip + .Llit_14]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix:
  lea rax, [rip + .Llit_15]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix:
  lea rax, [rip + .Llit_16]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  lea rax, [rip + .Llit_17]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 16
  jne .L15
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L16
  .L15:
  cmp qword ptr [rbp-32], 15
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L18
  .L17:
  cmp qword ptr [rbp-32], 14
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L20
  .L19:
  cmp qword ptr [rbp-32], 13
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L22
  .L21:
  cmp qword ptr [rbp-32], 12
  jne .L23
  .L21x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L24
  .L23:
  cmp qword ptr [rbp-32], 11
  jne .L25
  .L23x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L26
  .L25:
  cmp qword ptr [rbp-32], 10
  jne .L27
  .L25x:
  mov rax, 0
  jmp .L28
  .L27:
  cmp qword ptr [rbp-32], 9
  jne .L29
  .L27x:
  mov rax, 1
  jmp .L30
  .L29:
  cmp qword ptr [rbp-32], 8
  jne .L31
  .L29x:
  mov rax, 1
  jmp .L32
  .L31:
  cmp qword ptr [rbp-32], 7
  jne .L33
  .L31x:
  mov rax, 1
  jmp .L34
  .L33:
  cmp qword ptr [rbp-32], 6
  jne .L35
  .L33x:
  mov rax, 1
  jmp .L36
  .L35:
  cmp qword ptr [rbp-32], 5
  jne .L37
  .L35x:
  mov rax, 1
  jmp .L38
  .L37:
  cmp qword ptr [rbp-32], 4
  jne .L39
  .L37x:
  mov rax, 1
  jmp .L40
  .L39:
  cmp qword ptr [rbp-32], 3
  jne .L41
  .L39x:
  mov rax, 1
  jmp .L42
  .L41:
  cmp qword ptr [rbp-32], 2
  jne .L43
  .L41x:
  mov rax, 1
  jmp .L44
  .L43:
  cmp qword ptr [rbp-32], 1
  jne .L45
  .L43x:
  mov rax, 1
  jmp .L46
  .L45:
  cmp qword ptr [rbp-32], 0
  jne .L47
  .L45x:
  mov rax, 1
  jmp .L48
  .L47:
  call rt_trap_impossible
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropEmpty
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L49:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L50
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  test rax, rax
  je .L52
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L49
  .L52:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropEmpty
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-32], 0
  jne .L54
  .L50x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L56:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isFieldSelText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isFieldSelText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L57:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNChars
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNChars:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L58:
  test rbx, rbx
  jg .L59
  .L58x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L60
  .L59:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L61
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L62
  .L61:
  cmp qword ptr [rbp-40], 1
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  sub rbx, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L58
  .L63:
  call rt_trap_impossible
  .L64:
  .L62:
  .L60:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L65:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L66
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call rt_strUnpack
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNChars
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
  .L66:
  mov rax, [rbp-24]
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L68:
  mov rax, 64
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L69
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L71
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L73
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_str_eq
  test rax, rax
  je .L75
  mov rax, 1
  jmp .L76x
  .L75:
  mov rax, [rbp-96]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call rt_str_eq
  .L76:
  test rax, rax
  je .L77
  .L76x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  jmp .L78
  .L77:
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 16
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  .L78:
  jmp .L74
  .L73:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L74:
  jmp .L72
  .L71:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  .L72:
  jmp .L70
  .L69:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, 64
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L80
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L81
  .L80:
  cmp qword ptr [rbp-56], 1
  jne .L82
  .L80x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropEmpty
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  jmp .L83
  .L82:
  call rt_trap_impossible
  .L83:
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L84:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  call rt_str_eq
  test rax, rax
  je .L85
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  jmp .L86
  .L85:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  call rt_str_eq
  test rax, rax
  je .L87
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  jmp .L88
  .L87:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairText]
  call rt_str_eq
  test rax, rax
  je .L89
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L90
  .L89:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  call rt_str_eq
  test rax, rax
  je .L91
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  jmp .L92
  .L91:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  call rt_str_eq
  test rax, rax
  je .L93
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 4
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  jmp .L94
  .L93:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  call rt_str_eq
  test rax, rax
  je .L95
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 5
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  jmp .L96
  .L95:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  call rt_str_eq
  test rax, rax
  je .L97
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 6
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L98
  .L97:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  call rt_str_eq
  test rax, rax
  je .L99
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 7
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  jmp .L100
  .L99:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  call rt_str_eq
  test rax, rax
  je .L101
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 8
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  jmp .L102
  .L101:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  call rt_str_eq
  test rax, rax
  je .L103
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 9
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  jmp .L104
  .L103:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  call rt_str_eq
  test rax, rax
  je .L105
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 10
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  jmp .L106
  .L105:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L107
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L109
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  jmp .L110
  .L109:
  cmp qword ptr [rbp-304], 1
  jne .L111
  .L109x:
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 11
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L110:
  jmp .L108
  .L107:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L113
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L115
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  jmp .L116
  .L115:
  cmp qword ptr [rbp-408], 1
  jne .L117
  .L115x:
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 12
  mov rax, [rbp-456]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  jmp .L118
  .L117:
  call rt_trap_impossible
  .L118:
  .L116:
  jmp .L114
  .L113:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L119
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 13
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  jmp .L120
  .L119:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L121
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 14
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  jmp .L122
  .L121:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L123
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx], 15
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  jmp .L124
  .L123:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L125
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts
  .L125:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  .L126:
  .L124:
  .L122:
  .L120:
  .L114:
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
  .L96:
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L127:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L128
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L130
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L131
  .L130:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L131:
  jmp .L129
  .L128:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L129:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isOverCtorName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isOverCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L132:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L133
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L135
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L136
  .L135:
  mov rax, 0
  .L136:
  jmp .L134
  .L133:
  mov rax, 0
  .L134:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overCtorShort
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overCtorShort:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L137:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L138
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L140
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L141
  .L140:
  lea rax, [rip + .Llit_1]
  .L141:
  jmp .L139
  .L138:
  lea rax, [rip + .Llit_1]
  .L139:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overCtorTargets
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overCtorTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L142:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L143
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L145
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L146
  .L145:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  .L146:
  jmp .L144
  .L143:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L144:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isOverValueName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isOverValueName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L147:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L148
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L150
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L151
  .L150:
  mov rax, 0
  .L151:
  jmp .L149
  .L148:
  mov rax, 0
  .L149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overValueShort
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overValueShort:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L152:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L153
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L155
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L156
  .L155:
  lea rax, [rip + .Llit_1]
  .L156:
  jmp .L154
  .L153:
  lea rax, [rip + .Llit_1]
  .L154:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overValueTargets
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overValueTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L157:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L158
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L160
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L161
  .L160:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  .L161:
  jmp .L159
  .L158:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L159:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L162:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L163
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 15
  jne .L165
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L166
  .L165:
  cmp qword ptr [rbp-64], 14
  jne .L167
  .L165x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  jmp .L168
  .L167:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L168:
  .L166:
  jmp .L164
  .L163:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L169:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L170
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L172
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L173
  .L172:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_20]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L173:
  jmp .L171
  .L170:
  cmp qword ptr [rbp-32], 0
  jne .L174
  .L170x:
  lea rax, [rip + .Llit_1]
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L171:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L176:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 16
  jne .L177
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-40]
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_20]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-48]
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L178
  .L177:
  cmp qword ptr [rbp-32], 15
  jne .L179
  .L177x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L179:
  cmp qword ptr [rbp-32], 14
  jne .L181
  .L179x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L181:
  cmp qword ptr [rbp-32], 13
  jne .L183
  .L181x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L183:
  cmp qword ptr [rbp-32], 12
  jne .L185
  .L183x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov qword ptr [rbp-104], rax
  mov rsi, [rbp-88]
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_20]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  jmp .L186
  .L185:
  cmp qword ptr [rbp-32], 11
  jne .L187
  .L185x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-112]
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_20]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  jmp .L188
  .L187:
  cmp qword ptr [rbp-32], 10
  jne .L189
  .L187x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  jmp .L190
  .L189:
  cmp qword ptr [rbp-32], 9
  jne .L191
  .L189x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  jmp .L192
  .L191:
  cmp qword ptr [rbp-32], 8
  jne .L193
  .L191x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  jmp .L194
  .L193:
  cmp qword ptr [rbp-32], 7
  jne .L195
  .L193x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  jmp .L196
  .L195:
  cmp qword ptr [rbp-32], 6
  jne .L197
  .L195x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  jmp .L198
  .L197:
  cmp qword ptr [rbp-32], 5
  jne .L199
  .L197x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  jmp .L200
  .L199:
  cmp qword ptr [rbp-32], 4
  jne .L201
  .L199x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  jmp .L202
  .L201:
  cmp qword ptr [rbp-32], 3
  jne .L203
  .L201x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  jmp .L204
  .L203:
  cmp qword ptr [rbp-32], 2
  jne .L205
  .L203x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairText]
  jmp .L206
  .L205:
  cmp qword ptr [rbp-32], 1
  jne .L207
  .L205x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  jmp .L208
  .L207:
  cmp qword ptr [rbp-32], 0
  jne .L209
  .L207x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L208:
  .L206:
  .L204:
  .L202:
  .L200:
  .L198:
  .L196:
  .L194:
  .L192:
  .L190:
  .L188:
  .L186:
  .L184:
  .L182:
  .L180:
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  lea rax, [rip + .Llit_21]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  lea rax, [rip + .Llit_22]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  lea rax, [rip + .Llit_23]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  lea rax, [rip + .Llit_24]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  lea rax, [rip + .Llit_25]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L211:
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordArgBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordArgBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L212:
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L213:
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  lea rax, [rip + .Llit_29]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dictBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dictBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L214:
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_etaBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_etaBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L215:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_teleProbeBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_teleProbeBinderName:
  lea rax, [rip + .Llit_32]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L216:
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.section .note.GNU-stack,"",@progbits
