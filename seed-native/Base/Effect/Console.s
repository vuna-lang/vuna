.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 7
  .ascii "console"
.Llit_1:
  .quad 7
  .ascii "default"
.section .text
.globl vuna_Base_x46_Effect_x46_Console_x46_consolePrint
vuna_Base_x46_Effect_x46_Console_x46_consolePrint:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, 775068458
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_sendCoreId
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleEprint
vuna_Base_x46_Effect_x46_Console_x46_consoleEprint:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, 775068458
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_sendCoreId
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L8
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L9
  .L8:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L9:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L10
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L11
  .L10:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam6
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam6:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L12
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L13
  .L12:
  mov rax, [rbp-96]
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
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam5
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam5:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam6]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L17
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L18
  .L17:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L18:
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam15
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam15:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L19
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L20
  .L19:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam14
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam14:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam15]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam22
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam22:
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam21
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam21:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam22]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam25
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam25:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam24
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam24:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam25]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L26
  mov rsi, [rbp-64]
  mov rdx, [rbp-96]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L27
  .L26:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L33
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L34
  .L33:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L34:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L35
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L36
  .L35:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam31
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam31:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L37
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L38
  .L37:
  mov rax, [rbp-96]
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
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam30
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam30:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam31]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam40
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam40:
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam39
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam39:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam40]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam43
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam43:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam42
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam42:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam43]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L44
  mov rsi, [rbp-64]
  mov rdx, [rbp-96]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L45
  .L44:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam42]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib
vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L3
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam5_2]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam14_2]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_rt_gv_natFromInt_1]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam21_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rsi, [rbp-128]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-216], rax
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov rdi, [rbp-200]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-64], 1
  jne .L28
  .L3x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam30_2]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam39_1]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-280], rax
  mov rsi, [rbp-280]
  mov rdi, [rbp-272]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-336], rax
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov rdi, [rbp-320]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  jmp .L29
  .L28:
  call rt_trap_impossible
  .L29:
  .L4:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam48
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam48:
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam47
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam47:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam48]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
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
.globl vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L46:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, 775068458
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam47_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib_4]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov r9, [rbp-72]
  call vuna_Base_x46_Effect_x46_Core_x46_handleCoreAtId
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost
vuna_Base_x46_Effect_x46_Console_x46_runConsoleHost:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L49:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_joinEff
.section .note.GNU-stack,"",@progbits
