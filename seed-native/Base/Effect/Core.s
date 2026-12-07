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
.globl vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam1
vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Vuna_x46_Core_x46_effRun]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Core_x46_effRun]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L2
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L3
  .L2:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L3:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L4
  mov rsi, [rbp-56]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L4:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L5:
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
  .L0:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_joinEff_lam1]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_effPrim
.globl vuna_Base_x46_Effect_x46_Core_x46_dropEffHead
vuna_Base_x46_Effect_x46_Core_x46_dropEffHead:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rax, [rip + rt_caf_Vuna_x46_Core_x46_effThunk]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L7
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L8
  .L7:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L8:
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_effPrim
.globl vuna_Base_x46_Effect_x46_Core_x46_raise
vuna_Base_x46_Effect_x46_Core_x46_raise:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  mov rax, [rip + rt_caf_Vuna_x46_Core_x46_effThunk]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L10
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L11
  .L10:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L11:
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_effPrim
.globl vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam13
vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam13:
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  .L12:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_pushCleanup_lam13]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam14
vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam14:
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
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_popCleanup
vuna_Base_x46_Effect_x46_Core_x46_popCleanup:
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam14_2]
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam17
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam17:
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
  jne .L18
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L19
  .L18:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L19:
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_runEff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam28
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam28:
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam27
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam27:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam28]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30:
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L31
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L32
  .L31:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam30]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L33
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L34
  .L33:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L34:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam24
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam24:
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
  jne .L25
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L26
  .L25:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L26:
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam27]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam29]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36:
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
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
  call r11
  jmp .L38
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
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam35
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam35:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam36]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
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
  call r11
  jmp .L40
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
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam23
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam23:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam24]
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam35]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42:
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L43
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L44
  .L43:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L44:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam42]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L45
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L46
  .L45:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam20
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam20:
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
  jne .L21
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L22
  .L21:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L22:
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam23]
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
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam41]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam48
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam48:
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L49
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L50
  .L49:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam47
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam47:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L51
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L52
  .L51:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L52:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam16
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam16:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam17]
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
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_pushCleanup
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam20]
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
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam47]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam54
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam54:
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L55
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L56
  .L55:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L56:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_bracket_lam53
vuna_Base_x46_Effect_x46_Core_x46_bracket_lam53:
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
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam54]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L57
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L58
  .L57:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L58:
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
  .L15:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_bracket_lam53]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam60
vuna_Base_x46_Effect_x46_Core_x46_finally_lam60:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam61
vuna_Base_x46_Effect_x46_Core_x46_finally_lam61:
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
.globl vuna_Base_x46_Effect_x46_Core_x46_finally_lam62
vuna_Base_x46_Effect_x46_Core_x46_finally_lam62:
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
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_finally_lam60_2]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam61]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_finally_lam62]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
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
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  mov rax, 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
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
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L64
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
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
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
  .L66:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L67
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
  jmp .L68
  .L67:
  call rt_trap_impossible
  .L68:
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
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L70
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
  jmp .L71
  .L70:
  call rt_trap_impossible
  .L71:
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
  .L72:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L73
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
  jmp .L74
  .L73:
  call rt_trap_impossible
  .L74:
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
  .L75:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L76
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
  jmp .L77
  .L76:
  call rt_trap_impossible
  .L77:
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
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L79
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
  jmp .L80
  .L79:
  call rt_trap_impossible
  .L80:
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
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L81:
  test r13, r13
  jg .L82
  .L81x:
  mov rax, 0
  jmp .L83
  .L82:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L84
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  cmp rax, r12
  jne .L86
  xor rax, rax
  mov r11, rbx
  mov r10, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp r11, r10
  setle al
  jmp .L87
  .L86:
  sub r13, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L81
  .L87:
  jmp .L85
  .L84:
  cmp qword ptr [rbp-56], 0
  jne .L88
  .L84x:
  mov rax, 0
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L85:
  .L83:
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
  .L90:
  mov rax, [rbp-16]
  test rax, rax
  jg .L91
  mov rax, 0
  jmp .L92
  .L91:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L93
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_usedEpochSmall
  .L93:
  cmp qword ptr [rbp-56], 1
  jne .L95
  .L93x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov rdx, [rbp-24]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L97
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  xor rax, rax
  mov r11, [rbp-32]
  mov r10, [rbp-128]
  cmp r11, r10
  setle al
  jmp .L98
  .L97:
  cmp qword ptr [rbp-120], 0
  jne .L99
  .L97x:
  mov rax, 0
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L98:
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L94:
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_tailSlot
vuna_Base_x46_Effect_x46_Core_x46_tailSlot:
  mov rax, -1
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  .L101:
  mov rax, [rbp-16]
  test rax, rax
  jg .L102
  mov qword ptr [rbp-48], rbx
  mov qword ptr [rbp-56], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-88], 0
  jmp .L103
  .L102:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L104
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  cmp rax, rbx
  jne .L106
  mov qword ptr [rbp-152], rbx
  mov qword ptr [rbp-160], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L107
  .L106:
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov r11, rbx
  mov r10, r12
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L107:
  jmp .L105
  .L104:
  cmp qword ptr [rbp-104], 0
  jne .L108
  .L104x:
  mov qword ptr [rbp-280], rbx
  mov qword ptr [rbp-288], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, rbx
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L109
  .L108:
  call rt_trap_impossible
  .L109:
  .L105:
  .L103:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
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
  .L110:
  mov rax, [rbp-16]
  test rax, rax
  jg .L111
  mov rax, 0
  jmp .L112
  .L111:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L113
  mov rax, 0
  jmp .L114
  .L113:
  cmp qword ptr [rbp-40], 1
  jne .L115
  .L113x:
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
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedLen
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L115:
  call rt_trap_impossible
  .L116:
  .L114:
  .L112:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_markUsed
vuna_Base_x46_Effect_x46_Core_x46_markUsed:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L117:
  test r13, r13
  jg .L118
  .L117x:
  mov qword ptr [rbp-48], r12
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, r12
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L119
  .L118:
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L120
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_markUsedSmall
  mov qword ptr [rbp-168], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_usedLen
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_usedSmallLimit]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L122
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov rdx, [rbp-168]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L123
  .L122:
  mov rax, [rbp-168]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L123:
  jmp .L121
  .L120:
  cmp qword ptr [rbp-120], 1
  jne .L124
  .L120x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov rdx, r12
  mov rcx, rbx
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L125
  .L124:
  call rt_trap_impossible
  .L125:
  .L121:
  .L119:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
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
  .L126:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L128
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
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L130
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
  jmp .L131
  .L130:
  call rt_trap_impossible
  .L131:
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-120]
  mov rsi, rax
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
  .L132:
  test rbx, rbx
  jg .L133
  .L132x:
  mov rax, 0
  jmp .L134
  .L133:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L135
  mov rax, 0
  jmp .L136
  .L135:
  cmp qword ptr [rbp-48], 1
  jne .L137
  .L135x:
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
  jne .L139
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
  jmp .L140
  .L139:
  call rt_trap_impossible
  .L140:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L141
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
  jmp .L142
  .L141:
  call rt_trap_impossible
  .L142:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L143
  mov rax, 1
  jmp .L144
  .L143:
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
  jne .L145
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
  jmp .L146
  .L145:
  call rt_trap_impossible
  .L146:
  mov qword ptr [rbp-32], rax
  jmp .L132
  .L144:
  jmp .L138
  .L137:
  call rt_trap_impossible
  .L138:
  .L136:
  .L134:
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
  .L147:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Effect_x46_Core_x46_inChain
  test rax, rax
  je .L148
  mov rax, [rbp-32]
  jmp .L149
  .L148:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L150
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
  mov rdx, rax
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
  mov rax, rdx
  jmp .L151
  .L150:
  call rt_trap_impossible
  .L151:
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L149:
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
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L152:
  test r13, r13
  jg .L153
  .L152x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L154
  .L153:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L155
  lea rax, [rip + rt_zero_ctor]
  jmp .L156
  .L155:
  cmp qword ptr [rbp-56], 1
  jne .L157
  .L155x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L159
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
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
  mov rax, [rbp-88]
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  mov qword ptr [rbp-160], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L161
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L163
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov rdx, [rbp-176]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+24]
  mov rdx, [rbp-176]
  mov rax, [rdx+32]
  mov rdx, [rbp-176]
  mov rax, [rdx+40]
  mov rdx, [rbp-176]
  mov rax, [rdx+48]
  mov rdx, [rbp-176]
  mov rax, [rdx+56]
  mov rdx, [rbp-176]
  mov rax, [rdx+64]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+72]
  mov rax, [rbp-200]
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  mov qword ptr [rbp-264], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  jmp .L162
  .L161:
  mov rax, 0
  .L162:
  test rax, rax
  je .L165
  .L162x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L166
  .L165:
  sub r13, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L167
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov rdx, [rbp-296]
  mov rax, [rdx+16]
  mov rdx, [rbp-296]
  mov rax, [rdx+24]
  mov rdx, [rbp-296]
  mov rax, [rdx+32]
  mov rdx, [rbp-296]
  mov rax, [rdx+40]
  mov rdx, [rbp-296]
  mov rax, [rdx+48]
  mov rdx, [rbp-296]
  mov rax, [rdx+56]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-296]
  mov rax, [rdx+64]
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+72]
  mov rax, [rbp-360]
  jmp .L168
  .L167:
  call rt_trap_impossible
  .L168:
  mov qword ptr [rbp-40], rax
  jmp .L152
  .L166:
  jmp .L158
  .L157:
  call rt_trap_impossible
  .L158:
  .L156:
  .L154:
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
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-408], 0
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L169:
  mov rax, [rbp-16]
  test rax, rax
  jg .L170
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L171
  .L170:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L172
  lea rax, [rip + rt_zero_ctor]
  jmp .L173
  .L172:
  cmp qword ptr [rbp-48], 1
  jne .L174
  .L172x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L176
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
  jmp .L177
  .L176:
  call rt_trap_impossible
  .L177:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L178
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
  jmp .L179
  .L178:
  call rt_trap_impossible
  .L179:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call rt_eq_int
  test rax, rax
  je .L180
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L182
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
  mov qword ptr [rbp-320], 0
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  jmp .L181
  .L180:
  mov rax, [rbp-56]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L184
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+32]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+40]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+48]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+56]
  mov rdx, [rbp-344]
  mov rax, [rdx+64]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+72]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L186
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rdx, [rbp-496]
  mov rax, [rdx+16]
  mov rdx, [rbp-496]
  mov rax, [rdx+24]
  mov rdx, [rbp-496]
  mov rax, [rdx+32]
  mov rdx, [rbp-496]
  mov rax, [rdx+40]
  mov rdx, [rbp-496]
  mov rax, [rdx+48]
  mov rdx, [rbp-496]
  mov rax, [rdx+56]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-496]
  mov rax, [rdx+64]
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+72]
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  jmp .L187
  .L186:
  call rt_trap_impossible
  .L187:
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, rax
  mov qword ptr [rbp-584], 0
  call vuna_Base_x46_Effect_x46_Core_x46_removeFrame
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-608], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L185
  .L184:
  call rt_trap_impossible
  .L185:
  .L181:
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L173:
  .L171:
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
  .L188:
  test r13, r13
  jg .L189
  .L188x:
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
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L190
  .L189:
  cmp rbx, r12
  jg .L191
  .L189x:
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
  mov rax, rbx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L192
  .L191:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L193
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
  mov rax, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L194
  .L193:
  cmp qword ptr [rbp-104], 1
  jne .L195
  .L193x:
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
  jne .L197
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L199
  mov rsi, [rbp-184]
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  jmp .L200
  .L199:
  sub rsp, 8
  mov rax, [rbp-184]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-176]
  call rt_apply
  add rsp, 16
  .L200:
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  sub r13, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L188
  .L195:
  call rt_trap_impossible
  .L196:
  .L194:
  .L192:
  .L190:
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
  .L201:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_frameCleanDepth
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_dropCleanups
  mov qword ptr [rbp-104], rax
  mov rdx, rax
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_removeFrame
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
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
  mov qword ptr [rbp-272], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter_1]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L202
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  mov rdi, [rbp-280]
  mov r11, [rdi]
  call r11
  jmp .L203
  .L202:
  mov rax, [rbp-296]
  push rax
  mov rax, [rbp-288]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-280]
  call rt_apply
  add rsp, 16
  .L203:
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
  mov rax, rdx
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
  .L204:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L205
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L207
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
  jmp .L208
  .L207:
  call rt_trap_impossible
  .L208:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_samePrompt
  test rax, rax
  je .L209
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L211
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
  jmp .L212
  .L211:
  call rt_trap_impossible
  .L212:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L213
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Core_x46_prependFree
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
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
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L215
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
  jmp .L216
  .L215:
  call rt_trap_impossible
  .L216:
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L217
  mov rsi, [rbp-448]
  mov rdi, [rbp-440]
  mov r11, [rdi]
  call r11
  jmp .L218
  .L217:
  sub rsp, 8
  mov rax, [rbp-448]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-440]
  call rt_apply
  add rsp, 16
  .L218:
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
  mov rax, rdx
  jmp .L210
  .L209:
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L210:
  jmp .L206
  .L205:
  cmp qword ptr [rbp-64], 0
  jne .L219
  .L205x:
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_finish
  .L219:
  call rt_trap_impossible
  .L220:
  .L206:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam224
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam224:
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
  jne .L225
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L225:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L226:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam227
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam227:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam228
vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam228:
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
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineScoped
vuna_Base_x46_Effect_x46_Core_x46_machineScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L221:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L222
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameKey
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameName
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameRet
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Effect_x46_Core_x46_frameOpH
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam224]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam227_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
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
  mov rdx, rax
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
  mov rax, rdx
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
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rax, 1
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-376], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-400], rax
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam228]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-400]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L229
  mov rsi, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r11, [rdi]
  call r11
  jmp .L230
  .L229:
  mov rax, [rbp-424]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L230:
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L222:
  call rt_trap_impossible
  .L223:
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
  .L231:
  test rbx, rbx
  jg .L232
  .L231x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_prim_fail
  .L232:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L234
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  jmp .L235
  .L234:
  cmp qword ptr [rbp-56], 7
  jne .L236
  .L234x:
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
  jmp .L231
  .L236:
  cmp qword ptr [rbp-56], 1
  jne .L238
  .L236x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-128], rax
  mov rdx, rax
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
  jmp .L231
  .L238:
  cmp qword ptr [rbp-56], 2
  jne .L240
  .L238x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-208], rax
  mov rdx, rax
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
  jmp .L231
  .L240:
  cmp qword ptr [rbp-56], 3
  jne .L242
  .L240x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-304], rax
  mov rdx, rax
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
  jmp .L231
  .L242:
  cmp qword ptr [rbp-56], 4
  jne .L244
  .L242x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-368], rax
  mov rdx, rax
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
  jmp .L231
  .L244:
  cmp qword ptr [rbp-56], 5
  jne .L246
  .L244x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-432], rax
  mov rdx, rax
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
  jmp .L231
  .L246:
  cmp qword ptr [rbp-56], 6
  jne .L248
  .L246x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-488], rax
  mov rdx, rax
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
  jmp .L231
  .L248:
  cmp qword ptr [rbp-56], 8
  jne .L250
  .L248x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-552], rax
  mov rdx, rax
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
  jmp .L231
  .L250:
  cmp qword ptr [rbp-56], 9
  jne .L252
  .L250x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-616], rax
  mov rdx, rax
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
  jmp .L231
  .L252:
  cmp qword ptr [rbp-56], 10
  jne .L254
  .L252x:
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
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Core_x46_step
  mov qword ptr [rbp-712], rax
  mov rdx, rax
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
  jmp .L231
  .L254:
  call rt_trap_impossible
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  .L233:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam259
vuna_Base_x46_Effect_x46_Core_x46_step_lam259:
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
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam276
vuna_Base_x46_Effect_x46_Core_x46_step_lam276:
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
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam299
vuna_Base_x46_Effect_x46_Core_x46_step_lam299:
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
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  mov rdx, rax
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
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam300
vuna_Base_x46_Effect_x46_Core_x46_step_lam300:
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
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step_lam301
vuna_Base_x46_Effect_x46_Core_x46_step_lam301:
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
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Effect_x46_Core_x46_machineScoped
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_step
vuna_Base_x46_Effect_x46_Core_x46_step:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3328
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1488], 0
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
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L256:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L257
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
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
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
  mov rdx, rax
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
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rax, 1
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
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
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-384], rax
  mov rax, 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam259]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L260
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov r11, [rdi]
  call r11
  jmp .L261
  .L260:
  mov rax, [rbp-408]
  push rax
  mov rax, [rbp-392]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-384]
  call rt_apply
  add rsp, 16
  .L261:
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
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L258
  .L257:
  cmp rbx, 4
  jne .L262
  .L257x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rbp-448], 0
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L264
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L264:
  cmp qword ptr [rbp-464], 1
  jne .L266
  .L264x:
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 0
  jne .L268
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
  jmp .L269
  .L268:
  call rt_trap_impossible
  .L269:
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 0
  jne .L270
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
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 0
  jne .L272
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
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L274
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
  jmp .L275
  .L274:
  call rt_trap_impossible
  .L275:
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rbp-888], 0
  mov rax, [rdx]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-920], rax
  mov rdx, rax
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
  mov rdx, rax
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
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rbp-1008], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rax, 1
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rbp-1056], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rbp-1072], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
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
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-1120], rax
  mov rax, 0
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam276]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L277
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r11, [rdi]
  call r11
  jmp .L278
  .L277:
  mov rax, [rbp-1144]
  push rax
  mov rax, [rbp-1128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-1120]
  call rt_apply
  add rsp, 16
  .L278:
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
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L267
  .L266:
  call rt_trap_impossible
  .L267:
  .L265:
  jmp .L263
  .L262:
  cmp rbx, 2
  jne .L279
  .L262x:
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
  mov rax, r12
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
  mov rdx, rax
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1200]
  mov rsi, [rbp-1208]
  mov rdx, [rbp-1216]
  mov rcx, rax
  mov qword ptr [rbp-1232], 0
  call vuna_Base_x46_Effect_x46_Core_x46_findFrame
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1248], rax
  cmp qword ptr [rbp-1248], 0
  jne .L281
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1256], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L281:
  cmp qword ptr [rbp-1248], 1
  jne .L283
  .L281x:
  mov rdx, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rbp-1272], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L285
  mov rdx, [rbp-1280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+16]
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  jmp .L286
  .L285:
  cmp qword ptr [rbp-1288], 0
  jne .L287
  .L285x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rbp-1312], 0
  mov rax, [rdx+24]
  jmp .L288
  .L287:
  call rt_trap_impossible
  .L288:
  .L286:
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 1
  jne .L289
  mov rdx, [rbp-1336]
  mov rax, [rdx+8]
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+16]
  jmp .L290
  .L289:
  cmp qword ptr [rbp-1344], 0
  jne .L291
  .L289x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+32]
  jmp .L292
  .L291:
  call rt_trap_impossible
  .L292:
  .L290:
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rbp-1384], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 1
  jne .L293
  mov rdx, [rbp-1392]
  mov rax, [rdx+8]
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rbp-1424], 0
  mov rax, [rdx+24]
  jmp .L294
  .L293:
  cmp qword ptr [rbp-1400], 0
  jne .L295
  .L293x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1440], rax
  mov rax, 1
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rsi, rax
  call rt_add
  jmp .L296
  .L295:
  call rt_trap_impossible
  .L296:
  .L294:
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1472], rax
  mov rax, 1
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rsi, rax
  call rt_add
  mov r15, rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rbp-1496], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rbp-1512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rbp-1528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1552], rax
  mov qword ptr [rbp-1560], r15
  mov rax, [rbp-24]
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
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
  mov rax, r15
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
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1608], rax
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1632], rax
  cmp qword ptr [rbp-1632], 0
  jne .L297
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
  jmp .L298
  .L297:
  call rt_trap_impossible
  .L298:
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1720], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam299]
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
  mov rax, r15
  mov r15, 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam300]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1264]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Core_x46_step_lam301]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], 1
  mov rax, r12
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
  mov rax, rdx
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1712]
  mov rax, [rax+8]
  cmp rax, 4
  jne .L302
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
  jmp .L303
  .L302:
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
  .L303:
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
  mov rax, rdx
  mov qword ptr [rbp-1784], 0
  jmp .L284
  .L283:
  call rt_trap_impossible
  .L284:
  .L282:
  jmp .L280
  .L279:
  cmp rbx, 10
  jne .L304
  .L279x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1800], rax
  mov rdx, [rbp-40]
  mov r14, [rdx+24]
  mov rdx, [rbp-40]
  mov r13, [rdx+32]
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
  jne .L306
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1856], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-1864], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rbp-1880], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1856]
  mov rsi, [rbp-1864]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1888], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L308
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1896], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L308:
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rbp-1920], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1904]
  mov rsi, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, rax
  mov qword ptr [rbp-1928], 0
  call vuna_Base_x46_Effect_x46_Core_x46_reinstallIfMissing
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rbp-1944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1952], rax
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1960], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot]
  mov qword ptr [rbp-1968], rax
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rbp-1984], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1960]
  mov rsi, [rbp-1968]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1992], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rbp-2024], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rbp-2056], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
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
  mov rax, rdx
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
  jne .L310
  mov rsi, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdi, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov r11, [rdi]
  call r11
  jmp .L311
  .L310:
  sub rsp, 8
  mov rax, [rbp-2112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2104]
  call rt_apply
  add rsp, 16
  .L311:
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
  mov rax, rdx
  .L309:
  jmp .L307
  .L306:
  cmp qword ptr [rbp-1848], 1
  jne .L312
  .L306x:
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2144], rax
  mov r11, r14
  mov r10, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rbp-2168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2144]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-2176], 0
  call vuna_Base_x46_Effect_x46_Core_x46_usedEpoch
  test rax, rax
  je .L314
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2184], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_prim_fail
  .L314:
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2216], rax
  mov rdi, [rbp-2192]
  mov rsi, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rdx, rax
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
  mov rdx, rax
  mov qword ptr [rbp-2248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov qword ptr [rbp-2264], r14
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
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
  mov rax, r14
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2296], rax
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2304], rax
  mov r11, r14
  mov r10, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rbp-2328], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2336], rax
  mov rdi, [rbp-2304]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-2336], 0
  call vuna_Base_x46_Effect_x46_Core_x46_markUsed
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rbp-2352], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rbp-2400], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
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
  mov rax, rdx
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
  jne .L316
  mov rsi, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rdi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov r11, [rdi]
  call r11
  jmp .L317
  .L316:
  sub rsp, 8
  mov rax, [rbp-2456]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2448]
  call rt_apply
  add rsp, 16
  .L317:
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
  mov rax, rdx
  .L315:
  jmp .L313
  .L312:
  call rt_trap_impossible
  .L313:
  .L307:
  jmp .L305
  .L304:
  cmp rbx, 8
  jne .L318
  .L304x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2488], rax
  mov qword ptr [rbp-2496], r12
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
  jne .L320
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
  jmp .L321
  .L320:
  call rt_trap_impossible
  .L321:
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2608]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L322
  mov rsi, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdi, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov r11, [rdi]
  call r11
  jmp .L323
  .L322:
  sub rsp, 8
  mov rax, [rbp-2616]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2608]
  call rt_apply
  add rsp, 16
  .L323:
  mov qword ptr [rbp-2624], rax
  mov rdi, [rbp-2496]
  mov rsi, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_unwind
  .L318:
  cmp rbx, 9
  jne .L324
  .L318x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2640], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2664], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2672], rax
  mov rdi, r11
  mov rsi, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Effect_x46_Core_x46_unwind
  .L324:
  cmp rbx, 6
  jne .L326
  .L324x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rbp-2688], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  cmp qword ptr [rbp-2704], 0
  jne .L328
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
  jne .L330
  mov rsi, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdi, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov r11, [rdi]
  call r11
  jmp .L331
  .L330:
  sub rsp, 8
  mov rax, [rbp-2728]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2720]
  call rt_apply
  add rsp, 16
  .L331:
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
  mov rax, rdx
  mov qword ptr [rbp-2744], 0
  jmp .L329
  .L328:
  cmp qword ptr [rbp-2704], 1
  jne .L332
  .L328x:
  mov rdx, [rbp-2696]
  mov rax, [rdx+8]
  mov rdx, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rbp-2768], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rbp-2784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rbp-2800], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2848], rax
  mov rdx, rax
  mov qword ptr [rbp-2848], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rbp-2872], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-2880], rax
  mov rax, 1
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rsi, rax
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
  mov rax, rdx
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
  jne .L334
  mov rsi, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdi, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov r11, [rdi]
  call r11
  jmp .L335
  .L334:
  sub rsp, 8
  mov rax, [rbp-2928]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-2920]
  call rt_apply
  add rsp, 16
  .L335:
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
  mov rax, rdx
  mov qword ptr [rbp-2944], 0
  jmp .L333
  .L332:
  call rt_trap_impossible
  .L333:
  .L329:
  jmp .L327
  .L326:
  cmp rbx, 5
  jne .L336
  .L326x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2952], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rbp-2968], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rbp-2984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rbp-3000], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rbp-3016], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rbp-3032], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rbp-3072], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-3080], rax
  call rt_alloc32
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov rdx, [rbp-3088]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rbp-3104], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-3112], rax
  mov rax, 1
  mov qword ptr [rbp-3120], rax
  mov rdi, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov rsi, rax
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
  mov rax, rdx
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
  jne .L338
  mov rsi, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rdi, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov r11, [rdi]
  call r11
  jmp .L339
  .L338:
  sub rsp, 8
  mov rax, [rbp-3160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3152]
  call rt_apply
  add rsp, 16
  .L339:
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
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  jmp .L337
  .L336:
  cmp rbx, 1
  jne .L340
  .L336x:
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
  jne .L342
  mov rsi, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdi, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov r11, [rdi]
  call r11
  jmp .L343
  .L342:
  sub rsp, 8
  mov rax, [rbp-3216]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-3208]
  call rt_apply
  add rsp, 16
  .L343:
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
  mov rax, rdx
  mov qword ptr [rbp-3232], 0
  jmp .L341
  .L340:
  cmp rbx, 7
  jne .L344
  .L340x:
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
  mov rax, rdx
  mov qword ptr [rbp-3272], 0
  jmp .L345
  .L344:
  test rbx, rbx
  jne .L346
  .L344x:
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-3320], 0
  jmp .L347
  .L346:
  call rt_trap_impossible
  .L347:
  .L345:
  .L341:
  .L337:
  .L327:
  .L325:
  .L319:
  .L305:
  .L280:
  .L263:
  .L258:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Core_x46_machineRun
vuna_Base_x46_Effect_x46_Core_x46_machineRun:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L348:
  mov rax, 1000000000
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Core_x46_emptySt]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
.globl vuna_Base_x46_Effect_x46_Core_x46_runDetached
vuna_Base_x46_Effect_x46_Core_x46_runDetached:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L349:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L350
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-176], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-192]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_runGo
  .L350:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.section .note.GNU-stack,"",@progbits
