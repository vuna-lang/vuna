.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii "."
.Llit_2:
  .quad 26
  .ascii "remove unused definition `"
.Llit_3:
  .quad 1
  .ascii "`"
.Llit_4:
  .quad 4
  .ascii "main"
.Llit_5:
  .quad 1
  .ascii "_"
.Llit_6:
  .quad 1
  .ascii "$"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_maybeTermGlobals
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_maybeTermGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNames
  .L1:
  cmp qword ptr [rbp-32], 0
  jne .L3
  .L1x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L4
  .L3:
  call rt_trap_impossible
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNameOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfName
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L6
  mov rax, [rbp-24]
  jmp .L7
  .L6:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfName
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-24]
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_fieldNameAt
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_fieldNameAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L9
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L11
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L12
  .L11:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L8
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L9x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L10:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_projectedFieldAt
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_projectedFieldAt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L15:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 10
  jne .L16
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L18
  mov rax, [rbp-24]
  jmp .L19
  .L18:
  cmp qword ptr [rbp-104], 1
  jne .L20
  .L18x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_fieldNameAt
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L22
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNameOf
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L22:
  cmp qword ptr [rbp-128], 0
  jne .L24
  .L22x:
  mov rax, [rbp-24]
  jmp .L25
  .L24:
  call rt_trap_impossible
  .L25:
  .L23:
  jmp .L21
  .L20:
  call rt_trap_impossible
  .L21:
  .L19:
  jmp .L17
  .L16:
  mov rax, [rbp-24]
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_projectedFieldAt
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_projectedFieldAt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_projectedFieldAt
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_termProjectedFields
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_termProjectedFields:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_projectedFieldAt_3]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L27
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L28
  .L27:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L28:
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_maybeTermProjectedFields
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_maybeTermProjectedFields:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L29:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L30
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_termProjectedFields
  .L30:
  cmp qword ptr [rbp-40], 0
  jne .L32
  .L30x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L33
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_dtDefUsedNames
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_dtDefUsedNames:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L34:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_maybeTermGlobals
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNames
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_maybeTermProjectedFields
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl_lam52
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl_lam52:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withSuggestion
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L35:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L36
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L38
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L39
  .L38:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L39:
  test rax, rax
  je .L40
  .L39x:
  mov rax, 1
  jmp .L41x
  .L40:
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_lastSeg
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_str_eq
  .L41:
  test rax, rax
  je .L42
  .L41x:
  mov rax, 1
  jmp .L43x
  .L42:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  .L43:
  test rax, rax
  je .L44
  .L43x:
  mov rax, 1
  jmp .L45x
  .L44:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  .L45:
  test rax, rax
  je .L46
  .L45x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L35
  .L46:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-72]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L48
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L35
  .L48:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L50
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl_lam52]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 4
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnDiagAtMod
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L51
  .L50:
  cmp qword ptr [rbp-160], 0
  jne .L53
  .L50x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L35
  .L53:
  call rt_trap_impossible
  .L54:
  .L51:
  .L49:
  .L47:
  jmp .L37
  .L36:
  cmp qword ptr [rbp-48], 0
  jne .L55
  .L36x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  jmp .L56
  .L55:
  call rt_trap_impossible
  .L56:
  .L37:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_dtDefUsedNames
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_dtDefUsedNames:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_dtDefUsedNames
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsKeeping
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsKeeping:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L57:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_dtDefUsedNames_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L58
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L59
  .L58:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L59:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsTbl
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_ownModuleNamesOf_lam61
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_ownModuleNamesOf_lam61:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulePackageOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_ownModuleNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_ownModuleNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L60:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf_1]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_ownModuleNamesOf_lam61]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_packageDefsOf_lam63
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_packageDefsOf_lam63:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfName
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_memName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_packageDefsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_packageDefsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L62:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_entryModuleName]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_ownModuleNamesOf
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_packageDefsOf_lam63]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedModulesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedModulesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L64:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Packages_x46_Pkg_x46_contextRoots
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_rootOfName
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L65
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L66
  .L65:
  cmp qword ptr [rbp-48], 1
  jne .L67
  .L65x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  jmp .L68
  .L67:
  call rt_trap_impossible
  .L68:
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedNamesOf_lam75
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedNamesOf_lam75:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_memName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L70:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedModulesOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L71
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_map
  jmp .L72
  .L71:
  cmp qword ptr [rbp-40], 1
  jne .L73
  .L71x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L74
  .L73:
  call rt_trap_impossible
  .L74:
  .L72:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleExportsOf_1]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedNamesOf_lam75]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-112]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName_1]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L76:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataFields
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf_lam78
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf_lam78:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNameOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L77:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf_lam78]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataFields
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_unusedWarns_lam80
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_unusedWarns_lam80:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L81
  mov rax, 1
  jmp .L82
  .L81:
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  .L82:
  test rax, rax
  je .L83
  mov rax, 1
  jmp .L84
  .L83:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_runtimeContractNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  .L84:
  test rax, rax
  je .L85
  mov rax, 1
  jmp .L86
  .L85:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_unusedWarns
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_unusedWarns:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L79:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_packageDefsOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_pkgExportedNamesOf
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-128]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_unusedWarns_lam80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Warn_x46_warnUnusedDefsKeeping
.section .note.GNU-stack,"",@progbits
