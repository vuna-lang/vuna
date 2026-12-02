.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_weightCap
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_weightCap:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1
  mov rax, 1
  jmp .L2
  .L1:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L3
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L4
  .L3:
  cmp qword ptr [rbp-40], 1
  jne .L5
  .L3x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L5:
  cmp qword ptr [rbp-40], 2
  jne .L7
  .L5x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L8
  .L7:
  cmp qword ptr [rbp-40], 3
  jne .L9
  .L7x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightListF
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L9:
  cmp qword ptr [rbp-40], 4
  jne .L11
  .L9x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L12
  .L11:
  cmp qword ptr [rbp-40], 5
  jne .L13
  .L11x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L14
  .L13:
  cmp qword ptr [rbp-40], 6
  jne .L15
  .L13x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightFieldsF
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-264]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L15:
  call rt_trap_impossible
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
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightListF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightListF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L18
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L20
  mov rax, 1
  jmp .L21
  .L20:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightListF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L21:
  jmp .L19
  .L18:
  cmp qword ptr [rbp-40], 0
  jne .L22
  .L18x:
  mov rax, 0
  jmp .L23
  .L22:
  call rt_trap_impossible
  .L23:
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightFieldsF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightFieldsF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L27
  mov rax, 1
  jmp .L28
  .L27:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightFieldsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L28:
  jmp .L26
  .L25:
  cmp qword ptr [rbp-40], 0
  jne .L29
  .L25x:
  mov rax, 0
  jmp .L30
  .L29:
  call rt_trap_impossible
  .L30:
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeight
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeight:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L31:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_weightCap]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF:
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
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  mov rax, [rbp-16]
  test rax, rax
  jg .L33
  mov rax, 1
  jmp .L34
  .L33:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L35
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L36
  .L35:
  cmp qword ptr [rbp-40], 1
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L38
  .L37:
  cmp qword ptr [rbp-40], 2
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L40
  .L39:
  cmp qword ptr [rbp-40], 14
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L42
  .L41:
  cmp qword ptr [rbp-40], 3
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L43:
  cmp qword ptr [rbp-40], 4
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call rt_add
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightListF
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-248]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L45:
  cmp qword ptr [rbp-40], 5
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+48]
  mov rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call rt_add
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L47:
  cmp qword ptr [rbp-40], 6
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightsF
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_add
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-456]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L49:
  cmp qword ptr [rbp-40], 7
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_add
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_altWeightsF
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-544]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L51:
  cmp qword ptr [rbp-40], 8
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_add
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call rt_add
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-672]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L53:
  cmp qword ptr [rbp-40], 9
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-704]
  mov rsi, [rbp-728]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L55:
  cmp qword ptr [rbp-40], 10
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-768]
  mov rsi, [rbp-776]
  mov qword ptr [rbp-776], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightFieldsF
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-784]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L57:
  cmp qword ptr [rbp-40], 11
  jne .L59
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-840]
  mov qword ptr [rbp-840], 0
  call rt_add
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightFieldsF
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-872]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L59:
  cmp qword ptr [rbp-40], 12
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_doStmtWeightF
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov rsi, [rbp-920]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L61:
  cmp qword ptr [rbp-40], 13
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, [rbp-960]
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_interpWeightF
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-944]
  mov rsi, [rbp-968]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L63:
  call rt_trap_impossible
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
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightListF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightListF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L65:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L66
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L68
  mov rax, 1
  jmp .L69
  .L68:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightListF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L69:
  jmp .L67
  .L66:
  cmp qword ptr [rbp-40], 0
  jne .L70
  .L66x:
  mov rax, 0
  jmp .L71
  .L70:
  call rt_trap_impossible
  .L71:
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightsF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightsF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L73
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L75
  mov rax, 1
  jmp .L76
  .L75:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L76:
  jmp .L74
  .L73:
  cmp qword ptr [rbp-40], 0
  jne .L77
  .L73x:
  mov rax, 0
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightF:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  test rax, rax
  jg .L80
  mov rax, 1
  jmp .L81
  .L80:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L82
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  jmp .L83
  .L82:
  cmp qword ptr [rbp-80], 1
  jne .L84
  .L82x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_clauseWeightsF
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_add
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L83:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L86
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  jmp .L87
  .L86:
  cmp qword ptr [rbp-168], 0
  jne .L88
  .L86x:
  mov rax, 0
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L87:
  mov qword ptr [rbp-208], rax
  mov rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_add
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call rt_add
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_clauseWeightsF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_clauseWeightsF:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L90:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L91
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L93
  mov rax, 1
  jmp .L94
  .L93:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightListF
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_clauseWeightsF
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L94:
  jmp .L92
  .L91:
  cmp qword ptr [rbp-40], 0
  jne .L95
  .L91x:
  mov rax, 0
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_altWeightsF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_altWeightsF:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L97:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L98
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L100
  mov rax, 1
  jmp .L101
  .L100:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_altWeightsF
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L101:
  jmp .L99
  .L98:
  cmp qword ptr [rbp-40], 0
  jne .L102
  .L98x:
  mov rax, 0
  jmp .L103
  .L102:
  call rt_trap_impossible
  .L103:
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightFieldsF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightFieldsF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L104:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L105
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L107
  mov rax, 1
  jmp .L108
  .L107:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightFieldsF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L108:
  jmp .L106
  .L105:
  cmp qword ptr [rbp-40], 0
  jne .L109
  .L105x:
  mov rax, 0
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L106:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_doStmtWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_doStmtWeightF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L111:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L112
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L114
  mov rax, 1
  jmp .L115
  .L114:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_oneDoStmtWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_doStmtWeightF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L115:
  jmp .L113
  .L112:
  cmp qword ptr [rbp-40], 0
  jne .L116
  .L112x:
  mov rax, 0
  jmp .L117
  .L116:
  call rt_trap_impossible
  .L117:
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_oneDoStmtWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_oneDoStmtWeightF:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L119
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  test rax, rax
  jg .L121
  mov rax, 1
  jmp .L122
  .L121:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_bindingWeightsF
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L122:
  jmp .L120
  .L119:
  cmp qword ptr [rbp-40], 1
  jne .L123
  .L119x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  test rax, rax
  jg .L125
  mov rax, 1
  jmp .L126
  .L125:
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L126:
  jmp .L124
  .L123:
  cmp qword ptr [rbp-40], 0
  jne .L127
  .L123x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  test rax, rax
  jg .L129
  mov rax, 1
  jmp .L130
  .L129:
  mov rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeightF
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L130:
  jmp .L128
  .L127:
  call rt_trap_impossible
  .L128:
  .L124:
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_interpWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_interpWeightF:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L131:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L132
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L134
  mov rax, 1
  jmp .L135
  .L134:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_oneInterpWeightF
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_interpWeightF
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L135:
  jmp .L133
  .L132:
  cmp qword ptr [rbp-40], 0
  jne .L136
  .L132x:
  mov rax, 0
  jmp .L137
  .L136:
  call rt_trap_impossible
  .L137:
  .L133:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_oneInterpWeightF
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_oneInterpWeightF:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L138:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L139
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L141
  mov rax, 1
  jmp .L142
  .L141:
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L142:
  jmp .L140
  .L139:
  cmp qword ptr [rbp-40], 0
  jne .L143
  .L139x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L140:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeight
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeight:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L145:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_weightCap]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeightF
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprBudget
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 8
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprWeight
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_mul
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patBudget
vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 8
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_patWeight
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_mul
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_add
.section .note.GNU-stack,"",@progbits
