.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "$"
.Llit_1:
  .quad 1
  .ascii "_"
.Llit_2:
  .quad 0
  .ascii ""
.Llit_3:
  .quad 3
  .ascii "Pi_"
.Llit_4:
  .quad 1
  .ascii "?"
.Llit_5:
  .quad 2
  .ascii "->"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_classDigest
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_classDigest:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 16
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_substring
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_isAsciiAlphaNum
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_isAsciiAlphaNum:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  cmp rax, 65
  jl .L2
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 90
  setle al
  jmp .L3
  .L2:
  mov rax, 0
  .L3:
  test rax, rax
  je .L4
  .L3x:
  mov rax, 1
  jmp .L5x
  .L4:
  mov rax, [rbp-16]
  cmp rax, 97
  jl .L6
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 122
  setle al
  jmp .L7
  .L6:
  mov rax, 0
  .L7:
  .L5:
  test rax, rax
  je .L8
  .L5x:
  mov rax, 1
  jmp .L9
  .L8:
  mov rax, [rbp-16]
  cmp rax, 48
  jl .L10
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 57
  setle al
  jmp .L11
  .L10:
  mov rax, 0
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instNameChar
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instNameChar:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_isAsciiAlphaNum
  test rax, rax
  je .L13
  mov rax, 1
  jmp .L14x
  .L13:
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 95
  sete al
  .L14:
  test rax, rax
  je .L15
  .L14x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  jmp .L16
  .L15:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_strUnpack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call rt_strUnpack
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_strUnpack
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instNameChar
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instNameChar:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instNameChar
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_sanitizeInstName
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_sanitizeInstName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L17:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instNameChar_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffix
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffix:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L19
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffix
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L20
  .L19:
  cmp qword ptr [rbp-32], 0
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_2]
  jmp .L22
  .L21:
  call rt_trap_impossible
  .L22:
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_piName
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_piName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L23:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
  mov rsi, rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor:
  push rbp
  mov rbp, rsp
  sub rsp, 1232
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L25:
  cmp qword ptr [rbp-40], 13
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L27:
  cmp qword ptr [rbp-40], 12
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L29:
  cmp qword ptr [rbp-40], 11
  jne .L31
  .L29x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-336]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L31:
  cmp qword ptr [rbp-40], 10
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-416]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L33:
  cmp qword ptr [rbp-40], 9
  jne .L35
  .L33x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, [rbp-496]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L35:
  cmp qword ptr [rbp-40], 8
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-544], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, [rbp-584]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L37:
  cmp qword ptr [rbp-40], 7
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-616], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-624], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, [rbp-664]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L39:
  cmp qword ptr [rbp-40], 6
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-704], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-712], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, [rbp-728]
  mov qword ptr [rbp-728], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, [rbp-752]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L41:
  cmp qword ptr [rbp-40], 3
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-784], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-792], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-832]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L43:
  cmp qword ptr [rbp-40], 4
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-840]
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 0
  jne .L47
  mov rdx, [rbp-864]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-896], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, [rbp-904]
  mov qword ptr [rbp-904], 0
  call rt_str_eq
  test rax, rax
  je .L49
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  cmp qword ptr [rbp-928], 1
  jne .L51
  mov rdx, [rbp-920]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  cmp qword ptr [rbp-960], 1
  jne .L53
  mov rdx, [rbp-952]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rsi, [rbp-968]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_piName
  .L53:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-984], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rsi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-1024]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L51:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rsi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, [rbp-1072]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L52:
  jmp .L50
  .L49:
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffix
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rsi, [rbp-1120]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L50:
  jmp .L48
  .L47:
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffix
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rsi, [rbp-1136]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L48:
  jmp .L46
  .L45:
  cmp qword ptr [rbp-40], 5
  jne .L55
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+48]
  mov rdi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rsi, [rbp-1176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_piName
  .L55:
  cmp qword ptr [rbp-40], 2
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  jmp .L58
  .L57:
  cmp qword ptr [rbp-40], 1
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-1208]
  mov rsp, rbp
  pop rbp
  jmp rt_str_from_int
  .L59:
  cmp qword ptr [rbp-40], 0
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  jmp .L62
  .L61:
  call rt_trap_impossible
  .L62:
  .L60:
  .L58:
  .L56:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffixTail
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffixTail:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L64
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffix
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L64:
  cmp qword ptr [rbp-32], 0
  jne .L66
  .L64x:
  lea rax, [rip + .Llit_2]
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_derivedInstName
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_derivedInstName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L69
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_argSuffixTail
  .L69:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_exprNameFor
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instanceName
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instanceName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L71:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_baseNameOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_derivedInstName
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_sanitizeInstName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instanceSymbol
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_instanceSymbol:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_baseNameOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_classDigest
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_derivedInstName
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstName_x46_sanitizeInstName
.section .note.GNU-stack,"",@progbits
