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
  .quad 16
  .ascii "@vuna@macro@ref@"
.Llit_19:
  .quad 14
  .ascii "@vuna@do@bind@"
.Llit_20:
  .quad 16
  .ascii "@vuna@do@ignore@"
.Llit_21:
  .quad 13
  .ascii "@vuna@select@"
.Llit_22:
  .quad 1
  .ascii "@"
.Llit_23:
  .quad 12
  .ascii "@vuna@do@pat"
.Llit_24:
  .quad 14
  .ascii "@vuna@handle@o"
.Llit_25:
  .quad 15
  .ascii "@vuna@handle@ix"
.Llit_26:
  .quad 16
  .ascii "@vuna@handle@sig"
.Llit_27:
  .quad 16
  .ascii "@vuna@handle@ret"
.Llit_28:
  .quad 17
  .ascii "@vuna@record@proj"
.Llit_29:
  .quad 16
  .ascii "@vuna@record@arg"
.Llit_30:
  .quad 15
  .ascii "@vuna@record@hf"
.Llit_31:
  .quad 1
  .ascii "#"
.Llit_32:
  .quad 8
  .ascii "#section"
.Llit_33:
  .quad 5
  .ascii "macro"
.Llit_34:
  .quad 1
  .ascii "|"
.Llit_35:
  .quad 5
  .ascii "#dict"
.Llit_36:
  .quad 4
  .ascii "#eta"
.Llit_37:
  .quad 5
  .ascii "#tele"
.Llit_38:
  .quad 3
  .ascii "#ov"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isHoleName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isHoleName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1
  mov rax, 1
  jmp .L2
  .L1:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rax, 2
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L3
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L5
  cmp r11, r10
  jge .L5
  movzx rax, byte ptr [rax+r11+8]
  jmp .L6
  .L5:
  mov rax, -1
  .L6:
  mov qword ptr [rbp-56], rax
  mov rax, 63
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L3:
  mov rax, 0
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNameOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_holeNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rax, 2
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L8
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L10
  cmp r11, r10
  jge .L10
  movzx rax, byte ptr [rax+r11+8]
  jmp .L11
  .L10:
  mov rax, -1
  .L11:
  mov qword ptr [rbp-40], rax
  mov rax, 63
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  jmp .L9
  .L8:
  mov rax, 0
  .L9:
  test rax, rax
  je .L12
  .L9x:
  mov rax, [rbp-16]
  jmp .L13
  .L12:
  lea rax, [rip + .Llit_1]
  .L13:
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
  .L14:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix:
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  lea rax, [rip + .Llit_20]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  lea rax, [rip + .Llit_21]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 17
  jne .L16
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L17
  .L16:
  cmp rbx, 16
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L19
  .L18:
  cmp rbx, 15
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L21
  .L20:
  cmp rbx, 14
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L23
  .L22:
  cmp rbx, 13
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L25
  .L24:
  cmp rbx, 12
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L27
  .L26:
  cmp rbx, 11
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L29
  .L28:
  cmp rbx, 10
  jne .L30
  .L28x:
  mov rax, 0
  jmp .L31
  .L30:
  cmp rbx, 9
  jne .L32
  .L30x:
  mov rax, 1
  jmp .L33
  .L32:
  cmp rbx, 8
  jne .L34
  .L32x:
  mov rax, 1
  jmp .L35
  .L34:
  cmp rbx, 7
  jne .L36
  .L34x:
  mov rax, 1
  jmp .L37
  .L36:
  cmp rbx, 6
  jne .L38
  .L36x:
  mov rax, 1
  jmp .L39
  .L38:
  cmp rbx, 5
  jne .L40
  .L38x:
  mov rax, 1
  jmp .L41
  .L40:
  cmp rbx, 4
  jne .L42
  .L40x:
  mov rax, 1
  jmp .L43
  .L42:
  cmp rbx, 3
  jne .L44
  .L42x:
  mov rax, 1
  jmp .L45
  .L44:
  cmp rbx, 2
  jne .L46
  .L44x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L47
  .L46:
  cmp rbx, 1
  jne .L48
  .L46x:
  mov rax, 1
  jmp .L49
  .L48:
  test rbx, rbx
  jne .L50
  .L48x:
  mov rax, 1
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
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
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L53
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
  je .L55
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L52
  .L55:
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
  .L56:
  jmp .L54
  .L53:
  cmp qword ptr [rbp-32], 0
  jne .L57
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L58
  .L57:
  call rt_trap_impossible
  .L58:
  .L54:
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
  .L59:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L60:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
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
  .L61:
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
  .L62:
  test rbx, rbx
  jg .L63
  .L62x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L64
  .L63:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L65
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L66
  .L65:
  cmp qword ptr [rbp-40], 1
  jne .L67
  .L65x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  sub rbx, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L62
  .L67:
  call rt_trap_impossible
  .L68:
  .L66:
  .L64:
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
  .L69:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L70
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
  .L70:
  mov rax, [rbp-24]
  .L71:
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
  .L72:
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
  jne .L73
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
  jne .L75
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L77
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L79
  mov rax, 1
  jmp .L80x
  .L79:
  mov rax, [rbp-96]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  .L80:
  test rax, rax
  je .L81
  .L80x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L82
  .L81:
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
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
  .L82:
  jmp .L78
  .L77:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L78:
  jmp .L76
  .L75:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L76:
  jmp .L74
  .L73:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L74:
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
  .L83:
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
  jne .L84
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L85
  .L84:
  cmp qword ptr [rbp-56], 1
  jne .L86
  .L84x:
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
  jmp .L87
  .L86:
  call rt_trap_impossible
  .L87:
  .L85:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify:
  push rbp
  mov rbp, rsp
  sub rsp, 752
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  call rt_str_eq
  test rax, rax
  je .L89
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
  jmp .L90
  .L89:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  call rt_str_eq
  test rax, rax
  je .L91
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
  jmp .L92
  .L91:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  call rt_str_eq
  test rax, rax
  je .L93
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
  jmp .L94
  .L93:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText]
  call rt_str_eq
  test rax, rax
  je .L95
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
  jmp .L96
  .L95:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L97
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
  jne .L99
  mov rax, -1
  jmp .L100
  .L99:
  cmp qword ptr [rbp-152], 1
  jne .L101
  .L99x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  jmp .L102
  .L101:
  call rt_trap_impossible
  .L102:
  .L100:
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_TupleArity_x46_tupleArityOfInt
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L103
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
  jmp .L104
  .L103:
  cmp qword ptr [rbp-184], 0
  jne .L105
  .L103x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L106
  .L105:
  call rt_trap_impossible
  .L106:
  .L104:
  jmp .L98
  .L97:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  call rt_str_eq
  test rax, rax
  je .L107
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
  jmp .L108
  .L107:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  call rt_str_eq
  test rax, rax
  je .L109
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
  jmp .L110
  .L109:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  call rt_str_eq
  test rax, rax
  je .L111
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
  jmp .L112
  .L111:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  call rt_str_eq
  test rax, rax
  je .L113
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
  jmp .L114
  .L113:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  call rt_str_eq
  test rax, rax
  je .L115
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
  jmp .L116
  .L115:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  call rt_str_eq
  test rax, rax
  je .L117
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
  jmp .L118
  .L117:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  call rt_str_eq
  test rax, rax
  je .L119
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
  jmp .L120
  .L119:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L121
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L123
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L124
  .L123:
  cmp qword ptr [rbp-424], 1
  jne .L125
  .L123x:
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
  jmp .L126
  .L125:
  call rt_trap_impossible
  .L126:
  .L124:
  jmp .L122
  .L121:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L127
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 0
  jne .L129
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L130
  .L129:
  cmp qword ptr [rbp-528], 1
  jne .L131
  .L129x:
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
  jmp .L132
  .L131:
  call rt_trap_impossible
  .L132:
  .L130:
  jmp .L128
  .L127:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L133
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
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
  jmp .L134
  .L133:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L135
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  jmp .L136
  .L135:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L137
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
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
  jmp .L138
  .L137:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L139
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L140
  .L139:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L141
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts
  .L141:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L128:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L108:
  .L98:
  .L96:
  .L94:
  .L92:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L143:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L144
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  .L144:
  lea rax, [rip + .Llit_1]
  .L145:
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
  .L146:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L147
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L149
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
  jmp .L150
  .L149:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L150:
  jmp .L148
  .L147:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L148:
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
  .L151:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L152
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L154
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L155
  .L154:
  mov rax, 0
  .L155:
  jmp .L153
  .L152:
  mov rax, 0
  .L153:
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
  .L156:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L157
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L159
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L160
  .L159:
  lea rax, [rip + .Llit_1]
  .L160:
  jmp .L158
  .L157:
  lea rax, [rip + .Llit_1]
  .L158:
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
  .L161:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L162
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L164
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L165
  .L164:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L165:
  jmp .L163
  .L162:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L163:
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
  .L166:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L167
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L169
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L170
  .L169:
  mov rax, 0
  .L170:
  jmp .L168
  .L167:
  mov rax, 0
  .L168:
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
  .L171:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L172
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L174
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L175
  .L174:
  lea rax, [rip + .Llit_1]
  .L175:
  jmp .L173
  .L172:
  lea rax, [rip + .Llit_1]
  .L173:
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
  .L176:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L177
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L179
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L180
  .L179:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L180:
  jmp .L178
  .L177:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L178:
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
  .L181:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L182
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 16
  jne .L184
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
  jmp .L185
  .L184:
  cmp qword ptr [rbp-64], 15
  jne .L186
  .L184x:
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
  jmp .L187
  .L186:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L187:
  .L185:
  jmp .L183
  .L182:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L183:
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
  .L188:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L189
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
  jne .L191
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L192
  .L191:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_22]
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
  .L192:
  jmp .L190
  .L189:
  cmp qword ptr [rbp-32], 0
  jne .L193
  .L189x:
  lea rax, [rip + .Llit_1]
  jmp .L194
  .L193:
  call rt_trap_impossible
  .L194:
  .L190:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L195:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 17
  jne .L196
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
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L197
  .L196:
  cmp rbx, 16
  jne .L198
  .L196x:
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
  .L198:
  cmp rbx, 15
  jne .L200
  .L198x:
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
  .L200:
  cmp rbx, 14
  jne .L202
  .L200x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L202:
  cmp rbx, 13
  jne .L204
  .L202x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L204:
  cmp rbx, 12
  jne .L206
  .L204x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-96]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  jmp .L207
  .L206:
  cmp rbx, 11
  jne .L208
  .L206x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-120]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  jmp .L209
  .L208:
  cmp rbx, 10
  jne .L210
  .L208x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  jmp .L211
  .L210:
  cmp rbx, 9
  jne .L212
  .L210x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  jmp .L213
  .L212:
  cmp rbx, 8
  jne .L214
  .L212x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  jmp .L215
  .L214:
  cmp rbx, 7
  jne .L216
  .L214x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  jmp .L217
  .L216:
  cmp rbx, 6
  jne .L218
  .L216x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  jmp .L219
  .L218:
  cmp rbx, 5
  jne .L220
  .L218x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  jmp .L221
  .L220:
  cmp rbx, 4
  jne .L222
  .L220x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  jmp .L223
  .L222:
  cmp rbx, 3
  jne .L224
  .L222x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  jmp .L225
  .L224:
  cmp rbx, 2
  jne .L226
  .L224x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov r12, [rdx]
  cmp r12, 6
  jne .L228
  mov rax, 8
  jmp .L229
  .L228:
  cmp r12, 5
  jne .L230
  .L228x:
  mov rax, 7
  jmp .L231
  .L230:
  cmp r12, 4
  jne .L232
  .L230x:
  mov rax, 6
  jmp .L233
  .L232:
  cmp r12, 3
  jne .L234
  .L232x:
  mov rax, 5
  jmp .L235
  .L234:
  cmp r12, 2
  jne .L236
  .L234x:
  mov rax, 4
  jmp .L237
  .L236:
  cmp r12, 1
  jne .L238
  .L236x:
  mov rax, 3
  jmp .L239
  .L238:
  test r12, r12
  jne .L240
  .L238x:
  mov rax, 2
  jmp .L241
  .L240:
  call rt_trap_impossible
  .L241:
  .L239:
  .L237:
  .L235:
  .L233:
  .L231:
  .L229:
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L226:
  cmp rbx, 1
  jne .L242
  .L226x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  jmp .L243
  .L242:
  test rbx, rbx
  jne .L244
  .L242x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L243:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L203:
  .L201:
  .L199:
  .L197:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  lea rax, [rip + .Llit_23]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  lea rax, [rip + .Llit_24]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  lea rax, [rip + .Llit_25]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  lea rax, [rip + .Llit_26]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  lea rax, [rip + .Llit_27]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L246:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordArgBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordArgBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L247:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L248:
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix:
  lea rax, [rip + .Llit_31]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isSynthName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isSynthName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L249:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  lea rax, [rip + .Llit_32]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L250:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_33]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 16
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_34]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_34]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_String_x46_substring
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dictBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dictBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L251:
  lea rax, [rip + .Llit_35]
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
  .L252:
  lea rax, [rip + .Llit_36]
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
  lea rax, [rip + .Llit_37]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L253:
  lea rax, [rip + .Llit_38]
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
