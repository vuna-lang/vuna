.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 30
  .ascii "effect machine: fuel exhausted"
.Llit_1:
  .quad 28
  .ascii "handleScoped outside handler"
.Llit_2:
  .quad 16
  .ascii "unhandled effect"
.Llit_3:
  .quad 28
  .ascii "continuation already resumed"
.section .text
.globl vuna_Base_x46_Effect_x46_Core_x46_effPrim_lam1
vuna_Base_x46_Effect_x46_Core_x46_effPrim_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L2
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L3
  .L2:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L3:
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_effPrim
vuna_Base_x46_Effect_x46_Core_x46_effPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_effPrim_lam1]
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
.globl vuna_Base_x46_Effect_x46_Core_x46_runEff_lam5
vuna_Base_x46_Effect_x46_Core_x46_runEff_lam5:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_runEff
vuna_Base_x46_Effect_x46_Core_x46_runEff:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_runEff_lam5_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L6
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L7
  .L6:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L7:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_Base_x46_Effect_x46_Core_x46_runMain_lam9
vuna_Base_x46_Effect_x46_Core_x46_runMain_lam9:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_runMain
vuna_Base_x46_Effect_x46_Core_x46_runMain:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_runMain_lam9_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L10
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L11
  .L10:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L11:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam14
vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam14:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L15
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L16
  .L15:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam13
vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam13:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam14]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L17
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L17:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_joinEff
vuna_Base_x46_Effect_x46_Core_x46_joinEff:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L12:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam13]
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
.globl vuna_Base_x46_Effect_x46_Core_x46_dropEffHead
vuna_Base_x46_Effect_x46_Core_x46_dropEffHead:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L19:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_raise
vuna_Base_x46_Effect_x46_Core_x46_raise:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L20:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_sendCoreId_lam22
vuna_Base_x46_Effect_x46_Core_x46_sendCoreId_lam22:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 2
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_sendCoreId
vuna_Base_x46_Effect_x46_Core_x46_sendCoreId:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L21:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_sendCoreId_lam22]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_handleCoreAtId_lam24
vuna_Base_x46_Effect_x46_Core_x46_handleCoreAtId_lam24:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 3
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-136]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_handleCoreAtId
vuna_Base_x46_Effect_x46_Core_x46_handleCoreAtId:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L23:
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_handleCoreAtId_lam24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam26
vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam26:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_pushCleanup
vuna_Base_x46_Effect_x46_Core_x46_pushCleanup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L25:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam26]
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
.globl vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam27
vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam27:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 6
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_popCleanup
vuna_Base_x46_Effect_x46_Core_x46_popCleanup:
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam27_2]
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L31
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L32
  .L31:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L32:
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runEff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam40
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam40:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam43
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam43:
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
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L44
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L45
  .L44:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam43]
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
  jne .L46
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L47
  .L46:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam37
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam37:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L38
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L39
  .L38:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L39:
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam49
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam49:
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
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L50
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L51
  .L50:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam48
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam48:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam49]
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
  jne .L52
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L53
  .L52:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_popCleanup]
  mov qword ptr [rbp-40], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam37]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam55
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam55:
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
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L56
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L57
  .L56:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L57:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam54
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam54:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam55]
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
  jne .L58
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L59
  .L58:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam33
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam33:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L34
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L35
  .L34:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L35:
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam54]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam61
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam61:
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
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L62
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L63
  .L62:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam60
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam60:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam61]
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
  jne .L64
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L65
  .L64:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Effect_x46_Core_x46_pushCleanup
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam33]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam60]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam67
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam67:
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
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L68
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L69
  .L68:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L69:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam66
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam66:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam67]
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
  jne .L70
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L71
  .L70:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L71:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket
vuna_Base_x46_Effect_x46_Core_x46_bracket:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam66]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam73
vuna_Base_x46_Effect_x46_Core_x46_finally_lam73:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam74
vuna_Base_x46_Effect_x46_Core_x46_finally_lam74:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam75
vuna_Base_x46_Effect_x46_Core_x46_finally_lam75:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally
vuna_Base_x46_Effect_x46_Core_x46_finally:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rax, 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam73]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam74]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam75]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_bracket
.globl vuna_Base_x46_Effect_x46_Core_x46_usedSmallLimit
vuna_Base_x46_Effect_x46_Core_x46_usedSmallLimit:
  mov rax, 8
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_emptySt
vuna_Base_x46_Effect_x46_Core_x46_emptySt:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, [rbp-16]
  mov qword ptr [rdx], 0
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-136]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameKey
vuna_Base_x46_Effect_x46_Core_x46_frameKey:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L76:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L77
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-40]
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameName
vuna_Base_x46_Effect_x46_Core_x46_frameName:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L80
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-48]
  jmp .L81
  .L80:
  call rt_trap_impossible
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameRet
vuna_Base_x46_Effect_x46_Core_x46_frameRet:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L83
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-56]
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameOpH
vuna_Base_x46_Effect_x46_Core_x46_frameOpH:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L86
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-64]
  jmp .L87
  .L86:
  call rt_trap_impossible
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameKOuter
vuna_Base_x46_Effect_x46_Core_x46_frameKOuter:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L89
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-80]
  jmp .L90
  .L89:
  call rt_trap_impossible
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth
vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L92
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-96]
  jmp .L93
  .L92:
  call rt_trap_impossible
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall
vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L94:
  test r13, r13
  jg .L95
  .L94x:
  mov rax, 0
  jmp .L96
  .L95:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L97
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  cmp rax, r12
  jne .L99
  xor rax, rax
  mov r11, rbx
  mov r10, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp r11, r10
  setle al
  jmp .L100
  .L99:
  sub r13, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  jmp .L94
  .L100:
  jmp .L98
  .L97:
  cmp qword ptr [rbp-64], 0
  jne .L101
  .L97x:
  mov rax, 0
  jmp .L102
  .L101:
  call rt_trap_impossible
  .L102:
  .L98:
  .L96:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
vuna_Base_x46_Effect_x46_Core_x46_usedEpoch:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L103:
  mov rax, [rbp-16]
  test rax, rax
  jg .L104
  mov rax, 0
  jmp .L105
  .L104:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L106
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall
  .L106:
  cmp qword ptr [rbp-56], 1
  jne .L108
  .L106x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-24]
  mov rcx, [rbp-104]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L110
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  xor rax, rax
  mov r11, [rbp-32]
  mov r10, [rbp-128]
  cmp r11, r10
  setle al
  jmp .L111
  .L110:
  cmp qword ptr [rbp-120], 0
  jne .L112
  .L110x:
  mov rax, 0
  jmp .L113
  .L112:
  call rt_trap_impossible
  .L113:
  .L111:
  jmp .L109
  .L108:
  call rt_trap_impossible
  .L109:
  .L107:
  .L105:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_tailSlot
vuna_Base_x46_Effect_x46_Core_x46_tailSlot:
  mov rax, -1
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L114:
  mov rax, [rbp-16]
  test rax, rax
  jg .L115
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L116
  .L115:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L117
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  cmp rax, [rbp-24]
  jne .L119
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L120
  .L119:
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov rdx, [rbp-264]
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  .L120:
  jmp .L118
  .L117:
  cmp qword ptr [rbp-120], 0
  jne .L121
  .L117x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  jmp .L122
  .L121:
  call rt_trap_impossible
  .L122:
  .L118:
  .L116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_usedLen
vuna_Base_x46_Effect_x46_Core_x46_usedLen:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L123:
  mov rax, [rbp-16]
  test rax, rax
  jg .L124
  mov rax, 0
  jmp .L125
  .L124:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L126
  mov rax, 0
  jmp .L127
  .L126:
  cmp qword ptr [rbp-40], 1
  jne .L128
  .L126x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedLen
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L128:
  call rt_trap_impossible
  .L129:
  .L127:
  .L125:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_markUsed
vuna_Base_x46_Effect_x46_Core_x46_markUsed:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L130:
  mov rax, [rbp-16]
  test rax, rax
  jg .L131
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  jmp .L132
  .L131:
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L133
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  call vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call vuna_Base_x46_Effect_x46_Core_x46_usedLen
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_usedSmallLimit]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call rt_gt_int
  test rax, rax
  je .L135
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-176]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  jmp .L136
  .L135:
  mov rax, [rbp-176]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  .L136:
  jmp .L134
  .L133:
  cmp qword ptr [rbp-128], 1
  jne .L137
  .L133x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-248]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  jmp .L138
  .L137:
  call rt_trap_impossible
  .L138:
  .L134:
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_prependFree
vuna_Base_x46_Effect_x46_Core_x46_prependFree:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L139:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_samePrompt
vuna_Base_x46_Effect_x46_Core_x46_samePrompt:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L141
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  jmp .L142
  .L141:
  call rt_trap_impossible
  .L142:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L143
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov rax, [rdx+24]
  mov rdx, [rbp-128]
  mov rax, [rdx+32]
  mov rdx, [rbp-128]
  mov rax, [rdx+40]
  mov rdx, [rbp-128]
  mov rax, [rdx+48]
  mov rdx, [rbp-128]
  mov rax, [rdx+56]
  mov rdx, [rbp-128]
  mov rax, [rdx+64]
  mov rdx, [rbp-128]
  mov rax, [rdx+72]
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Base_x46_Effect_x46_Core_x46_inChain
vuna_Base_x46_Effect_x46_Core_x46_inChain:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L145:
  test rbx, rbx
  jg .L146
  .L145x:
  mov rax, 0
  jmp .L147
  .L146:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L148
  mov rax, 0
  jmp .L149
  .L148:
  cmp qword ptr [rbp-48], 1
  jne .L150
  .L148x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L152
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+72]
  jmp .L153
  .L152:
  call rt_trap_impossible
  .L153:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L154
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov rdx, [rbp-160]
  mov rax, [rdx+24]
  mov rdx, [rbp-160]
  mov rax, [rdx+32]
  mov rdx, [rbp-160]
  mov rax, [rdx+40]
  mov rdx, [rbp-160]
  mov rax, [rdx+48]
  mov rdx, [rbp-160]
  mov rax, [rdx+56]
  mov rdx, [rbp-160]
  mov rax, [rdx+64]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+72]
  jmp .L155
  .L154:
  call rt_trap_impossible
  .L155:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-248]
  call rt_eq_int
  test rax, rax
  je .L156
  mov rax, 1
  jmp .L157
  .L156:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L158
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov rdx, [rbp-256]
  mov rax, [rdx+24]
  mov rdx, [rbp-256]
  mov rax, [rdx+32]
  mov rdx, [rbp-256]
  mov rax, [rdx+40]
  mov rdx, [rbp-256]
  mov rax, [rdx+48]
  mov rdx, [rbp-256]
  mov rax, [rdx+56]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+64]
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+72]
  mov rax, [rbp-320]
  jmp .L159
  .L158:
  call rt_trap_impossible
  .L159:
  mov qword ptr [rbp-32], rax
  jmp .L145
  .L157:
  jmp .L151
  .L150:
  call rt_trap_impossible
  .L151:
  .L149:
  .L147:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L160:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Effect_x46_Core_x46_inChain
  test rax, rax
  je .L161
  mov rax, [rbp-32]
  jmp .L162
  .L161:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L163
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov rax, [rdx+64]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-192], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-200]
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  .L162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_findFrame
vuna_Base_x46_Effect_x46_Core_x46_findFrame:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L165:
  test r13, r13
  jg .L166
  .L165x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L167
  .L166:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L168
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L169
  .L168:
  cmp qword ptr [rbp-64], 1
  jne .L170
  .L168x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L172
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov rdx, [rbp-88]
  mov rax, [rdx+56]
  mov rdx, [rbp-88]
  mov rax, [rdx+64]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+72]
  mov rax, [rbp-104]
  jmp .L173
  .L172:
  call rt_trap_impossible
  .L173:
  mov qword ptr [rbp-176], rax
  mov r11, r12
  mov rdi, [rbp-176]
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L174
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L176
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+24]
  mov rdx, [rbp-192]
  mov rax, [rdx+32]
  mov rdx, [rbp-192]
  mov rax, [rdx+40]
  mov rdx, [rbp-192]
  mov rax, [rdx+48]
  mov rdx, [rbp-192]
  mov rax, [rdx+56]
  mov rdx, [rbp-192]
  mov rax, [rdx+64]
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+72]
  mov rax, [rbp-216]
  jmp .L177
  .L176:
  call rt_trap_impossible
  .L177:
  mov qword ptr [rbp-280], rax
  mov r11, rbx
  mov rdi, [rbp-280]
  mov rsi, r11
  call rt_eq_int
  jmp .L175
  .L174:
  mov rax, 0
  .L175:
  test rax, rax
  je .L178
  .L175x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L179
  .L178:
  sub r13, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 0
  jne .L180
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov rdx, [rbp-312]
  mov rax, [rdx+16]
  mov rdx, [rbp-312]
  mov rax, [rdx+24]
  mov rdx, [rbp-312]
  mov rax, [rdx+32]
  mov rdx, [rbp-312]
  mov rax, [rdx+40]
  mov rdx, [rbp-312]
  mov rax, [rdx+48]
  mov rdx, [rbp-312]
  mov rax, [rdx+56]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+64]
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+72]
  mov rax, [rbp-376]
  jmp .L181
  .L180:
  call rt_trap_impossible
  .L181:
  mov qword ptr [rbp-40], rax
  jmp .L165
  .L179:
  jmp .L171
  .L170:
  call rt_trap_impossible
  .L171:
  .L169:
  .L167:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_removeFrame
vuna_Base_x46_Effect_x46_Core_x46_removeFrame:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L182:
  mov rax, [rbp-16]
  test rax, rax
  jg .L183
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L184
  .L183:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L185
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L186
  .L185:
  cmp qword ptr [rbp-48], 1
  jne .L187
  .L185x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L189
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-72]
  mov rax, [rdx+40]
  mov rdx, [rbp-72]
  mov rax, [rdx+48]
  mov rdx, [rbp-72]
  mov rax, [rdx+56]
  mov rdx, [rbp-72]
  mov rax, [rdx+64]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+72]
  jmp .L190
  .L189:
  call rt_trap_impossible
  .L190:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L191
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov rdx, [rbp-168]
  mov rax, [rdx+40]
  mov rdx, [rbp-168]
  mov rax, [rdx+48]
  mov rdx, [rbp-168]
  mov rax, [rdx+56]
  mov rdx, [rbp-168]
  mov rax, [rdx+64]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+72]
  jmp .L192
  .L191:
  call rt_trap_impossible
  .L192:
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call rt_eq_int
  test rax, rax
  je .L193
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 0
  jne .L195
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rdx, [rbp-264]
  mov rax, [rdx+16]
  mov rdx, [rbp-264]
  mov rax, [rdx+24]
  mov rdx, [rbp-264]
  mov rax, [rdx+32]
  mov rdx, [rbp-264]
  mov rax, [rdx+40]
  mov rdx, [rbp-264]
  mov rax, [rdx+48]
  mov rdx, [rbp-264]
  mov rax, [rdx+56]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+64]
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+72]
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L196
  .L195:
  call rt_trap_impossible
  .L196:
  jmp .L194
  .L193:
  mov rax, [rbp-64]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 0
  jne .L197
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+32]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+40]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+48]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+56]
  mov rdx, [rbp-352]
  mov rax, [rdx+64]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+72]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 0
  jne .L199
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov rdx, [rbp-504]
  mov rax, [rdx+16]
  mov rdx, [rbp-504]
  mov rax, [rdx+24]
  mov rdx, [rbp-504]
  mov rax, [rdx+32]
  mov rdx, [rbp-504]
  mov rax, [rdx+40]
  mov rdx, [rbp-504]
  mov rax, [rdx+48]
  mov rdx, [rbp-504]
  mov rax, [rdx+56]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-504]
  mov rax, [rdx+64]
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+72]
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Base_x46_Effect_x46_Core_x46_removeFrame
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-616], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L194:
  jmp .L188
  .L187:
  call rt_trap_impossible
  .L188:
  .L186:
  .L184:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_dropCleanups
vuna_Base_x46_Effect_x46_Core_x46_dropCleanups:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L201:
  test r13, r13
  jg .L202
  .L201x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L203
  .L202:
  cmp rbx, r12
  jg .L204
  .L202x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L205
  .L204:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L206
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L207
  .L206:
  cmp qword ptr [rbp-104], 1
  jne .L208
  .L206x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L210
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L212
  mov rsi, [rbp-184]
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  jmp .L213
  .L212:
  sub rsp, 8
  mov rax, [rbp-184]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-176]
  call rt_apply
  add rsp, 16
  .L213:
  jmp .L211
  .L210:
  call rt_trap_impossible
  .L211:
  sub r13, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L201
  .L208:
  call rt_trap_impossible
  .L209:
  .L207:
  .L205:
  .L203:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter
vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Core_x46_frameKOuter
.globl vuna_Base_x46_Effect_x46_Core_x46_finish
vuna_Base_x46_Effect_x46_Core_x46_finish:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-96]
  call vuna_Base_x46_Effect_x46_Core_x46_dropCleanups
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-152]
  call vuna_Base_x46_Effect_x46_Core_x46_removeFrame
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-256], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter_1]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L215
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  mov rdi, [rbp-280]
  mov r11, [rdi]
  call r11
  jmp .L216
  .L215:
  mov rax, [rbp-296]
  push rax
  mov rax, [rbp-288]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-280]
  call rt_apply
  add rsp, 16
  .L216:
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_unwind
vuna_Base_x46_Effect_x46_Core_x46_unwind:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L217:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L218
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L220
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rax, [rbp-96]
  jmp .L221
  .L220:
  call rt_trap_impossible
  .L221:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call vuna_Base_x46_Effect_x46_Core_x46_samePrompt
  test rax, rax
  je .L222
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L224
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov rdx, [rbp-160]
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+32]
  mov rax, [rbp-192]
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L226
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-312]
  call vuna_Base_x46_Effect_x46_Core_x46_prependFree
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov rax, [rdx+40]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+48]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov rax, [rdx+56]
  mov qword ptr [rbp-368], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L228
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov rdx, [rbp-392]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-392]
  mov rax, [rdx+24]
  mov rdx, [rbp-392]
  mov rax, [rdx+32]
  mov rax, [rbp-416]
  jmp .L229
  .L228:
  call rt_trap_impossible
  .L229:
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L230
  mov rsi, [rbp-448]
  mov rdi, [rbp-440]
  mov r11, [rdi]
  call r11
  jmp .L231
  .L230:
  sub rsp, 8
  mov rax, [rbp-448]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-440]
  call rt_apply
  add rsp, 16
  .L231:
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  jmp .L223
  .L222:
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov rdx, [rbp-488]
  mov rcx, [rbp-496]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L223:
  jmp .L219
  .L218:
  cmp qword ptr [rbp-64], 0
  jne .L232
  .L218x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov rdx, [rbp-520]
  mov rcx, [rbp-528]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L232:
  call rt_trap_impossible
  .L233:
  .L219:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam237
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam237:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L238
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L238:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L239:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam240
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam240:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam241
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam241:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped
vuna_Base_x46_Effect_x46_Core_x46_machineScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L234:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L235
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameKey
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameName
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameRet
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameOpH
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam237]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam240_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rax, 1
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  call rt_add
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-384], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-408], rax
  mov rax, 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam241]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-408]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L242
  mov rsi, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov r11, [rdi]
  call r11
  jmp .L243
  .L242:
  mov rax, [rbp-432]
  push rax
  mov rax, [rbp-416]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-408]
  call rt_apply
  add rsp, 16
  .L243:
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-440]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L235:
  call rt_trap_impossible
  .L236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_runGo
vuna_Base_x46_Effect_x46_Core_x46_runGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L244:
  mov rax, rbx
  test rax, rax
  jg .L245
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_prim_fail
  .L245:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L247
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  jmp .L248
  .L247:
  cmp qword ptr [rbp-56], 7
  jne .L249
  .L247x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L249:
  cmp qword ptr [rbp-56], 1
  jne .L251
  .L249x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, r11
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  sub rbx, 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L251:
  cmp qword ptr [rbp-56], 2
  jne .L253
  .L251x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rdi, r11
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  sub rbx, 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L253:
  cmp qword ptr [rbp-56], 3
  jne .L255
  .L253x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rdi, r11
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  sub rbx, 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L255:
  cmp qword ptr [rbp-56], 4
  jne .L257
  .L255x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdi, r11
  mov rsi, [rbp-352]
  mov rdx, [rbp-360]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  sub rbx, 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L257:
  cmp qword ptr [rbp-56], 5
  jne .L259
  .L257x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rdi, r11
  mov rsi, [rbp-416]
  mov rdx, [rbp-424]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  sub rbx, 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L259:
  cmp qword ptr [rbp-56], 6
  jne .L261
  .L259x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-480], rax
  mov rdi, r11
  mov rsi, [rbp-472]
  mov rdx, [rbp-480]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  sub rbx, 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L261:
  cmp qword ptr [rbp-56], 8
  jne .L263
  .L261x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  mov rdi, r11
  mov rsi, [rbp-536]
  mov rdx, [rbp-544]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  sub rbx, 1
  mov rax, [rbp-560]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L263:
  cmp qword ptr [rbp-56], 9
  jne .L265
  .L263x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-608], rax
  mov rdi, r11
  mov rsi, [rbp-600]
  mov rdx, [rbp-608]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-616]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  sub rbx, 1
  mov rax, [rbp-624]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L265:
  cmp qword ptr [rbp-56], 10
  jne .L267
  .L265x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-704], rax
  mov rdi, r11
  mov rsi, [rbp-696]
  mov rdx, [rbp-704]
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  sub rbx, 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-32], rax
  jmp .L244
  .L267:
  call rt_trap_impossible
  .L268:
  .L266:
  .L264:
  .L262:
  .L260:
  .L258:
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L246:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam272
vuna_Base_x46_Effect_x46_Core_x46_step_lam272:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam289
vuna_Base_x46_Effect_x46_Core_x46_step_lam289:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam312
vuna_Base_x46_Effect_x46_Core_x46_step_lam312:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 10
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam313
vuna_Base_x46_Effect_x46_Core_x46_step_lam313:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam314
vuna_Base_x46_Effect_x46_Core_x46_step_lam314:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Effect_x46_Core_x46_machineScoped
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step
vuna_Base_x46_Effect_x46_Core_x46_step:
  push rbp
  mov rbp, rsp
  sub rsp, 3328
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L269:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L270
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rax, 1
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rbp-288]
  call rt_add
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-360], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-384], rax
  mov rax, 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam272]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L273
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov r11, [rdi]
  call r11
  jmp .L274
  .L273:
  mov rax, [rbp-408]
  push rax
  mov rax, [rbp-392]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-384]
  call rt_apply
  add rsp, 16
  .L274:
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  jmp .L271
  .L270:
  cmp qword ptr [rbp-48], 4
  jne .L275
  .L270x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L277
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-472]
  mov rsp, rbp
  pop rbp
  jmp rt_prim_fail
  .L277:
  cmp qword ptr [rbp-464], 1
  jne .L279
  .L277x:
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 0
  jne .L281
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov rdx, [rbp-488]
  mov rax, [rdx+24]
  mov rdx, [rbp-488]
  mov rax, [rdx+32]
  mov rdx, [rbp-488]
  mov rax, [rdx+40]
  mov rdx, [rbp-488]
  mov rax, [rdx+48]
  mov rdx, [rbp-488]
  mov rax, [rdx+56]
  mov rdx, [rbp-488]
  mov rax, [rdx+64]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+72]
  mov rax, [rbp-504]
  jmp .L282
  .L281:
  call rt_trap_impossible
  .L282:
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 0
  jne .L283
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  mov rdx, [rbp-584]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-584]
  mov rax, [rdx+24]
  mov rdx, [rbp-584]
  mov rax, [rdx+32]
  mov rdx, [rbp-584]
  mov rax, [rdx+40]
  mov rdx, [rbp-584]
  mov rax, [rdx+48]
  mov rdx, [rbp-584]
  mov rax, [rdx+56]
  mov rdx, [rbp-584]
  mov rax, [rdx+64]
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+72]
  mov rax, [rbp-608]
  jmp .L284
  .L283:
  call rt_trap_impossible
  .L284:
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 0
  jne .L285
  mov rdx, [rbp-680]
  mov rax, [rdx+8]
  mov rdx, [rbp-680]
  mov rax, [rdx+16]
  mov rdx, [rbp-680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-680]
  mov rax, [rdx+32]
  mov rdx, [rbp-680]
  mov rax, [rdx+40]
  mov rdx, [rbp-680]
  mov rax, [rdx+48]
  mov rdx, [rbp-680]
  mov rax, [rdx+56]
  mov rdx, [rbp-680]
  mov rax, [rdx+64]
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rax, [rdx+72]
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  jmp .L286
  .L285:
  call rt_trap_impossible
  .L286:
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L287
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov rdx, [rbp-776]
  mov rax, [rdx+16]
  mov rdx, [rbp-776]
  mov rax, [rdx+24]
  mov rdx, [rbp-776]
  mov rax, [rdx+32]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-776]
  mov rax, [rdx+40]
  mov rdx, [rbp-776]
  mov rax, [rdx+48]
  mov rdx, [rbp-776]
  mov rax, [rdx+56]
  mov rdx, [rbp-776]
  mov rax, [rdx+64]
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+72]
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  jmp .L288
  .L287:
  call rt_trap_impossible
  .L288:
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rax, [rdx]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-928], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-936]
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-960]
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rax, 1
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rsi, [rbp-1024]
  call rt_add
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-1096], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-1120], rax
  mov rax, 0
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam289]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L290
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r11, [rdi]
  call r11
  jmp .L291
  .L290:
  mov rax, [rbp-1144]
  push rax
  mov rax, [rbp-1128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-1120]
  call rt_apply
  add rsp, 16
  .L291:
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  jmp .L280
  .L279:
  call rt_trap_impossible
  .L280:
  .L278:
  jmp .L276
  .L275:
  cmp qword ptr [rbp-48], 2
  jne .L292
  .L275x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1200]
  mov rsi, [rbp-1208]
  mov rdx, [rbp-1216]
  mov rcx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  call vuna_Base_x46_Effect_x46_Core_x46_findFrame
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1248], rax
  cmp qword ptr [rbp-1248], 0
  jne .L294
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1256]
  mov rsp, rbp
  pop rbp
  jmp rt_prim_fail
  .L294:
  cmp qword ptr [rbp-1248], 1
  jne .L296
  .L294x:
  mov rdx, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L298
  mov rdx, [rbp-1280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+16]
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  jmp .L299
  .L298:
  cmp qword ptr [rbp-1288], 0
  jne .L300
  .L298x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rax, [rdx+24]
  jmp .L301
  .L300:
  call rt_trap_impossible
  .L301:
  .L299:
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 1
  jne .L302
  mov rdx, [rbp-1336]
  mov rax, [rdx+8]
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+16]
  jmp .L303
  .L302:
  cmp qword ptr [rbp-1344], 0
  jne .L304
  .L302x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+32]
  jmp .L305
  .L304:
  call rt_trap_impossible
  .L305:
  .L303:
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1384], rax
  mov rdx, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 1
  jne .L306
  mov rdx, [rbp-1392]
  mov rax, [rdx+8]
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rax, [rdx+24]
  jmp .L307
  .L306:
  cmp qword ptr [rbp-1400], 0
  jne .L308
  .L306x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1440], rax
  mov rax, 1
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rsi, [rbp-1448]
  call rt_add
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L307:
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1472], rax
  mov rax, 1
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rsi, [rbp-1480]
  call rt_add
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1528], rax
  mov rdx, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1568], rax
  mov rdx, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-1592], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1608], rax
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1632], rax
  cmp qword ptr [rbp-1632], 0
  jne .L310
  mov rdx, [rbp-1624]
  mov rax, [rdx+8]
  mov rdx, [rbp-1624]
  mov rax, [rdx+16]
  mov rdx, [rbp-1624]
  mov rax, [rdx+24]
  mov rdx, [rbp-1624]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1664], rax
  mov rdx, [rbp-1624]
  mov rax, [rdx+40]
  mov rdx, [rbp-1624]
  mov rax, [rdx+48]
  mov rdx, [rbp-1624]
  mov rax, [rdx+56]
  mov rdx, [rbp-1624]
  mov rax, [rdx+64]
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rax, [rdx+72]
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  jmp .L311
  .L310:
  call rt_trap_impossible
  .L311:
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1720], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam312]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam313]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1264]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam314]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1712]
  mov rax, [rax+8]
  cmp rax, 4
  jne .L315
  mov rsi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rcx, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov r8, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdi, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov r11, [rdi]
  call r11
  jmp .L316
  .L315:
  mov rax, [rbp-1768]
  push rax
  mov rax, [rbp-1752]
  push rax
  mov rax, [rbp-1736]
  push rax
  mov rax, [rbp-1720]
  push rax
  mov rdx, rsp
  mov rsi, 4
  mov rdi, [rbp-1712]
  call rt_apply
  add rsp, 32
  .L316:
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  jmp .L297
  .L296:
  call rt_trap_impossible
  .L297:
  .L295:
  jmp .L293
  .L292:
  cmp qword ptr [rbp-48], 10
  jne .L317
  .L292x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1800], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1808], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1816], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-1824], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1848], rax
  cmp qword ptr [rbp-1848], 0
  jne .L319
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1856], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1880], rax
  mov rdx, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1856]
  mov rsi, [rbp-1864]
  mov rdx, [rbp-1872]
  mov rcx, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L321
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1896], rax
  mov rdi, [rbp-1896]
  mov rsp, rbp
  pop rbp
  jmp rt_prim_fail
  .L321:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1904]
  mov rsi, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1944], rax
  mov rdx, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1960], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1984], rax
  mov rdx, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1960]
  mov rsi, [rbp-1968]
  mov rdx, [rbp-1976]
  mov rcx, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2008], rax
  mov rdx, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2024], rax
  mov rdx, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2040], rax
  mov rdx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2056], rax
  mov rdx, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2080], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2104]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L323
  mov rsi, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdi, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov r11, [rdi]
  call r11
  jmp .L324
  .L323:
  sub rsp, 8
  mov rax, [rbp-2112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2104]
  call rt_apply
  add rsp, 16
  .L324:
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2128]
  .L322:
  jmp .L320
  .L319:
  cmp qword ptr [rbp-1848], 1
  jne .L325
  .L319x:
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2168], rax
  mov rdx, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2144]
  mov rsi, [rbp-2152]
  mov rdx, [rbp-2160]
  mov rcx, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L327
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2184], rax
  mov rdi, [rbp-2184]
  mov rsp, rbp
  pop rbp
  jmp rt_prim_fail
  .L327:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdi, [rbp-2192]
  mov rsi, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rdx, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2248], rax
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-2264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, [rbp-2272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, [rbp-2288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-2312], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2328], rax
  mov rdx, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2336], rax
  mov rdi, [rbp-2304]
  mov rsi, [rbp-2312]
  mov rdx, [rbp-2320]
  mov rcx, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2352], rax
  mov rdx, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2368], rax
  mov rdx, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2384], rax
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2400], rax
  mov rdx, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2416], rax
  mov rdx, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2424], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2440], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-2448]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L329
  mov rsi, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rdi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov r11, [rdi]
  call r11
  jmp .L330
  .L329:
  sub rsp, 8
  mov rax, [rbp-2456]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2448]
  call rt_apply
  add rsp, 16
  .L330:
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2472]
  .L328:
  jmp .L326
  .L325:
  call rt_trap_impossible
  .L326:
  .L320:
  jmp .L318
  .L317:
  cmp qword ptr [rbp-48], 8
  jne .L331
  .L317x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2512], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2528], rax
  cmp qword ptr [rbp-2528], 0
  jne .L333
  mov rdx, [rbp-2520]
  mov rax, [rdx+8]
  mov rdx, [rbp-2520]
  mov rax, [rdx+16]
  mov rdx, [rbp-2520]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2552], rax
  mov rdx, [rbp-2520]
  mov rax, [rdx+32]
  mov rdx, [rbp-2520]
  mov rax, [rdx+40]
  mov rdx, [rbp-2520]
  mov rax, [rdx+48]
  mov rdx, [rbp-2520]
  mov rax, [rdx+56]
  mov rdx, [rbp-2520]
  mov rax, [rdx+64]
  mov rdx, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rax, [rdx+72]
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  jmp .L334
  .L333:
  call rt_trap_impossible
  .L334:
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2608]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L335
  mov rsi, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdi, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov r11, [rdi]
  call r11
  jmp .L336
  .L335:
  sub rsp, 8
  mov rax, [rbp-2616]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2608]
  call rt_apply
  add rsp, 16
  .L336:
  mov qword ptr [rbp-2624], rax
  mov rdi, [rbp-2496]
  mov rsi, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rcx, [rbp-2624]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_unwind
  .L331:
  cmp qword ptr [rbp-48], 9
  jne .L337
  .L331x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2664], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2672], rax
  mov rdi, [rbp-2648]
  mov rsi, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rcx, [rbp-2672]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_unwind
  .L337:
  cmp qword ptr [rbp-48], 6
  jne .L339
  .L337x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2688], rax
  mov rdx, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  cmp qword ptr [rbp-2704], 0
  jne .L341
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2720], rax
  mov rax, 0
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2720]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L343
  mov rsi, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdi, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov r11, [rdi]
  call r11
  jmp .L344
  .L343:
  sub rsp, 8
  mov rax, [rbp-2728]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2720]
  call rt_apply
  add rsp, 16
  .L344:
  mov qword ptr [rbp-2736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rdx, [rbp-2744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov rdx, [rbp-2744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  jmp .L342
  .L341:
  cmp qword ptr [rbp-2704], 1
  jne .L345
  .L341x:
  mov rdx, [rbp-2696]
  mov rax, [rdx+8]
  mov rdx, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2768], rax
  mov rdx, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2784], rax
  mov rdx, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2800], rax
  mov rdx, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2816], rax
  mov rdx, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2832], rax
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2848], rax
  mov rdx, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2872], rax
  mov rdx, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2880], rax
  mov rax, 1
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rsi, [rbp-2888]
  call rt_sub
  mov qword ptr [rbp-2896], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2896]
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2920], rax
  mov rax, 0
  mov qword ptr [rbp-2928], rax
  mov rax, [rbp-2920]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L347
  mov rsi, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdi, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov r11, [rdi]
  call r11
  jmp .L348
  .L347:
  sub rsp, 8
  mov rax, [rbp-2928]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2920]
  call rt_apply
  add rsp, 16
  .L348:
  mov qword ptr [rbp-2936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  jmp .L346
  .L345:
  call rt_trap_impossible
  .L346:
  .L342:
  jmp .L340
  .L339:
  cmp qword ptr [rbp-48], 5
  jne .L349
  .L339x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2952], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2968], rax
  mov rdx, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2984], rax
  mov rdx, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3000], rax
  mov rdx, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3016], rax
  mov rdx, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3032], rax
  mov rdx, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3048], rax
  mov rdx, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3072], rax
  mov rdx, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-3080], rax
  call rt_alloc32
  mov qword ptr [rbp-3088], rax
  mov rdx, [rbp-3088]
  mov qword ptr [rdx], 1
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3104], rax
  mov rdx, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-3112], rax
  mov rax, 1
  mov qword ptr [rbp-3120], rax
  mov rdi, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov rsi, [rbp-3120]
  call rt_add
  mov qword ptr [rbp-3128], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-3128]
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3144], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-3152], rax
  mov rax, 0
  mov qword ptr [rbp-3160], rax
  mov rax, [rbp-3152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L351
  mov rsi, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rdi, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov r11, [rdi]
  call r11
  jmp .L352
  .L351:
  sub rsp, 8
  mov rax, [rbp-3160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3152]
  call rt_apply
  add rsp, 16
  .L352:
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3176], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  jmp .L350
  .L349:
  cmp qword ptr [rbp-48], 1
  jne .L353
  .L349x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3184], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3200], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-3208]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L355
  mov rsi, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdi, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov r11, [rdi]
  call r11
  jmp .L356
  .L355:
  sub rsp, 8
  mov rax, [rbp-3216]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3208]
  call rt_apply
  add rsp, 16
  .L356:
  mov qword ptr [rbp-3224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov rdx, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  jmp .L354
  .L353:
  cmp qword ptr [rbp-48], 7
  jne .L357
  .L353x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  jmp .L358
  .L357:
  cmp qword ptr [rbp-48], 0
  jne .L359
  .L357x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3288], rax
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3304], rax
  mov rdx, [rbp-3304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rbp-3312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3320], rax
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rdx, [rbp-3320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov rdx, [rbp-3320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  jmp .L360
  .L359:
  call rt_trap_impossible
  .L360:
  .L358:
  .L354:
  .L350:
  .L340:
  .L338:
  .L332:
  .L318:
  .L293:
  .L276:
  .L271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineRun
vuna_Base_x46_Effect_x46_Core_x46_machineRun:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L361:
  mov rax, 1000000000
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_emptySt]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
.globl vuna_Base_x46_Effect_x46_Core_x46_runDetached
vuna_Base_x46_Effect_x46_Core_x46_runDetached:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L362:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L363
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1000000000
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+48]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+56]
  mov qword ptr [rbp-184], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L363:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.section .note.GNU-stack,"",@progbits
