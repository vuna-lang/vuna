.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "\012"
.Llit_1:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Base_x46_Data_x46_String_x46_byteLength
vuna_Base_x46_Data_x46_String_x46_byteLength:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_nat_from_int
.globl vuna_Base_x46_Data_x46_String_x46_splitChars
vuna_Base_x46_Data_x46_String_x46_splitChars:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r13, rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  .L1:
  test r12, r12
  jg .L2
  .L1x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
  .L2:
  cmp rbx, r13
  jl .L4
  .L2x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  sub r12, 1
  mov rdi, rbx
  mov rsi, 1
  mov rdx, [rbp-16]
  mov qword ptr [rbp-16], 0
  call rt_str_substring
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov rbx, rax
  jmp .L1
.globl vuna_Base_x46_Data_x46_String_x46__interleave
vuna_Base_x46_Data_x46_String_x46__interleave:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L7
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L9
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L10
  .L9:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_String_x46__interleave
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  .L10:
  jmp .L8
  .L7:
  cmp qword ptr [rbp-40], 0
  jne .L11
  .L7x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L12
  .L11:
  call rt_trap_impossible
  .L12:
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_join
vuna_Base_x46_Data_x46_String_x46_join:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L13:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46__interleave
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Base_x46_Data_x46_String_x46_sameBytes
vuna_Base_x46_Data_x46_String_x46_sameBytes:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r14, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov r13, r8
  mov r12, r9
  .L14:
  test r12, r12
  jg .L15
  .L14x:
  mov rax, 1
  jmp .L16
  .L15:
  cmp rbx, r13
  jl .L17
  .L15x:
  mov rax, 1
  jmp .L18
  .L17:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L19
  cmp r11, r10
  jge .L19
  movzx rax, byte ptr [rax+r11+8]
  jmp .L20
  .L19:
  mov rax, -1
  .L20:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, r14
  add rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_at
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  call rt_eq_int
  test rax, rax
  je .L21
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  sub r12, 1
  jmp .L14
  .L21:
  mov rax, 0
  .L22:
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_String_x46__sepAt
vuna_Base_x46_Data_x46_String_x46__sepAt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L23:
  mov rax, [rbp-32]
  mov r11, [rbp-48]
  add rax, r11
  shl rax, 1
  sar rax, 1
  cmp rax, [rbp-40]
  jg .L24
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, 0
  mov r8, [rbp-48]
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_sameBytes
  .L24:
  mov rax, 0
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_splitSep
vuna_Base_x46_Data_x46_String_x46_splitSep:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov r13, rcx
  mov r12, r8
  mov r14, r9
  mov r15, [rbp+64]
  mov rax, [rbp+72]
  mov qword ptr [rbp-72], rax
  .L26:
  test r15, r15
  jg .L27
  .L26x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_substring
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L27:
  cmp r13, r12
  jl .L29
  .L27x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_str_substring
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L29:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, r13
  mov rcx, r12
  mov r8, r14
  call vuna_Base_x46_Data_x46_String_x46__sepAt
  test rax, rax
  je .L31
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, r13
  add rax, r14
  mov qword ptr [rbp-200], rax
  mov rax, r13
  add rax, r14
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  sub r15, 1
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, r13
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  call rt_str_substring
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-24], rax
  mov rbx, [rbp-200]
  mov rax, [rbp-208]
  mov r13, rax
  jmp .L26
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add r13, 1
  shl r13, 1
  sar r13, 1
  sub r15, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], rax
  jmp .L26
.globl vuna_Base_x46_Data_x46_String_x46_split
vuna_Base_x46_Data_x46_String_x46_split:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L33:
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  test rax, rax
  jne .L34
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, 2
  mov r11, [rbp-32]
  imul rax, r11
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_splitChars
  .L34:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, 2
  mov r11, [rbp-32]
  imul rax, r11
  mov r11, [rbp-40]
  add rax, r11
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov r9, [rbp-136]
  call vuna_Base_x46_Data_x46_String_x46_splitSep
  add rsp, 16
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_lines
vuna_Base_x46_Data_x46_String_x46_lines:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L36:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_split
.globl vuna_Base_x46_Data_x46_String_x46__containsAt
vuna_Base_x46_Data_x46_String_x46__containsAt:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r12, rdx
  mov rbx, rcx
  mov r14, r8
  mov r13, r9
  .L37:
  test r13, r13
  jg .L38
  .L37x:
  mov rax, 0
  jmp .L39
  .L38:
  mov rax, r12
  add rax, rbx
  shl rax, 1
  sar rax, 1
  cmp rax, r14
  jle .L40
  mov rax, 0
  jmp .L41
  .L40:
  mov rdi, r12
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, 0
  mov r8, rbx
  mov r9, rbx
  call vuna_Base_x46_Data_x46_String_x46_sameBytes
  test rax, rax
  je .L42
  mov rax, 1
  jmp .L43
  .L42:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add r12, 1
  shl r12, 1
  sar r12, 1
  sub r13, 1
  jmp .L37
  .L43:
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_String_x46_contains
vuna_Base_x46_Data_x46_String_x46_contains:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L44:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  mov r9, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46__containsAt
.globl vuna_Base_x46_Data_x46_String_x46_startsWith
vuna_Base_x46_Data_x46_String_x46_startsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L45:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_gt_int
  test rax, rax
  je .L46
  mov rax, 0
  jmp .L47
  .L46:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, 0
  mov r8, [rbp-32]
  mov r9, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_sameBytes
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_endsWith
vuna_Base_x46_Data_x46_String_x46_endsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  cmp rax, [rbp-40]
  jle .L49
  mov rax, 0
  jmp .L50
  .L49:
  mov rax, [rbp-40]
  mov r11, [rbp-32]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  mov r9, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_sameBytes
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_repeatGo
vuna_Base_x46_Data_x46_String_x46_repeatGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  .L51:
  test r12, r12
  jg .L52
  .L51x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L53
  .L52:
  test rbx, rbx
  jg .L54
  .L52x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L55
  .L54:
  mov rax, rbx
  mov r11, rbx
  shr r11, 1
  lea r11, [r11+r11*1]
  sub rax, r11
  cmp rax, 1
  jne .L56
  shr rbx, 1
  mov rdi, [rbp-24]
  mov rsi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  sub r12, 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-24], rax
  jmp .L51
  .L56:
  shr rbx, 1
  mov rdi, [rbp-24]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  sub r12, 1
  jmp .L51
  .L55:
  .L53:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_String_x46_repeat
vuna_Base_x46_Data_x46_String_x46_repeat:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  test rax, rax
  jg .L59
  lea rax, [rip + .Llit_1]
  jmp .L60
  .L59:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_repeatGo
  .L60:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_substring
vuna_Base_x46_Data_x46_String_x46_substring:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
.globl vuna_Base_x46_Data_x46_String_x46__minInt
vuna_Base_x46_Data_x46_String_x46__minInt:
  mov rax, -4611686018427387904
  ret
.globl vuna_Base_x46_Data_x46_String_x46__digitsToInt
vuna_Base_x46_Data_x46_String_x46__digitsToInt:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov r14, rdx
  mov rbx, rcx
  mov r13, r8
  .L62:
  test r13, r13
  jg .L63
  .L62x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L64
  .L63:
  cmp r12, r14
  jl .L65
  .L63x:
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L66
  .L65:
  mov rax, [rbp-16]
  mov r11, r12
  mov r10, [rax]
  test r11, r11
  jl .L67
  cmp r11, r10
  jge .L67
  movzx rax, byte ptr [rax+r11+8]
  jmp .L68
  .L67:
  mov rax, -1
  .L68:
  mov qword ptr [rbp-80], rax
  cmp rax, 48
  jge .L69
  mov rax, 1
  jmp .L70x
  .L69:
  xor rax, rax
  mov r11, [rbp-80]
  cmp r11, 57
  setg al
  .L70:
  test rax, rax
  je .L71
  .L70x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L72
  .L71:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rbx
  mov rax, 4611686018427387903
  mov r11, [rbp-96]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov r11, rax
  mov r10, r11
  sar r10, 63
  mov rax, r11
  mov r8, 3689348814741910324
  imul r8
  mov r11, rdx
  sar r11, 1
  sub r11, r10
  mov qword ptr [rbp-112], r11
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call rt_gt_int
  test rax, rax
  je .L73
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L74
  .L73:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add r12, 1
  shl r12, 1
  sar r12, 1
  imul rbx, 10
  mov r11, [rbp-96]
  add rbx, r11
  shl rbx, 1
  sar rbx, 1
  sub r13, 1
  jmp .L62
  .L74:
  .L72:
  .L66:
  .L64:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_String_x46__digitsToNegInt
vuna_Base_x46_Data_x46_String_x46__digitsToNegInt:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov r14, rdx
  mov rbx, rcx
  mov r13, r8
  .L75:
  test r13, r13
  jg .L76
  .L75x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L77
  .L76:
  cmp r12, r14
  jl .L78
  .L76x:
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L79
  .L78:
  mov rax, [rbp-16]
  mov r11, r12
  mov r10, [rax]
  test r11, r11
  jl .L80
  cmp r11, r10
  jge .L80
  movzx rax, byte ptr [rax+r11+8]
  jmp .L81
  .L80:
  mov rax, -1
  .L81:
  mov qword ptr [rbp-80], rax
  cmp rax, 48
  jge .L82
  mov rax, 1
  jmp .L83x
  .L82:
  xor rax, rax
  mov r11, [rbp-80]
  cmp r11, 57
  setg al
  .L83:
  test rax, rax
  je .L84
  .L83x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L85
  .L84:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rbx
  mov rdi, [rip + rt_caf_Base_x46_Data_x46_String_x46__minInt]
  mov rsi, [rbp-96]
  call rt_add
  mov qword ptr [rbp-112], rax
  mov rax, 10
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_div
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call rt_lt_int
  test rax, rax
  je .L86
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L87
  .L86:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add r12, 1
  shl r12, 1
  sar r12, 1
  imul rbx, 10
  mov r11, [rbp-96]
  sub rbx, r11
  shl rbx, 1
  sar rbx, 1
  sub r13, 1
  jmp .L75
  .L87:
  .L85:
  .L79:
  .L77:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_String_x46_parseInt
vuna_Base_x46_Data_x46_String_x46_parseInt:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  test rax, rax
  jne .L89
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  jmp .L90
  .L89:
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L91
  cmp r11, r10
  jge .L91
  movzx rax, byte ptr [rax+r11+8]
  jmp .L92
  .L91:
  mov rax, -1
  .L92:
  mov qword ptr [rbp-40], rax
  cmp rax, 45
  jne .L93
  mov rax, [rbp-24]
  cmp rax, 1
  jne .L95
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L96
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46__digitsToNegInt
  .L96:
  jmp .L94
  .L93:
  mov rax, [rbp-40]
  cmp rax, 43
  jne .L97
  mov rax, [rbp-24]
  cmp rax, 1
  jne .L99
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L100
  .L99:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46__digitsToInt
  .L100:
  jmp .L98
  .L97:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46__digitsToInt
  .L98:
  .L94:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46__isSpace
vuna_Base_x46_Data_x46_String_x46__isSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L101:
  mov rax, [rbp-16]
  cmp rax, 32
  jne .L102
  mov rax, 1
  jmp .L103x
  .L102:
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 9
  sete al
  .L103:
  test rax, rax
  je .L104
  .L103x:
  mov rax, 1
  jmp .L105x
  .L104:
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 10
  sete al
  .L105:
  test rax, rax
  je .L106
  .L105x:
  mov rax, 1
  jmp .L107
  .L106:
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 13
  sete al
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_String_x46_trimLeftGo
vuna_Base_x46_Data_x46_String_x46_trimLeftGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  mov r13, rcx
  .L108:
  test r13, r13
  jg .L109
  .L108x:
  mov r11, rbx
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdi, r11
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp rt_str_substring
  .L109:
  cmp rbx, r12
  jl .L111
  .L109x:
  mov r11, rbx
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rdi, r11
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp rt_str_substring
  .L111:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L113
  cmp r11, r10
  jge .L113
  movzx rax, byte ptr [rax+r11+8]
  jmp .L114
  .L113:
  mov rax, -1
  .L114:
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_String_x46__isSpace
  test rax, rax
  je .L115
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  sub r13, 1
  jmp .L108
  .L115:
  mov r11, rbx
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rdi, r11
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp rt_str_substring
.globl vuna_Base_x46_Data_x46_String_x46_trimRightGo
vuna_Base_x46_Data_x46_String_x46_trimRightGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  .L117:
  test r12, r12
  jg .L118
  .L117x:
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_substring
  .L118:
  test rbx, rbx
  jge .L120
  .L118x:
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_substring
  .L120:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L122
  cmp r11, r10
  jge .L122
  movzx rax, byte ptr [rax+r11+8]
  jmp .L123
  .L122:
  mov rax, -1
  .L123:
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_String_x46__isSpace
  test rax, rax
  je .L124
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  sub r12, 1
  jmp .L117
  .L124:
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_substring
.globl vuna_Base_x46_Data_x46_String_x46_trimRight
vuna_Base_x46_Data_x46_String_x46_trimRight:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L126:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_trimRightGo
.globl vuna_Base_x46_Data_x46_String_x46_trim
vuna_Base_x46_Data_x46_String_x46_trim:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, [rbp-72]
  call vuna_Base_x46_Data_x46_String_x46_trimRightGo
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov rax, [rax]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_add
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_trimLeftGo
.section .note.GNU-stack,"",@progbits
