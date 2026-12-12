.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 8
  .ascii "Core.==\000"
.Llit_1:
  .quad 8
  .ascii "Core./=\000"
.Llit_2:
  .quad 7
  .ascii "Core.<\000"
.Llit_3:
  .quad 8
  .ascii "Core.<=\000"
.Llit_4:
  .quad 7
  .ascii "Core.+\000"
.Llit_5:
  .quad 10
  .ascii "Core.fmap\000"
.Llit_6:
  .quad 10
  .ascii "Core.pure\000"
.Llit_7:
  .quad 9
  .ascii "Core.>>=\000"
.Llit_8:
  .quad 12
  .ascii "Core.interp\000"
.Llit_9:
  .quad 18
  .ascii "Core.liftA2$s9320\000"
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
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46__x47__x61_
vuna_Core_x46__x47__x61_:
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L8
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L8:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L9:
  jmp .L7
  .L6:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L7:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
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
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L12:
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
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
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L17:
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
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L21
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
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
  jne .L23
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L23:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L24:
  jmp .L22
  .L21:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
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
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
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
  mov rax, [rdx+16]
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
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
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
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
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
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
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
  mov rax, [rbp-16]
  mov r11, 0
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L48:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_effUnit
vuna_Core_x46_effUnit:
  lea rax, [rip + rt_zero_ctor]
  ret
.globl vuna_Core_x46_effPrim_lam50
vuna_Core_x46_effPrim_lam50:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rip + rt_caf_Core_x46_effUnit]
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L51
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L52
  .L51:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L52:
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_effPrim
vuna_Core_x46_effPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L49:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Core_x46_effPrim_lam50]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_runEff_lam54
vuna_Core_x46_runEff_lam54:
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
  .L53:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_runEff_lam54_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L55
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L56
  .L55:
  mov rax, [rbp-40]
  push rax
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L56:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_Core_x46_runMain_lam58
vuna_Core_x46_runMain_lam58:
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
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_runMain_lam58_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L59
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L60
  .L59:
  mov rax, [rbp-40]
  push rax
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L60:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Effect_x46_Core_x46_machineRun
.globl vuna_Core_x46_joinEff_lam63
vuna_Core_x46_joinEff_lam63:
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
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov rax, [rax+8]
  cmp rax, 2
  jne .L64
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L64:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_joinEff_lam62
vuna_Core_x46_joinEff_lam62:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Core_x46_joinEff_lam63]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L66
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L66:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_joinEff
vuna_Core_x46_joinEff:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L61:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Core_x46_joinEff_lam62]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_dropEffHead
vuna_Core_x46_dropEffHead:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L68:
  mov rax, [rbp-16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_raise_lam70
vuna_Core_x46_raise_lam70:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L71
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L71:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_raise
vuna_Core_x46_raise:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L69:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Core_x46_raise_lam70]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_sendCoreId_lam74
vuna_Core_x46_sendCoreId_lam74:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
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
  .L73:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Core_x46_sendCoreId_lam74]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_handleCoreAtId_lam76
vuna_Core_x46_handleCoreAtId_lam76:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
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
  .L75:
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Core_x46_handleCoreAtId_lam76]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Core_x46_effPrim
vuna_gv_Core_x46_effPrim:
  mov rdi, rsi
  jmp vuna_Core_x46_effPrim
.globl vuna_gv_Core_x46_raise
vuna_gv_Core_x46_raise:
  mov rdi, rsi
  jmp vuna_Core_x46_raise
.globl vuna_gv_Core_x46_dropEffHead
vuna_gv_Core_x46_dropEffHead:
  mov rdi, rsi
  jmp vuna_Core_x46_dropEffHead
.globl vuna_gv_Core_x46_sendCoreId
vuna_gv_Core_x46_sendCoreId:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  mov r8, r9
  jmp vuna_Core_x46_sendCoreId
.globl vuna_gv_Core_x46_handleCoreAtId
vuna_gv_Core_x46_handleCoreAtId:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_handleCoreAtId
.globl vuna_gv_Core_x46_joinEff
vuna_gv_Core_x46_joinEff:
  mov rdi, rsi
  jmp vuna_Core_x46_joinEff
.globl vuna_gv_Core_x46_not
vuna_gv_Core_x46_not:
  mov rdi, rsi
  jmp vuna_Core_x46_not
.globl vuna_Core_x46_liftA2_x36_s9320_lam80
vuna_Core_x46_liftA2_x36_s9320_lam80:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Core_x46_liftA2_x36_s9320
vuna_Core_x46_liftA2_x36_s9320:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L77:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L78
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Core_x46_liftA2_x36_s9320_lam80_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L81
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L81:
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
  .L82:
  jmp .L79
  .L78:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
