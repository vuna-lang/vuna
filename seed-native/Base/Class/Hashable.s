.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 25
  .ascii "Base.Class.Hashable.hash\000"
.section .text
.globl vuna_Base_x46_Class_x46_Hashable_x46_hash
vuna_Base_x46_Class_x46_Hashable_x46_hash:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L3
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L3:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L4:
  jmp .L2
  .L1:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Hashable_x46__hashMask
vuna_Base_x46_Class_x46_Hashable_x46__hashMask:
  mov rax, 4611686018427387903
  ret
.globl vuna_Base_x46_Class_x46_Hashable_x46__hashMix
vuna_Base_x46_Class_x46_Hashable_x46__hashMix:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov r11, [rip + rt_caf_Base_x46_Class_x46_Hashable_x46__hashMask]
  and rax, r11
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, 30
  call rt_bit_shr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_bit_xor
  mov r11, 3935559000370003845
  imul rax, r11
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, 27
  call rt_bit_shr
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_bit_xor
  mov r11, 2862933555777941757
  imul rax, r11
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, 31
  call rt_bit_shr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Hashable_x46__hashMask]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.section .note.GNU-stack,"",@progbits
