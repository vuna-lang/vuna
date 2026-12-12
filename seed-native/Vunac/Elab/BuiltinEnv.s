.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 8
  .ascii "Core.Int"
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
  .quad 11
  .ascii "Core.String"
.Llit_6:
  .quad 9
  .ascii "bi_eq_str"
.Llit_7:
  .quad 10
  .ascii "bi_neq_str"
.Llit_8:
  .quad 10
  .ascii "Core.Float"
.Llit_9:
  .quad 11
  .ascii "bi_eq_float"
.Llit_10:
  .quad 12
  .ascii "bi_neq_float"
.Llit_11:
  .quad 36
  .ascii "Vunac.Elab.BuiltinEnv.indexOfNameGo\000"
.Llit_12:
  .quad 35
  .ascii "Vunac.Elab.BuiltinEnv.ityToTermEnv\000"
.Llit_13:
  .quad 0
  .ascii ""
.Llit_14:
  .quad 1
  .ascii "_"
.Llit_15:
  .quad 41
  .ascii "Vunac.Elab.BuiltinEnv.builtinTypeGlobals\000"
.Llit_16:
  .quad 42
  .ascii "Vunac.Elab.BuiltinEnv.builtinValueGlobals\000"
.Llit_17:
  .quad 43
  .ascii "Vunac.Elab.BuiltinEnv.internalValueGlobals\000"
.Llit_18:
  .quad 1
  .ascii "a"
.Llit_19:
  .quad 1
  .ascii "b"
.Llit_20:
  .quad 38
  .ascii "Vunac.Elab.BuiltinEnv.builtinEqTyName\000"
.Llit_21:
  .quad 39
  .ascii "Vunac.Elab.BuiltinEnv.cmpBuiltinTyName\000"
.Llit_22:
  .quad 36
  .ascii "Vunac.Elab.BuiltinEnv.prependParams\000"
.Llit_23:
  .quad 46
  .ascii "Vunac.Elab.BuiltinEnv.classMethodProjectionGo\000"
.section .text
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_intTy
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_intTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_strTy
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_strTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_floatTy
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_floatTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTy
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTypeName]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTyValue
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTyValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTypeName]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_eqRuntimeName
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_eqRuntimeName:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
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
  mov rsi, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L6
  .L5:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L6:
  jmp .L2
  .L1:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L7
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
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
  mov rsi, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L12
  .L11:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L12:
  jmp .L8
  .L7:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L13
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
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
  mov rsi, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L18
  .L17:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L18:
  jmp .L14
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 96
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_array_empty
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L14:
  .L8:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_indexOfNameGo
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_indexOfNameGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L22
  mov qword ptr [rbp-72], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L25
  .L24:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L25:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1888
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 25
  jne .L27
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natTypeName]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-152], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L28
  .L27:
  cmp rbx, 21
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rax, 1
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-272], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L30
  .L29:
  cmp rbx, 20
  jne .L31
  .L29x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_atomicTypeName]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L32
  .L31:
  cmp rbx, 19
  jne .L33
  .L31x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_condvarTypeName]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L34
  .L33:
  cmp rbx, 18
  jne .L35
  .L33x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mutexTypeName]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L36
  .L35:
  cmp rbx, 17
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadTypeName]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-376], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-384], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L38
  .L37:
  cmp rbx, 16
  jne .L39
  .L37x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mbufferTypeName]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  jmp .L40
  .L39:
  cmp rbx, 15
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-448], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-464], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L42
  .L41:
  cmp rbx, 14
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_marrayTypeName]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-512], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-520], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-528], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L44
  .L43:
  cmp rbx, 13
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_cellTypeName]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-576], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-584], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-592], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L46
  .L45:
  cmp rbx, 24
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecTypeName]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-664], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-688], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-696], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-704], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  jmp .L48
  .L47:
  cmp rbx, 12
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_arrayTypeName]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-752], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-760], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-768], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L50
  .L49:
  cmp rbx, 11
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_indexOfNameGo
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L53
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-832], rax
  mov rax, 0
  mov qword ptr [rbp-840], rax
  mov rax, 0
  mov qword ptr [rbp-848], rax
  mov rax, 0
  mov qword ptr [rbp-856], rax
  mov rax, 0
  mov qword ptr [rbp-864], rax
  mov rax, 0
  mov qword ptr [rbp-872], rax
  mov rax, 0
  mov qword ptr [rbp-880], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-864]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-880]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L54
  .L53:
  test r12, r12
  jne .L55
  .L53x:
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  jmp .L56
  .L55:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  call rt_trap_case
  .L56:
  .L54:
  jmp .L52
  .L51:
  cmp rbx, 10
  jne .L57
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-936], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-968], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-976], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-984], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-936]
  mov qword ptr [rbp-936], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1008], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1016], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1024], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L58
  .L57:
  cmp rbx, 9
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1048], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-1056], rax
  mov rax, 0
  mov qword ptr [rbp-1064], rax
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1088], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rsi, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  jmp .L60
  .L59:
  cmp rbx, 8
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1160], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-1168], rax
  mov rax, 0
  mov qword ptr [rbp-1176], rax
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1200], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rsi, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1248], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L62
  .L61:
  cmp rbx, 23
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L64
  .L63:
  cmp rbx, 7
  jne .L65
  .L63x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effTypeName]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  mov qword ptr [rbp-1320], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effNamedName]
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effDefaultInstance]
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1376], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1384], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHostOpName]
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1432], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1440], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-1488], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1496], rax
  call rt_alloc32
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1512], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1600], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1608], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1640], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1648], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1656], 0
  jmp .L66
  .L65:
  cmp rbx, 6
  jne .L67
  .L65x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1664], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effTypeName]
  mov qword ptr [rbp-1672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1688], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-1696], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1720], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1728], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1736], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1768], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1776], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1784], 0
  jmp .L68
  .L67:
  cmp rbx, 5
  jne .L69
  .L67x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listFamilyName]
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1816], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1832], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-1840], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  jmp .L70
  .L69:
  cmp rbx, 4
  jne .L71
  .L69x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natTypeName]
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L72
  .L71:
  cmp rbx, 3
  jne .L73
  .L71x:
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTy]
  jmp .L74
  .L73:
  cmp rbx, 22
  jne .L75
  .L73x:
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_floatTy]
  jmp .L76
  .L75:
  cmp rbx, 2
  jne .L77
  .L75x:
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_strTy]
  jmp .L78
  .L77:
  cmp rbx, 1
  jne .L79
  .L77x:
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_intTy]
  jmp .L80
  .L79:
  test rbx, rbx
  jne .L81
  .L79x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-1872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1880], 0
  jmp .L82
  .L81:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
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
  .L52:
  .L50:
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
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_typeCtorKindTerm
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_typeCtorKindTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  .L83:
  mov rax, [rbp-16]
  test rax, rax
  jg .L84
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L85
  .L84:
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_typeCtorKindTerm
  mov qword ptr [rbp-96], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L85:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam86
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam86:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam87
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam87:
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_typeCtorKindTerm
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam86_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicNames]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam87_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicArities]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals_lam88
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals_lam88:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals_lam88_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_userIntrinsics]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals_lam89
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals_lam89:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals_lam89_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_internalIntrinsics]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_compilerHelperGlobals
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_compilerHelperGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_discardLinFunName]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_unitTypeName]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_ityToTermEnv
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinGlobals
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals]
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_compilerHelperGlobals]
  mov rsi, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames_lam90
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames_lam90:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_coreDeclaredTypeNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  xor rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames_lam90_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinIntrinsicNames]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_intrinsicNamesOfAll
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_intrinsicNamesOfAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicName_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_allIntrinsics]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_redeclareBannedName
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_redeclareBannedName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L91:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L92
  mov rax, 1
  jmp .L93
  .L92:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_intrinsicNamesOfAll]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinEqTyName
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinEqTyName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L94:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L95
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L97
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L99
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L100
  .L99:
  lea rax, [rip + rt_zero_ctor]
  .L100:
  jmp .L98
  .L97:
  lea rax, [rip + rt_zero_ctor]
  .L98:
  jmp .L96
  .L95:
  lea rax, [rip + rt_zero_ctor]
  .L96:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L101
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intTypeName]
  call rt_str_eq
  test rax, rax
  je .L103
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intTypeName]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L104
  .L103:
  mov rdi, [rbp-144]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  test rax, rax
  je .L105
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L106
  .L105:
  mov rdi, [rbp-144]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatTypeName]
  call rt_str_eq
  test rax, rax
  je .L107
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatTypeName]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L108
  .L107:
  lea rax, [rip + rt_zero_ctor]
  .L108:
  .L106:
  .L104:
  jmp .L102
  .L101:
  test rbx, rbx
  jne .L109
  .L101x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L110
  .L109:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  call rt_trap_case
  .L110:
  .L102:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_cmpBuiltinTyName
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_cmpBuiltinTyName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L112
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L114
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L116
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L117
  .L116:
  lea rax, [rip + rt_zero_ctor]
  .L117:
  jmp .L115
  .L114:
  lea rax, [rip + rt_zero_ctor]
  .L115:
  jmp .L113
  .L112:
  lea rax, [rip + rt_zero_ctor]
  .L113:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L118
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_cmpSpecializedTyNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L120
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L121
  .L120:
  lea rax, [rip + rt_zero_ctor]
  .L121:
  jmp .L119
  .L118:
  test rbx, rbx
  jne .L122
  .L118x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L123
  .L122:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  call rt_trap_case
  .L123:
  .L119:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_prependParams
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_prependParams:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L124:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L125
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_prependParams
  mov qword ptr [rbp-112], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L126
  .L125:
  test rbx, rbx
  jne .L127
  .L125x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L128
  .L127:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L128:
  .L126:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_classMethodProjectionGo
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_classMethodProjectionGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L129:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L130
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  mov rax, [rax]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov rax, [rax]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_lastSegGo
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L132
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L133
  .L132:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L129
  .L133:
  jmp .L131
  .L130:
  cmp qword ptr [rbp-48], 0
  jne .L134
  .L130x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L135
  .L134:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L135:
  .L131:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_classMethodProjection
vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_classMethodProjection:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L136:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  mov rdx, rdi
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_classMethodProjectionGo
.section .note.GNU-stack,"",@progbits
