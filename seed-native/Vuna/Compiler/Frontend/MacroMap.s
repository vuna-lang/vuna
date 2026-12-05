.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_foldDecls
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_foldDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L0:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L3
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L4
  .L3:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L4:
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L0
  .L1:
  cmp qword ptr [rbp-48], 0
  jne .L5
  .L1x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_ignorePat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_ignorePat:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addMacroName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addMacroName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L9
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L11
  mov rax, [rbp-24]
  jmp .L12
  .L11:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L9x:
  mov rax, [rbp-24]
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L16
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L18
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdi, [rbp-88]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addMacroName
  .L18:
  mov rax, [rbp-16]
  .L19:
  jmp .L17
  .L16:
  cmp qword ptr [rbp-40], 0
  jne .L20
  .L16x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-104]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addMacroName
  .L20:
  mov rax, [rbp-16]
  .L21:
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addExpr
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addExpr:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addExpr
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_ignorePat
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_ignorePat:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_ignorePat
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addCall
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addCall:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L22:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addExpr_2]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_ignorePat_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldDecl
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addCall
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addCall:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addCall
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_macroCallNamesOfDecls
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_macroCallNamesOfDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L23:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addCall_2]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_foldDecls
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addVarName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addVarName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L27
  mov rax, [rbp-16]
  jmp .L28
  .L27:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L28:
  jmp .L26
  .L25:
  mov rax, [rbp-16]
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addVarName
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addVarName:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addVarName
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_macroBodyNamesOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_macroBodyNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L30
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_addVarName_2]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExpr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_MacroMap_x46_macroBodyNamesOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L30:
  cmp qword ptr [rbp-32], 0
  jne .L32
  .L30x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L33
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
