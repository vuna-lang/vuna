.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 29
  .ascii "Vunac.Frontend.Ast.qtyIsZero\000"
.Llit_1:
  .quad 32
  .ascii "Vunac.Frontend.Ast.qtyIsAtMost1\000"
.Llit_2:
  .quad 35
  .ascii "Vunac.Frontend.Ast.opacitySpecName\000"
.Llit_3:
  .quad 30
  .ascii "Vunac.Frontend.Ast.withPatRef\000"
.Llit_4:
  .quad 26
  .ascii "Vunac.Frontend.Ast.patRef\000"
.Llit_5:
  .quad 30
  .ascii "Vunac.Frontend.Ast.fieldPatOf\000"
.Llit_6:
  .quad 31
  .ascii "Vunac.Frontend.Ast.patSubsumes\000"
.Llit_7:
  .quad 34
  .ascii "Vunac.Frontend.Ast.subsumePatList\000"
.Llit_8:
  .quad 36
  .ascii "Vunac.Frontend.Ast.subsumePatFields\000"
.Llit_9:
  .quad 31
  .ascii "Vunac.Frontend.Ast.withExprRef\000"
.Llit_10:
  .quad 27
  .ascii "Vunac.Frontend.Ast.exprRef\000"
.Llit_11:
  .quad 27
  .ascii "Vunac.Frontend.Ast.declRef\000"
.Llit_12:
  .quad 37
  .ascii "Vunac.Frontend.Ast.withExportItemRef\000"
.Llit_13:
  .quad 34
  .ascii "Vunac.Frontend.Ast.collectClauses\000"
.Llit_14:
  .quad 35
  .ascii "Vunac.Frontend.Ast.ctorDisplayName\000"
.Llit_15:
  .quad 1
  .ascii "."
.Llit_16:
  .quad 0
  .ascii ""
.Llit_17:
  .quad 33
  .ascii "Vunac.Frontend.Ast.declTypeNames\000"
.Llit_18:
  .quad 30
  .ascii "Vunac.Frontend.Ast.declMetric\000"
.Llit_19:
  .quad 29
  .ascii "Vunac.Frontend.Ast.nodeRefId\000"
.Llit_20:
  .quad 31
  .ascii "Vunac.Frontend.Ast.nodeRefSpan\000"
.Llit_21:
  .quad 32
  .ascii "Vunac.Frontend.Ast.synthNodeRef\000"
.Llit_22:
  .quad 27
  .ascii "Vunac.Frontend.Ast.patSpan\000"
.Llit_23:
  .quad 29
  .ascii "Vunac.Frontend.Ast.withPatId\000"
.Llit_24:
  .quad 28
  .ascii "Vunac.Frontend.Ast.exprSpan\000"
.Llit_25:
  .quad 30
  .ascii "Vunac.Frontend.Ast.withExprId\000"
.Llit_26:
  .quad 28
  .ascii "Vunac.Frontend.Ast.declSpan\000"
.Llit_27:
  .quad 29
  .ascii "Vunac.Frontend.Ast.fieldName\000"
.Llit_28:
  .quad 29
  .ascii "Vunac.Frontend.Ast.fieldType\000"
.Llit_29:
  .quad 35
  .ascii "Vunac.Frontend.Ast.classMethodName\000"
.Llit_30:
  .quad 34
  .ascii "Vunac.Frontend.Ast.classParamName\000"
.Llit_31:
  .quad 29
  .ascii "Vunac.Frontend.Ast.macroName\000"
.Llit_32:
  .quad 28
  .ascii "Vunac.Frontend.Ast.ctorName\000"
.Llit_33:
  .quad 30
  .ascii "Vunac.Frontend.Ast._declCtors\000"
.Llit_34:
  .quad 30
  .ascii "Vunac.Frontend.Ast.importName\000"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_synthNodeIdBase
vuna_Vunac_x46_Frontend_x46_Ast_x46_synthNodeIdBase:
  mov rax, 1099511627776
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_qtyIsZero
vuna_Vunac_x46_Frontend_x46_Ast_x46_qtyIsZero:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L2
  mov rax, 0
  jmp .L3
  .L2:
  cmp rbx, 1
  jne .L4
  .L2x:
  mov rax, 0
  jmp .L5
  .L4:
  test rbx, rbx
  jne .L6
  .L4x:
  mov rax, 1
  jmp .L7
  .L6:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L7:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_qtyIsAtMost1
vuna_Vunac_x46_Frontend_x46_Ast_x46_qtyIsAtMost1:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 1
  jne .L9
  mov rax, 0
  jmp .L10
  .L9:
  test rbx, rbx
  jne .L11
  .L9x:
  mov rax, 0
  jmp .L12
  .L11:
  cmp rbx, 2
  jne .L13
  .L11x:
  mov rax, 1
  jmp .L14
  .L13:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L14:
  .L12:
  .L10:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_opacitySpecName
vuna_Vunac_x46_Frontend_x46_Ast_x46_opacitySpecName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_withPatRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_withPatRef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L17
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L18
  .L17:
  cmp rbx, 5
  jne .L19
  .L17x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L20
  .L19:
  cmp rbx, 4
  jne .L21
  .L19x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L22
  .L21:
  cmp rbx, 3
  jne .L23
  .L21x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+24]
  mov rax, [rbp-184]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L24
  .L23:
  cmp rbx, 2
  jne .L25
  .L23x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L26
  .L25:
  cmp rbx, 1
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+24]
  mov rax, [rbp-264]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L28
  .L27:
  test rbx, rbx
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov rax, [rbp-320]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L30
  .L29:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_patRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_patRef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L32
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L33
  .L32:
  cmp rbx, 5
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L35
  .L34:
  cmp rbx, 4
  jne .L36
  .L34x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L37
  .L36:
  cmp rbx, 3
  jne .L38
  .L36x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L39
  .L38:
  cmp rbx, 2
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L41
  .L40:
  cmp rbx, 1
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L43
  .L42:
  test rbx, rbx
  jne .L44
  .L42x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L45
  .L44:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldPatOf
vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldPatOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L46:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L47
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L49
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L50
  .L49:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L46
  .L50:
  jmp .L48
  .L47:
  cmp qword ptr [rbp-40], 0
  jne .L51
  .L47x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L52
  .L51:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L52:
  .L48:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_patSubsumes
vuna_Vunac_x46_Frontend_x46_Ast_x46_patSubsumes:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L53:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L54
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L56
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_eq
  test rax, rax
  je .L58
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatFields
  .L58:
  mov rax, 0
  .L59:
  jmp .L57
  .L56:
  cmp qword ptr [rbp-80], 1
  jne .L60
  .L56x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-24], rax
  jmp .L53
  .L60:
  mov rax, 0
  .L61:
  .L57:
  jmp .L55
  .L54:
  cmp qword ptr [rbp-40], 5
  jne .L62
  .L54x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 5
  jne .L64
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L64:
  cmp qword ptr [rbp-160], 1
  jne .L66
  .L64x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-24], rax
  jmp .L53
  .L66:
  mov rax, 0
  .L67:
  .L65:
  jmp .L63
  .L62:
  cmp qword ptr [rbp-40], 4
  jne .L68
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 4
  jne .L70
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+16]
  mov r11, [rbp-208]
  mov r10, [rbp-240]
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L71
  .L70:
  cmp qword ptr [rbp-232], 1
  jne .L72
  .L70x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-24], rax
  jmp .L53
  .L72:
  mov rax, 0
  .L73:
  .L71:
  jmp .L69
  .L68:
  cmp qword ptr [rbp-40], 3
  jne .L74
  .L68x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 3
  jne .L76
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_eq
  test rax, rax
  je .L78
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-328]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatList
  .L78:
  mov rax, 0
  .L79:
  jmp .L77
  .L76:
  cmp qword ptr [rbp-312], 1
  jne .L80
  .L76x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-24], rax
  jmp .L53
  .L80:
  mov rax, 0
  .L81:
  .L77:
  jmp .L75
  .L74:
  cmp qword ptr [rbp-40], 1
  jne .L82
  .L74x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-376]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L53
  .L82:
  cmp qword ptr [rbp-40], 2
  jne .L84
  .L82x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L85
  .L84:
  cmp qword ptr [rbp-40], 0
  jne .L86
  .L84x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L87
  .L86:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L87:
  .L85:
  .L83:
  .L75:
  .L69:
  .L63:
  .L55:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatList
vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatList:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L89
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L91
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSubsumes
  test rax, rax
  je .L93
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L88
  .L93:
  mov rax, 0
  .L94:
  jmp .L92
  .L91:
  mov rax, 0
  .L92:
  jmp .L90
  .L89:
  cmp qword ptr [rbp-40], 0
  jne .L95
  .L89x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L97
  mov rax, 1
  jmp .L98
  .L97:
  mov rax, 0
  .L98:
  jmp .L96
  .L95:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L96:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatFields
vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatFields:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L99:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L100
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldPatOf
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L102
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_patSubsumes
  test rax, rax
  je .L104
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L99
  .L104:
  mov rax, 0
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-96], 0
  jne .L106
  .L102x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L99
  .L106:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-96]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_trap_case
  .L107:
  .L103:
  jmp .L101
  .L100:
  cmp qword ptr [rbp-40], 0
  jne .L108
  .L100x:
  mov rax, 1
  jmp .L109
  .L108:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L109:
  .L101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_clauseSubsumedBy
vuna_Vunac_x46_Frontend_x46_Ast_x46_clauseSubsumedBy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L110:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_subsumePatList
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_withExprRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_withExprRef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 864
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L111:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L112
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L113
  .L112:
  cmp rbx, 12
  jne .L114
  .L112x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L115
  .L114:
  cmp rbx, 11
  jne .L116
  .L114x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+24]
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L117
  .L116:
  cmp rbx, 10
  jne .L118
  .L116x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+24]
  mov rax, [rbp-184]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L119
  .L118:
  cmp rbx, 9
  jne .L120
  .L118x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rdx+24]
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L121
  .L120:
  cmp rbx, 8
  jne .L122
  .L120x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rax, [rdx+32]
  mov rax, [rbp-296]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-352], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L123
  .L122:
  cmp rbx, 7
  jne .L124
  .L122x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+24]
  mov rax, [rbp-368]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L125
  .L124:
  cmp rbx, 6
  jne .L126
  .L124x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rax, [rdx+32]
  mov rax, [rbp-424]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-480], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L127
  .L126:
  cmp rbx, 5
  jne .L128
  .L126x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-520], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+48]
  mov rax, [rbp-496]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-584], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-568]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-576]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-584]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L129
  .L128:
  cmp rbx, 4
  jne .L130
  .L128x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rax, [rdx+24]
  mov rax, [rbp-600]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-640], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L131
  .L130:
  cmp rbx, 3
  jne .L132
  .L130x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov rax, [rdx+24]
  mov rax, [rbp-656]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L133
  .L132:
  cmp rbx, 14
  jne .L134
  .L132x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rdx+16]
  mov rax, [rbp-712]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L135
  .L134:
  cmp rbx, 2
  jne .L136
  .L134x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+16]
  mov rax, [rbp-752]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L137
  .L136:
  cmp rbx, 1
  jne .L138
  .L136x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, [rdx+16]
  mov rax, [rbp-792]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L139
  .L138:
  test rbx, rbx
  jne .L140
  .L138x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rax, [rdx+16]
  mov rax, [rbp-832]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L141
  .L140:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  .L129:
  .L127:
  .L125:
  .L123:
  .L121:
  .L119:
  .L117:
  .L115:
  .L113:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_exprRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_exprRef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L142:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L143
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L144
  .L143:
  cmp rbx, 12
  jne .L145
  .L143x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L146
  .L145:
  cmp rbx, 11
  jne .L147
  .L145x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L148
  .L147:
  cmp rbx, 10
  jne .L149
  .L147x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L150
  .L149:
  cmp rbx, 9
  jne .L151
  .L149x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L152
  .L151:
  cmp rbx, 8
  jne .L153
  .L151x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L154
  .L153:
  cmp rbx, 7
  jne .L155
  .L153x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L156
  .L155:
  cmp rbx, 6
  jne .L157
  .L155x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L158
  .L157:
  cmp rbx, 5
  jne .L159
  .L157x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  jmp .L160
  .L159:
  cmp rbx, 4
  jne .L161
  .L159x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L162
  .L161:
  cmp rbx, 3
  jne .L163
  .L161x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L164
  .L163:
  cmp rbx, 14
  jne .L165
  .L163x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L166
  .L165:
  cmp rbx, 2
  jne .L167
  .L165x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L168
  .L167:
  cmp rbx, 1
  jne .L169
  .L167x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L170
  .L169:
  test rbx, rbx
  jne .L171
  .L169x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L172
  .L171:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L162:
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_declRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_declRef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L173:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L174
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L175
  .L174:
  cmp rbx, 5
  jne .L176
  .L174x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  jmp .L177
  .L176:
  cmp rbx, 4
  jne .L178
  .L176x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  jmp .L179
  .L178:
  cmp rbx, 3
  jne .L180
  .L178x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L181
  .L180:
  cmp rbx, 2
  jne .L182
  .L180x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L183
  .L182:
  cmp rbx, 1
  jne .L184
  .L182x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L185
  .L184:
  test rbx, rbx
  jne .L186
  .L184x:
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
  mov rax, [rdx+88]
  jmp .L187
  .L186:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L187:
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_withExportItemRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_withExportItemRef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L188:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L189
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L190
  .L189:
  cmp rbx, 3
  jne .L191
  .L189x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L192
  .L191:
  cmp rbx, 2
  jne .L193
  .L191x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+24]
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L194
  .L193:
  cmp rbx, 1
  jne .L195
  .L193x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov rax, [rbp-200]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L196
  .L195:
  test rbx, rbx
  jne .L197
  .L195x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+16]
  mov rax, [rbp-240]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L198
  .L197:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L198:
  .L196:
  .L194:
  .L192:
  .L190:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_collectClauses
vuna_Vunac_x46_Frontend_x46_Ast_x46_collectClauses:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L199:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L200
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
  cmp qword ptr [rbp-72], 3
  jne .L202
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-80]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L204
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_collectClauses
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L205
  .L204:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L199
  .L205:
  jmp .L203
  .L202:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L199
  .L203:
  jmp .L201
  .L200:
  cmp qword ptr [rbp-40], 0
  jne .L206
  .L200x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L207
  .L206:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L207:
  .L201:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_clausesFor
vuna_Vunac_x46_Frontend_x46_Ast_x46_clausesFor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L208:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_collectClauses
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorShortName
vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorShortName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L209:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_lastSegGo
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L210:
  mov rdi, 46
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L211
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L212
  .L211:
  cmp r12, 1
  jne .L213
  .L211x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L214
  .L213:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-40]
  call rt_trap_case
  .L214:
  .L212:
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L215
  mov rax, [rbp-160]
  jmp .L216
  .L215:
  mov rax, [rbp-152]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L217
  mov rax, [rbp-160]
  jmp .L218
  .L217:
  cmp rbx, 1
  jne .L219
  .L217x:
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+16]
  mov rax, [rbp-216]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-232]
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rsi, [rbp-160]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  jmp .L220
  .L219:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-200]
  call rt_trap_case
  .L220:
  .L218:
  .L216:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_declTypeNames
vuna_Vunac_x46_Frontend_x46_Ast_x46_declTypeNames:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L221:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L222
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L223
  .L222:
  cmp rbx, 2
  jne .L224
  .L222x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L225
  .L224:
  cmp rbx, 1
  jne .L226
  .L224x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L227
  .L226:
  cmp rbx, 3
  jne .L228
  .L226x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L229
  .L228:
  cmp rbx, 5
  jne .L230
  .L228x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L231
  .L230:
  cmp rbx, 4
  jne .L232
  .L230x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-232]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L233
  .L232:
  test rbx, rbx
  jne .L234
  .L232x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov rax, [rdx+88]
  mov rax, [rbp-320]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L235
  .L234:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L235:
  .L233:
  .L231:
  .L229:
  .L227:
  .L225:
  .L223:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_typeNamesOf
vuna_Vunac_x46_Frontend_x46_Ast_x46_typeNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L236:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_declTypeNames_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_declMetric
vuna_Vunac_x46_Frontend_x46_Ast_x46_declMetric:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L237:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L238
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L240
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L241
  .L240:
  lea rax, [rip + rt_zero_ctor]
  .L241:
  jmp .L239
  .L238:
  cmp rbx, 4
  jne .L242
  .L238x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+64]
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L244
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L245
  .L244:
  lea rax, [rip + rt_zero_ctor]
  .L245:
  jmp .L243
  .L242:
  test rbx, rbx
  jne .L246
  .L242x:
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
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+88]
  mov rax, [rbp-288]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L248
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L249
  .L248:
  lea rax, [rip + rt_zero_ctor]
  .L249:
  jmp .L247
  .L246:
  lea rax, [rip + rt_zero_ctor]
  .L247:
  .L243:
  .L239:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefId
vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefId:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L250:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L251:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_synthNodeRef
vuna_Vunac_x46_Frontend_x46_Ast_x46_synthNodeRef:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L252:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Ast_x46_synthNodeIdBase]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+48]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_classMethodSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_classMethodSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_fixitySpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_fixitySpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L254:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_macroDeclSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_macroDeclSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L255:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_patSpan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L256:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L257
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L258
  .L257:
  cmp rbx, 5
  jne .L259
  .L257x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L260
  .L259:
  cmp rbx, 4
  jne .L261
  .L259x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L262
  .L261:
  cmp rbx, 3
  jne .L263
  .L261x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L264
  .L263:
  cmp rbx, 2
  jne .L265
  .L263x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L266
  .L265:
  cmp rbx, 1
  jne .L267
  .L265x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L268
  .L267:
  test rbx, rbx
  jne .L269
  .L267x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  jmp .L270
  .L269:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L270:
  .L268:
  .L266:
  .L264:
  .L262:
  .L260:
  .L258:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_withPatId
vuna_Vunac_x46_Frontend_x46_Ast_x46_withPatId:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L271:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L272
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L273
  .L272:
  cmp rbx, 5
  jne .L274
  .L272x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L275
  .L274:
  cmp rbx, 4
  jne .L276
  .L274x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L277
  .L276:
  cmp rbx, 3
  jne .L278
  .L276x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L279
  .L278:
  cmp rbx, 2
  jne .L280
  .L278x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  jmp .L281
  .L280:
  cmp rbx, 1
  jne .L282
  .L280x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  jmp .L283
  .L282:
  test rbx, rbx
  jne .L284
  .L282x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L285
  .L284:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L285:
  .L283:
  .L281:
  .L279:
  .L277:
  .L275:
  .L273:
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_withPatRef
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_exprSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_exprSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L286:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_exprRef
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_withExprId
vuna_Vunac_x46_Frontend_x46_Ast_x46_withExprId:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L287:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_exprRef
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_withExprRef
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_declSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_declSpan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L288:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L289
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L290
  .L289:
  cmp rbx, 5
  jne .L291
  .L289x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  jmp .L292
  .L291:
  cmp rbx, 4
  jne .L293
  .L291x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  jmp .L294
  .L293:
  cmp rbx, 3
  jne .L295
  .L293x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L296
  .L295:
  cmp rbx, 2
  jne .L297
  .L295x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L298
  .L297:
  cmp rbx, 1
  jne .L299
  .L297x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  jmp .L300
  .L299:
  test rbx, rbx
  jne .L301
  .L299x:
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
  mov rax, [rdx+88]
  jmp .L302
  .L301:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L302:
  .L300:
  .L298:
  .L296:
  .L294:
  .L292:
  .L290:
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_importSpan
vuna_Vunac_x46_Frontend_x46_Ast_x46_importSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L303:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldName
vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L304:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldType
vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldType:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L305:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_classMethodName
vuna_Vunac_x46_Frontend_x46_Ast_x46_classMethodName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L306:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_classParamName
vuna_Vunac_x46_Frontend_x46_Ast_x46_classParamName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L307:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_macroName
vuna_Vunac_x46_Frontend_x46_Ast_x46_macroName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L308:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorName
vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L309:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46__declCtors
vuna_Vunac_x46_Frontend_x46_Ast_x46__declCtors:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L310:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L311
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  cmp rbx, 2
  jne .L313
  .L311x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L314
  .L313:
  cmp rbx, 1
  jne .L315
  .L313x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L316
  .L315:
  cmp rbx, 3
  jne .L317
  .L315x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L318
  .L317:
  cmp rbx, 5
  jne .L319
  .L317x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+40]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classMethodName_1]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L319:
  cmp rbx, 4
  jne .L321
  .L319x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-224]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L322
  .L321:
  test rbx, rbx
  jne .L323
  .L321x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov rax, [rdx+88]
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorName_1]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L323:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  .L314:
  .L312:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorsOf
vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L325:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46__declCtors_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
.globl vuna_Vunac_x46_Frontend_x46_Ast_x46_importName
vuna_Vunac_x46_Frontend_x46_Ast_x46_importName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L326:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
