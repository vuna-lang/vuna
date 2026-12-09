.intel_syntax noprefix
.section .text
.globl vuna_Base_x46_Data_x46_Bits_x46_band
vuna_Base_x46_Data_x46_Bits_x46_band:
  mov rax, 76
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L0:
  mov rax, rdi
  and rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_bor
vuna_Base_x46_Data_x46_Bits_x46_bor:
  mov rax, 77
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L1:
  mov rax, rdi
  or rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_bxor
vuna_Base_x46_Data_x46_Bits_x46_bxor:
  mov rax, 78
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L2:
  mov rax, rdi
  xor rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_bnot
vuna_Base_x46_Data_x46_Bits_x46_bnot:
  mov rax, 79
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L3:
  mov rax, rdi
  xor rax, -1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_shl
vuna_Base_x46_Data_x46_Bits_x46_shl:
  mov rax, 80
  mov [rip + rt_alloc_owner], rax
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
  jmp rt_bit_shl
.globl vuna_Base_x46_Data_x46_Bits_x46_shr
vuna_Base_x46_Data_x46_Bits_x46_shr:
  mov rax, 81
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L5:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_bit_shr
.globl vuna_Base_x46_Data_x46_Bits_x46_shl32
vuna_Base_x46_Data_x46_Bits_x46_shl32:
  mov rax, 82
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L6:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_bit_shl
  mov qword ptr [rbp-32], rax
  mov rax, 4294967295
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.globl vuna_Base_x46_Data_x46_Bits_x46_shr32
vuna_Base_x46_Data_x46_Bits_x46_shr32:
  mov rax, 83
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov eax, eax
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_shr
.globl vuna_Base_x46_Data_x46_Bits_x46_add32
vuna_Base_x46_Data_x46_Bits_x46_add32:
  mov rax, 84
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L8:
  mov rax, rdi
  add rax, rsi
  mov eax, eax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Bits_x46_popcount32
vuna_Base_x46_Data_x46_Bits_x46_popcount32:
  mov rax, 85
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  mov rax, [rbp-16]
  mov eax, eax
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, 1
  call rt_bit_shr
  mov qword ptr [rbp-40], rax
  mov rax, 1431655765
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-64], rax
  and rax, 858993459
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, 2
  call rt_bit_shr
  mov qword ptr [rbp-80], rax
  mov rax, 858993459
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, 4
  call rt_bit_shr
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-128], rax
  mov rax, 252645135
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, 8
  call rt_bit_shr
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsi, 16
  call rt_bit_shr
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-192], rax
  mov rax, 63
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.section .note.GNU-stack,"",@progbits
