.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 5
  .ascii "$elem"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_blindSitesOf_lam1
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_blindSitesOf_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-96], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_blindSitesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_blindSitesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L0:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_blindSitesOf_lam1]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_emptyWalkAcc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_emptyWalkAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, 1
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAccOfPos
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAccOfPos:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rax, 1
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAccOfSites
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAccOfSites:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, 1
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strCfg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strCfg:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L4:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-144], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCfg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCfg:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L5:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-144], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posCfg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posCfg:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L6:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strictSizes
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strictSizes:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rdx, [rdx]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L8
  mov rax, 0
  jmp .L9
  .L8:
  mov rax, 1
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rdx, [rdx]
  mov rbx, [rdx]
  test rbx, rbx
  jne .L11
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-80]
  jmp .L12
  .L11:
  cmp rbx, 1
  jne .L13
  .L11x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_blindSitesOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-136]
  jmp .L14
  .L13:
  cmp rbx, 2
  jne .L15
  .L13x:
  mov rax, [rbp-40]
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_extendSizesVarOnly
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_extendSizesVarOnly:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L17:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L18
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict
  .L18:
  mov rax, [rbp-16]
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterCase
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterCase:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L20:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strictSizes
  test rax, rax
  je .L21
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict
  .L21:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_extendSizesVarOnly
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBind:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L23:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strictSizes
  test rax, rax
  je .L24
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendBindingSizes
  .L24:
  mov rax, [rbp-24]
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBinds:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L26:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strictSizes
  test rax, rax
  je .L27
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendByBinds
  .L27:
  mov rax, [rbp-24]
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterDoBind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterDoBind:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L29:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strictSizes
  test rax, rax
  je .L30
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendSizesStrict
  .L30:
  mov rax, [rbp-24]
  .L31:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_addEdgeAcc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_addEdgeAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L32:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_pushSiteAcc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_pushSiteAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L33:
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkVar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkVar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L34:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rdx, [rdx]
  mov rbx, [rdx]
  test rbx, rbx
  jne .L35
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L37
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-120]
  jmp .L38
  .L37:
  mov rax, [rbp-56]
  .L38:
  jmp .L36
  .L35:
  cmp rbx, 1
  jne .L39
  .L35x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L41
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rax, 1
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-240]
  push rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, [rbp-216]
  mov r8, [rbp-224]
  mov r9, [rbp-232]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_pushSiteAcc
  add rsp, 16
  jmp .L42
  .L41:
  mov rax, [rbp-56]
  .L42:
  jmp .L40
  .L39:
  cmp rbx, 2
  jne .L43
  .L39x:
  mov rax, [rbp-56]
  jmp .L44
  .L43:
  call rt_trap_impossible
  .L44:
  .L40:
  .L36:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_hintEdgeAcc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_hintEdgeAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L45:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRelHint
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L46
  mov rax, [rbp-56]
  jmp .L47
  .L46:
  cmp qword ptr [rbp-120], 1
  jne .L48
  .L46x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_addEdgeAcc
  .L48:
  call rt_trap_impossible
  .L49:
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posMarkCalleeGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posMarkCalleeGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L50:
  test rbx, rbx
  jg .L51
  .L50x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L52
  .L51:
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_sub
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-136]
  mov r8, [rbp-152]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argPositive
  test rax, rax
  je .L53
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-176]
  jmp .L54
  .L53:
  mov rax, [rbp-64]
  mov qword ptr [rbp-280], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+24]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-352], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-288]
  .L54:
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-64], rax
  jmp .L50
  .L52:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posMarkCallee
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posMarkCallee:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-128]
  mov r9, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posMarkCalleeGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L56:
  test rbx, rbx
  jg .L57
  .L56x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L57:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L59
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkCall
  add rsp, 16
  jmp .L60
  .L59:
  cmp qword ptr [rbp-72], 7
  jne .L61
  .L59x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r8, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r9, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-288], rax
  sub rsp, 8
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  push rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r9, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAlts
  add rsp, 16
  jmp .L62
  .L61:
  cmp qword ptr [rbp-72], 8
  jne .L63
  .L61x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov rdx, [rbp-344]
  mov rcx, [rbp-352]
  mov r8, [rbp-360]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-376], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-296]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardThenPosVars
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov rdx, [rbp-400]
  mov rcx, [rbp-424]
  mov r8, [rbp-432]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-448], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-296]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardElsePosVars
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-56], rax
  jmp .L56
  .L63:
  cmp qword ptr [rbp-72], 3
  jne .L65
  .L63x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L56
  .L65:
  cmp qword ptr [rbp-72], 6
  jne .L67
  .L65x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rdx, [rbp-496]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBinds
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-560]
  mov rsi, [rbp-568]
  mov rdx, [rbp-576]
  mov rcx, [rbp-584]
  mov r8, [rbp-592]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinds
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-528]
  mov rax, [rbp-536]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-40], rax
  jmp .L56
  .L67:
  cmp qword ptr [rbp-72], 5
  jne .L69
  .L67x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+48]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-688]
  mov rsi, [rbp-696]
  mov rdx, [rbp-704]
  mov rcx, [rbp-712]
  mov r8, [rbp-720]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-656]
  mov rax, [rbp-664]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-40], rax
  jmp .L56
  .L69:
  cmp qword ptr [rbp-72], 9
  jne .L71
  .L69x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L56
  .L71:
  cmp qword ptr [rbp-72], 10
  jne .L73
  .L71x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rcx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov r8, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkFields
  .L73:
  cmp qword ptr [rbp-72], 11
  jne .L75
  .L73x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-896]
  mov rsi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rcx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov r8, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov r9, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rcx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov r8, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkFields
  .L75:
  cmp qword ptr [rbp-72], 12
  jne .L77
  .L75x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-968]
  mov rsi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rcx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov r8, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkStmts
  .L77:
  cmp qword ptr [rbp-72], 0
  jne .L79
  .L77x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov r8, rax
  mov qword ptr [rbp-1024], 0
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkVar
  .L79:
  cmp qword ptr [rbp-72], 1
  jne .L81
  .L79x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L82
  .L81:
  cmp qword ptr [rbp-72], 2
  jne .L83
  .L81x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L84
  .L83:
  cmp qword ptr [rbp-72], 14
  jne .L85
  .L83x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L86
  .L85:
  cmp qword ptr [rbp-72], 13
  jne .L87
  .L85x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
  .L84:
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L89:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L90
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L92
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L92:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, [rbp-160]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-96]
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-40], rax
  jmp .L89
  .L90:
  cmp qword ptr [rbp-72], 0
  jne .L94
  .L90x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  .L91:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkFields
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L96:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L97
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  test rbx, rbx
  jg .L99
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L99:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, [rbp-184]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-120]
  mov rax, [rbp-128]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-40], rax
  jmp .L96
  .L97:
  cmp qword ptr [rbp-72], 0
  jne .L101
  .L97x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L102
  .L101:
  call rt_trap_impossible
  .L102:
  .L98:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAlts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L103:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L104
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L106
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L106:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterCase
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-200]
  mov rcx, [rbp-208]
  mov r8, [rbp-224]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-64], rax
  mov rbx, [rbp-104]
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-48], rax
  jmp .L103
  .L104:
  cmp qword ptr [rbp-80], 0
  jne .L108
  .L104x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L109
  .L108:
  call rt_trap_impossible
  .L109:
  .L105:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinds:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L110:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L111
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L113
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L113:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBind
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, [rbp-160]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinding
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-96]
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-40], rax
  jmp .L110
  .L111:
  cmp qword ptr [rbp-72], 0
  jne .L115
  .L111x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L116
  .L115:
  call rt_trap_impossible
  .L116:
  .L112:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinding
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinding:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L117:
  test rbx, rbx
  jg .L118
  .L117x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L119
  .L118:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L120
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  jmp .L121
  .L120:
  cmp qword ptr [rbp-80], 1
  jne .L122
  .L120x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkClauses
  jmp .L123
  .L122:
  call rt_trap_impossible
  .L123:
  .L121:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  mov rdx, [rdx]
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L124
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L125
  .L124:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L126
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r8, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r9, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkExprs
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  .L126:
  cmp qword ptr [rbp-248], 0
  jne .L128
  .L126x:
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  .L127:
  .L125:
  .L119:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkExprs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkExprs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L130:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L131
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L133
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L134
  .L133:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, [rbp-160]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-96]
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-40], rax
  jmp .L130
  .L134:
  jmp .L132
  .L131:
  cmp qword ptr [rbp-72], 0
  jne .L135
  .L131x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L136
  .L135:
  call rt_trap_impossible
  .L136:
  .L132:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkClauses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkClauses:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L137:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L138
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L140
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L141
  .L140:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, [rbp-168]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-96]
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-40], rax
  jmp .L137
  .L141:
  jmp .L139
  .L138:
  cmp qword ptr [rbp-72], 0
  jne .L142
  .L138x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L143
  .L142:
  call rt_trap_impossible
  .L143:
  .L139:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkStmts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkStmts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L144:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L145
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L147
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L147:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L149
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rdx, [rbp-120]
  mov rcx, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterDoBind
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov r8, [rbp-200]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-136]
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-40], rax
  jmp .L144
  .L149:
  cmp qword ptr [rbp-104], 1
  jne .L151
  .L149x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, [rbp-288]
  mov r8, [rbp-296]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-232]
  mov rax, [rbp-240]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-40], rax
  jmp .L144
  .L151:
  cmp qword ptr [rbp-104], 2
  jne .L153
  .L151x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rdx, [rbp-312]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_sizesAfterBinds
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov rdx, [rbp-376]
  mov rcx, [rbp-384]
  mov r8, [rbp-392]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkBinds
  mov qword ptr [rbp-56], rax
  mov rbx, [rbp-328]
  mov rax, [rbp-336]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-40], rax
  jmp .L144
  .L153:
  call rt_trap_impossible
  .L154:
  .L152:
  .L150:
  .L148:
  jmp .L146
  .L145:
  cmp qword ptr [rbp-72], 0
  jne .L155
  .L145x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L156
  .L155:
  call rt_trap_impossible
  .L156:
  .L146:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkCall
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkCall:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L157:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rdx, [rdx]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 2
  jne .L158
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp+32], rax
  mov rdi, r11
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPosApp
  .L158:
  test rbx, rbx
  jg .L160
  .L158x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L160:
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp+40], rax
  mov rdi, r11
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, [rbp-200]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkGroupOrHof
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPosApp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPosApp:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L162:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L163
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L165
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  sub rsp, 8
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  push rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r8, [rbp-216]
  mov r9, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posMarkCallee
  add rsp, 16
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L165:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r8, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r9, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L163:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rcx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov r8, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r9, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rcx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r8, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L164:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkGroupOrHof
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkGroupOrHof:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L167:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_groupHead
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L168
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-192], rax
  sub rsp, 8
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  push rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r9, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkGroupCall
  add rsp, 32
  jmp .L169
  .L168:
  cmp qword ptr [rbp-112], 0
  jne .L170
  .L168x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L172
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofSpecOf
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L174
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hofLambdaCall
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L176
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r8, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov r9, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendElemSizes
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov r8, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  .L176:
  cmp qword ptr [rbp-264], 0
  jne .L178
  .L176x:
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rbp-448], 0
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rax, 1
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L180
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp+32], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rcx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov r8, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov r9, [rbp-512]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkEAppMap
  .L180:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp+32], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rcx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov r8, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov r9, [rbp-568]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPlainApp
  .L178:
  call rt_trap_impossible
  .L179:
  .L177:
  jmp .L175
  .L174:
  cmp qword ptr [rbp-240], 0
  jne .L182
  .L174x:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp+32], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rcx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov r8, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov r9, [rbp-624]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPlainApp
  .L182:
  call rt_trap_impossible
  .L183:
  .L175:
  jmp .L173
  .L172:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp+32], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rcx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov r8, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov r9, [rbp-680]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPlainApp
  .L173:
  jmp .L171
  .L170:
  call rt_trap_impossible
  .L171:
  .L169:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkGroupCall
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkGroupCall:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L184:
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx]
  mov rbx, [rdx]
  test rbx, rbx
  jne .L185
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r9, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRel
  add rsp, 16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L187
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-64]
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r8, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r9, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_hintEdgeAcc
  mov qword ptr [rbp-240], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rax, 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-296], rax
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r8, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L187:
  cmp qword ptr [rbp-224], 1
  jne .L189
  .L187x:
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r8, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_addEdgeAcc
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rcx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov r8, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L189:
  call rt_trap_impossible
  .L190:
  .L188:
  jmp .L186
  .L185:
  cmp rbx, 1
  jne .L191
  .L185x:
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-480], rax
  mov rax, 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_exprSpan
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  push rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rcx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r8, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov r9, [rbp-488]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_pushSiteAcc
  add rsp, 16
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rcx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov r8, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L191:
  cmp rbx, 2
  jne .L193
  .L191x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L194
  .L193:
  call rt_trap_impossible
  .L194:
  .L192:
  .L186:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPlainApp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkPlainApp:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L195:
  test rbx, rbx
  jg .L196
  .L195x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L196:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkEAppMap
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkEAppMap:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1648
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rax, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L198:
  test rbx, rbx
  jg .L199
  .L198x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L199:
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L201
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L203
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L205
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 14
  jne .L207
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r8, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L207:
  cmp r12, 13
  jne .L209
  .L207x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L209:
  cmp r12, 12
  jne .L211
  .L209x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r8, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L211:
  cmp r12, 11
  jne .L213
  .L211x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rcx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov r8, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L213:
  cmp r12, 10
  jne .L215
  .L213x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rcx, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov r8, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L215:
  cmp r12, 9
  jne .L217
  .L215x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rcx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov r8, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L217:
  cmp r12, 8
  jne .L219
  .L217x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rcx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov r8, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L219:
  cmp r12, 7
  jne .L221
  .L219x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r8, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L221:
  cmp r12, 6
  jne .L223
  .L221x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rcx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov r8, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L223:
  cmp r12, 5
  jne .L225
  .L223x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov rax, [rdx+32]
  mov rdx, [rbp-152]
  mov rax, [rdx+40]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+48]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rcx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov r8, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L225:
  cmp r12, 4
  jne .L227
  .L225x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 0
  jne .L229
  mov rdx, [rbp-928]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+16]
  mov rax, [rbp-944]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rbp-968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, rax
  mov qword ptr [rbp-976], 0
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L231
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1048], rax
  sub rsp, 8
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  push rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  push rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  push rax
  mov rdi, [rbp-984]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rcx, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov r8, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov r9, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkMapPartialInline
  add rsp, 32
  jmp .L232
  .L231:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1056]
  mov rsi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rcx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov r8, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L232:
  jmp .L230
  .L229:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1104]
  mov rsi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rcx, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov r8, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L230:
  jmp .L228
  .L227:
  cmp r12, 3
  jne .L233
  .L227x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1176]
  mov rsi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rcx, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov r8, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L233:
  cmp r12, 2
  jne .L235
  .L233x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1240]
  mov rsi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rcx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov r8, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L235:
  cmp r12, 1
  jne .L237
  .L235x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rcx, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov r8, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L237:
  test r12, r12
  jne .L239
  .L237x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rsi, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L241
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1456], rax
  sub rsp, 8
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  push rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  push rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  push rax
  mov rdi, [rbp-1392]
  mov rsi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rcx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov r8, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov r9, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkMapPartialInline
  add rsp, 32
  jmp .L242
  .L241:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-1464]
  mov rsi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rcx, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov r8, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L242:
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L238:
  .L236:
  .L234:
  .L228:
  .L226:
  .L224:
  .L222:
  .L220:
  .L218:
  .L216:
  .L214:
  .L212:
  .L210:
  .L208:
  jmp .L206
  .L205:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1512]
  mov rsi, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rcx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov r8, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L206:
  jmp .L204
  .L203:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1560]
  mov rsi, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rcx, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov r8, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L204:
  jmp .L202
  .L201:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1648], rax
  mov rdi, [rbp-1608]
  mov rsi, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rcx, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov r8, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  .L202:
  .L200:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkMapPartialInline
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkMapPartialInline:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L243:
  test r12, r12
  jg .L244
  .L243x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-80]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_exhausted
  .L244:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_extendElemSizes
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r9, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkArgs
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rdx, [rdx]
  mov rbx, [rdx]
  test rbx, rbx
  jne .L246
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  push rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  push rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r8, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov r9, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_argRel
  add rsp, 16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L248
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-448], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-456], rax
  mov rax, 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-448]
  mov rax, [rdx+16]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-448]
  mov rax, [rdx+24]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rax, [rdx+32]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L249
  .L248:
  cmp qword ptr [rbp-440], 1
  jne .L250
  .L248x:
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov qword ptr [rbp-504], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r8, [rbp-296]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_addEdgeAcc
  .L250:
  call rt_trap_impossible
  .L251:
  .L249:
  jmp .L247
  .L246:
  cmp rbx, 1
  jne .L252
  .L246x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-544], rax
  mov rax, 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov r8, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov r9, [rbp-552]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_pushSiteAcc
  .L252:
  cmp rbx, 2
  jne .L254
  .L252x:
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  jmp .L255
  .L254:
  call rt_trap_impossible
  .L255:
  .L253:
  .L247:
  .L245:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_aliasNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_aliasNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L256:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_lookupAlias
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_lookupAlias:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L257:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L258
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L260
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L261
  .L260:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L257
  .L261:
  jmp .L259
  .L258:
  cmp qword ptr [rbp-40], 0
  jne .L262
  .L258x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L263
  .L262:
  call rt_trap_impossible
  .L263:
  .L259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases_lam267
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases_lam267:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_aliasNameOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_neq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L264:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L265
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases_lam267]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-24], rax
  jmp .L264
  .L265:
  cmp qword ptr [rbp-40], 0
  jne .L268
  .L265x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L269
  .L268:
  call rt_trap_impossible
  .L269:
  .L266:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_aliasOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_aliasOf:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L270:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L271
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L273
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdi, [rbp-104]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L275
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L276
  .L275:
  lea rax, [rip + rt_zero_ctor]
  .L276:
  jmp .L274
  .L273:
  lea rax, [rip + rt_zero_ctor]
  .L274:
  jmp .L272
  .L271:
  lea rax, [rip + rt_zero_ctor]
  .L272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlArgsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlArgsF:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L277:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L278
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlArgsF
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L279
  .L278:
  cmp qword ptr [rbp-56], 0
  jne .L280
  .L278x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlFieldsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlFieldsF:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L282:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L283
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlFieldsF
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L284
  .L283:
  cmp qword ptr [rbp-56], 0
  jne .L285
  .L283x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L286
  .L285:
  call rt_trap_impossible
  .L286:
  .L284:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlPartsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlPartsF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L287:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L288
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L290
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlPartsF
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L291
  .L290:
  cmp qword ptr [rbp-88], 1
  jne .L292
  .L290x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlPartsF
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L293
  .L292:
  call rt_trap_impossible
  .L293:
  .L291:
  jmp .L289
  .L288:
  cmp qword ptr [rbp-56], 0
  jne .L294
  .L288x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L289:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L296:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L297
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindingF
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L299
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_aliasOf
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L301
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L302
  .L301:
  cmp qword ptr [rbp-208], 0
  jne .L303
  .L301x:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rbp-328], 0
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rcx, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L304
  .L303:
  call rt_trap_impossible
  .L304:
  .L302:
  jmp .L300
  .L299:
  cmp qword ptr [rbp-136], 1
  jne .L305
  .L299x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rbp-456], 0
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rcx, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L306
  .L305:
  call rt_trap_impossible
  .L306:
  .L300:
  jmp .L298
  .L297:
  cmp qword ptr [rbp-56], 0
  jne .L307
  .L297x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L308
  .L307:
  call rt_trap_impossible
  .L308:
  .L298:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindingF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindingF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L309:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L310
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L311
  .L310:
  cmp qword ptr [rbp-64], 1
  jne .L312
  .L310x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlClausesF
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L313
  .L312:
  call rt_trap_impossible
  .L313:
  .L311:
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L314
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlExprsF
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L315
  .L314:
  cmp qword ptr [rbp-208], 0
  jne .L316
  .L314x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L317
  .L316:
  call rt_trap_impossible
  .L317:
  .L315:
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-368]
  mov rax, [rdx]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+24]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-376]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlExprsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlExprsF:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L318:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L319
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlExprsF
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L320
  .L319:
  cmp qword ptr [rbp-56], 0
  jne .L321
  .L319x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L322
  .L321:
  call rt_trap_impossible
  .L322:
  .L320:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlAltsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlAltsF:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L323:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L324
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlAltsF
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L325
  .L324:
  cmp qword ptr [rbp-56], 0
  jne .L326
  .L324x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L327
  .L326:
  call rt_trap_impossible
  .L327:
  .L325:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlClausesF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlClausesF:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L328:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L329
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rcx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlClausesF
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L330
  .L329:
  cmp qword ptr [rbp-56], 0
  jne .L331
  .L329x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L332
  .L331:
  call rt_trap_impossible
  .L332:
  .L330:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlStmtsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlStmtsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L333:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L334
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L336
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlStmtsF
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L337
  .L336:
  cmp r12, 1
  jne .L338
  .L336x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlStmtsF
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L339
  .L338:
  cmp r12, 2
  jne .L340
  .L338x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rcx, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlStmtsF
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L341
  .L340:
  call rt_trap_impossible
  .L341:
  .L339:
  .L337:
  jmp .L335
  .L334:
  cmp qword ptr [rbp-56], 0
  jne .L342
  .L334x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L343
  .L342:
  call rt_trap_impossible
  .L343:
  .L335:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1520
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L344:
  test rbx, rbx
  jg .L345
  .L344x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L346
  .L345:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L347
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_lookupAlias
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L349
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L350
  .L349:
  cmp qword ptr [rbp-88], 0
  jne .L351
  .L349x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L352
  .L351:
  call rt_trap_impossible
  .L352:
  .L350:
  jmp .L348
  .L347:
  cmp r12, 3
  jne .L353
  .L347x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rcx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L354
  .L353:
  cmp r12, 4
  jne .L355
  .L353x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rcx, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlArgsF
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-376], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L356
  .L355:
  cmp r12, 5
  jne .L357
  .L355x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rcx, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-520], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_dropAliases
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rcx, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-584], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  jmp .L358
  .L357:
  cmp r12, 6
  jne .L359
  .L357x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-624], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rcx, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlBindsF
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-728], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L360
  .L359:
  cmp r12, 7
  jne .L361
  .L359x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-768]
  mov rsi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rcx, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rcx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlAltsF
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-848], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  jmp .L362
  .L361:
  cmp r12, 8
  jne .L363
  .L361x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov rsi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rcx, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-928], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rcx, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-976]
  mov rsi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rcx, rax
  mov qword ptr [rbp-1000], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1016], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  jmp .L364
  .L363:
  cmp r12, 9
  jne .L365
  .L363x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1048], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1056]
  mov rsi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rcx, rax
  mov qword ptr [rbp-1080], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  jmp .L366
  .L365:
  cmp r12, 10
  jne .L367
  .L365x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1152]
  mov rsi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rcx, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlFieldsF
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L368
  .L367:
  cmp r12, 11
  jne .L369
  .L367x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1232]
  mov rsi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rcx, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
  mov qword ptr [rbp-1264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1272]
  mov rsi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rcx, rax
  mov qword ptr [rbp-1296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlFieldsF
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1320], 0
  jmp .L370
  .L369:
  cmp r12, 12
  jne .L371
  .L369x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1344]
  mov rsi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rcx, rax
  mov qword ptr [rbp-1368], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlStmtsF
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  jmp .L372
  .L371:
  cmp r12, 13
  jne .L373
  .L371x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1408], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1416]
  mov rsi, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rcx, rax
  mov qword ptr [rbp-1440], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlPartsF
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  jmp .L374
  .L373:
  cmp r12, 1
  jne .L375
  .L373x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L376
  .L375:
  cmp r12, 2
  jne .L377
  .L375x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L378
  .L377:
  cmp r12, 14
  jne .L379
  .L377x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L380
  .L379:
  call rt_trap_impossible
  .L380:
  .L378:
  .L376:
  .L374:
  .L372:
  .L370:
  .L368:
  .L366:
  .L364:
  .L362:
  .L360:
  .L358:
  .L356:
  .L354:
  .L348:
  .L346:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlineAliases
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlineAliases:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L381:
  mov rdi, 32
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlGoF
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strClause
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strClause:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L382:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_strCfg
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntries
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_emptyWalkAcc]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollectClauses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollectClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L383:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L384
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_inlineAliases
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-48]
  mov r8, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCfg
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntries
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAccOfSites
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  jmp .L383
  .L384:
  cmp qword ptr [rbp-80], 0
  jne .L386
  .L384x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L387
  .L386:
  call rt_trap_impossible
  .L387:
  .L385:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollectGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollectGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L388:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L389
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-192], rax
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov r9, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollectClauses
  add rsp, 16
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-48], rax
  jmp .L388
  .L389:
  cmp qword ptr [rbp-80], 0
  jne .L391
  .L389x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L392
  .L391:
  call rt_trap_impossible
  .L392:
  .L390:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollect
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollect:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L393:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_siteCollectGo
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posWalk
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posWalk:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L394:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posCfg
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWeight_x46_exprBudget
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walkAccOfPos
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_walk
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanClauses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L395:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L396
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_strSizeEntries
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  sub rsp, 8
  mov rax, [rbp-160]
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posWalk
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-56], rax
  jmp .L395
  .L396:
  cmp qword ptr [rbp-72], 0
  jne .L398
  .L396x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L399
  .L398:
  call rt_trap_impossible
  .L399:
  .L397:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanNamesGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanNamesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L400:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L401
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanClauses
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-32], rax
  jmp .L400
  .L401:
  cmp qword ptr [rbp-64], 0
  jne .L403
  .L401x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L404
  .L403:
  call rt_trap_impossible
  .L404:
  .L402:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanNames:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L405:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Visit_x46_posScanNamesGo
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posNormalize
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_posNormalize
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
