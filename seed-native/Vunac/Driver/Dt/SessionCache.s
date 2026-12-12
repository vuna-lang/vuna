.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 1
  .ascii ":"
.Llit_1:
  .quad 4
  .ascii "aux|"
.Llit_2:
  .quad 1
  .ascii "|"
.Llit_3:
  .quad 1
  .ascii ";"
.Llit_4:
  .quad 42
  .ascii "Vunac.Driver.Dt.SessionCache.dtAuxOfCache\000"
.section .text
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne
vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_Iface_x46_euNameOf
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Driver_x46_Iface_x46_euIfaceHashOf
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne
vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_dtAuxKey
vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_dtAuxKey:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-40], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_join
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_join
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Iface_x46_hashTextStrong
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_from_int
.globl vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_dtAuxOfCache
vuna_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_dtAuxOfCache:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L3
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L5
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L6
  .L5:
  lea rax, [rip + rt_zero_ctor]
  .L6:
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L7
  .L3x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L8
  .L7:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L8:
  .L4:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
