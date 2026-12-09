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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNamed
vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNamed:
  mov rax, 1055
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rax, 2
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L1
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L3
  cmp r11, r10
  jge .L3
  movzx rax, byte ptr [rax+r11+8]
  jmp .L4
  .L3:
  mov rax, -1
  .L4:
  mov qword ptr [rbp-40], rax
  mov rax, 63
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L1:
  mov rax, 0
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isHoleName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isHoleName:
  mov rax, 1056
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L6
  mov rax, 1
  jmp .L7
  .L6:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNamed
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNameOf
vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNameOf:
  mov rax, 1057
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_holeNamed
  test rax, rax
  je .L9
  mov rax, [rbp-16]
  jmp .L10
  .L9:
  lea rax, [rip + .Llit_1]
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix:
  mov rax, 1058
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName:
  mov rax, 1059
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L11:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText:
  mov rax, 1060
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText:
  mov rax, 1061
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix:
  mov rax, 1062
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText:
  mov rax, 1063
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText:
  mov rax, 1064
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText:
  mov rax, 1065
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_8]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText:
  mov rax, 1066
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_9]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText:
  mov rax, 1067
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText:
  mov rax, 1068
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText:
  mov rax, 1069
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsRowAtText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsRowAtText:
  mov rax, 1070
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_13]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsAppAtText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsAppAtText:
  mov rax, 1071
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_14]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsInstArgText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsInstArgText:
  mov rax, 1072
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_15]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix:
  mov rax, 1073
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_16]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix:
  mov rax, 1074
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_17]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix:
  mov rax, 1075
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_18]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix:
  mov rax, 1076
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_19]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  mov rax, 1077
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_20]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  mov rax, 1078
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_21]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  mov rax, 1079
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_22]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isParserSurface
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isParserSurface:
  mov rax, 1080
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L13
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L14
  .L13:
  cmp rbx, 17
  jne .L15
  .L13x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L16
  .L15:
  cmp rbx, 16
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L18
  .L17:
  cmp rbx, 15
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L20
  .L19:
  cmp rbx, 14
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L22
  .L21:
  cmp rbx, 13
  jne .L23
  .L21x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L24
  .L23:
  cmp rbx, 12
  jne .L25
  .L23x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L26
  .L25:
  cmp rbx, 11
  jne .L27
  .L25x:
  mov rax, 0
  jmp .L28
  .L27:
  cmp rbx, 10
  jne .L29
  .L27x:
  mov rax, 1
  jmp .L30
  .L29:
  cmp rbx, 9
  jne .L31
  .L29x:
  mov rax, 1
  jmp .L32
  .L31:
  cmp rbx, 8
  jne .L33
  .L31x:
  mov rax, 1
  jmp .L34
  .L33:
  cmp rbx, 7
  jne .L35
  .L33x:
  mov rax, 1
  jmp .L36
  .L35:
  cmp rbx, 6
  jne .L37
  .L35x:
  mov rax, 1
  jmp .L38
  .L37:
  cmp rbx, 5
  jne .L39
  .L37x:
  mov rax, 0
  jmp .L40
  .L39:
  cmp rbx, 4
  jne .L41
  .L39x:
  mov rax, 1
  jmp .L42
  .L41:
  cmp rbx, 3
  jne .L43
  .L41x:
  mov rax, 1
  jmp .L44
  .L43:
  cmp rbx, 2
  jne .L45
  .L43x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L46
  .L45:
  cmp rbx, 1
  jne .L47
  .L45x:
  mov rax, 1
  jmp .L48
  .L47:
  test rbx, rbx
  jne .L49
  .L47x:
  mov rax, 1
  jmp .L50
  .L49:
  call rt_trap_impossible
  .L50:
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
  .L14:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropEmpty
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropEmpty:
  mov rax, 1081
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L52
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
  je .L54
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L51
  .L54:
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
  .L55:
  jmp .L53
  .L52:
  cmp qword ptr [rbp-32], 0
  jne .L56
  .L52x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L57
  .L56:
  call rt_trap_impossible
  .L57:
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName:
  mov rax, 1082
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L58:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroRefName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isMacroRefName:
  mov rax, 1083
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L59:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isFieldSelText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isFieldSelText:
  mov rax, 1084
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L60:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNChars
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNChars:
  mov rax, 1085
  mov [rip + rt_alloc_owner], rax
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
  .L61:
  test rbx, rbx
  jg .L62
  .L61x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L63
  .L62:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L64
  lea rax, [rip + rt_zero_ctor]
  jmp .L65
  .L64:
  cmp qword ptr [rbp-40], 1
  jne .L66
  .L64x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov qword ptr [rbp-24], rax
  jmp .L61
  .L66:
  call rt_trap_impossible
  .L67:
  .L65:
  .L63:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix:
  mov rax, 1086
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L68:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L69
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
  .L69:
  mov rax, [rbp-24]
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_fieldSelParts
vuna_Vunac_x46_Frontend_x46_Reserved_x46_fieldSelParts:
  mov rax, 1087
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L71:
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
  jne .L72
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L74
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L76
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L78
  mov rax, 1
  jmp .L79x
  .L78:
  mov rax, [rbp-96]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  .L79:
  test rax, rax
  je .L80
  .L79x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L81
  .L80:
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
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
  .L81:
  jmp .L77
  .L76:
  lea rax, [rip + rt_zero_ctor]
  .L77:
  jmp .L75
  .L74:
  lea rax, [rip + rt_zero_ctor]
  .L75:
  jmp .L73
  .L72:
  lea rax, [rip + rt_zero_ctor]
  .L73:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts:
  mov rax, 1088
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L82:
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
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L83
  lea rax, [rip + rt_zero_ctor]
  jmp .L84
  .L83:
  cmp qword ptr [rbp-56], 1
  jne .L85
  .L83x:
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
  jmp .L86
  .L85:
  call rt_trap_impossible
  .L86:
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify:
  mov rax, 1089
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L87:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText]
  call rt_str_eq
  test rax, rax
  je .L88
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
  jmp .L89
  .L88:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText]
  call rt_str_eq
  test rax, rax
  je .L90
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
  jmp .L91
  .L90:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  call rt_str_eq
  test rax, rax
  je .L92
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
  jmp .L93
  .L92:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText]
  call rt_str_eq
  test rax, rax
  je .L94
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
  jmp .L95
  .L94:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L96
  mov rax, -1
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_parseIntOr
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfInt
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L98
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L99
  .L98:
  cmp qword ptr [rbp-152], 0
  jne .L100
  .L98x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L99:
  jmp .L97
  .L96:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  call rt_str_eq
  test rax, rax
  je .L102
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L103
  .L102:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText]
  call rt_str_eq
  test rax, rax
  je .L104
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L105
  .L104:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText]
  call rt_str_eq
  test rax, rax
  je .L106
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L107
  .L106:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText]
  call rt_str_eq
  test rax, rax
  je .L108
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L109
  .L108:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  call rt_str_eq
  test rax, rax
  je .L110
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L111
  .L110:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  call rt_str_eq
  test rax, rax
  je .L112
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L113
  .L112:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  call rt_str_eq
  test rax, rax
  je .L114
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L115
  .L114:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  call rt_str_eq
  test rax, rax
  je .L116
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L117
  .L116:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L118
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L120
  lea rax, [rip + rt_zero_ctor]
  jmp .L121
  .L120:
  cmp qword ptr [rbp-408], 1
  jne .L122
  .L120x:
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L123
  .L122:
  call rt_trap_impossible
  .L123:
  .L121:
  jmp .L119
  .L118:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L124
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_overParts
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L126
  lea rax, [rip + rt_zero_ctor]
  jmp .L127
  .L126:
  cmp qword ptr [rbp-504], 1
  jne .L128
  .L126x:
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  .L127:
  jmp .L125
  .L124:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L130
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L131
  .L130:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L132
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L133
  .L132:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L134
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L135
  .L134:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L136
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L137
  .L136:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L138
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Reserved_x46_fieldSelParts
  .L138:
  lea rax, [rip + rt_zero_ctor]
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  .L125:
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L97:
  .L95:
  .L93:
  .L91:
  .L89:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroRefTarget
vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroRefTarget:
  mov rax, 1090
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L140:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L141
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  .L141:
  lea rax, [rip + .Llit_1]
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroNameOf
vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroNameOf:
  mov rax, 1091
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  cmp qword ptr [rbp-64], 14
  jne .L146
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
  jmp .L147
  .L146:
  lea rax, [rip + rt_zero_ctor]
  .L147:
  jmp .L145
  .L144:
  lea rax, [rip + rt_zero_ctor]
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverCtorName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverCtorName:
  mov rax, 1092
  mov [rip + rt_alloc_owner], rax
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
  cmp qword ptr [rbp-64], 12
  jne .L151
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L152
  .L151:
  mov rax, 0
  .L152:
  jmp .L150
  .L149:
  mov rax, 0
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorShort
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorShort:
  mov rax, 1093
  mov [rip + rt_alloc_owner], rax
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
  cmp qword ptr [rbp-64], 12
  jne .L156
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L157
  .L156:
  lea rax, [rip + .Llit_1]
  .L157:
  jmp .L155
  .L154:
  lea rax, [rip + .Llit_1]
  .L155:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorTargets
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overCtorTargets:
  mov rax, 1094
  mov [rip + rt_alloc_owner], rax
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
  cmp qword ptr [rbp-64], 12
  jne .L161
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L162
  .L161:
  lea rax, [rip + rt_zero_ctor]
  .L162:
  jmp .L160
  .L159:
  lea rax, [rip + rt_zero_ctor]
  .L160:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverValueName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isOverValueName:
  mov rax, 1095
  mov [rip + rt_alloc_owner], rax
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
  cmp qword ptr [rbp-64], 13
  jne .L166
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L167
  .L166:
  mov rax, 0
  .L167:
  jmp .L165
  .L164:
  mov rax, 0
  .L165:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueShort
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueShort:
  mov rax, 1096
  mov [rip + rt_alloc_owner], rax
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
  cmp qword ptr [rbp-64], 13
  jne .L171
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  jmp .L172
  .L171:
  lea rax, [rip + .Llit_1]
  .L172:
  jmp .L170
  .L169:
  lea rax, [rip + .Llit_1]
  .L170:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueTargets
vuna_Vunac_x46_Frontend_x46_Reserved_x46_overValueTargets:
  mov rax, 1097
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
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
  cmp qword ptr [rbp-64], 13
  jne .L176
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L177
  .L176:
  lea rax, [rip + rt_zero_ctor]
  .L177:
  jmp .L175
  .L174:
  lea rax, [rip + rt_zero_ctor]
  .L175:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical
vuna_Vunac_x46_Frontend_x46_Reserved_x46_doSyntaxCanonical:
  mov rax, 1098
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L178:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L179
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 17
  jne .L181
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
  jmp .L182
  .L181:
  cmp qword ptr [rbp-64], 16
  jne .L183
  .L181x:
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
  jmp .L184
  .L183:
  lea rax, [rip + rt_zero_ctor]
  .L184:
  .L182:
  jmp .L180
  .L179:
  lea rax, [rip + rt_zero_ctor]
  .L180:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt
vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt:
  mov rax, 1099
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L185:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L186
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
  jne .L188
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L189
  .L188:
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
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_joinWithAt
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L189:
  jmp .L187
  .L186:
  cmp qword ptr [rbp-32], 0
  jne .L190
  .L186x:
  lea rax, [rip + .Llit_1]
  jmp .L191
  .L190:
  call rt_trap_impossible
  .L191:
  .L187:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_reservedText
vuna_Vunac_x46_Frontend_x46_Reserved_x46_reservedText:
  mov rax, 1100
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L192:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L193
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
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L194
  .L193:
  cmp rbx, 17
  jne .L195
  .L193x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L195:
  cmp rbx, 16
  jne .L197
  .L195x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L197:
  cmp rbx, 15
  jne .L199
  .L197x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L199:
  cmp rbx, 14
  jne .L201
  .L199x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L201:
  cmp rbx, 13
  jne .L203
  .L201x:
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
  lea rax, [rip + .Llit_23]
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
  jmp .L204
  .L203:
  cmp rbx, 12
  jne .L205
  .L203x:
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
  lea rax, [rip + .Llit_23]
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
  jmp .L206
  .L205:
  cmp rbx, 11
  jne .L207
  .L205x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsInstArgText]
  jmp .L208
  .L207:
  cmp rbx, 10
  jne .L209
  .L207x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAppAtText]
  jmp .L210
  .L209:
  cmp rbx, 9
  jne .L211
  .L209x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsRowAtText]
  jmp .L212
  .L211:
  cmp rbx, 8
  jne .L213
  .L211x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText]
  jmp .L214
  .L213:
  cmp rbx, 7
  jne .L215
  .L213x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText]
  jmp .L216
  .L215:
  cmp rbx, 6
  jne .L217
  .L215x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText]
  jmp .L218
  .L217:
  cmp rbx, 5
  jne .L219
  .L217x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText]
  jmp .L220
  .L219:
  cmp rbx, 4
  jne .L221
  .L219x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText]
  jmp .L222
  .L221:
  cmp rbx, 3
  jne .L223
  .L221x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText]
  jmp .L224
  .L223:
  cmp rbx, 2
  jne .L225
  .L223x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityInt
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L225:
  cmp rbx, 1
  jne .L227
  .L225x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText]
  jmp .L228
  .L227:
  test rbx, rbx
  jne .L229
  .L227x:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText]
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_doPatternBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  mov rax, 1101
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_24]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  mov rax, 1102
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_25]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  mov rax, 1103
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_26]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleSigBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  mov rax, 1104
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_27]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleRetBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  mov rax, 1105
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_28]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordProjBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordProjBinderName:
  mov rax, 1106
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L231:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordArgBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordArgBinderName:
  mov rax, 1107
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L232:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_recordHiddenFieldBinderName:
  mov rax, 1108
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L233:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix
vuna_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix:
  mov rax, 1109
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_32]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_isSynthName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_isSynthName:
  mov rax, 1110
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L234:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_sectionBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  mov rax, 1111
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_33]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_macroBinderName:
  mov rax, 1112
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L235:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix]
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
  mov rax, 1113
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L236:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_etaBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_etaBinderName:
  mov rax, 1114
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L237:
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
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_teleProbeBinderName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_teleProbeBinderName:
  mov rax, 1115
  mov [rip + rt_alloc_owner], rax
  lea rax, [rip + .Llit_38]
  ret
.globl vuna_Vunac_x46_Frontend_x46_Reserved_x46_ovProbeName
vuna_Vunac_x46_Frontend_x46_Reserved_x46_ovProbeName:
  mov rax, 1116
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L238:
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
