.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 7
  .ascii "console"
.Llit_1:
  .quad 7
  .ascii "default"
.section .text
.globl vuna_Base_x46_Effect_x46_Console_x46_consolePrint_lam1
vuna_Base_x46_Effect_x46_Console_x46_consolePrint_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 775068458
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consolePrint
vuna_Base_x46_Effect_x46_Console_x46_consolePrint:
  mov rax, 6622
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consolePrint_lam1]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleEprint_lam3
vuna_Base_x46_Effect_x46_Console_x46_consoleEprint_lam3:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 775068458
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleEprint
vuna_Base_x46_Effect_x46_Console_x46_consoleEprint:
  mov rax, 6623
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleEprint_lam3]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam9
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam9:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L10
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L11
  .L10:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L11:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L12
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L12:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam8
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam8:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam9]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L14
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L14:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam8]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam18
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam18:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L19
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L20
  .L19:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L20:
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam17
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam17:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam18]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L21
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L22
  .L21:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam17]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam24
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam24:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_prim_eff_print
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam24]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam27
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam27:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam26
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam26:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam27]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L28
  mov rsi, [rbp-56]
  mov rdx, [rbp-88]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L29
  .L28:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam25
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam25:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam26]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam34
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam34:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L35
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L36
  .L35:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L36:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L37
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L37:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam33
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam33:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam34]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L39
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L39:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam33]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam42
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam42:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_prim_eff_eprint
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam42]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam45
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam45:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam44
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam44:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam45]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L46
  mov rsi, [rbp-56]
  mov rdx, [rbp-88]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L47
  .L46:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam43
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam43:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam44]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib:
  mov rax, 6624
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L5
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7_2]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16_2]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rsi, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_rt_gv_natFromInt_1]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-128]
  mov rdx, rax
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam25]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-192], rax
  mov rsi, [rbp-184]
  mov rdx, rax
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L6
  .L5:
  cmp qword ptr [rbp-56], 1
  jne .L30
  .L5x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32_2]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41_1]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-248], rax
  mov rsi, rax
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam43]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-304], rax
  mov rsi, [rbp-296]
  mov rdx, rax
  mov rdi, [rbp-288]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L6:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam51
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam51:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam50
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam50:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam51]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib
vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam49
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam49:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_handleCoreAtId_7]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam50_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 775068458
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Core_x46_handleCoreAtId
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost:
  mov rax, 6625
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam49]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
vuna_gv_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
.globl vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost_lam53
vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost_lam53:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_joinEff_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_2]
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Core_x46_joinEff
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost
vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost:
  mov rax, 6626
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L52:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost_lam53]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Console_x46_consolePrint
vuna_gv_Base_x46_Effect_x46_Console_x46_consolePrint:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Console_x46_consolePrint
.section .note.GNU-stack,"",@progbits
