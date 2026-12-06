.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 15
  .ascii "macro expansion"
.Llit_1:
  .quad 1
  .ascii "."
.Llit_2:
  .quad 1
  .ascii "!"
.Llit_3:
  .quad 5
  .ascii "error"
.Llit_4:
  .quad 4
  .ascii "warn"
.Llit_5:
  .quad 4
  .ascii "info"
.Llit_6:
  .quad 5
  .ascii "debug"
.Llit_7:
  .quad 5
  .ascii "trace"
.Llit_8:
  .quad 3
  .ascii "log"
.Llit_9:
  .quad 4
  .ascii "mark"
.Llit_10:
  .quad 1
  .ascii "|"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandFuelBound
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandFuelBound:
  mov rax, 1073741824
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat_lam5
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat_lam5:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_withPatRef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L0:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L1:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat_3]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L3
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L4
  .L3:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L4:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat_lam5]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr_lam13
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr_lam13:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_withExprRef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L6:
  test rbx, rbx
  jg .L7
  .L6x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L7:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr_3]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L9
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L10
  .L9:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L10:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampPat_3]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L11
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov r11, [rdi]
  call r11
  jmp .L12
  .L11:
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L12:
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr_lam13]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_foldFieldSegs
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_foldFieldSegs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L14:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L15
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L14
  .L15:
  cmp qword ptr [rbp-48], 0
  jne .L17
  .L15x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_foldFields
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_foldFields:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L19:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L20
  mov rax, [rbp-16]
  jmp .L21
  .L20:
  cmp qword ptr [rbp-48], 1
  jne .L22
  .L20x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_foldFieldSegs
  .L22:
  call rt_trap_impossible
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndexGo
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndexGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L24:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L25
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L27
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L28
  .L27:
  add rbx, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L24
  .L28:
  jmp .L26
  .L25:
  cmp qword ptr [rbp-48], 0
  jne .L29
  .L25x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L30
  .L29:
  call rt_trap_impossible
  .L30:
  .L26:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndex
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndex:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L31:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndexGo
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_argAt
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_argAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L32:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L33
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L35
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L36
  .L35:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L32
  .L36:
  jmp .L34
  .L33:
  cmp qword ptr [rbp-48], 0
  jne .L37
  .L33x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L38
  .L37:
  call rt_trap_impossible
  .L38:
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams_lam56
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams_lam56:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L39:
  mov rax, [rbp-16]
  test rax, rax
  jg .L40
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L41
  .L40:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L42
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndex
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L44
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_argAt
  .L44:
  cmp qword ptr [rbp-88], 0
  jne .L46
  .L44x:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L48
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L50
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_paramIndex
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L52
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_argAt
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call rt_str_concat
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_dropNamePrefix
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_foldFields
  .L52:
  cmp qword ptr [rbp-184], 0
  jne .L54
  .L52x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L53:
  jmp .L51
  .L50:
  mov rax, [rbp-40]
  .L51:
  jmp .L49
  .L48:
  mov rax, [rbp-40]
  .L49:
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L45:
  jmp .L43
  .L42:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams_lam56]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L57
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  jmp .L58
  .L57:
  cmp qword ptr [rbp-288], 1
  jne .L59
  .L57x:
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L60
  .L59:
  call rt_trap_impossible
  .L60:
  .L58:
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substAndStamp_lam62
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substAndStamp_lam62:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandFuelBound]
  mov rsi, [rbp-16]
  mov rdx, rax
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substParams
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substAndStamp
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substAndStamp:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L61:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandFuelBound]
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_stampExpr
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substAndStamp_lam62]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_internalRef
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_internalRef:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_synthNodeRef
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logLevelOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logLevelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L64:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-96], rax
  mov rax, 2
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-128], rax
  mov rax, 3
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-160], rax
  mov rax, 4
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-200], rdx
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
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_lookupPair
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logOnRef
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logOnRef:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L65:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_synthNodeRef
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_logOnIntrinsicName]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_internalRef
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-48]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logExpand
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logExpand:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L66:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_synthNodeRef
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logOnRef
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_logEmitIntrinsicName]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_internalRef
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-64]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-224], rdx
  mov rax, 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-56]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L67:
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt3
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandLog
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandLog:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L68:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L69
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L71
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L73
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 2
  jne .L75
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logLevelOf
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L77
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rdx, [rbp-88]
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_logExpand
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L78
  .L77:
  cmp qword ptr [rbp-160], 0
  jne .L79
  .L77x:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-216]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1
  .L79:
  call rt_trap_impossible
  .L80:
  .L78:
  jmp .L76
  .L75:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt0
  .L76:
  jmp .L74
  .L73:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-256], rax
  mov rax, 2
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, [rbp-272]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
  .L74:
  jmp .L72
  .L71:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-288], rax
  mov rax, 2
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
  .L72:
  jmp .L70
  .L69:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-320], rax
  mov rax, 2
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandMark
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandMark:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L82
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L84
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_synthNodeRef
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsMarkIntrinsicName]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_internalRef
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L85
  .L84:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
  .L85:
  jmp .L83
  .L82:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-200], rax
  mov rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
  .L83:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_lam103
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_lam103:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandCall
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L86:
  test rbx, rbx
  jg .L87
  .L86x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L87:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L89
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L91
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandCall
  .L91:
  cmp qword ptr [rbp-88], 0
  jne .L93
  .L91x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L94
  .L93:
  call rt_trap_impossible
  .L94:
  .L92:
  jmp .L90
  .L89:
  cmp qword ptr [rbp-56], 4
  jne .L95
  .L89x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L97
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroNameOf
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L99
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_3]
  mov qword ptr [rbp-248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L101
  mov rsi, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov r11, [rdi]
  call r11
  jmp .L102
  .L101:
  mov rax, [rbp-264]
  push rax
  mov rax, [rbp-256]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-248]
  call rt_apply
  add rsp, 16
  .L102:
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-288], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_lam103]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L99:
  cmp qword ptr [rbp-232], 0
  jne .L104
  .L99x:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_3]
  mov qword ptr [rbp-312], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L106
  mov rsi, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r11, [rdi]
  call r11
  jmp .L107
  .L106:
  mov rax, [rbp-328]
  push rax
  mov rax, [rbp-320]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-312]
  call rt_apply
  add rsp, 16
  .L107:
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr
  .L104:
  call rt_trap_impossible
  .L105:
  .L100:
  jmp .L98
  .L97:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_3]
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L108
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r11, [rdi]
  call r11
  jmp .L109
  .L108:
  mov rax, [rbp-368]
  push rax
  mov rax, [rbp-360]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-352]
  call rt_apply
  add rsp, 16
  .L109:
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr
  .L98:
  jmp .L96
  .L95:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_3]
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L110
  mov rsi, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r11, [rdi]
  call r11
  jmp .L111
  .L110:
  mov rax, [rbp-408]
  push rax
  mov rax, [rbp-400]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-392]
  call rt_apply
  add rsp, 16
  .L111:
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr
  .L96:
  .L90:
  .L88:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandCall
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandCall:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L112:
  mov rax, [rbp-16]
  test rax, rax
  jg .L113
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L113:
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_eq
  test rax, rax
  je .L115
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandLog
  .L115:
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call rt_str_eq
  test rax, rax
  je .L117
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandMark
  .L117:
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Macro_x46_lookupMacro
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L119
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1
  .L119:
  cmp qword ptr [rbp-160], 1
  jne .L121
  .L119x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rcx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandUserMacro
  .L121:
  call rt_trap_impossible
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandUserMacro_lam128
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandUserMacro_lam128:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Macro_x46_tableForSite
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L129
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  jmp .L130
  .L129:
  cmp qword ptr [rbp-96], 0
  jne .L131
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Macro_x46_emptyMacroTable]
  jmp .L132
  .L131:
  call rt_trap_impossible
  .L132:
  .L130:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandUserMacro
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandUserMacro:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L123:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rsi, [rdx]
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L124
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1
  .L124:
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call rt_nat_to_int
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  mov qword ptr [rbp-200], 0
  call rt_nat_to_int
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L126
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  mov qword ptr [rbp-248], 0
  call rt_nat_to_int
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_macroArityMismatch
  .L126:
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_synthNodeRef
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rcx, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_substAndStamp
  mov qword ptr [rbp-328], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandUserMacro_lam128]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_lam138
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_lam138:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_lam141
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_lam141:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L133:
  test rbx, rbx
  jg .L134
  .L133x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L134:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandExpr_3]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L136
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L137
  .L136:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L137:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_lam138_1]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_3]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L139
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L140
  .L139:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L140:
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_lam141_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecls
vuna_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L142:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandDecl_3]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Expand_x46_expandFuelBound]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L143
  mov rsi, [rbp-56]
  mov rdx, [rbp-112]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L144
  .L143:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L144:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith
.section .note.GNU-stack,"",@progbits
