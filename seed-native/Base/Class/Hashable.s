.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Class_x46_Hashable_x46__hashMix
vuna_Base_x46_Class_x46_Hashable_x46__hashMix:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsi, 30
  call rt_bit_shr
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_bit_xor
  mov r11, 3935559000370003845
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, 27
  call rt_bit_shr
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_bit_xor
  mov r11, 2862933555777941757
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsi, 31
  call rt_bit_shr
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_xor
.section .note.GNU-stack,"",@progbits
