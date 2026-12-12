.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 7
  .ascii "process"
.Llit_1:
  .quad 13
  .ascii "process-error"
.Llit_2:
  .quad 37
  .ascii "Base.Effect.Process.processErrorText\000"
.Llit_3:
  .quad 9
  .ascii "process: "
.Llit_4:
  .quad 16
  .ascii ": host I/O error"
.Llit_5:
  .quad 37
  .ascii ": too many concurrent child processes"
.Llit_6:
  .quad 19
  .ascii ": permission denied"
.Llit_7:
  .quad 19
  .ascii ": no such directory"
.Llit_8:
  .quad 41
  .ascii "Base.Effect.Process.processOpHIOWithHost\000"
.Llit_9:
  .quad 6
  .ascii "runIn "
.Llit_10:
  .quad 5
  .ascii "spawn"
.Llit_11:
  .quad 4
  .ascii "wait"
.Llit_12:
  .quad 10
  .ascii "spawnPiped"
.Llit_13:
  .quad 8
  .ascii "spawnPty"
.Llit_14:
  .quad 5
  .ascii "write"
.Llit_15:
  .quad 4
  .ascii "read"
.Llit_16:
  .quad 5
  .ascii "close"
.Llit_17:
  .quad 6
  .ascii "resize"
.Llit_18:
  .quad 7
  .ascii "default"
.Llit_19:
  .quad 37
  .ascii "Base.Effect.Process.processErrorOpHR\000"
.Llit_20:
  .quad 40
  .ascii "Base.Effect.Process.runProcessErrorHost\000"
.Llit_21:
  .quad 6
  .ascii "vuna: "
.Llit_22:
  .quad 1
  .ascii "\012"
.Llit_23:
  .quad 34
  .ascii "unreachable: process error handler"
.section .text
.globl vuna_Base_x46_Effect_x46_Process_x46_selfArgs_lam1
vuna_Base_x46_Effect_x46_Process_x46_selfArgs_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, 485051770
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_selfArgs
vuna_Base_x46_Effect_x46_Process_x46_selfArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_selfArgs_lam1]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_selfExit_lam3
vuna_Base_x46_Effect_x46_Process_x46_selfExit_lam3:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 485051770
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_selfExit
vuna_Base_x46_Effect_x46_Process_x46_selfExit:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_selfExit_lam3]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_childRunIn_lam5
vuna_Base_x46_Effect_x46_Process_x46_childRunIn_lam5:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, 485051770
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_childRunIn
vuna_Base_x46_Effect_x46_Process_x46_childRunIn:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L4:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_childRunIn_lam5]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_childSpawn_lam7
vuna_Base_x46_Effect_x46_Process_x46_childSpawn_lam7:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 485051770
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_childSpawn
vuna_Base_x46_Effect_x46_Process_x46_childSpawn:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_childSpawn_lam7]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_childWait_lam9
vuna_Base_x46_Effect_x46_Process_x46_childWait_lam9:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 485051770
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_childWait
vuna_Base_x46_Effect_x46_Process_x46_childWait:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_childWait_lam9]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processFail_lam11
vuna_Base_x46_Effect_x46_Process_x46_processFail_lam11:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_sendCoreId_5]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 44116993
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Core_x46_sendCoreId
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processFail
vuna_Base_x46_Effect_x46_Process_x46_processFail:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processFail_lam11]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L12:
  cmp rbx, 1
  jne .L13
  .L12x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L14
  .L13:
  cmp rbx, 2
  jne .L15
  .L13x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L16
  .L15:
  cmp rbx, 10
  jne .L17
  .L15x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L18
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L18:
  .L16:
  .L14:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processErrorText
vuna_Base_x46_Effect_x46_Process_x46_processErrorText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L20
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  jmp .L21
  .L20:
  cmp rbx, 2
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L23
  .L22:
  cmp rbx, 1
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-72]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L25
  .L24:
  test rbx, rbx
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-88]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  jmp .L27
  .L26:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L27:
  .L25:
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam29
vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam29:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_host_status_get
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam28
vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam28:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-24], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam29_2]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processHostStatus
vuna_Base_x46_Effect_x46_Process_x46_processHostStatus:
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam28_2]
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam35
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam35:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L36
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L37
  .L36:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L37:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L38
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L38:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L39:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam34
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam34:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam35]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L40
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L40:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam33
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam33:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam34]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam42
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam42:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_getArgs
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam45
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam45:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, [rdi+16]
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam44
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam44:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam45]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L46
  mov rsi, [rbp-64]
  mov rdx, [rbp-96]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L47
  .L46:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam43
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam43:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam44]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam50
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam50:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_exit_with
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam57
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam57:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L58
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L59
  .L58:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L59:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L60
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L60:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam56
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam56:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam57]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L62
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L62:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam55
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam55:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam56]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam65
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam65:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_tryRunIn
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam64
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam64:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam65]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam70
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam70:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L71
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L72
  .L71:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L72:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L73
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L74
  .L73:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam69
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam69:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam70]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L75
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L76
  .L75:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L76:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam68
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam68:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam69]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam81
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam81:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam78
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam78:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov r11, [rbp-40]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L79
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  jmp .L80
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam81]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L82
  mov rsi, [rbp-152]
  mov rdx, [rbp-184]
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  jmp .L83
  .L82:
  mov rax, [rbp-184]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 16
  .L83:
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam77
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam77:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam78]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam67
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam67:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam68_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam77]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rdi, [rbp-104]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam66
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam66:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam67]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam88
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam88:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L89
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L90
  .L89:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L90:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L91
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L91:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam87
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam87:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam88]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L93
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L93:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam86
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam86:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam87]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam96
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam96:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_spawn_self
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam95
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam95:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam96]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam101
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam101:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L102
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L103
  .L102:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L103:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L104
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L105
  .L104:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L105:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam100
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam100:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam101]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L106
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L107
  .L106:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam99
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam99:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam100]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam112
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam112:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam109
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam109:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L110
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L111
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L113
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L114
  .L113:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L114:
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam108
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam108:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam109]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam98
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam98:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam99_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam108]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam97
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam97:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam98]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam119
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam119:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L120
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L121
  .L120:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L121:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L122
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L122:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam118
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam118:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam119]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L124
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L124:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L125:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam117
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam117:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam118]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam127
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam127:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_wait_pid
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam126
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam126:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam127]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam132
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam132:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L133
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L134
  .L133:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L134:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L135
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L136
  .L135:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L136:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam131
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam131:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam132]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L137
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L138
  .L137:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L138:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam130
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam130:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam131]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam143
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam143:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam140
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam140:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L141
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L142
  .L141:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam143]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L144
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L145
  .L144:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L145:
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam139
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam139:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam140]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam129
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam129:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam130_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam139]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam128
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam128:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam129]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam150
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam150:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L151
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L152
  .L151:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L152:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L153
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L153:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L154:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam149
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam149:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam150]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L155
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L155:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L156:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam148
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam148:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam149]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam158
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam158:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_spawn_piped
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam157
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam157:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam158]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam163
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam163:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L164
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L165
  .L164:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L165:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L166
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L167
  .L166:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L167:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam162
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam162:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam163]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L168
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L169
  .L168:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L169:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam161
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam161:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam162]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam174
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam174:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam171
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam171:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L172
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L173
  .L172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam174]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L175
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L176
  .L175:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L176:
  .L173:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam170
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam170:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam171]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam160
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam160:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam161_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam170]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam159
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam159:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam160]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam181
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam181:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L182
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L183
  .L182:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L183:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L184
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L184:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L185:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam180
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam180:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam181]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L186
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L186:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L187:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam179
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam179:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam180]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam189
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam189:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call rt_spawn_pty
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam188
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam188:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam189]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam194
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam194:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L195
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L196
  .L195:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L196:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L197
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L198
  .L197:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L198:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam193
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam193:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam194]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L199
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L200
  .L199:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L200:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam192
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam192:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam193]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam205
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam205:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam202
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam202:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L203
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L204
  .L203:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam205]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L206
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L207
  .L206:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L207:
  .L204:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam201
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam201:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam202]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam191
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam191:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam192_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam201]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam190
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam190:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam191]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam212
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam212:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L213
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L214
  .L213:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L214:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L215
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L215:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L216:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam211
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam211:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam212]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L217
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L217:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L218:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam210
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam210:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam211]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam220
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam220:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_child_write
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam219
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam219:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam220]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam225
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam225:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L226
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L227
  .L226:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L227:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L228
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L229
  .L228:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L229:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam224
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam224:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam225]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L230
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L231
  .L230:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L231:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam223
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam223:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam224]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam236
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam236:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam233
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam233:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L234
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L235
  .L234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam236]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L237
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L238
  .L237:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L238:
  .L235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam232
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam232:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam233]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam222
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam222:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam223_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam232]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam221
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam221:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam222]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam243
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam243:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L244
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L245
  .L244:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L245:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L246
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L246:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L247:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam242
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam242:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam243]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L248
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L248:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L249:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam241
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam241:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam242]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam251
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam251:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call rt_child_read
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam250
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam250:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam251]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam256
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam256:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L257
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L258
  .L257:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L258:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L259
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L260
  .L259:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L260:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam255
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam255:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam256]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L261
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L262
  .L261:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L262:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam254
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam254:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam255]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam267
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam267:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam272
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam272:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam277
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam277:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam264
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam264:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rbx, [rdi+32]
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, rbx
  mov r10, 1
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L265
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam267]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L268
  mov rsi, [rbp-80]
  mov rdx, [rbp-112]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L269
  .L268:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L269:
  jmp .L266
  .L265:
  mov r11, rbx
  mov r10, 2
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L270
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam272]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L273
  mov rsi, [rbp-144]
  mov rdx, [rbp-176]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L274
  .L273:
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L274:
  jmp .L271
  .L270:
  mov r11, rbx
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L275
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], rbx
  mov rdi, rax
  mov rsi, rbx
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L276
  .L275:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam277]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-256]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L278
  mov rsi, [rbp-280]
  mov rdx, [rbp-312]
  mov rdi, [rbp-256]
  mov r11, [rdi]
  call r11
  jmp .L279
  .L278:
  mov rax, [rbp-312]
  push rax
  mov rax, [rbp-280]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-256]
  call rt_apply
  add rsp, 16
  .L279:
  .L276:
  .L271:
  .L266:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam263
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam263:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam264]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam253
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam253:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam254_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam263]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rdi, [rbp-104]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam252
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam252:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam253]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam284
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam284:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L285
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L286
  .L285:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L286:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L287
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L287:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam283
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam283:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam284]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L289
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L289:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L290:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam282
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam282:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam283]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam292
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam292:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_child_close
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam291
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam292]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam297
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam297:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L298
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L299
  .L298:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L299:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L300
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L301
  .L300:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L301:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam296
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam296:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam297]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L302
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L303
  .L302:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L303:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam295
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam295:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam296]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam308
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam308:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam305
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam305:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L306
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L307
  .L306:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam308]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L309
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L310
  .L309:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L310:
  .L307:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam304
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam304:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam305]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam294
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam294:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam295_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam304]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam293
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam293:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam294]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam315
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam315:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L316
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L317
  .L316:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L317:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L318
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L318:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L319:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam314
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam314:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam315]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L320
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L320:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam313
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam313:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam314]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam323
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam323:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call rt_child_resize
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam322
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam322:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam323]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam328
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam328:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L329
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L330
  .L329:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L330:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L331
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L332
  .L331:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L332:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam327
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam327:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam328]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L333
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L334
  .L333:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam326
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam326:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam327]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_processFail
vuna_gv_Base_x46_Effect_x46_Process_x46_processFail:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Process_x46_processFail
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode
vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam339
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam339:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam336
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam336:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov r11, [rbp-32]
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setne al
  test rax, rax
  je .L337
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2]
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-80], rax
  mov rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_processFail
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  call rt_m_run_eff
  jmp .L338
  .L337:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam339]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L340
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L341
  .L340:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L341:
  .L338:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam335
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam335:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam336]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam325
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam325:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov rax, [rdi+32]
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam326_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam335]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam324
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam324:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam325]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost
vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1488
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  .L30:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L31
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam33_2]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam42_2]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam43]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-128]
  mov rdx, rax
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L32
  .L31:
  cmp rbx, 1
  jne .L48
  .L31x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam50]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_runHost
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L51
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rdi, [rbp-168]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L51:
  mov rax, [rbp-200]
  push rax
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-168]
  call rt_apply
  add rsp, 16
  .L52:
  jmp .L49
  .L48:
  cmp rbx, 2
  jne .L53
  .L48x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam55_2]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam64_2]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-264], rax
  mov rsi, [rbp-256]
  mov rdx, rax
  mov rdi, [rbp-248]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-280], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam66]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-296], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-328], rax
  mov rsi, [rbp-320]
  mov rdx, rax
  mov rdi, [rbp-312]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 3
  jne .L84
  .L53x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam86_2]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam95_1]
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-392], rax
  mov rsi, rax
  mov rdi, [rbp-384]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-408], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam97]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-424], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-456], rax
  mov rsi, [rbp-448]
  mov rdx, rax
  mov rdi, [rbp-440]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L85
  .L84:
  cmp rbx, 4
  jne .L115
  .L84x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam117_2]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam126_1]
  mov qword ptr [rbp-504], rax
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-520], rax
  mov rsi, rax
  mov rdi, [rbp-512]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-528], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-536], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-544], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam128]
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-552], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-584], rax
  mov rsi, [rbp-576]
  mov rdx, rax
  mov rdi, [rbp-568]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L116
  .L115:
  cmp rbx, 5
  jne .L146
  .L115x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam148_2]
  mov qword ptr [rbp-616], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam157_1]
  mov qword ptr [rbp-632], rax
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-648], rax
  mov rsi, rax
  mov rdi, [rbp-640]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-656], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-664], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam159]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-632]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-680], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-712], rax
  mov rsi, [rbp-704]
  mov rdx, rax
  mov rdi, [rbp-696]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L147
  .L146:
  cmp rbx, 6
  jne .L177
  .L146x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-744], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-752], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam179_2]
  mov qword ptr [rbp-760], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam188_3]
  mov qword ptr [rbp-776], rax
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-808], rax
  mov rsi, [rbp-792]
  mov rdx, [rbp-800]
  mov rcx, rax
  mov rdi, [rbp-784]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-824], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-832], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam190]
  mov rdx, [rbp-832]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-840], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-872], rax
  mov rsi, [rbp-864]
  mov rdx, rax
  mov rdi, [rbp-856]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L178
  .L177:
  cmp rbx, 7
  jne .L208
  .L177x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam210_2]
  mov qword ptr [rbp-912], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam219_2]
  mov qword ptr [rbp-928], rax
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-952], rax
  mov rsi, [rbp-944]
  mov rdx, rax
  mov rdi, [rbp-936]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-960], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-968], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-976], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam221]
  mov rdx, [rbp-976]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-928]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-960]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-984], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-1016], rax
  mov rsi, [rbp-1008]
  mov rdx, rax
  mov rdi, [rbp-1000]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L209
  .L208:
  cmp rbx, 8
  jne .L239
  .L208x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1048], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam241_2]
  mov qword ptr [rbp-1064], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam250_3]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1120], rax
  mov rsi, [rbp-1104]
  mov rdx, [rbp-1112]
  mov rcx, rax
  mov rdi, [rbp-1096]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1128], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam252]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1088]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-1152], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1184], rax
  mov rsi, [rbp-1176]
  mov rdx, rax
  mov rdi, [rbp-1168]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L240
  .L239:
  cmp rbx, 9
  jne .L280
  .L239x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam282_2]
  mov qword ptr [rbp-1216], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam291_1]
  mov qword ptr [rbp-1232], rax
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1248], rax
  mov rsi, rax
  mov rdi, [rbp-1240]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1256], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1272], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam293]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-1280], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1312], rax
  mov rsi, [rbp-1304]
  mov rdx, rax
  mov rdi, [rbp-1296]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L281
  .L280:
  cmp rbx, 10
  jne .L311
  .L280x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1344], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam313_2]
  mov qword ptr [rbp-1360], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1]
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam322_3]
  mov qword ptr [rbp-1376], rax
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1408], rax
  mov rsi, [rbp-1392]
  mov rdx, [rbp-1400]
  mov rcx, rax
  mov rdi, [rbp-1384]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1416], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-1424], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1432], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam324]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1416]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-1440], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1472], rax
  mov rsi, [rbp-1464]
  mov rdx, rax
  mov rdi, [rbp-1456]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L312
  .L311:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L312:
  .L281:
  .L240:
  .L209:
  .L178:
  .L147:
  .L116:
  .L85:
  .L54:
  .L49:
  .L32:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam345
vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam345:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam344
vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam344:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam345]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost
vuna_gv_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost
.globl vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam343
vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam343:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_handleCoreAtId_7]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam344_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 485051770
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Core_x46_handleCoreAtId
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost
vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L342:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam343]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost
vuna_gv_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessHost_lam347
vuna_Base_x46_Effect_x46_Process_x46_runProcessHost_lam347:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_joinEff_1]
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_2]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Core_x46_joinEff
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessHost
vuna_Base_x46_Effect_x46_Process_x46_runProcessHost:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L346:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessHost_lam347]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processErrorRet
vuna_Base_x46_Effect_x46_Process_x46_processErrorRet:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L348:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_processErrorOpHR
vuna_Base_x46_Effect_x46_Process_x46_processErrorOpHR:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  .L349:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L350
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Effect_x46_Process_x46_processErrorText
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L351
  .L350:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  call rt_trap_case
  .L351:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorRet
vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorRet:
  mov rdi, rsi
  jmp vuna_Base_x46_Effect_x46_Process_x46_processErrorRet
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOpHR
vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOpHR:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Base_x46_Effect_x46_Process_x46_processErrorOpHR
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessError_lam353
vuna_Base_x46_Effect_x46_Process_x46_runProcessError_lam353:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Core_x46_handleCoreAtId_7]
  mov rdi, [rbp-16]
  call rt_effect_id
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorRet_1]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOpHR_4]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 44116993
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Core_x46_handleCoreAtId
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessError
vuna_Base_x46_Effect_x46_Process_x46_runProcessError:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L352:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessError_lam353]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam358
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam358:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam361
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam361:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call rt_prim_eff_eprint
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam363
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam363:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, 1
  call rt_prim_eff_exit
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam365
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam365:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-24], rdx
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_prim_fail
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam364
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam364:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam365_2]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam367
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam367:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L368
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L369
  .L368:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L369:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam366
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam366:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam367]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L370
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L371
  .L370:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L371:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam362
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam362:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam363_2]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam364_1]
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam366]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam373
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam373:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L374
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L375
  .L374:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L375:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam372
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam372:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam373]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L376
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L377
  .L376:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L377:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam355
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam355:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L356
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam358]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L357
  .L356:
  cmp rbx, 1
  jne .L359
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam361]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Effect_x46_Host_x46_hostSync
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam362_1]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam372]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L360
  .L359:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L360:
  .L357:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam379
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam379:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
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
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L380
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L381
  .L380:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L381:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam378
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam378:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam379]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L382
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L383
  .L382:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L383:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost
vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L354:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Process_x46_runProcessError
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam355_1]
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam378]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_childWait
vuna_gv_Base_x46_Effect_x46_Process_x46_childWait:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Process_x46_childWait
.globl vuna_gv_Base_x46_Effect_x46_Process_x46_selfExit
vuna_gv_Base_x46_Effect_x46_Process_x46_selfExit:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Base_x46_Effect_x46_Process_x46_selfExit
.section .note.GNU-stack,"",@progbits
