.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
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
  .quad 11
  .ascii "@vuna@ctor@"
.Llit_14:
  .quad 12
  .ascii "@vuna@value@"
.Llit_15:
  .quad 12
  .ascii "@vuna@macro@"
.Llit_16:
  .quad 16
  .ascii "@vuna@macro@ref@"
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
  .quad 40
  .ascii "Vunac.Frontend.Reserved.isParserSurface\000"
.Llit_21:
  .quad 34
  .ascii "Vunac.Frontend.Reserved.dropEmpty\000"
.Llit_22:
  .quad 35
  .ascii "Vunac.Frontend.Reserved.dropNChars\000"
.Llit_23:
  .quad 38
  .ascii "Vunac.Frontend.Reserved.fieldSelParts\000"
.Llit_24:
  .quad 34
  .ascii "Vunac.Frontend.Reserved.overParts\000"
.Llit_25:
  .quad 33
  .ascii "Vunac.Frontend.Reserved.classify\000"
.Llit_26:
  .quad 36
  .ascii "Vunac.Frontend.Reserved.macroNameOf\000"
.Llit_27:
  .quad 39
  .ascii "Vunac.Frontend.Reserved.isOverCtorName\000"
.Llit_28:
  .quad 38
  .ascii "Vunac.Frontend.Reserved.overCtorShort\000"
.Llit_29:
  .quad 40
  .ascii "Vunac.Frontend.Reserved.overCtorTargets\000"
.Llit_30:
  .quad 40
  .ascii "Vunac.Frontend.Reserved.isOverValueName\000"
.Llit_31:
  .quad 39
  .ascii "Vunac.Frontend.Reserved.overValueShort\000"
.Llit_32:
  .quad 41
  .ascii "Vunac.Frontend.Reserved.overValueTargets\000"
.Llit_33:
  .quad 42
  .ascii "Vunac.Frontend.Reserved.doSyntaxCanonical\000"
.Llit_34:
  .quad 35
  .ascii "Vunac.Frontend.Reserved.joinWithAt\000"
.Llit_35:
  .quad 1
  .ascii "@"
.Llit_36:
  .quad 37
  .ascii "Vunac.Frontend.Reserved.reservedText\000"
.Llit_37:
  .quad 12
  .ascii "@vuna@do@pat"
.Llit_38:
  .quad 14
  .ascii "@vuna@handle@o"
.Llit_39:
  .quad 15
  .ascii "@vuna@handle@ix"
.Llit_40:
  .quad 16
  .ascii "@vuna@handle@sig"
.Llit_41:
  .quad 16
  .ascii "@vuna@handle@ret"
.Llit_42:
  .quad 17
  .ascii "@vuna@record@proj"
.Llit_43:
  .quad 1
  .ascii "#"
.Llit_44:
  .quad 8
  .ascii "#section"
.Llit_45:
  .quad 5
  .ascii "macro"
.Llit_46:
  .quad 1
  .ascii "|"
.Llit_47:
  .quad 5
  .ascii "#dict"
.Llit_48:
  .quad 4
  .ascii "#eta"
.Llit_49:
  .quad 5
  .ascii "#tele"
.Llit_50:
  .quad 3
  .ascii "#ov"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isHoleName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isHoleName:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNameOf
vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNameOf:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L14:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText:
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText:
  lea rax, [rip + .Llit_8]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText:
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText:
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix:
  lea rax, [rip + .Llit_13]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix:
  lea rax, [rip + .Llit_14]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix:
  lea rax, [rip + .Llit_15]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix:
  lea rax, [rip + .Llit_16]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  lea rax, [rip + .Llit_17]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isParserSurface
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isParserSurface:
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
  cmp rbx, 15
  jne .L16
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L17
  .L16:
  cmp rbx, 14
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L19
  .L18:
  cmp rbx, 13
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L21
  .L20:
  cmp rbx, 12
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L23
  .L22:
  cmp rbx, 11
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L25
  .L24:
  cmp rbx, 10
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L27
  .L26:
  cmp rbx, 9
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L29
  .L28:
  cmp rbx, 8
  jne .L30
  .L28x:
  mov rax, 1
  jmp .L31
  .L30:
  cmp rbx, 7
  jne .L32
  .L30x:
  mov rax, 1
  jmp .L33
  .L32:
  cmp rbx, 6
  jne .L34
  .L32x:
  mov rax, 1
  jmp .L35
  .L34:
  cmp rbx, 5
  jne .L36
  .L34x:
  mov rax, 0
  jmp .L37
  .L36:
  cmp rbx, 4
  jne .L38
  .L36x:
  mov rax, 1
  jmp .L39
  .L38:
  cmp rbx, 3
  jne .L40
  .L38x:
  mov rax, 1
  jmp .L41
  .L40:
  cmp rbx, 2
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L43
  .L42:
  cmp rbx, 1
  jne .L44
  .L42x:
  mov rax, 1
  jmp .L45
  .L44:
  test rbx, rbx
  jne .L46
  .L44x:
  mov rax, 1
  jmp .L47
  .L46:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropEmpty
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L49
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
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
  je .L51
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L48
  .L51:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropEmpty
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L52:
  jmp .L50
  .L49:
  cmp qword ptr [rbp-32], 0
  jne .L53
  .L49x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L54
  .L53:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L54:
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L55:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroRefName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroRefName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L56:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isFieldSelText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isFieldSelText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L57:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNChars
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNChars:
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L62
  .L61:
  cmp qword ptr [rbp-40], 1
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov qword ptr [rbp-24], rax
  jmp .L58
  .L63:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L64:
  .L62:
  .L60:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix:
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
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNChars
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_fieldSelParts
vuna_Vunac_x46_Frontend_x46_Reserved_x46_fieldSelParts:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L68:
  mov rax, 64
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L69
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L78
  .L77:
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L78:
  jmp .L74
  .L73:
  lea rax, [rip + rt_zero_ctor]
  .L74:
  jmp .L72
  .L71:
  lea rax, [rip + rt_zero_ctor]
  .L72:
  jmp .L70
  .L69:
  lea rax, [rip + rt_zero_ctor]
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, 64
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L80
  lea rax, [rip + rt_zero_ctor]
  jmp .L81
  .L80:
  cmp rbx, 1
  jne .L82
  .L80x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropEmpty
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L83
  .L82:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L83:
  .L81:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L84:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText]
  call rt_str_eq
  test rax, rax
  je .L85
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L86
  .L85:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText]
  call rt_str_eq
  test rax, rax
  je .L87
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L88
  .L87:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  call rt_str_eq
  test rax, rax
  je .L89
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L90
  .L89:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText]
  call rt_str_eq
  test rax, rax
  je .L91
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L92
  .L91:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L93
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_String_x46_parseInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov r14, [rdx]
  test r14, r14
  jne .L95
  mov rax, -1
  jmp .L96
  .L95:
  cmp r14, 1
  jne .L97
  .L95x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L98
  .L97:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-128]
  call rt_trap_case
  .L98:
  .L96:
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfInt
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L99
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L100
  .L99:
  test r13, r13
  jne .L101
  .L99x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-160]
  call rt_trap_case
  .L102:
  .L100:
  jmp .L94
  .L93:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  call rt_str_eq
  test rax, rax
  je .L103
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L104
  .L103:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText]
  call rt_str_eq
  test rax, rax
  je .L105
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L106
  .L105:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText]
  call rt_str_eq
  test rax, rax
  je .L107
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L108
  .L107:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText]
  call rt_str_eq
  test rax, rax
  je .L109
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L110
  .L109:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  call rt_str_eq
  test rax, rax
  je .L111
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L112
  .L111:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L113
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L115
  lea rax, [rip + rt_zero_ctor]
  jmp .L116
  .L115:
  cmp r12, 1
  jne .L117
  .L115x:
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L118
  .L117:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-344]
  call rt_trap_case
  .L118:
  .L116:
  jmp .L114
  .L113:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L119
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L121
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  cmp rbx, 1
  jne .L123
  .L121x:
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L124
  .L123:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-440]
  call rt_trap_case
  .L124:
  .L122:
  jmp .L120
  .L119:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L125
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L126
  .L125:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L127
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L128
  .L127:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L129
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L130
  .L129:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L131
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L132
  .L131:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L133
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Reserved_x46_fieldSelParts
  .L133:
  lea rax, [rip + rt_zero_ctor]
  .L134:
  .L132:
  .L130:
  .L128:
  .L126:
  .L120:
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
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroRefTarget
vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroRefTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L135:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L136
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  .L136:
  lea rax, [rip + .Llit_1]
  .L137:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroNameOf
vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L138:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L139
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 11
  jne .L141
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L142
  .L141:
  lea rax, [rip + rt_zero_ctor]
  .L142:
  jmp .L140
  .L139:
  lea rax, [rip + rt_zero_ctor]
  .L140:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverCtorName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L143:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L144
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 9
  jne .L146
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L147
  .L146:
  mov rax, 0
  .L147:
  jmp .L145
  .L144:
  mov rax, 0
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorShort
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorShort:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L148:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L149
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 9
  jne .L151
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L152
  .L151:
  lea rax, [rip + .Llit_1]
  .L152:
  jmp .L150
  .L149:
  lea rax, [rip + .Llit_1]
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorTargets
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L153:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L154
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 9
  jne .L156
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L157
  .L156:
  lea rax, [rip + rt_zero_ctor]
  .L157:
  jmp .L155
  .L154:
  lea rax, [rip + rt_zero_ctor]
  .L155:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverValueName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverValueName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L158:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L159
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 10
  jne .L161
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L162
  .L161:
  mov rax, 0
  .L162:
  jmp .L160
  .L159:
  mov rax, 0
  .L160:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueShort
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueShort:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L163:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L164
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 10
  jne .L166
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L167
  .L166:
  lea rax, [rip + .Llit_1]
  .L167:
  jmp .L165
  .L164:
  lea rax, [rip + .Llit_1]
  .L165:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueTargets
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L168:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L169
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 10
  jne .L171
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L172
  .L171:
  lea rax, [rip + rt_zero_ctor]
  .L172:
  jmp .L170
  .L169:
  lea rax, [rip + rt_zero_ctor]
  .L170:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical
vuna_Vunac_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L173:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L174
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 14
  jne .L176
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L177
  .L176:
  cmp qword ptr [rbp-64], 13
  jne .L178
  .L176x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L179
  .L178:
  lea rax, [rip + rt_zero_ctor]
  .L179:
  .L177:
  jmp .L175
  .L174:
  lea rax, [rip + rt_zero_ctor]
  .L175:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt
vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L181
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L183
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L184
  .L183:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L184:
  jmp .L182
  .L181:
  test rbx, rbx
  jne .L185
  .L181x:
  lea rax, [rip + .Llit_1]
  jmp .L186
  .L185:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L186:
  .L182:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_reservedText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_reservedText:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L188
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L189
  .L188:
  cmp rbx, 14
  jne .L190
  .L188x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L190:
  cmp rbx, 13
  jne .L192
  .L190x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L192:
  cmp rbx, 12
  jne .L194
  .L192x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L194:
  cmp rbx, 11
  jne .L196
  .L194x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L196:
  cmp rbx, 10
  jne .L198
  .L196x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-96]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  jmp .L199
  .L198:
  cmp rbx, 9
  jne .L200
  .L198x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-120]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  jmp .L201
  .L200:
  cmp rbx, 8
  jne .L202
  .L200x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  jmp .L203
  .L202:
  cmp rbx, 7
  jne .L204
  .L202x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText]
  jmp .L205
  .L204:
  cmp rbx, 6
  jne .L206
  .L204x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText]
  jmp .L207
  .L206:
  cmp rbx, 5
  jne .L208
  .L206x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText]
  jmp .L209
  .L208:
  cmp rbx, 4
  jne .L210
  .L208x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  jmp .L211
  .L210:
  cmp rbx, 3
  jne .L212
  .L210x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  jmp .L213
  .L212:
  cmp rbx, 2
  jne .L214
  .L212x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov r12, [rdx]
  cmp r12, 6
  jne .L216
  mov rax, 8
  jmp .L217
  .L216:
  cmp r12, 5
  jne .L218
  .L216x:
  mov rax, 7
  jmp .L219
  .L218:
  cmp r12, 4
  jne .L220
  .L218x:
  mov rax, 6
  jmp .L221
  .L220:
  cmp r12, 3
  jne .L222
  .L220x:
  mov rax, 5
  jmp .L223
  .L222:
  cmp r12, 2
  jne .L224
  .L222x:
  mov rax, 4
  jmp .L225
  .L224:
  cmp r12, 1
  jne .L226
  .L224x:
  mov rax, 3
  jmp .L227
  .L226:
  test r12, r12
  jne .L228
  .L226x:
  mov rax, 2
  jmp .L229
  .L228:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-160]
  call rt_trap_case
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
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
  .L214:
  cmp rbx, 1
  jne .L230
  .L214x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText]
  jmp .L231
  .L230:
  test rbx, rbx
  jne .L232
  .L230x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText]
  jmp .L233
  .L232:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L233:
  .L231:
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
  .L195:
  .L193:
  .L191:
  .L189:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_doPatternBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  lea rax, [rip + .Llit_37]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  lea rax, [rip + .Llit_38]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  lea rax, [rip + .Llit_39]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleSigBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  lea rax, [rip + .Llit_40]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleRetBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  lea rax, [rip + .Llit_41]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordProjBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordProjBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L234:
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix:
  lea rax, [rip + .Llit_43]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isSynthName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isSynthName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L235:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_sectionBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  lea rax, [rip + .Llit_44]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L236:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_45]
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
  lea rax, [rip + .Llit_46]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_46]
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_digestHex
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dictBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dictBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L237:
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_etaBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_etaBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L238:
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_teleProbeBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_teleProbeBinderName:
  lea rax, [rip + .Llit_49]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_ovProbeName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_ovProbeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L239:
  lea rax, [rip + .Llit_50]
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
