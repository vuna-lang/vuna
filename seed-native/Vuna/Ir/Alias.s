.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 29
  .ascii "Vuna.Ir.Alias.irDefAliasStep\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Alias_x46_irDefAliasStep
vuna_Vuna_x46_Ir_x46_Alias_x46_irDefAliasStep:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L1
  lea rax, [rip + rt_zero_ctor]
  jmp .L2
  .L1:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L3
  lea rax, [rip + rt_zero_ctor]
  jmp .L4
  .L3:
  cmp r12, 1
  jne .L5
  .L3x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L7
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 1
  jne .L9
  .L7x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L10
  .L9:
  test rbx, rbx
  jne .L11
  .L9x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L12
  .L11:
  cmp rbx, 2
  jne .L13
  .L11x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L14
  .L13:
  cmp rbx, 3
  jne .L15
  .L13x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L16
  .L15:
  cmp rbx, 4
  jne .L17
  .L15x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L18
  .L17:
  cmp rbx, 6
  jne .L19
  .L17x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  cmp rbx, 7
  jne .L21
  .L19x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L22
  .L21:
  cmp rbx, 8
  jne .L23
  .L21x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L24
  .L23:
  cmp rbx, 9
  jne .L25
  .L23x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L26
  .L25:
  cmp rbx, 10
  jne .L27
  .L25x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L28
  .L27:
  cmp rbx, 11
  jne .L29
  .L27x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L30
  .L29:
  cmp rbx, 12
  jne .L31
  .L29x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L32
  .L31:
  cmp rbx, 13
  jne .L33
  .L31x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L34
  .L33:
  cmp rbx, 14
  jne .L35
  .L33x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L36
  .L35:
  cmp rbx, 15
  jne .L37
  .L35x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L38
  .L37:
  cmp rbx, 16
  jne .L39
  .L37x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L40
  .L39:
  cmp rbx, 17
  jne .L41
  .L39x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L42
  .L41:
  cmp rbx, 18
  jne .L43
  .L41x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  lea rax, [rip + rt_zero_ctor]
  jmp .L44
  .L43:
  cmp rbx, 19
  jne .L45
  .L43x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L46
  .L45:
  cmp rbx, 20
  jne .L47
  .L45x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  lea rax, [rip + rt_zero_ctor]
  jmp .L48
  .L47:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-64]
  call rt_trap_case
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  jmp .L6
  .L5:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-40]
  call rt_trap_case
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
