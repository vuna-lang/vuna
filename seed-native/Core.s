.intel_syntax noprefix
.section .text
.globl vuna_Core_x46__x61__x61_
vuna_Core_x46__x61__x61_:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L3
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L3:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L4:
  jmp .L2
  .L1:
  call rt_trap_impossible
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46__x60_
vuna_Core_x46__x60_:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L6
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L8
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L8:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L9:
  jmp .L7
  .L6:
  call rt_trap_impossible
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46__x60__x61_
vuna_Core_x46__x60__x61_:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L11
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L13
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L13:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L14:
  jmp .L12
  .L11:
  call rt_trap_impossible
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46__x43_
vuna_Core_x46__x43_:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L16
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L18
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L18:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L19:
  jmp .L17
  .L16:
  call rt_trap_impossible
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_show
vuna_Core_x46_show:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L21
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L23
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L23:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L24:
  jmp .L22
  .L21:
  call rt_trap_impossible
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_fmap
vuna_Core_x46_fmap:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L26
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L28
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L28:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L29:
  jmp .L27
  .L26:
  call rt_trap_impossible
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_pure
vuna_Core_x46_pure:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L30:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L31
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L33
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L33:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L34:
  jmp .L32
  .L31:
  call rt_trap_impossible
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46__x62__x62__x61_
vuna_Core_x46__x62__x62__x61_:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L35:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L36
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L38
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L38:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L39:
  jmp .L37
  .L36:
  call rt_trap_impossible
  .L37:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_interp
vuna_Core_x46_interp:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L41
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L43
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L43:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L44:
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_not
vuna_Core_x46_not:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L45:
  mov rax, rdi
  xor rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_vecToList
vuna_Core_x46_vecToList:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L46:
  mov rdi, [rbp-16]
  call rt_array_length
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L47
  lea rax, [rip + rt_zero_ctor]
  jmp .L48
  .L47:
  mov rdi, [rbp-16]
  mov rsi, 0
  call rt_array_get
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, 0
  call rt_array_remove_at
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L48:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_effPrim
vuna_Core_x46_effPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L49:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_runThunk
vuna_Core_x46_runThunk:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L50:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Core_x46_runThunk
vuna_gv_Core_x46_runThunk:
  mov rdi, rsi
  jmp vuna_Core_x46_runThunk
.globl vuna_Core_x46_effThunk
vuna_Core_x46_effThunk:
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_runThunk_1]
  ret
.globl vuna_Core_x46_runEff_lam52
vuna_Core_x46_runEff_lam52:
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_runEff
vuna_Core_x46_runEff:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_runEff_lam52_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L53
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L54
  .L53:
  mov rax, [rbp-40]
  push rax
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L54:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_gv_Core_x46_runEff
vuna_gv_Core_x46_runEff:
  mov rdi, rsi
  jmp vuna_Core_x46_runEff
.globl vuna_Core_x46_effRun
vuna_Core_x46_effRun:
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_runEff_1]
  ret
.globl vuna_Core_x46_runMain_lam56
vuna_Core_x46_runMain_lam56:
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_runMain
vuna_Core_x46_runMain:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_runMain_lam56_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L57
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L58
  .L57:
  mov rax, [rbp-40]
  push rax
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L58:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_Core_x46_sendCoreId_lam60
vuna_Core_x46_sendCoreId_lam60:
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
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_sendCoreId
vuna_Core_x46_sendCoreId:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L59:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Core_x46_sendCoreId_lam60]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_lam62
vuna_Core_x46_handleCoreAtId_lam62:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId
vuna_Core_x46_handleCoreAtId:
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
  .L61:
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Core_x46_handleCoreAtId_lam62]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_liftA2_x36_s0_lam66
vuna_Core_x46_liftA2_x36_s0_lam66:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rax, rdx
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
.globl vuna_Core_x46_liftA2_x36_s0
vuna_Core_x46_liftA2_x36_s0:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L64
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_liftA2_x36_s0_lam66_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L67
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L67:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 32
  .L68:
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_x36_s33_lam72
vuna_Core_x46_handleCoreAtId_x36_s33_lam72:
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
.globl vuna_Core_x46_handleCoreAtId_x36_s33_lam71
vuna_Core_x46_handleCoreAtId_x36_s33_lam71:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Core_x46_handleCoreAtId_x36_s33_lam72]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_x36_s33_lam70
vuna_Core_x46_handleCoreAtId_x36_s33_lam70:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_handleCoreAtId_x36_s33_lam71_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_x36_s33
vuna_Core_x46_handleCoreAtId_x36_s33:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L69:
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Core_x46_handleCoreAtId_x36_s33_lam70]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_x36_s34_lam74
vuna_Core_x46_handleCoreAtId_x36_s34_lam74:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_x36_s34
vuna_Core_x46_handleCoreAtId_x36_s34:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L73:
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Core_x46_handleCoreAtId_x36_s34_lam74]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
