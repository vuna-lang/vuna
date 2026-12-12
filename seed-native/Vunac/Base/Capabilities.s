.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 46
  .ascii "Vunac.Base.Capabilities.rowCapabilityWarnings\000"
.Llit_1:
  .quad 4
  .ascii "wasm"
.Llit_2:
  .quad 6
  .ascii "native"
.section .text
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_rowCapabilityWarnings
vuna_Vunac_x46_Base_x46_Capabilities_x46_rowCapabilityWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9344]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_builtinKindOfTagRest
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L3
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L5
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 6
  jne .L7
  lea rax, [rip + rt_zero_ctor]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-112], 5
  jne .L9
  .L7x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L10
  .L9:
  cmp qword ptr [rbp-112], 4
  jne .L11
  .L9x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L12
  .L11:
  cmp qword ptr [rbp-112], 3
  jne .L13
  .L11x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-112], 2
  jne .L15
  .L13x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-112], 1
  jne .L17
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L18
  .L17:
  cmp qword ptr [rbp-112], 0
  jne .L19
  .L17x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-112]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  jmp .L6
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L21
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 6
  jne .L23
  lea rax, [rip + rt_zero_ctor]
  jmp .L24
  .L23:
  cmp qword ptr [rbp-160], 5
  jne .L25
  .L23x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L26
  .L25:
  cmp qword ptr [rbp-160], 4
  jne .L27
  .L25x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L28
  .L27:
  cmp qword ptr [rbp-160], 3
  jne .L29
  .L27x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L30
  .L29:
  cmp qword ptr [rbp-160], 2
  jne .L31
  .L29x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L32
  .L31:
  cmp qword ptr [rbp-160], 1
  jne .L33
  .L31x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L34
  .L33:
  cmp qword ptr [rbp-160], 0
  jne .L35
  .L33x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L36
  .L35:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-160]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_trap_case
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  jmp .L22
  .L21:
  lea rax, [rip + rt_zero_ctor]
  .L22:
  .L6:
  jmp .L4
  .L3:
  cmp qword ptr [rbp-72], 0
  jne .L37
  .L3x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L38
  .L37:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L38:
  .L4:
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L39
  mov rax, 0
  jmp .L43
  .L39:
  cmp qword ptr [rbp-176], 1
  jne .L41
  .L39x:
  mov rax, 1
  jmp .L42
  .L41:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L42:
  .L40:
  test rax, rax
  je .L43
  .L40x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Capabilities_x46_rowCapabilityWarnings
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L44
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L0
  .L44:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L45
  .L1x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L46
  .L45:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L46:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
