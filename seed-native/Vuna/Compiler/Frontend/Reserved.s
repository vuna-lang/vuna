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
  .quad 14
  .ascii "@vuna@localSig"
.Llit_10:
  .quad 13
  .ascii "@vuna@perform"
.Llit_11:
  .quad 12
  .ascii "@vuna@handle"
.Llit_12:
  .quad 18
  .ascii "@vuna@handle@noret"
.Llit_13:
  .quad 12
  .ascii "@vuna@row@at"
.Llit_14:
  .quad 12
  .ascii "@vuna@app@at"
.Llit_15:
  .quad 14
  .ascii "@vuna@inst@arg"
.Llit_16:
  .quad 11
  .ascii "@vuna@ctor@"
.Llit_17:
  .quad 12
  .ascii "@vuna@value@"
.Llit_18:
  .quad 12
  .ascii "@vuna@macro@"
.Llit_19:
  .quad 16
  .ascii "@vuna@macro@ref@"
.Llit_20:
  .quad 14
  .ascii "@vuna@do@bind@"
.Llit_21:
  .quad 16
  .ascii "@vuna@do@ignore@"
.Llit_22:
  .quad 13
  .ascii "@vuna@select@"
.Llit_23:
  .quad 1
  .ascii "@"
.Llit_24:
  .quad 12
  .ascii "@vuna@do@pat"
.Llit_25:
  .quad 14
  .ascii "@vuna@handle@o"
.Llit_26:
  .quad 15
  .ascii "@vuna@handle@ix"
.Llit_27:
  .quad 16
  .ascii "@vuna@handle@sig"
.Llit_28:
  .quad 16
  .ascii "@vuna@handle@ret"
.Llit_29:
  .quad 17
  .ascii "@vuna@record@proj"
.Llit_30:
  .quad 16
  .ascii "@vuna@record@arg"
.Llit_31:
  .quad 15
  .ascii "@vuna@record@hf"
.Llit_32:
  .quad 1
  .ascii "#"
.Llit_33:
  .quad 8
  .ascii "#section"
.Llit_34:
  .quad 5
  .ascii "macro"
.Llit_35:
  .quad 1
  .ascii "|"
.Llit_36:
  .quad 5
  .ascii "#dict"
.Llit_37:
  .quad 4
  .ascii "#eta"
.Llit_38:
  .quad 5
  .ascii "#tele"
.Llit_39:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsLocalSigText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsLocalSigText:
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText:
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText:
  lea rax, [rip + .Llit_13]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText:
  lea rax, [rip + .Llit_14]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText:
  lea rax, [rip + .Llit_15]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix:
  lea rax, [rip + .Llit_16]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix:
  lea rax, [rip + .Llit_17]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix:
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  lea rax, [rip + .Llit_20]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  lea rax, [rip + .Llit_21]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  lea rax, [rip + .Llit_22]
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
  cmp rbx, 18
  jne .L16
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L17
  .L16:
  cmp rbx, 17
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L19
  .L18:
  cmp rbx, 16
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L21
  .L20:
  cmp rbx, 15
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L23
  .L22:
  cmp rbx, 14
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L25
  .L24:
  cmp rbx, 13
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L27
  .L26:
  cmp rbx, 12
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L29
  .L28:
  cmp rbx, 11
  jne .L30
  .L28x:
  mov rax, 0
  jmp .L31
  .L30:
  cmp rbx, 10
  jne .L32
  .L30x:
  mov rax, 1
  jmp .L33
  .L32:
  cmp rbx, 9
  jne .L34
  .L32x:
  mov rax, 1
  jmp .L35
  .L34:
  cmp rbx, 8
  jne .L36
  .L34x:
  mov rax, 1
  jmp .L37
  .L36:
  cmp rbx, 7
  jne .L38
  .L36x:
  mov rax, 1
  jmp .L39
  .L38:
  cmp rbx, 6
  jne .L40
  .L38x:
  mov rax, 1
  jmp .L41
  .L40:
  cmp rbx, 5
  jne .L42
  .L40x:
  mov rax, 0
  jmp .L43
  .L42:
  cmp rbx, 4
  jne .L44
  .L42x:
  mov rax, 1
  jmp .L45
  .L44:
  cmp rbx, 3
  jne .L46
  .L44x:
  mov rax, 1
  jmp .L47
  .L46:
  cmp rbx, 2
  jne .L48
  .L46x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L49
  .L48:
  cmp rbx, 1
  jne .L50
  .L48x:
  mov rax, 1
  jmp .L51
  .L50:
  test rbx, rbx
  jne .L52
  .L50x:
  mov rax, 1
  jmp .L53
  .L52:
  call rt_trap_impossible
  .L53:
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
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L54:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L55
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
  je .L57
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L54
  .L57:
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
  .L58:
  jmp .L56
  .L55:
  cmp qword ptr [rbp-32], 0
  jne .L59
  .L55x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  call rt_trap_impossible
  .L60:
  .L56:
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
  .L61:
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
  .L62:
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
  .L63:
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
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L64:
  test rbx, rbx
  jg .L65
  .L64x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L66
  .L65:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L67
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  cmp qword ptr [rbp-40], 1
  jne .L69
  .L67x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L64
  .L69:
  call rt_trap_impossible
  .L70:
  .L68:
  .L66:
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
  .L71:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L72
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
  .L72:
  mov rax, [rbp-24]
  .L73:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L74:
  mov rax, 64
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L75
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
  jne .L77
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L79
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L81
  mov rax, 1
  jmp .L82x
  .L81:
  mov rax, [rbp-96]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  .L82:
  test rax, rax
  je .L83
  .L82x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L84
  .L83:
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L84:
  jmp .L80
  .L79:
  lea rax, [rip + rt_zero_ctor]
  .L80:
  jmp .L78
  .L77:
  lea rax, [rip + rt_zero_ctor]
  .L78:
  jmp .L76
  .L75:
  lea rax, [rip + rt_zero_ctor]
  .L76:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L85:
  mov rax, 64
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L86
  lea rax, [rip + rt_zero_ctor]
  jmp .L87
  .L86:
  cmp qword ptr [rbp-56], 1
  jne .L88
  .L86x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropEmpty
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L87:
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
  .L90:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  call rt_str_eq
  test rax, rax
  je .L91
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L92
  .L91:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  call rt_str_eq
  test rax, rax
  je .L93
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L94
  .L93:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  call rt_str_eq
  test rax, rax
  je .L95
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L96
  .L95:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText]
  call rt_str_eq
  test rax, rax
  je .L97
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L98
  .L97:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L99
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_String_x46_parseInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L101
  mov rax, -1
  jmp .L102
  .L101:
  cmp qword ptr [rbp-136], 1
  jne .L103
  .L101x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L104
  .L103:
  call rt_trap_impossible
  .L104:
  .L102:
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_TupleArity_x46_tupleArityOfInt
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L105
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L106
  .L105:
  cmp qword ptr [rbp-168], 0
  jne .L107
  .L105x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L106:
  jmp .L100
  .L99:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  call rt_str_eq
  test rax, rax
  je .L109
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L110
  .L109:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsLocalSigText]
  call rt_str_eq
  test rax, rax
  je .L111
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L112
  .L111:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  call rt_str_eq
  test rax, rax
  je .L113
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  jmp .L114
  .L113:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  call rt_str_eq
  test rax, rax
  je .L115
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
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
  jmp .L116
  .L115:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  call rt_str_eq
  test rax, rax
  je .L117
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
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
  jmp .L118
  .L117:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  call rt_str_eq
  test rax, rax
  je .L119
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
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
  jmp .L120
  .L119:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  call rt_str_eq
  test rax, rax
  je .L121
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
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
  jmp .L122
  .L121:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  call rt_str_eq
  test rax, rax
  je .L123
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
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
  jmp .L124
  .L123:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L125
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L127
  lea rax, [rip + rt_zero_ctor]
  jmp .L128
  .L127:
  cmp qword ptr [rbp-424], 1
  jne .L129
  .L127x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L130
  .L129:
  call rt_trap_impossible
  .L130:
  .L128:
  jmp .L126
  .L125:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L131
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 0
  jne .L133
  lea rax, [rip + rt_zero_ctor]
  jmp .L134
  .L133:
  cmp qword ptr [rbp-520], 1
  jne .L135
  .L133x:
  mov rdx, [rbp-512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L136
  .L135:
  call rt_trap_impossible
  .L136:
  .L134:
  jmp .L132
  .L131:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L137
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L138
  .L137:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L139
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L140
  .L139:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L141
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L142
  .L141:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L143
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L144
  .L143:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L145
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_fieldSelParts
  .L145:
  lea rax, [rip + rt_zero_ctor]
  .L146:
  .L144:
  .L142:
  .L140:
  .L138:
  .L132:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L100:
  .L98:
  .L96:
  .L94:
  .L92:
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
  .L147:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L148
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  .L148:
  lea rax, [rip + .Llit_1]
  .L149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L150:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L151
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 14
  jne .L153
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
  jmp .L154
  .L153:
  lea rax, [rip + rt_zero_ctor]
  .L154:
  jmp .L152
  .L151:
  lea rax, [rip + rt_zero_ctor]
  .L152:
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
  .L155:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L156
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L158
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L159
  .L158:
  mov rax, 0
  .L159:
  jmp .L157
  .L156:
  mov rax, 0
  .L157:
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
  .L160:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L161
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L163
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L164
  .L163:
  lea rax, [rip + .Llit_1]
  .L164:
  jmp .L162
  .L161:
  lea rax, [rip + .Llit_1]
  .L162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overCtorTargets
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overCtorTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L165:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L166
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 12
  jne .L168
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L169
  .L168:
  lea rax, [rip + rt_zero_ctor]
  .L169:
  jmp .L167
  .L166:
  lea rax, [rip + rt_zero_ctor]
  .L167:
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
  .L170:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L171
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L173
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L174
  .L173:
  mov rax, 0
  .L174:
  jmp .L172
  .L171:
  mov rax, 0
  .L172:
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
  .L175:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L176
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L178
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L179
  .L178:
  lea rax, [rip + .Llit_1]
  .L179:
  jmp .L177
  .L176:
  lea rax, [rip + .Llit_1]
  .L177:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overValueTargets
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_overValueTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L180:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L181
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L183
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  jmp .L184
  .L183:
  lea rax, [rip + rt_zero_ctor]
  .L184:
  jmp .L182
  .L181:
  lea rax, [rip + rt_zero_ctor]
  .L182:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L185:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L186
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 17
  jne .L188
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
  jmp .L189
  .L188:
  cmp qword ptr [rbp-64], 16
  jne .L190
  .L188x:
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
  jmp .L191
  .L190:
  lea rax, [rip + rt_zero_ctor]
  .L191:
  .L189:
  jmp .L187
  .L186:
  lea rax, [rip + rt_zero_ctor]
  .L187:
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
  .L192:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L193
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
  jne .L195
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L196
  .L195:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_23]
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
  .L196:
  jmp .L194
  .L193:
  cmp qword ptr [rbp-32], 0
  jne .L197
  .L193x:
  lea rax, [rip + .Llit_1]
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L194:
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
  .L199:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L200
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
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L201
  .L200:
  cmp rbx, 17
  jne .L202
  .L200x:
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
  .L202:
  cmp rbx, 16
  jne .L204
  .L202x:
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
  .L204:
  cmp rbx, 15
  jne .L206
  .L204x:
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
  .L206:
  cmp rbx, 14
  jne .L208
  .L206x:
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
  .L208:
  cmp rbx, 13
  jne .L210
  .L208x:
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
  lea rax, [rip + .Llit_23]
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
  jmp .L211
  .L210:
  cmp rbx, 12
  jne .L212
  .L210x:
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
  lea rax, [rip + .Llit_23]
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
  jmp .L213
  .L212:
  cmp rbx, 11
  jne .L214
  .L212x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  jmp .L215
  .L214:
  cmp rbx, 10
  jne .L216
  .L214x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  jmp .L217
  .L216:
  cmp rbx, 9
  jne .L218
  .L216x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  jmp .L219
  .L218:
  cmp rbx, 8
  jne .L220
  .L218x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  jmp .L221
  .L220:
  cmp rbx, 7
  jne .L222
  .L220x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsHandleText]
  jmp .L223
  .L222:
  cmp rbx, 6
  jne .L224
  .L222x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsPerformText]
  jmp .L225
  .L224:
  cmp rbx, 5
  jne .L226
  .L224x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsLocalSigText]
  jmp .L227
  .L226:
  cmp rbx, 4
  jne .L228
  .L226x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  jmp .L229
  .L228:
  cmp rbx, 3
  jne .L230
  .L228x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  jmp .L231
  .L230:
  cmp rbx, 2
  jne .L232
  .L230x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov r12, [rdx]
  cmp r12, 6
  jne .L234
  mov rax, 8
  jmp .L235
  .L234:
  cmp r12, 5
  jne .L236
  .L234x:
  mov rax, 7
  jmp .L237
  .L236:
  cmp r12, 4
  jne .L238
  .L236x:
  mov rax, 6
  jmp .L239
  .L238:
  cmp r12, 3
  jne .L240
  .L238x:
  mov rax, 5
  jmp .L241
  .L240:
  cmp r12, 2
  jne .L242
  .L240x:
  mov rax, 4
  jmp .L243
  .L242:
  cmp r12, 1
  jne .L244
  .L242x:
  mov rax, 3
  jmp .L245
  .L244:
  test r12, r12
  jne .L246
  .L244x:
  mov rax, 2
  jmp .L247
  .L246:
  call rt_trap_impossible
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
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
  .L232:
  cmp rbx, 1
  jne .L248
  .L232x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListConsText]
  jmp .L249
  .L248:
  test rbx, rbx
  jne .L250
  .L248x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_rsListNilText]
  jmp .L251
  .L250:
  call rt_trap_impossible
  .L251:
  .L249:
  .L233:
  .L231:
  .L229:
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
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  lea rax, [rip + .Llit_24]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  lea rax, [rip + .Llit_25]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  lea rax, [rip + .Llit_26]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  lea rax, [rip + .Llit_27]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  lea rax, [rip + .Llit_28]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordProjBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L252:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordArgBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordArgBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L253:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L254:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix:
  lea rax, [rip + .Llit_32]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isSynthName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isSynthName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L255:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  lea rax, [rip + .Llit_33]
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
  .L256:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_34]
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
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_35]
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
  .L257:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_etaBinderName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_etaBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L258:
  lea rax, [rip + .Llit_37]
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
  lea rax, [rip + .Llit_38]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L259:
  lea rax, [rip + .Llit_39]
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
