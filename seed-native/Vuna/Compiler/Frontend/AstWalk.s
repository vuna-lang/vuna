.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 37
  .ascii "mapScopedExpr: caller must handle EDo"
.Llit_1:
  .quad 38
  .ascii "mapScopedExpr: caller must handle ELet"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingSigExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingSigExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L3
  .L1x:
  mov rax, [rbp-24]
  jmp .L4
  .L3:
  call rt_trap_impossible
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clauseExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clauseExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L6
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
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clauseExprsOnto
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L7
  .L6:
  cmp qword ptr [rbp-40], 0
  jne .L8
  .L6x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L9
  .L8:
  call rt_trap_impossible
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingValueExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingValueExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L11
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clauseExprsOnto
  .L11:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L11x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L16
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
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingExprsOnto
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingSigExprsOnto
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingValueExprsOnto
  .L16:
  cmp qword ptr [rbp-40], 0
  jne .L18
  .L16x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L19
  .L18:
  call rt_trap_impossible
  .L19:
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L21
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
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsExprsOnto
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L22
  .L21:
  cmp qword ptr [rbp-40], 0
  jne .L23
  .L21x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L26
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
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsExprsOnto
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L27
  .L26:
  cmp qword ptr [rbp-40], 0
  jne .L28
  .L26x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L29
  .L28:
  call rt_trap_impossible
  .L29:
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtExprsOnto:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L30:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L31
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
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L33
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtExprsOnto
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  jmp .L34
  .L33:
  cmp rbx, 1
  jne .L35
  .L33x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtExprsOnto
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L36
  .L35:
  cmp rbx, 2
  jne .L37
  .L35x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtExprsOnto
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingExprsOnto
  .L37:
  call rt_trap_impossible
  .L38:
  .L36:
  .L34:
  jmp .L32
  .L31:
  cmp qword ptr [rbp-40], 0
  jne .L39
  .L31x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L40
  .L39:
  call rt_trap_impossible
  .L40:
  .L32:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_interpExprsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_interpExprsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L41:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L42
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
  cmp qword ptr [rbp-72], 0
  jne .L44
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L41
  .L44:
  cmp qword ptr [rbp-72], 1
  jne .L46
  .L44x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_interpExprsOnto
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L45:
  jmp .L43
  .L42:
  cmp qword ptr [rbp-40], 0
  jne .L48
  .L42x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L49
  .L48:
  call rt_trap_impossible
  .L49:
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprChildrenOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprChildrenOnto:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L50:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L51
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_interpExprsOnto
  .L51:
  cmp rbx, 12
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtExprsOnto
  .L53:
  cmp rbx, 11
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsExprsOnto
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L56
  .L55:
  cmp rbx, 10
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-136]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsExprsOnto
  .L57:
  cmp rbx, 9
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L60
  .L59:
  cmp rbx, 8
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-200]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L62
  .L61:
  cmp rbx, 7
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-304]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsExprsOnto
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L64
  .L63:
  cmp rbx, 6
  jne .L65
  .L63x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-352]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingExprsOnto
  .L65:
  cmp rbx, 5
  jne .L67
  .L65x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rax, [rbp-448]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L68
  .L67:
  cmp rbx, 4
  jne .L69
  .L67x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-520]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L70
  .L69:
  cmp rbx, 3
  jne .L71
  .L69x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-576]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L72
  .L71:
  cmp rbx, 14
  jne .L73
  .L71x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L74
  .L73:
  cmp rbx, 2
  jne .L75
  .L73x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L76
  .L75:
  cmp rbx, 1
  jne .L77
  .L75x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L78
  .L77:
  test rbx, rbx
  jne .L79
  .L77x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L80
  .L79:
  call rt_trap_impossible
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
  .L56:
  .L54:
  .L52:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_ctorTypes
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_ctorTypes:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L82
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_ctorTypes
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L83
  .L82:
  cmp qword ptr [rbp-32], 0
  jne .L84
  .L82x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L83:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldTypes
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldTypes:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L86:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L87
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldTypes
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L88
  .L87:
  cmp qword ptr [rbp-32], 0
  jne .L89
  .L87x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L90
  .L89:
  call rt_trap_impossible
  .L90:
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_classMethodTypes
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_classMethodTypes:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L92
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_classMethodTypes
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L93
  .L92:
  cmp qword ptr [rbp-32], 0
  jne .L94
  .L92x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_paramKindExprs
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_paramKindExprs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L97
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L99
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L96
  .L99:
  cmp qword ptr [rbp-72], 1
  jne .L101
  .L99x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_paramKindExprs
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L102
  .L101:
  call rt_trap_impossible
  .L102:
  .L100:
  jmp .L98
  .L97:
  cmp qword ptr [rbp-32], 0
  jne .L103
  .L97x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L104
  .L103:
  call rt_trap_impossible
  .L104:
  .L98:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsPatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsPatsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L106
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
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsPatsOnto
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L107
  .L106:
  cmp qword ptr [rbp-40], 0
  jne .L108
  .L106x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L109
  .L108:
  call rt_trap_impossible
  .L109:
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patChildrenOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patChildrenOnto:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L111
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldsPatsOnto
  .L111:
  cmp rbx, 5
  jne .L113
  .L111x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L114
  .L113:
  cmp rbx, 4
  jne .L115
  .L113x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L116
  .L115:
  cmp rbx, 3
  jne .L117
  .L115x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-112]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L117:
  cmp rbx, 2
  jne .L119
  .L117x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  jmp .L120
  .L119:
  cmp rbx, 1
  jne .L121
  .L119x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L122
  .L121:
  test rbx, rbx
  jne .L123
  .L121x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L124
  .L123:
  call rt_trap_impossible
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clausePatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clausePatsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L125:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L126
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
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clausePatsOnto
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L126:
  cmp qword ptr [rbp-40], 0
  jne .L128
  .L126x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  .L127:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingValuePatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingValuePatsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L130:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L131
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_clausePatsOnto
  .L131:
  cmp qword ptr [rbp-40], 0
  jne .L133
  .L131x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  jmp .L134
  .L133:
  call rt_trap_impossible
  .L134:
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingPatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingPatsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L135:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L136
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
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingPatsOnto
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingValuePatsOnto
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L137
  .L136:
  cmp qword ptr [rbp-40], 0
  jne .L138
  .L136x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L137:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsPatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsPatsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L141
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
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsPatsOnto
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L142
  .L141:
  cmp qword ptr [rbp-40], 0
  jne .L143
  .L141x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtPatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtPatsOnto:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L146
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
  cmp qword ptr [rbp-72], 0
  jne .L148
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtPatsOnto
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  jmp .L149
  .L148:
  cmp qword ptr [rbp-72], 1
  jne .L150
  .L148x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L145
  .L150:
  cmp qword ptr [rbp-72], 2
  jne .L152
  .L150x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtPatsOnto
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingPatsOnto
  .L152:
  call rt_trap_impossible
  .L153:
  .L151:
  .L149:
  jmp .L147
  .L146:
  cmp qword ptr [rbp-40], 0
  jne .L154
  .L146x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L155
  .L154:
  call rt_trap_impossible
  .L155:
  .L147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprPatsOnto
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprPatsOnto:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L156:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L157
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L158
  .L157:
  cmp rbx, 12
  jne .L159
  .L157x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_doStmtPatsOnto
  .L159:
  cmp rbx, 11
  jne .L161
  .L159x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L162
  .L161:
  cmp rbx, 10
  jne .L163
  .L161x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L164
  .L163:
  cmp rbx, 9
  jne .L165
  .L163x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L166
  .L165:
  cmp rbx, 8
  jne .L167
  .L165x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-24]
  jmp .L168
  .L167:
  cmp rbx, 7
  jne .L169
  .L167x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-192]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_altsPatsOnto
  .L169:
  cmp rbx, 6
  jne .L171
  .L169x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdi, [rbp-208]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_bindingPatsOnto
  .L171:
  cmp rbx, 5
  jne .L173
  .L171x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rax, [rbp-24]
  jmp .L174
  .L173:
  cmp rbx, 4
  jne .L175
  .L173x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L176
  .L175:
  cmp rbx, 3
  jne .L177
  .L175x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L178
  .L177:
  cmp rbx, 14
  jne .L179
  .L177x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L180
  .L179:
  cmp rbx, 2
  jne .L181
  .L179x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L182
  .L181:
  cmp rbx, 1
  jne .L183
  .L181x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L184
  .L183:
  test rbx, rbx
  jne .L185
  .L183x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L186
  .L185:
  call rt_trap_impossible
  .L186:
  .L184:
  .L182:
  .L180:
  .L178:
  .L176:
  .L174:
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L162:
  .L160:
  .L158:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L188
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs_1]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L188:
  cmp rbx, 6
  jne .L190
  .L188x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_paramKindExprs
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_classMethodTypes
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L190:
  cmp rbx, 5
  jne .L192
  .L190x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+56]
  mov rdi, [rbp-256]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_fieldTypes
  .L192:
  cmp rbx, 4
  jne .L194
  .L192x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L195
  .L194:
  cmp rbx, 3
  jne .L196
  .L194x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L196:
  cmp rbx, 2
  jne .L198
  .L196x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-472], rax
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L199
  .L198:
  cmp rbx, 1
  jne .L200
  .L198x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L201
  .L200:
  test rbx, rbx
  jne .L202
  .L200x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+80]
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_ctorTypes
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  jmp .L203
  .L202:
  call rt_trap_impossible
  .L203:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L204:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L205
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L206
  .L205:
  cmp rbx, 5
  jne .L207
  .L205x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+56]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L208
  .L207:
  cmp rbx, 3
  jne .L209
  .L207x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L210
  .L209:
  cmp rbx, 2
  jne .L211
  .L209x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L212
  .L211:
  cmp rbx, 1
  jne .L213
  .L211x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L214
  .L213:
  test rbx, rbx
  jne .L215
  .L213x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+80]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L216
  .L215:
  cmp rbx, 7
  jne .L217
  .L215x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats_1]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L217:
  cmp rbx, 4
  jne .L219
  .L217x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  jmp .L220
  .L219:
  call rt_trap_impossible
  .L220:
  .L218:
  .L216:
  .L214:
  .L212:
  .L210:
  .L208:
  .L206:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprWork
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprWork:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L221:
  test rbx, rbx
  jg .L222
  .L221x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L223
  .L222:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L224
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L225
  .L224:
  cmp qword ptr [rbp-56], 1
  jne .L226
  .L224x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L228
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L229
  .L228:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L229:
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprChildrenOnto
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  jmp .L221
  .L226:
  call rt_trap_impossible
  .L227:
  .L225:
  .L223:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L230:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprWork
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatWork
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatWork:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L231:
  test rbx, rbx
  jg .L232
  .L231x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L233
  .L232:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L234
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L235
  .L234:
  cmp qword ptr [rbp-56], 1
  jne .L236
  .L234x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L238
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L239
  .L238:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L239:
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patChildrenOnto
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  jmp .L231
  .L236:
  call rt_trap_impossible
  .L237:
  .L235:
  .L233:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprPatWork
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprPatWork:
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
  .L240:
  test rbx, rbx
  jg .L241
  .L240x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L242
  .L241:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L243
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L244
  .L243:
  cmp qword ptr [rbp-64], 1
  jne .L245
  .L243x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L247
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L248
  .L247:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L248:
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprPatsOnto
  mov qword ptr [rbp-168], rax
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatWork
  mov qword ptr [rbp-176], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_exprChildrenOnto
  mov qword ptr [rbp-48], rax
  jmp .L240
  .L245:
  call rt_trap_impossible
  .L246:
  .L244:
  .L242:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldDecl
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L249:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declPats
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatWork
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_declExprs
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprPatWork
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList_lam256
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList_lam256:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList_lam255
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList_lam255:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList_lam256]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L251
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L253
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L254
  .L253:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L254:
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList_lam255]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L251:
  cmp qword ptr [rbp-40], 0
  jne .L257
  .L251x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  jmp .L258
  .L257:
  call rt_trap_impossible
  .L258:
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr_lam264
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr_lam264:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L259:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L260
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L262
  mov rsi, [rbp-72]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L263
  .L262:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L263:
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr_lam264]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L260:
  cmp qword ptr [rbp-40], 0
  jne .L265
  .L260x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L266
  .L265:
  call rt_trap_impossible
  .L266:
  .L261:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr_lam273
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr_lam273:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr_lam272
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr_lam272:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr_lam273]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L267:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L268
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L270
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L271
  .L270:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L271:
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr_lam272]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L268:
  cmp qword ptr [rbp-40], 0
  jne .L274
  .L268x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L275
  .L274:
  call rt_trap_impossible
  .L275:
  .L269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam279
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam279:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam284
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam284:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L276:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L277
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClauseExpr
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam279_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L277:
  cmp qword ptr [rbp-40], 0
  jne .L280
  .L277x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L282
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L283
  .L282:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L283:
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam284_1]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L280:
  call rt_trap_impossible
  .L281:
  .L278:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr_lam287
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr_lam287:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr_lam286
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr_lam286:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr_lam287]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L285:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr_lam286]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr_lam292
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr_lam292:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr_lam291
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr_lam292]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L288:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L289
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr_lam291]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L289:
  cmp qword ptr [rbp-40], 0
  jne .L293
  .L289x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L290:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr_lam301
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr_lam301:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr_lam300
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr_lam300:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr_lam301]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L295:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L296
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L298
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L299
  .L298:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L299:
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr_lam300]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L296:
  cmp qword ptr [rbp-40], 0
  jne .L302
  .L296x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L297:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs_lam310
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs_lam310:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs_lam309
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs_lam309:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs_lam310]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L304:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L305
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L307
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L308
  .L307:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L308:
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs_lam309]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L305:
  cmp qword ptr [rbp-40], 0
  jne .L311
  .L305x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam316
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam316:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam321
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam321:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam326
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam326:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L313:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L314
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam316]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L314:
  cmp rbx, 1
  jne .L317
  .L314x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L319
  mov rsi, [rbp-112]
  mov rdi, [rbp-104]
  mov r11, [rdi]
  call r11
  jmp .L320
  .L319:
  sub rsp, 8
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 16
  .L320:
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam321]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L317:
  test rbx, rbx
  jne .L322
  .L317x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L324
  mov rsi, [rbp-176]
  mov rdi, [rbp-168]
  mov r11, [rdi]
  call r11
  jmp .L325
  .L324:
  sub rsp, 8
  mov rax, [rbp-176]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-168]
  call rt_apply
  add rsp, 16
  .L325:
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr_lam326]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L322:
  call rt_trap_impossible
  .L323:
  .L318:
  .L315:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr_lam331
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr_lam331:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr_lam330
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr_lam330:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr_lam331]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L327:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L328
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr_lam330]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L328:
  cmp qword ptr [rbp-40], 0
  jne .L332
  .L328x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L333
  .L332:
  call rt_trap_impossible
  .L333:
  .L329:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr_lam339
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr_lam339:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L334:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L335
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L337
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L338
  .L337:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L338:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr_lam339_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L335:
  cmp qword ptr [rbp-40], 0
  jne .L340
  .L335x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L341
  .L340:
  call rt_trap_impossible
  .L341:
  .L336:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr_lam346
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr_lam346:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr_lam345
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr_lam345:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr_lam346]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L342:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L343
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr_lam345]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L343:
  cmp qword ptr [rbp-40], 0
  jne .L347
  .L343x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L348
  .L347:
  call rt_trap_impossible
  .L348:
  .L344:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam352
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam352:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam355
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam355:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam361
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam361:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam360
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam360:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam361]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam364
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam364:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam369
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam369:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam380
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam380:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam377
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam377:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L378
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L379
  .L378:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L379:
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam380]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam374
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam374:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L375
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L376
  .L375:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L376:
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam377]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam386
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam386:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam385
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam385:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExpr
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam386]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam392
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam392:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam389
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam389:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L390
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L391
  .L390:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L391:
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam392]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam400
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam400:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam397
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam397:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L398
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L399
  .L398:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L399:
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam400]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam406
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam406:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam405
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam405:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam406]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam411
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam411:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L349:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L350
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam352]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L350:
  cmp rbx, 12
  jne .L353
  .L350x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExpr
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam355]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L353:
  cmp rbx, 11
  jne .L356
  .L353x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L358
  mov rsi, [rbp-160]
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  jmp .L359
  .L358:
  sub rsp, 8
  mov rax, [rbp-160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-152]
  call rt_apply
  add rsp, 16
  .L359:
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam360]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L356:
  cmp rbx, 10
  jne .L362
  .L356x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam364]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L362:
  cmp rbx, 9
  jne .L365
  .L362x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L367
  mov rsi, [rbp-272]
  mov rdi, [rbp-264]
  mov r11, [rdi]
  call r11
  jmp .L368
  .L367:
  sub rsp, 8
  mov rax, [rbp-272]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-264]
  call rt_apply
  add rsp, 16
  .L368:
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam369]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L365:
  cmp rbx, 8
  jne .L370
  .L365x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-336]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L372
  mov rsi, [rbp-344]
  mov rdi, [rbp-336]
  mov r11, [rdi]
  call r11
  jmp .L373
  .L372:
  sub rsp, 8
  mov rax, [rbp-344]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-336]
  call rt_apply
  add rsp, 16
  .L373:
  mov qword ptr [rbp-352], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam374]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L370:
  cmp rbx, 7
  jne .L381
  .L370x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-400]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L383
  mov rsi, [rbp-408]
  mov rdi, [rbp-400]
  mov r11, [rdi]
  call r11
  jmp .L384
  .L383:
  sub rsp, 8
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L384:
  mov qword ptr [rbp-416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam385]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L381:
  cmp rbx, 6
  jne .L387
  .L381x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExpr
  mov qword ptr [rbp-472], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam389]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L387:
  cmp rbx, 5
  jne .L393
  .L387x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L395
  mov rsi, [rbp-552]
  mov rdi, [rbp-544]
  mov r11, [rdi]
  call r11
  jmp .L396
  .L395:
  sub rsp, 8
  mov rax, [rbp-552]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-544]
  call rt_apply
  add rsp, 16
  .L396:
  mov qword ptr [rbp-560], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-568], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam397]
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L393:
  cmp rbx, 4
  jne .L401
  .L393x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-608]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L403
  mov rsi, [rbp-616]
  mov rdi, [rbp-608]
  mov r11, [rdi]
  call r11
  jmp .L404
  .L403:
  sub rsp, 8
  mov rax, [rbp-616]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-608]
  call rt_apply
  add rsp, 16
  .L404:
  mov qword ptr [rbp-624], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-632], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam405]
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L401:
  cmp rbx, 3
  jne .L407
  .L401x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-672]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L409
  mov rsi, [rbp-680]
  mov rdi, [rbp-672]
  mov r11, [rdi]
  call r11
  jmp .L410
  .L409:
  sub rsp, 8
  mov rax, [rbp-680]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-672]
  call rt_apply
  add rsp, 16
  .L410:
  mov qword ptr [rbp-688], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr_lam411]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L407:
  cmp rbx, 14
  jne .L412
  .L407x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L413
  .L412:
  cmp rbx, 2
  jne .L414
  .L412x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L415
  .L414:
  cmp rbx, 1
  jne .L416
  .L414x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L417
  .L416:
  test rbx, rbx
  jne .L418
  .L416x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L419
  .L418:
  call rt_trap_impossible
  .L419:
  .L417:
  .L415:
  .L413:
  .L408:
  .L402:
  .L394:
  .L388:
  .L382:
  .L371:
  .L366:
  .L363:
  .L357:
  .L354:
  .L351:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam425
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam425:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam424
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam424:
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
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingSigExpr
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam425]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam423
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam423:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam424]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L420:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L421
  mov rsi, [rbp-56]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L422
  .L421:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L422:
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat_lam423]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat_lam430
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat_lam430:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat_lam429
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat_lam429:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat_lam430]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L426:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L427
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingOneExprPat
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat_lam429]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L427:
  cmp qword ptr [rbp-48], 0
  jne .L431
  .L427x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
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
  jmp .L432
  .L431:
  call rt_trap_impossible
  .L432:
  .L428:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam442
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam442:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam441
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam441:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam442]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam438
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam438:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L439
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r11, [rdi]
  call r11
  jmp .L440
  .L439:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L440:
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam441]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L433:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L434
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L436
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L437
  .L436:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L437:
  mov qword ptr [rbp-96], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat_lam438]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L434:
  cmp qword ptr [rbp-48], 0
  jne .L443
  .L434x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L444
  .L443:
  call rt_trap_impossible
  .L444:
  .L435:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam448
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam448:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam453
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam453:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam461
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam461:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam458
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam458:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L459
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L460
  .L459:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L460:
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam461]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L445:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L446
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam448]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L446:
  cmp rbx, 1
  jne .L449
  .L446x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L451
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L452
  .L451:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L452:
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam453]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L449:
  test rbx, rbx
  jne .L454
  .L449x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L456
  mov rsi, [rbp-184]
  mov rdi, [rbp-176]
  mov r11, [rdi]
  call r11
  jmp .L457
  .L456:
  sub rsp, 8
  mov rax, [rbp-184]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-176]
  call rt_apply
  add rsp, 16
  .L457:
  mov qword ptr [rbp-192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat_lam458]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L454:
  call rt_trap_impossible
  .L455:
  .L450:
  .L447:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat_lam466
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat_lam466:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat_lam465
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat_lam465:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat_lam466]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L462:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L463
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapOneDoStmtExprPat
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat_lam465]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L463:
  cmp qword ptr [rbp-48], 0
  jne .L467
  .L463x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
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
  jmp .L468
  .L467:
  call rt_trap_impossible
  .L468:
  .L464:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam472
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam472:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam478
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam478:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam477
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam477:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapAltExprPat
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam478]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam484
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam484:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam481
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam481:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L482
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L483
  .L482:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L483:
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam484]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L469:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 12
  jne .L470
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDoStmtExprPat
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam472]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L470:
  cmp rbx, 7
  jne .L473
  .L470x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L475
  mov rsi, [rbp-128]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L476
  .L475:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L476:
  mov qword ptr [rbp-136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam477]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L473:
  cmp rbx, 6
  jne .L479
  .L473x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapBindingExprPat
  mov qword ptr [rbp-192], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprPat_lam481]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L479:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExpr
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam488
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam488:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L489
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L489:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 32
  .L490:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam493
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam493:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L494
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L494:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 32
  .L495:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam498
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam498:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L499
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L499:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 32
  .L500:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L485:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L486
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam488]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L486:
  cmp rbx, 3
  jne .L491
  .L486x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam493]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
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
  .L491:
  cmp rbx, 1
  jne .L496
  .L491x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg_lam498]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L496:
  cmp rbx, 5
  jne .L501
  .L496x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L503
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L503:
  mov rax, [rbp-232]
  push rax
  mov rax, [rbp-224]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-216]
  call rt_apply
  add rsp, 16
  .L504:
  jmp .L502
  .L501:
  cmp rbx, 4
  jne .L505
  .L501x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L507
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L507:
  mov rax, [rbp-280]
  push rax
  mov rax, [rbp-272]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-264]
  call rt_apply
  add rsp, 16
  .L508:
  jmp .L506
  .L505:
  cmp rbx, 2
  jne .L509
  .L505x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-304]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L511
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L511:
  sub rsp, 8
  mov rax, [rbp-312]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-304]
  call rt_apply
  add rsp, 16
  .L512:
  jmp .L510
  .L509:
  test rbx, rbx
  jne .L513
  .L509x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L515
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L515:
  mov rax, [rbp-360]
  push rax
  mov rax, [rbp-352]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-344]
  call rt_apply
  add rsp, 16
  .L516:
  jmp .L514
  .L513:
  call rt_trap_impossible
  .L514:
  .L510:
  .L506:
  .L502:
  .L497:
  .L492:
  .L487:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList_lam521
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList_lam521:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList_lam520
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList_lam520:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList_lam521]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L517:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L518
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgList_lam520]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L518:
  cmp qword ptr [rbp-40], 0
  jne .L522
  .L518x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L523
  .L522:
  call rt_trap_impossible
  .L523:
  .L519:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields_lam528
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields_lam528:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields_lam527
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields_lam527:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields_lam528]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L524:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L525
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlgFields_lam527]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L525:
  cmp qword ptr [rbp-40], 0
  jne .L529
  .L525x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L530
  .L529:
  call rt_trap_impossible
  .L530:
  .L526:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList_lam537
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList_lam537:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList_lam536
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList_lam536:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList_lam537]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L531:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L532
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L534
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L535
  .L534:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L535:
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList_lam536]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L532:
  cmp qword ptr [rbp-40], 0
  jne .L538
  .L532x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  jmp .L539
  .L538:
  call rt_trap_impossible
  .L539:
  .L533:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields_lam546
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields_lam546:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields_lam545
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields_lam545:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields_lam546]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L540:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L541
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L543
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L544
  .L543:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L544:
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields_lam545]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L541:
  cmp qword ptr [rbp-40], 0
  jne .L547
  .L541x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L548
  .L547:
  call rt_trap_impossible
  .L548:
  .L542:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam552
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam552:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam555
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam555:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam560
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam560:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L549:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L550
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatFields
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam552]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L550:
  cmp rbx, 3
  jne .L553
  .L550x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam555]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L553:
  cmp rbx, 1
  jne .L556
  .L553x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L558
  mov rsi, [rbp-176]
  mov rdi, [rbp-168]
  mov r11, [rdi]
  call r11
  jmp .L559
  .L558:
  sub rsp, 8
  mov rax, [rbp-176]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-168]
  call rt_apply
  add rsp, 16
  .L559:
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPat_lam560]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L556:
  cmp rbx, 5
  jne .L561
  .L556x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L562
  .L561:
  cmp rbx, 4
  jne .L563
  .L561x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L564
  .L563:
  cmp rbx, 2
  jne .L565
  .L563x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L566
  .L565:
  test rbx, rbx
  jne .L567
  .L565x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L568
  .L567:
  call rt_trap_impossible
  .L568:
  .L566:
  .L564:
  .L562:
  .L557:
  .L554:
  .L551:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors_lam575
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors_lam575:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors_lam574
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors_lam574:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors_lam575]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L569:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L570
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L572
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L573
  .L572:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L573:
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors_lam574]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L570:
  cmp qword ptr [rbp-40], 0
  jne .L576
  .L570x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L577
  .L576:
  call rt_trap_impossible
  .L577:
  .L571:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields_lam584
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields_lam584:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields_lam583
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields_lam583:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields_lam584]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L578:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L579
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L581
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L582
  .L581:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L582:
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields_lam583]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L579:
  cmp qword ptr [rbp-40], 0
  jne .L585
  .L579x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L586
  .L585:
  call rt_trap_impossible
  .L586:
  .L580:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods_lam593
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods_lam593:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods_lam592
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods_lam592:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods_lam593]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L587:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L588
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L590
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L591
  .L590:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L591:
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods_lam592]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L588:
  cmp qword ptr [rbp-40], 0
  jne .L594
  .L588x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L595
  .L594:
  call rt_trap_impossible
  .L595:
  .L589:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams_lam602
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams_lam602:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams_lam601
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams_lam601:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams_lam602]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L596:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L597
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L599
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L600
  .L599:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L600:
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams_lam601]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L597:
  cmp qword ptr [rbp-40], 0
  jne .L603
  .L597x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  jmp .L604
  .L603:
  call rt_trap_impossible
  .L604:
  .L598:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith_lam611
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith_lam611:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith_lam610
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith_lam610:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith_lam611]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L605:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L606
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L608
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L609
  .L608:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L609:
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith_lam610]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L606:
  cmp qword ptr [rbp-40], 0
  jne .L612
  .L606x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  jmp .L613
  .L612:
  call rt_trap_impossible
  .L613:
  .L607:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam621
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam621:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam620
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam620:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclsWith
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam621]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam617
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam617:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L618
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L619
  .L618:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L619:
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam620]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam626
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam626:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam625
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam625:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassMethods
  mov qword ptr [rbp-64], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam626]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam624
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam624:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam625]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam629
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam629:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam635
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam635:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam632
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam632:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L633
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L634
  .L633:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L634:
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam635]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam641
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam641:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam638
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam638:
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
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L639
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L640
  .L639:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L640:
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam641]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam646
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam646:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam651
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam651:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam657
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam657:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, rsi
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam656
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam656:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapCtors
  mov qword ptr [rbp-104], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam657]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L614:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L615
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam617]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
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
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L615:
  cmp rbx, 6
  jne .L622
  .L615x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapClassParams
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam624]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L622:
  cmp rbx, 5
  jne .L627
  .L622x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFields
  mov qword ptr [rbp-248], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam629]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L627:
  cmp rbx, 4
  jne .L630
  .L627x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-280]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapPatList
  mov qword ptr [rbp-304], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam632]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L630:
  cmp rbx, 3
  jne .L636
  .L630x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-336]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-360], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam638]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L636:
  cmp rbx, 2
  jne .L642
  .L636x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L644
  mov rsi, [rbp-424]
  mov rdi, [rbp-416]
  mov r11, [rdi]
  call r11
  jmp .L645
  .L644:
  sub rsp, 8
  mov rax, [rbp-424]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-416]
  call rt_apply
  add rsp, 16
  .L645:
  mov qword ptr [rbp-432], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-440], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam646]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L642:
  cmp rbx, 1
  jne .L647
  .L642x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-480]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L649
  mov rsi, [rbp-488]
  mov rdi, [rbp-480]
  mov r11, [rdi]
  call r11
  jmp .L650
  .L649:
  sub rsp, 8
  mov rax, [rbp-488]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-480]
  call rt_apply
  add rsp, 16
  .L650:
  mov qword ptr [rbp-496], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam651]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L647:
  test rbx, rbx
  jne .L652
  .L647x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+72]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+80]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L654
  mov rsi, [rbp-608]
  mov rdi, [rbp-600]
  mov r11, [rdi]
  call r11
  jmp .L655
  .L654:
  sub rsp, 8
  mov rax, [rbp-608]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-600]
  call rt_apply
  add rsp, 16
  .L655:
  mov qword ptr [rbp-616], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-624], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapDeclWith_lam656]
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L652:
  call rt_trap_impossible
  .L653:
  .L648:
  .L643:
  .L637:
  .L631:
  .L628:
  .L623:
  .L616:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam667
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam667:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam666
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam666:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam667]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam663
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam663:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-64], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L664
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L665
  .L664:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L665:
  mov qword ptr [rbp-120], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam666]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L658:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L659
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L661
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov r11, [rdi]
  call r11
  jmp .L662
  .L661:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L662:
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat_lam663]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L659:
  cmp qword ptr [rbp-56], 0
  jne .L668
  .L659x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L669
  .L668:
  call rt_trap_impossible
  .L669:
  .L660:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders_lam673
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders_lam673:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L670:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L671
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders_lam673_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L671:
  cmp rbx, 5
  jne .L674
  .L671x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L675
  .L674:
  cmp rbx, 4
  jne .L676
  .L674x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L677
  .L676:
  cmp rbx, 3
  jne .L678
  .L676x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L678:
  cmp rbx, 2
  jne .L680
  .L678x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L681
  .L680:
  cmp rbx, 1
  jne .L682
  .L680x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L683
  .L682:
  test rbx, rbx
  jne .L684
  .L682x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L685
  .L684:
  call rt_trap_impossible
  .L685:
  .L683:
  .L681:
  .L679:
  .L677:
  .L675:
  .L672:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts_lam692
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts_lam692:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts_lam691
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts_lam691:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts_lam692]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L686:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L687
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L689
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L690
  .L689:
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L690:
  mov qword ptr [rbp-136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts_lam691]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L687:
  cmp qword ptr [rbp-48], 0
  jne .L693
  .L687x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L694
  .L693:
  call rt_trap_impossible
  .L694:
  .L688:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam704
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam704:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam712
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam712:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam709
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam709:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L710
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L711
  .L710:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L711:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam712]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam717
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam717:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam722
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam722:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam733
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam733:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam730
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam730:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L731
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L732
  .L731:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L732:
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam733]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam727
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam727:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L728
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L729
  .L728:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L729:
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam730]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam739
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam739:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam738
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam738:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAlts
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam739]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam747
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam747:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam744
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam744:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L745
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L746
  .L745:
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L746:
  mov qword ptr [rbp-128], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam747]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam755
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam755:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam752
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam752:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L753
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L754
  .L753:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L754:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapExprList
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam755]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam760
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam760:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1056
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L695:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 12
  jne .L696
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L696:
  cmp rbx, 6
  jne .L698
  .L696x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L698:
  cmp rbx, 13
  jne .L700
  .L698x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L702
  mov rsi, [rbp-144]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L703
  .L702:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L703:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam704]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L700:
  cmp rbx, 11
  jne .L705
  .L700x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L707
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rdi, [rbp-216]
  mov r11, [rdi]
  call r11
  jmp .L708
  .L707:
  mov rax, [rbp-232]
  push rax
  mov rax, [rbp-224]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-216]
  call rt_apply
  add rsp, 16
  .L708:
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam709]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L705:
  cmp rbx, 10
  jne .L713
  .L705x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L715
  mov rsi, [rbp-296]
  mov rdi, [rbp-288]
  mov r11, [rdi]
  call r11
  jmp .L716
  .L715:
  sub rsp, 8
  mov rax, [rbp-296]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-288]
  call rt_apply
  add rsp, 16
  .L716:
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam717]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L713:
  cmp rbx, 9
  jne .L718
  .L713x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L720
  mov rsi, [rbp-376]
  mov rdx, [rbp-384]
  mov rdi, [rbp-368]
  mov r11, [rdi]
  call r11
  jmp .L721
  .L720:
  mov rax, [rbp-384]
  push rax
  mov rax, [rbp-376]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-368]
  call rt_apply
  add rsp, 16
  .L721:
  mov qword ptr [rbp-392], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam722]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L718:
  cmp rbx, 8
  jne .L723
  .L718x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-448]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L725
  mov rsi, [rbp-456]
  mov rdx, [rbp-464]
  mov rdi, [rbp-448]
  mov r11, [rdi]
  call r11
  jmp .L726
  .L725:
  mov rax, [rbp-464]
  push rax
  mov rax, [rbp-456]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-448]
  call rt_apply
  add rsp, 16
  .L726:
  mov qword ptr [rbp-472], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam727]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L723:
  cmp rbx, 7
  jne .L734
  .L723x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-520]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L736
  mov rsi, [rbp-528]
  mov rdx, [rbp-536]
  mov rdi, [rbp-520]
  mov r11, [rdi]
  call r11
  jmp .L737
  .L736:
  mov rax, [rbp-536]
  push rax
  mov rax, [rbp-528]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-520]
  call rt_apply
  add rsp, 16
  .L737:
  mov qword ptr [rbp-544], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam738]
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L734:
  cmp rbx, 5
  jne .L740
  .L734x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L742
  mov rsi, [rbp-624]
  mov rdx, [rbp-632]
  mov rdi, [rbp-616]
  mov r11, [rdi]
  call r11
  jmp .L743
  .L742:
  mov rax, [rbp-632]
  push rax
  mov rax, [rbp-624]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-616]
  call rt_apply
  add rsp, 16
  .L743:
  mov qword ptr [rbp-640], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-648], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam744]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L740:
  cmp rbx, 4
  jne .L748
  .L740x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-688]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L750
  mov rsi, [rbp-696]
  mov rdx, [rbp-704]
  mov rdi, [rbp-688]
  mov r11, [rdi]
  call r11
  jmp .L751
  .L750:
  mov rax, [rbp-704]
  push rax
  mov rax, [rbp-696]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-688]
  call rt_apply
  add rsp, 16
  .L751:
  mov qword ptr [rbp-712], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam752]
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-712]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L748:
  cmp rbx, 3
  jne .L756
  .L748x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-760], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-768]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-760]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L758
  mov rsi, [rbp-800]
  mov rdx, [rbp-808]
  mov rdi, [rbp-760]
  mov r11, [rdi]
  call r11
  jmp .L759
  .L758:
  mov rax, [rbp-808]
  push rax
  mov rax, [rbp-800]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-760]
  call rt_apply
  add rsp, 16
  .L759:
  mov qword ptr [rbp-816], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr_lam760]
  mov rdx, [rbp-824]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-816]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L756:
  cmp rbx, 14
  jne .L761
  .L756x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L762
  .L761:
  cmp rbx, 2
  jne .L763
  .L761x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-912]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L764
  .L763:
  cmp rbx, 1
  jne .L765
  .L763x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L766
  .L765:
  test rbx, rbx
  jne .L767
  .L765x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1024]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L768
  .L767:
  call rt_trap_impossible
  .L768:
  .L766:
  .L764:
  .L762:
  .L757:
  .L749:
  .L741:
  .L735:
  .L724:
  .L719:
  .L714:
  .L706:
  .L701:
  .L699:
  .L697:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat_lam775
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat_lam775:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat_lam774
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat_lam774:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedAltsPat
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat_lam775]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L769:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 7
  jne .L770
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L772
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L773
  .L772:
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L773:
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat_lam774]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L770:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
.section .note.GNU-stack,"",@progbits
