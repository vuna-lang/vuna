.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 26
  .ascii "Base.Data.Maybe.fromMaybe\000"
.Llit_1:
  .quad 23
  .ascii "Base.Data.Maybe.isJust\000"
.Llit_2:
  .quad 22
  .ascii "Base.Data.Maybe.maybe\000"
.section .text
.globl vuna_Base_x46_Data_x46_Maybe_x46_fromMaybe
vuna_Base_x46_Data_x46_Maybe_x46_fromMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L2
  .L1:
  test rbx, rbx
  jne .L3
  .L1x:
  mov rax, [rbp-16]
  jmp .L4
  .L3:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Maybe_x46_isJust
vuna_Base_x46_Data_x46_Maybe_x46_isJust:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L6
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L7
  .L6:
  test rbx, rbx
  jne .L8
  .L6x:
  mov rax, 0
  jmp .L9
  .L8:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Data_x46_Maybe_x46_maybe
vuna_Base_x46_Data_x46_Maybe_x46_maybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L10:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L11
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L13
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L13:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L14:
  jmp .L12
  .L11:
  test rbx, rbx
  jne .L15
  .L11x:
  mov rax, [rbp-16]
  jmp .L16
  .L15:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L16:
  .L12:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
