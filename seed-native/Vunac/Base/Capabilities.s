.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 41
  .ascii "Vunac.Base.Capabilities.wasmCapabilityOf\000"
.Llit_1:
  .quad 43
  .ascii "Vunac.Base.Capabilities.nativeCapabilityOf\000"
.Llit_2:
  .quad 4
  .ascii "wasm"
.Llit_3:
  .quad 6
  .ascii "native"
.Llit_4:
  .quad 37
  .ascii "Vunac.Base.Capabilities.capabilityOf\000"
.Llit_5:
  .quad 38
  .ascii "Vunac.Base.Capabilities.isUnavailable\000"
.Llit_6:
  .quad 46
  .ascii "Vunac.Base.Capabilities.rowCapabilityWarnings\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_wasmCapabilityOf
vuna_Vunac_x46_Base_x46_Capabilities_x46_wasmCapabilityOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L1
  lea rax, [rip + rt_zero_ctor]
  jmp .L2
  .L1:
  cmp rbx, 5
  jne .L3
  .L1x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 4
  jne .L5
  .L3x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 3
  jne .L7
  .L5x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L8
  .L7:
  cmp rbx, 2
  jne .L9
  .L7x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L10
  .L9:
  cmp rbx, 1
  jne .L11
  .L9x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L12
  .L11:
  test rbx, rbx
  jne .L13
  .L11x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L14
  .L13:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_nativeCapabilityOf
vuna_Vunac_x46_Base_x46_Capabilities_x46_nativeCapabilityOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L16
  lea rax, [rip + rt_zero_ctor]
  jmp .L17
  .L16:
  cmp rbx, 5
  jne .L18
  .L16x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  cmp rbx, 4
  jne .L20
  .L18x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L21
  .L20:
  cmp rbx, 3
  jne .L22
  .L20x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L23
  .L22:
  cmp rbx, 2
  jne .L24
  .L22x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L25
  .L24:
  cmp rbx, 1
  jne .L26
  .L24x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L27
  .L26:
  test rbx, rbx
  jne .L28
  .L26x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L29
  .L28:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_targetCapabilityOf
vuna_Vunac_x46_Base_x46_Capabilities_x46_targetCapabilityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L30:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L31
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Capabilities_x46_wasmCapabilityOf
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L33
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Capabilities_x46_nativeCapabilityOf
  .L33:
  lea rax, [rip + rt_zero_ctor]
  .L34:
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_capabilityOf
vuna_Vunac_x46_Base_x46_Capabilities_x46_capabilityOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L35:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_builtinKindOfTag
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L36
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Capabilities_x46_targetCapabilityOf
  .L36:
  test rbx, rbx
  jne .L38
  .L36x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L39
  .L38:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L39:
  .L37:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_isUnavailable
vuna_Vunac_x46_Base_x46_Capabilities_x46_isUnavailable:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L41
  mov rax, 0
  jmp .L42
  .L41:
  cmp rbx, 1
  jne .L43
  .L41x:
  mov rax, 1
  jmp .L44
  .L43:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L44:
  .L42:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Capabilities_x46_rowCapabilityWarnings
vuna_Vunac_x46_Base_x46_Capabilities_x46_rowCapabilityWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L45:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L46
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Capabilities_x46_capabilityOf
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Capabilities_x46_isUnavailable
  test rax, rax
  je .L48
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Base_x46_Capabilities_x46_rowCapabilityWarnings
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L49
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L45
  .L49:
  jmp .L47
  .L46:
  cmp qword ptr [rbp-40], 0
  jne .L50
  .L46x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L51
  .L50:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L51:
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
