.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 36
  .ascii "Vunac.Frontend.AstWeight.patWeightF\000"
.Llit_1:
  .quad 40
  .ascii "Vunac.Frontend.AstWeight.patWeightListF\000"
.Llit_2:
  .quad 42
  .ascii "Vunac.Frontend.AstWeight.patWeightFieldsF\000"
.Llit_3:
  .quad 37
  .ascii "Vunac.Frontend.AstWeight.exprWeightF\000"
.Llit_4:
  .quad 41
  .ascii "Vunac.Frontend.AstWeight.exprWeightListF\000"
.Llit_5:
  .quad 41
  .ascii "Vunac.Frontend.AstWeight.bindingWeightsF\000"
.Llit_6:
  .quad 40
  .ascii "Vunac.Frontend.AstWeight.bindingWeightF\000"
.Llit_7:
  .quad 38
  .ascii "Vunac.Frontend.AstWeight.exprWeightsF\000"
.Llit_8:
  .quad 40
  .ascii "Vunac.Frontend.AstWeight.clauseWeightsF\000"
.Llit_9:
  .quad 37
  .ascii "Vunac.Frontend.AstWeight.altWeightsF\000"
.Llit_10:
  .quad 43
  .ascii "Vunac.Frontend.AstWeight.exprWeightFieldsF\000"
.Llit_11:
  .quad 39
  .ascii "Vunac.Frontend.AstWeight.doStmtWeightF\000"
.Llit_12:
  .quad 42
  .ascii "Vunac.Frontend.AstWeight.oneDoStmtWeightF\000"
.Llit_13:
  .quad 39
  .ascii "Vunac.Frontend.AstWeight.interpWeightF\000"
.Llit_14:
  .quad 42
  .ascii "Vunac.Frontend.AstWeight.oneInterpWeightF\000"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_weightCap
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_weightCap:
  mov rax, 1000000
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  test r12, r12
  jg .L1
  .L0x:
  mov rax, 1
  jmp .L2
  .L1:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L3
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L4
  .L3:
  cmp rbx, 1
  jne .L5
  .L3x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L5:
  cmp rbx, 2
  jne .L7
  .L5x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L8
  .L7:
  cmp rbx, 3
  jne .L9
  .L7x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightListF
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L9:
  cmp rbx, 4
  jne .L11
  .L9x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L12
  .L11:
  cmp rbx, 5
  jne .L13
  .L11x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L14
  .L13:
  cmp rbx, 6
  jne .L15
  .L13x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightFieldsF
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L15:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightListF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightListF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L18
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L20
  mov rax, 1
  jmp .L21
  .L20:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightListF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L21:
  jmp .L19
  .L18:
  test rbx, rbx
  jne .L22
  .L18x:
  mov rax, 0
  jmp .L23
  .L22:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L23:
  .L19:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightFieldsF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightFieldsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L27
  mov rax, 1
  jmp .L28
  .L27:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightFieldsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L28:
  jmp .L26
  .L25:
  test rbx, rbx
  jne .L29
  .L25x:
  mov rax, 0
  jmp .L30
  .L29:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L30:
  .L26:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeight
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeight:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L31:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_AstWeight_x46_weightCap]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 976
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  test rbx, rbx
  jg .L33
  .L32x:
  mov rax, 1
  jmp .L34
  .L33:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L35
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L36
  .L35:
  cmp r12, 1
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L38
  .L37:
  cmp r12, 2
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L40
  .L39:
  cmp r12, 14
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L42
  .L41:
  cmp r12, 3
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L43:
  cmp r12, 4
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call rt_add
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightListF
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L45:
  cmp r12, 5
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+48]
  mov rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call rt_add
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L47:
  cmp r12, 6
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightsF
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call rt_add
  mov qword ptr [rbp-432], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L49:
  cmp r12, 7
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call rt_add
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_altWeightsF
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L51:
  cmp r12, 8
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  mov qword ptr [rbp-600], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call rt_add
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  mov qword ptr [rbp-640], 0
  call rt_add
  mov qword ptr [rbp-648], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L53:
  cmp r12, 9
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-704]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L55:
  cmp r12, 10
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-744], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-768]
  mov rsi, rax
  mov qword ptr [rbp-776], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightFieldsF
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L57:
  cmp r12, 11
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov rsi, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call rt_add
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightFieldsF
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-848]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L59:
  cmp r12, 12
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_doStmtWeightF
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L61:
  cmp r12, 13
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_interpWeightF
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-944]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L63:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L64:
  .L62:
  .L60:
  .L58:
  .L56:
  .L54:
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
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightListF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightListF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L65:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L66
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L68
  mov rax, 1
  jmp .L69
  .L68:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightListF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L69:
  jmp .L67
  .L66:
  test rbx, rbx
  jne .L70
  .L66x:
  mov rax, 0
  jmp .L71
  .L70:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L71:
  .L67:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightsF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L73
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L75
  mov rax, 1
  jmp .L76
  .L75:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L76:
  jmp .L74
  .L73:
  test rbx, rbx
  jne .L77
  .L73x:
  mov rax, 0
  jmp .L78
  .L77:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L78:
  .L74:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightF:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  test rbx, rbx
  jg .L80
  mov rax, 1
  jmp .L81
  .L80:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  test r13, r13
  jne .L82
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  jmp .L83
  .L82:
  cmp r13, 1
  jne .L84
  .L82x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_clauseWeightsF
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call rt_add
  jmp .L85
  .L84:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L85:
  .L83:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L86
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightsF
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call rt_add
  jmp .L87
  .L86:
  test r12, r12
  jne .L88
  .L86x:
  mov rax, 0
  jmp .L89
  .L88:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_trap_case
  .L89:
  .L87:
  mov qword ptr [rbp-248], rax
  mov rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call rt_add
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call rt_add
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp rt_add
  .L81:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightsF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L90:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L91
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L93
  mov rax, 1
  jmp .L94
  .L93:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L94:
  jmp .L92
  .L91:
  test rbx, rbx
  jne .L95
  .L91x:
  mov rax, 0
  jmp .L96
  .L95:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L96:
  .L92:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_clauseWeightsF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_clauseWeightsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L97:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L98
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L100
  mov rax, 1
  jmp .L101
  .L100:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightListF
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_clauseWeightsF
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L101:
  jmp .L99
  .L98:
  test r12, r12
  jne .L102
  .L98x:
  mov rax, 0
  jmp .L103
  .L102:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L103:
  .L99:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_altWeightsF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_altWeightsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L104:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L105
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L107
  mov rax, 1
  jmp .L108
  .L107:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_altWeightsF
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L108:
  jmp .L106
  .L105:
  test r12, r12
  jne .L109
  .L105x:
  mov rax, 0
  jmp .L110
  .L109:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L110:
  .L106:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightFieldsF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightFieldsF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L111:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L112
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L114
  mov rax, 1
  jmp .L115
  .L114:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightFieldsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L115:
  jmp .L113
  .L112:
  test rbx, rbx
  jne .L116
  .L112x:
  mov rax, 0
  jmp .L117
  .L116:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L117:
  .L113:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_doStmtWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_doStmtWeightF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L119
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L121
  mov rax, 1
  jmp .L122
  .L121:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_oneDoStmtWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_doStmtWeightF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L122:
  jmp .L120
  .L119:
  test rbx, rbx
  jne .L123
  .L119x:
  mov rax, 0
  jmp .L124
  .L123:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L124:
  .L120:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_oneDoStmtWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_oneDoStmtWeightF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L125:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 2
  jne .L126
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  test rbx, rbx
  jg .L128
  mov rax, 1
  jmp .L129
  .L128:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_bindingWeightsF
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L129:
  jmp .L127
  .L126:
  cmp r12, 1
  jne .L130
  .L126x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  test rbx, rbx
  jg .L132
  mov rax, 1
  jmp .L133
  .L132:
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L133:
  jmp .L131
  .L130:
  test r12, r12
  jne .L134
  .L130x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  test rbx, rbx
  jg .L136
  mov rax, 1
  jmp .L137
  .L136:
  mov rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeightF
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L137:
  jmp .L135
  .L134:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L135:
  .L131:
  .L127:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_interpWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_interpWeightF:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L138:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L139
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L141
  mov rax, 1
  jmp .L142
  .L141:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_oneInterpWeightF
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_interpWeightF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L142:
  jmp .L140
  .L139:
  test rbx, rbx
  jne .L143
  .L139x:
  mov rax, 0
  jmp .L144
  .L143:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L144:
  .L140:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_oneInterpWeightF
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_oneInterpWeightF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L145:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L146
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L148
  mov rax, 1
  jmp .L149
  .L148:
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L149:
  jmp .L147
  .L146:
  test rbx, rbx
  jne .L150
  .L146x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L151
  .L150:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L151:
  .L147:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeight
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeight:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L152:
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_AstWeight_x46_weightCap]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeightF
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprBudget
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 8
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_exprWeight
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patBudget
vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L154:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 8
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_AstWeight_x46_patWeight
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.section .note.GNU-stack,"",@progbits
