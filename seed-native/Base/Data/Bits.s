.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Data_x46_Bits_x46_band
vuna_Base_x46_Data_x46_Bits_x46_band:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  and rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_bor
vuna_Base_x46_Data_x46_Bits_x46_bor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  or rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_bxor
vuna_Base_x46_Data_x46_Bits_x46_bxor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L2:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  xor rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_bnot
vuna_Base_x46_Data_x46_Bits_x46_bnot:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L3:
  mov rax, [rbp-16]
  xor rax, -1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_shr
vuna_Base_x46_Data_x46_Bits_x46_shr:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L4:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_bit_shr
.globl vuna_Base_x46_Data_x46_Bits_x46_shl32
vuna_Base_x46_Data_x46_Bits_x46_shl32:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L5:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_bit_shl
  mov qword ptr [rbp-32], rax
  mov rax, 4294967295
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.globl vuna_Base_x46_Data_x46_Bits_x46_shr32
vuna_Base_x46_Data_x46_Bits_x46_shr32:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L6:
  mov rax, [rbp-16]
  mov eax, eax
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_bit_shr
.globl vuna_Base_x46_Data_x46_Bits_x46_add32
vuna_Base_x46_Data_x46_Bits_x46_add32:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  add rax, r11
  mov eax, eax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_rotr32
vuna_Base_x46_Data_x46_Bits_x46_rotr32:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rax, [rbp-24]
  mov r11, [rbp-24]
  test r11, r11
  lea r10, [r11+31]
  cmovns r10, r11
  sar r10, 5
  imul r10, 32
  sub rax, r10
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov eax, eax
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_bit_shr
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call rt_bit_shl
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_sub
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  call rt_bit_and
  mov qword ptr [rbp-96], rax
  mov rax, 32
  mov r11, [rbp-32]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_bit_shl
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp rt_bit_or
.section .note.GNU-stack,"",@progbits
