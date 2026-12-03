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
  .quad 12
  .ascii "@vuna@tuple@"
.Llit_6:
  .quad 16
  .ascii "@vuna@tuple@pair"
.Llit_7:
  .quad 16
  .ascii "@vuna@tuple@unit"
.Llit_8:
  .quad 13
  .ascii "@vuna@ascribe"
.Llit_9:
  .quad 13
  .ascii "@vuna@perform"
.Llit_10:
  .quad 12
  .ascii "@vuna@handle"
.Llit_11:
  .quad 18
  .ascii "@vuna@handle@noret"
.Llit_12:
  .quad 12
  .ascii "@vuna@row@at"
.Llit_13:
  .quad 12
  .ascii "@vuna@app@at"
.Llit_14:
  .quad 14
  .ascii "@vuna@inst@arg"
.Llit_15:
  .quad 11
  .ascii "@vuna@ctor@"
.Llit_16:
  .quad 12
  .ascii "@vuna@value@"
.Llit_17:
  .quad 12
  .ascii "@vuna@macro@"
.Llit_18:
  .quad 14
  .ascii "@vuna@do@bind@"
.Llit_19:
  .quad 16
  .ascii "@vuna@do@ignore@"
.Llit_20:
  .quad 13
  .ascii "@vuna@select@"
.Llit_21:
  .quad 1
  .ascii "@"
.Llit_22:
  .quad 12
  .ascii "@vuna@do@pat"
.Llit_23:
  .quad 14
  .ascii "@vuna@handle@o"
.Llit_24:
  .quad 15
  .ascii "@vuna@handle@ix"
.Llit_25:
  .quad 16
  .ascii "@vuna@handle@sig"
.Llit_26:
  .quad 16
  .ascii "@vuna@handle@ret"
.Llit_27:
  .quad 17
  .ascii "@vuna@record@proj"
.Llit_28:
  .quad 16
  .ascii "@vuna@record@arg"
.Llit_29:
  .quad 15
  .ascii "@vuna@record@hf"
.Llit_30:
  .quad 8
  .ascii "#section"
.Llit_31:
  .quad 5
  .ascii "#dict"
.Llit_32:
  .quad 4
  .ascii "#eta"
.Llit_33:
  .quad 5
  .ascii "#tele"
.Llit_34:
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
  mov rsi, rax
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText:
  lea rax, [rip + .Llit_8]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText:
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText:
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText:
  lea rax, [rip + .Llit_13]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText:
  lea rax, [rip + .Llit_14]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix:
  lea rax, [rip + .Llit_15]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix:
  lea rax, [rip + .Llit_16]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix:
  lea rax, [rip + .Llit_17]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  lea rax, [rip + .Llit_20]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface:
  push rbx
  sub rsp, 8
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
  mov rbx, rax
  cmp rbx, 16
  jne .L15
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L16
  .L15:
  cmp rbx, 15
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L18
  .L17:
  cmp rbx, 14
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L20
  .L19:
  cmp rbx, 13
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L22
  .L21:
  cmp rbx, 12
  jne .L23
  .L21x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L24
  .L23:
  cmp rbx, 11
  jne .L25
  .L23x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L26
  .L25:
  cmp rbx, 10
  jne .L27
  .L25x:
  mov rax, 0
  jmp .L28
  .L27:
  cmp rbx, 9
  jne .L29
  .L27x:
  mov rax, 1
  jmp .L30
  .L29:
  cmp rbx, 8
  jne .L31
  .L29x:
  mov rax, 1
  jmp .L32
  .L31:
  cmp rbx, 7
  jne .L33
  .L31x:
  mov rax, 1
  jmp .L34
  .L33:
  cmp rbx, 6
  jne .L35
  .L33x:
  mov rax, 1
  jmp .L36
  .L35:
  cmp rbx, 5
  jne .L37
  .L35x:
  mov rax, 1
  jmp .L38
  .L37:
  cmp rbx, 4
  jne .L39
  .L37x:
  mov rax, 1
  jmp .L40
  .L39:
  cmp rbx, 3
  jne .L41
  .L39x:
  mov rax, 1
  jmp .L42
  .L41:
  cmp rbx, 2
  jne .L43
  .L41x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L44
  .L43:
  cmp rbx, 1
  jne .L45
  .L43x:
  mov rax, 1
  jmp .L46
  .L45:
  test rbx, rbx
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
  add rsp, 8
  pop rbx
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
  mov rsi, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-32], 0
  jne .L54
  .L50x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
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
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNChars
  mov qword ptr [rbp-48], rax
  mov rdi, rax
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
  mov rsi, rax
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
  mov rsi, rax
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
  mov rsi, rax
  call rt_str_eq
  .L76:
  test rax, rax
  je .L77
  .L76x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L78
  .L77:
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L78:
  jmp .L74
  .L73:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L74:
  jmp .L72
  .L71:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L72:
  jmp .L70
  .L69:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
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
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L80
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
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
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  sub rsp, 720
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L86
  .L85:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  call rt_str_eq
  test rax, rax
  je .L87
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L88
  .L87:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  call rt_str_eq
  test rax, rax
  je .L89
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L90
  .L89:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText]
  call rt_str_eq
  test rax, rax
  je .L91
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L92
  .L91:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L93
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_String_x46_parseInt
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L95
  mov rax, -1
  jmp .L96
  .L95:
  cmp qword ptr [rbp-152], 1
  jne .L97
  .L95x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  jmp .L98
  .L97:
  call rt_trap_impossible
  .L98:
  .L96:
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Tuple_x46_tupleArityOfInt
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L99
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L100
  .L99:
  cmp qword ptr [rbp-184], 0
  jne .L101
  .L99x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L102
  .L101:
  call rt_trap_impossible
  .L102:
  .L100:
  jmp .L94
  .L93:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  call rt_str_eq
  test rax, rax
  je .L103
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L104
  .L103:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  call rt_str_eq
  test rax, rax
  je .L105
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L106
  .L105:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  call rt_str_eq
  test rax, rax
  je .L107
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L108
  .L107:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  call rt_str_eq
  test rax, rax
  je .L109
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L110
  .L109:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  call rt_str_eq
  test rax, rax
  je .L111
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L112
  .L111:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  call rt_str_eq
  test rax, rax
  je .L113
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L114
  .L113:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  call rt_str_eq
  test rax, rax
  je .L115
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L116
  .L115:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L117
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L119
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L120
  .L119:
  cmp qword ptr [rbp-424], 1
  jne .L121
  .L119x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L122
  .L121:
  call rt_trap_impossible
  .L122:
  .L120:
  jmp .L118
  .L117:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L123
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 0
  jne .L125
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L126
  .L125:
  cmp qword ptr [rbp-528], 1
  jne .L127
  .L125x:
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-576]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L128
  .L127:
  call rt_trap_impossible
  .L128:
  .L126:
  jmp .L124
  .L123:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L129
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L130
  .L129:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L131
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L132
  .L131:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L133
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L134
  .L133:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L135
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts
  .L135:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L136:
  .L134:
  .L132:
  .L130:
  .L124:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L108:
  .L106:
  .L104:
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
  cmp qword ptr [rbp-64], 13
  jne .L140
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L141
  .L140:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L141:
  jmp .L139
  .L138:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L139:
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
  mov rax, 1
  jmp .L146
  .L145:
  mov rax, 0
  .L146:
  jmp .L144
  .L143:
  mov rax, 0
  .L144:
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
  cmp qword ptr [rbp-64], 11
  jne .L150
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L151
  .L150:
  lea rax, [rip + .Llit_1]
  .L151:
  jmp .L149
  .L148:
  lea rax, [rip + .Llit_1]
  .L149:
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
  cmp qword ptr [rbp-64], 11
  jne .L155
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L156
  .L155:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L156:
  jmp .L154
  .L153:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L154:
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
  mov rax, 1
  jmp .L161
  .L160:
  mov rax, 0
  .L161:
  jmp .L159
  .L158:
  mov rax, 0
  .L159:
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
  cmp qword ptr [rbp-64], 12
  jne .L165
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L166
  .L165:
  lea rax, [rip + .Llit_1]
  .L166:
  jmp .L164
  .L163:
  lea rax, [rip + .Llit_1]
  .L164:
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
  .L167:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L168
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L170
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L171
  .L170:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L171:
  jmp .L169
  .L168:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L169:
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
  .L172:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L173
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 15
  jne .L175
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L176
  .L175:
  cmp qword ptr [rbp-64], 14
  jne .L177
  .L175x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L178
  .L177:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L178:
  .L176:
  jmp .L174
  .L173:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L174:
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
  .L179:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L180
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
  jne .L182
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L183
  .L182:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_21]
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
  .L183:
  jmp .L181
  .L180:
  cmp qword ptr [rbp-32], 0
  jne .L184
  .L180x:
  lea rax, [rip + .Llit_1]
  jmp .L185
  .L184:
  call rt_trap_impossible
  .L185:
  .L181:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L186:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 16
  jne .L187
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L188
  .L187:
  cmp rbx, 15
  jne .L189
  .L187x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L189:
  cmp rbx, 14
  jne .L191
  .L189x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L191:
  cmp rbx, 13
  jne .L193
  .L191x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L193:
  cmp rbx, 12
  jne .L195
  .L193x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov qword ptr [rbp-104], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_21]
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
  jmp .L196
  .L195:
  cmp rbx, 11
  jne .L197
  .L195x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-112]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_21]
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
  jmp .L198
  .L197:
  cmp rbx, 10
  jne .L199
  .L197x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  jmp .L200
  .L199:
  cmp rbx, 9
  jne .L201
  .L199x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  jmp .L202
  .L201:
  cmp rbx, 8
  jne .L203
  .L201x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  jmp .L204
  .L203:
  cmp rbx, 7
  jne .L205
  .L203x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  jmp .L206
  .L205:
  cmp rbx, 6
  jne .L207
  .L205x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  jmp .L208
  .L207:
  cmp rbx, 5
  jne .L209
  .L207x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  jmp .L210
  .L209:
  cmp rbx, 4
  jne .L211
  .L209x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  jmp .L212
  .L211:
  cmp rbx, 3
  jne .L213
  .L211x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  jmp .L214
  .L213:
  cmp rbx, 2
  jne .L215
  .L213x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov r12, [rdx]
  cmp r12, 6
  jne .L217
  mov rax, 8
  jmp .L218
  .L217:
  cmp r12, 5
  jne .L219
  .L217x:
  mov rax, 7
  jmp .L220
  .L219:
  cmp r12, 4
  jne .L221
  .L219x:
  mov rax, 6
  jmp .L222
  .L221:
  cmp r12, 3
  jne .L223
  .L221x:
  mov rax, 5
  jmp .L224
  .L223:
  cmp r12, 2
  jne .L225
  .L223x:
  mov rax, 4
  jmp .L226
  .L225:
  cmp r12, 1
  jne .L227
  .L225x:
  mov rax, 3
  jmp .L228
  .L227:
  test r12, r12
  jne .L229
  .L227x:
  mov rax, 2
  jmp .L230
  .L229:
  call rt_trap_impossible
  .L230:
  .L228:
  .L226:
  .L224:
  .L222:
  .L220:
  .L218:
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L215:
  cmp rbx, 1
  jne .L231
  .L215x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  jmp .L232
  .L231:
  test rbx, rbx
  jne .L233
  .L231x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  jmp .L234
  .L233:
  call rt_trap_impossible
  .L234:
  .L232:
  .L216:
  .L214:
  .L212:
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
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  lea rax, [rip + .Llit_22]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  lea rax, [rip + .Llit_23]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  lea rax, [rip + .Llit_24]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  lea rax, [rip + .Llit_25]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  lea rax, [rip + .Llit_26]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L235:
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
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
  .L236:
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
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
  .L237:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  lea rax, [rip + .Llit_30]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dictBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dictBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L238:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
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
  .L239:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_teleProbeBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_teleProbeBinderName:
  lea rax, [rip + .Llit_33]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L240:
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.section .note.GNU-stack,"",@progbits
