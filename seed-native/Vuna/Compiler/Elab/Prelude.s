.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 3
  .ascii "Int"
.Llit_1:
  .quad 2
  .ascii "=="
.Llit_2:
  .quad 2
  .ascii "eq"
.Llit_3:
  .quad 9
  .ascii "bi_eq_int"
.Llit_4:
  .quad 10
  .ascii "bi_neq_int"
.Llit_5:
  .quad 6
  .ascii "String"
.Llit_6:
  .quad 9
  .ascii "bi_eq_str"
.Llit_7:
  .quad 10
  .ascii "bi_neq_str"
.Llit_8:
  .quad 5
  .ascii "Float"
.Llit_9:
  .quad 11
  .ascii "bi_eq_float"
.Llit_10:
  .quad 12
  .ascii "bi_neq_float"
.Llit_11:
  .quad 0
  .ascii ""
.Llit_12:
  .quad 1
  .ascii "_"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_intTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_intTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_strTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_strTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_floatTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_floatTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_floatTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_boolTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_boolTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_eqRuntimeName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_eqRuntimeName:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L1
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_str_eq
  test rax, rax
  je .L3
  mov rax, 1
  jmp .L4x
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  .L4:
  test rax, rax
  je .L5
  .L4x:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L6
  .L5:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  .L6:
  jmp .L2
  .L1:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_str_eq
  test rax, rax
  je .L7
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_str_eq
  test rax, rax
  je .L9
  mov rax, 1
  jmp .L10x
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call rt_str_eq
  .L10:
  test rax, rax
  je .L11
  .L10x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  jmp .L12
  .L11:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  .L12:
  jmp .L8
  .L7:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  call rt_str_eq
  test rax, rax
  je .L13
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  call rt_str_eq
  test rax, rax
  je .L15
  mov rax, 1
  jmp .L16x
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  call rt_str_eq
  .L16:
  test rax, rax
  je .L17
  .L16x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  jmp .L18
  .L17:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  .L18:
  jmp .L14
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 93
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  .L14:
  .L8:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_indexOfNameGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_indexOfNameGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L19:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L20
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L22
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L23
  .L22:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L19
  .L23:
  jmp .L21
  .L20:
  cmp qword ptr [rbp-48], 0
  jne .L24
  .L20x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L25
  .L24:
  call rt_trap_impossible
  .L25:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 1584
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L27
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 4
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L28
  .L27:
  cmp qword ptr [rbp-40], 19
  jne .L29
  .L27x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_atomicTypeName]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 2
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L30
  .L29:
  cmp qword ptr [rbp-40], 18
  jne .L31
  .L29x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_condvarTypeName]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L32
  .L31:
  cmp qword ptr [rbp-40], 17
  jne .L33
  .L31x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mutexTypeName]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 2
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L34
  .L33:
  cmp qword ptr [rbp-40], 16
  jne .L35
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_threadTypeName]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 2
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 6
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L36
  .L35:
  cmp qword ptr [rbp-40], 15
  jne .L37
  .L35x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mbufferTypeName]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 2
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  jmp .L38
  .L37:
  cmp qword ptr [rbp-40], 14
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 2
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-336], rax
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 6
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  jmp .L40
  .L39:
  cmp qword ptr [rbp-40], 13
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_marrayTypeName]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 2
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 6
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  jmp .L42
  .L41:
  cmp qword ptr [rbp-40], 12
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_cellTypeName]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 2
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-464], rax
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 6
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  jmp .L44
  .L43:
  cmp qword ptr [rbp-40], 11
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_arrayTypeName]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 2
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-528], rax
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 6
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  jmp .L46
  .L45:
  cmp qword ptr [rbp-40], 10
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-560]
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_indexOfNameGo
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L49
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-608], rax
  mov rax, 0
  mov qword ptr [rbp-616], rax
  mov rax, 0
  mov qword ptr [rbp-624], rax
  mov rax, 0
  mov qword ptr [rbp-632], rax
  mov rax, 0
  mov qword ptr [rbp-640], rax
  mov rax, 0
  mov qword ptr [rbp-648], rax
  mov rax, 0
  mov qword ptr [rbp-656], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  jmp .L50
  .L49:
  cmp qword ptr [rbp-576], 0
  jne .L51
  .L49x:
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx], 2
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  jmp .L52
  .L51:
  call rt_trap_impossible
  .L52:
  .L50:
  jmp .L48
  .L47:
  cmp qword ptr [rbp-40], 9
  jne .L53
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-720], rax
  mov rax, 0
  mov qword ptr [rbp-728], rax
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-752], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-776]
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-800], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-808]
  mov qword ptr [rdx], 4
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  jmp .L54
  .L53:
  cmp qword ptr [rbp-40], 8
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-832], rax
  mov rax, 0
  mov qword ptr [rbp-840], rax
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-848]
  mov qword ptr [rdx], 2
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-864], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, [rbp-904]
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-912], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-920]
  mov qword ptr [rdx], 4
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  jmp .L56
  .L55:
  cmp qword ptr [rbp-40], 22
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-944]
  mov qword ptr [rdx], 2
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  jmp .L58
  .L57:
  cmp qword ptr [rbp-40], 7
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effTypeName]
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-968]
  mov qword ptr [rdx], 2
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  mov qword ptr [rbp-984], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effNamedName]
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], 2
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effDefaultInstance]
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-1024]
  mov qword ptr [rdx], 13
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effHostOpName]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], 2
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-1160], rax
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], 7
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1224], rax
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-1232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, [rbp-1248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-1264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rdx], 7
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1288], rax
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-1312]
  mov qword ptr [rdx], 6
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-1328], rax
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, [rbp-1336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1352]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  jmp .L60
  .L59:
  cmp qword ptr [rbp-40], 6
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effTypeName]
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, [rbp-1376]
  mov qword ptr [rdx], 2
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1384], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-1392], rax
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-1400]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], 7
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-1432]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, [rbp-1448]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-1464], rax
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, [rbp-1472]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  jmp .L62
  .L61:
  cmp qword ptr [rbp-40], 5
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1496], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_listFamilyName]
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], 2
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-1528], rax
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-1536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-1552]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  jmp .L64
  .L63:
  cmp qword ptr [rbp-40], 4
  jne .L65
  .L63x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natTypeName]
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1568], rax
  mov rdx, [rbp-1568]
  mov qword ptr [rdx], 2
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  jmp .L66
  .L65:
  cmp qword ptr [rbp-40], 3
  jne .L67
  .L65x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTy]
  jmp .L68
  .L67:
  cmp qword ptr [rbp-40], 21
  jne .L69
  .L67x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_floatTy]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-40], 2
  jne .L71
  .L69x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_strTy]
  jmp .L72
  .L71:
  cmp qword ptr [rbp-40], 1
  jne .L73
  .L71x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_intTy]
  jmp .L74
  .L73:
  cmp qword ptr [rbp-40], 0
  jne .L75
  .L73x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], 3
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  jmp .L76
  .L75:
  call rt_trap_impossible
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
  .L56:
  .L54:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_typeCtorKindTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_typeCtorKindTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L77:
  mov rax, [rbp-16]
  test rax, rax
  jg .L78
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 3
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L79
  .L78:
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 3
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_typeCtorKindTerm
  mov qword ptr [rbp-104], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 4
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals_lam80
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals_lam80:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 3
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals_lam81
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals_lam81:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_typeCtorKindTerm
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals_lam80_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_typeIntrinsicNames]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals_lam81_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_typeIntrinsicArities]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeValueGlobals_lam82
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeValueGlobals_lam82:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeValueGlobals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeValueGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeValueGlobals_lam82_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_userIntrinsics]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_internalValueGlobals_lam83
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_internalValueGlobals_lam83:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_ityToTermEnv
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_internalValueGlobals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_internalValueGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_internalValueGlobals_lam83_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_internalIntrinsics]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeGlobals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeTypeGlobals]
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeValueGlobals]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_internalValueGlobals]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeNames:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_preludeTypeNames]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_preludeValueNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_intrinsicNamesOfAll
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_intrinsicNamesOfAll:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_allIntrinsics]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map_x36_s13
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_redeclareBannedName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_redeclareBannedName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L84:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L85
  mov rax, 1
  jmp .L86
  .L85:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_intrinsicNamesOfAll]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_builtinEqTyName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_builtinEqTyName:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L87:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L88
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L90
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_nat_from_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_eq_int
  test rax, rax
  je .L92
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  jmp .L93
  .L92:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L93:
  jmp .L91
  .L90:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  .L91:
  jmp .L89
  .L88:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L89:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L94
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intTypeName]
  call rt_str_eq
  test rax, rax
  je .L96
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intTypeName]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L97
  .L96:
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  test rax, rax
  je .L98
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  jmp .L99
  .L98:
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_floatTypeName]
  call rt_str_eq
  test rax, rax
  je .L100
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_floatTypeName]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  jmp .L101
  .L100:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  .L101:
  .L99:
  .L97:
  jmp .L95
  .L94:
  cmp qword ptr [rbp-160], 0
  jne .L102
  .L94x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  jmp .L103
  .L102:
  call rt_trap_impossible
  .L103:
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_cmpBuiltinTyName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_cmpBuiltinTyName:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L105
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L107
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_nat_from_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_eq_int
  test rax, rax
  je .L109
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  jmp .L110
  .L109:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L110:
  jmp .L108
  .L107:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  .L108:
  jmp .L106
  .L105:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L106:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L111
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_cmpSpecializedTyNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L113
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L114
  .L113:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L114:
  jmp .L112
  .L111:
  cmp qword ptr [rbp-160], 0
  jne .L115
  .L111x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  jmp .L116
  .L115:
  call rt_trap_impossible
  .L116:
  .L112:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_prependParams
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_prependParams:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L118
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_prependParams
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 4
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L119
  .L118:
  cmp qword ptr [rbp-40], 0
  jne .L120
  .L118x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L121
  .L120:
  call rt_trap_impossible
  .L121:
  .L119:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjectionGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjectionGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L122:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L123
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_sub
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov rax, [rax]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov rdx, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_lastSegGo
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  call rt_str_eq
  test rax, rax
  je .L125
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L126
  .L125:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L122
  .L126:
  jmp .L124
  .L123:
  cmp qword ptr [rbp-48], 0
  jne .L127
  .L123x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L128
  .L127:
  call rt_trap_impossible
  .L128:
  .L124:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjection
vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjection:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L129:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjectionGo
.section .note.GNU-stack,"",@progbits
