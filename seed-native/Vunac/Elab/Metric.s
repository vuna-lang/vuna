.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 31
  .ascii "Vunac.Elab.Metric.kindIsOpaque\000"
.Llit_1:
  .quad 34
  .ascii "Vunac.Elab.Metric.firstMissingSum\000"
.Llit_2:
  .quad 37
  .ascii "Vunac.Elab.Metric.missingMetricField\000"
.Llit_3:
  .quad 35
  .ascii "Vunac.Elab.Metric.fieldOnNonRecord\000"
.Llit_4:
  .quad 0
  .ascii ""
.Llit_5:
  .quad 29
  .ascii "Vunac.Elab.Metric.isDataDecl\000"
.Llit_6:
  .quad 32
  .ascii "Vunac.Elab.Metric.anyAxiomNamed\000"
.Llit_7:
  .quad 30
  .ascii "Vunac.Elab.Metric.declHasName\000"
.Llit_8:
  .quad 27
  .ascii "Vunac.Elab.Metric.anyNamed\000"
.Llit_9:
  .quad 31
  .ascii "Vunac.Elab.Metric.recordOfName\000"
.Llit_10:
  .quad 33
  .ascii "Vunac.Elab.Metric.checkMetricsGo\000"
.section .text
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_kindIsOpaque
vuna_Vunac_x46_Elab_x46_Metric_x46_kindIsOpaque:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L1
  mov rax, 1
  jmp .L2
  .L1:
  mov rax, 0
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_recordHasField
vuna_Vunac_x46_Elab_x46_Metric_x46_recordHasField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_recordFieldName_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_firstMissingSum
vuna_Vunac_x46_Elab_x46_Metric_x46_firstMissingSum:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L5
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Metric_x46_recordHasField
  test rax, rax
  je .L7
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L4
  .L7:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L8:
  jmp .L6
  .L5:
  cmp qword ptr [rbp-40], 0
  jne .L9
  .L5x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L10
  .L9:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L10:
  .L6:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_missingMetricField
vuna_Vunac_x46_Elab_x46_Metric_x46_missingMetricField:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L12
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Metric_x46_firstMissingSum
  .L12:
  cmp qword ptr [rbp-40], 1
  jne .L14
  .L12x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Metric_x46_recordHasField
  test rax, rax
  je .L16
  lea rax, [rip + rt_zero_ctor]
  jmp .L17
  .L16:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L17:
  jmp .L15
  .L14:
  lea rax, [rip + rt_zero_ctor]
  .L15:
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_fieldOnNonRecord
vuna_Vunac_x46_Elab_x46_Metric_x46_fieldOnNonRecord:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L19
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L21
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L22
  .L21:
  test rbx, rbx
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L24
  .L23:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L24:
  .L22:
  jmp .L20
  .L19:
  cmp qword ptr [rbp-32], 1
  jne .L25
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L26
  .L25:
  lea rax, [rip + rt_zero_ctor]
  .L26:
  .L20:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_isDataDecl
vuna_Vunac_x46_Elab_x46_Metric_x46_isDataDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L28
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, 1
  jmp .L29
  .L28:
  cmp qword ptr [rbp-32], 0
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov rax, 1
  jmp .L31
  .L30:
  mov rax, 0
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_anyAxiomNamed
vuna_Vunac_x46_Elab_x46_Metric_x46_anyAxiomNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L33
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L35
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-80]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L37
  mov rax, 1
  jmp .L38
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L32
  .L38:
  jmp .L36
  .L35:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L32
  .L36:
  jmp .L34
  .L33:
  cmp qword ptr [rbp-40], 0
  jne .L39
  .L33x:
  mov rax, 0
  jmp .L40
  .L39:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L40:
  .L34:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_isAxiomName
vuna_Vunac_x46_Elab_x46_Metric_x46_isAxiomName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L41:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Metric_x46_anyAxiomNamed
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_isLocalTypeName
vuna_Vunac_x46_Elab_x46_Metric_x46_isLocalTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L42:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_typeNamesOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_declHasName
vuna_Vunac_x46_Elab_x46_Metric_x46_declHasName:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L43:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L44
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L44:
  cmp qword ptr [rbp-40], 0
  jne .L46
  .L44x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov rdi, [rbp-104]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L46:
  mov rax, 0
  .L47:
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_anyNamed
vuna_Vunac_x46_Elab_x46_Metric_x46_anyNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L49
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Metric_x46_declHasName
  test rax, rax
  je .L51
  mov rax, 1
  jmp .L52
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L48
  .L52:
  jmp .L50
  .L49:
  cmp qword ptr [rbp-40], 0
  jne .L53
  .L49x:
  mov rax, 0
  jmp .L54
  .L53:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L54:
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_isDataName
vuna_Vunac_x46_Elab_x46_Metric_x46_isDataName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Metric_x46_isDataDecl_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Metric_x46_anyNamed
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_recordOfName
vuna_Vunac_x46_Elab_x46_Metric_x46_recordOfName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L56:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L57
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L59
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L60
  .L59:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L56
  .L60:
  jmp .L58
  .L57:
  cmp qword ptr [rbp-40], 0
  jne .L61
  .L57x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L62
  .L61:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L62:
  .L58:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_checkMetricsGo
vuna_Vunac_x46_Elab_x46_Metric_x46_checkMetricsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L64
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 7
  jne .L66
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-104]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L68
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 115
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L68:
  mov rdi, [rbp-104]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Metric_x46_recordOfName
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L70
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Metric_x46_missingMetricField
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L72
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-208], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, [rbp-232]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-40], rax
  add rbx, 1
  jmp .L63
  .L72:
  cmp qword ptr [rbp-200], 1
  jne .L74
  .L72x:
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 117
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L74:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-200]
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_trap_case
  .L75:
  .L73:
  jmp .L71
  .L70:
  cmp qword ptr [rbp-176], 0
  jne .L76
  .L70x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Metric_x46_isDataName
  test rax, rax
  je .L78
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Metric_x46_fieldOnNonRecord
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 0
  jne .L80
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-328], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-344], rax
  mov rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov rdx, [rbp-344]
  mov rcx, [rbp-352]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-40], rax
  add rbx, 1
  jmp .L63
  .L80:
  cmp qword ptr [rbp-320], 1
  jne .L82
  .L80x:
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 117
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L82:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-320]
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  call rt_trap_case
  .L83:
  .L81:
  jmp .L79
  .L78:
  mov rdi, [rbp-104]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Metric_x46_isAxiomName
  test rax, rax
  je .L84
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Metric_x46_kindIsOpaque
  test rax, rax
  je .L86
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-432], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-448], rax
  mov rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-440]
  mov rdx, [rbp-448]
  mov rcx, [rbp-456]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-40], rax
  add rbx, 1
  jmp .L63
  .L86:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 118
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L84:
  mov rdi, [rbp-104]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Metric_x46_isLocalTypeName
  test rax, rax
  je .L88
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 118
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L88:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 116
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L85:
  .L79:
  jmp .L77
  .L76:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L77:
  .L71:
  .L69:
  jmp .L67
  .L66:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L63
  .L67:
  jmp .L65
  .L64:
  cmp qword ptr [rbp-64], 0
  jne .L90
  .L64x:
  mov qword ptr [rbp-592], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L91
  .L90:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L91:
  .L65:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Metric_x46_checkMetrics
vuna_Vunac_x46_Elab_x46_Metric_x46_checkMetrics:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L92:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9468
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Metric_x46_checkMetricsGo
.section .note.GNU-stack,"",@progbits
