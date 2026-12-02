.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 3
  .ascii "->>"
.Llit_1:
  .quad 2
  .ascii "->"
.Llit_2:
  .quad 1
  .ascii ","
.Llit_3:
  .quad 0
  .ascii ""
.Llit_4:
  .quad 1
  .ascii "{"
.Llit_5:
  .quad 1
  .ascii "}"
.Llit_6:
  .quad 22
  .ascii "SCT \346\234\252\350\257\206\345\210\253\350\260\203\347\224\250\357\274\232"
.Llit_7:
  .quad 67
  .ascii "\357\274\210callee \344\273\245\345\200\274\344\274\240\351\200\222\346\210\226\351\201\215\345\216\206\351\242\204\347\256\227\350\200\227\345\260\275\357\274\214\345\217\252\346\214\211\345\274\261\350\276\271\350\256\241\345\205\245\357\274\211"
.Llit_8:
  .quad 2
  .ascii " ["
.Llit_9:
  .quad 1
  .ascii "]"
.Llit_10:
  .quad 25
  .ascii "TC_CannotProveTermination"
.Llit_11:
  .quad 52
  .ascii "size-change \345\233\276\351\227\255\345\214\205\346\234\252\346\224\266\346\225\233\357\274\210\346\257\217\345\257\271\345\207\275\346\225\260\344\270\212\351\231\220 "
.Llit_12:
  .quad 10
  .ascii " \345\274\240\345\233\276\357\274\214"
.Llit_13:
  .quad 7
  .ascii " \350\275\256\357\274\211"
.Llit_14:
  .quad 21
  .ascii " [SCT \346\227\240\344\270\213\351\231\215\347\216\257\357\274\232"
.Llit_15:
  .quad 30
  .ascii "vuna.counter.term.graphs_final"
.Llit_16:
  .quad 32
  .ascii "vuna.counter.term.closure_rounds"
.Llit_17:
  .quad 24
  .ascii "vuna.counter.term.graphs"
.Llit_18:
  .quad 23
  .ascii "vuna.counter.term.sites"
.Llit_19:
  .quad 26
  .ascii "vuna.counter.term.scc_size"
.Llit_20:
  .quad 13
  .ascii "vuna.term.sct"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_scIsStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_scIsStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  xor rax, rax
  mov r11, [rbp-16]
  test r11, r11
  setne al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_maxBaseOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_maxBaseOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2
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
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_maxBaseOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_maxInt
  .L2:
  cmp qword ptr [rbp-32], 0
  jne .L4
  .L2x:
  mov rax, 0
  jmp .L5
  .L4:
  call rt_trap_impossible
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_insertEdge
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_insertEdge:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L7
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_lt_int
  test rax, rax
  je .L9
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L10
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_eq_int
  test rax, rax
  je .L11
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_le_int
  test rax, rax
  je .L13
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L14
  .L13:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_insertEdge
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  .L14:
  jmp .L12
  .L11:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_insertEdge
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  .L12:
  .L10:
  jmp .L8
  .L7:
  cmp qword ptr [rbp-40], 0
  jne .L15
  .L7x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sortEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sortEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L18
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
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sortEdges
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_insertEdge
  .L18:
  cmp qword ptr [rbp-32], 0
  jne .L20
  .L18x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L21
  .L20:
  call rt_trap_impossible
  .L21:
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_mergeStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_mergeStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L22:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  test rax, rax
  je .L23
  mov rax, 1
  jmp .L24
  .L23:
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  .L24:
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_compactEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_compactEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L26
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L28
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L29
  .L28:
  cmp qword ptr [rbp-64], 1
  jne .L30
  .L28x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_eq_int
  test rax, rax
  je .L32
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_eq_int
  test rax, rax
  je .L34
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_mergeStrict
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_compactEdges
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L35
  .L34:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_compactEdges
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  .L35:
  jmp .L33
  .L32:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_compactEdges
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  .L33:
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L29:
  jmp .L27
  .L26:
  cmp qword ptr [rbp-32], 0
  jne .L36
  .L26x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L37
  .L36:
  call rt_trap_impossible
  .L37:
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_canonEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_canonEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L38:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sortEdges
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_compactEdges
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEqCanon
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEqCanon:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L40
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L42
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L43
  .L42:
  cmp qword ptr [rbp-56], 0
  jne .L44
  .L42x:
  mov rax, 1
  jmp .L45
  .L44:
  call rt_trap_impossible
  .L45:
  .L43:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 1
  jne .L46
  .L40x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L48
  mov rax, 0
  jmp .L49
  .L48:
  cmp qword ptr [rbp-104], 1
  jne .L50
  .L48x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-152]
  call rt_eq_int
  test rax, rax
  je .L52
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-184]
  call rt_eq_int
  test rax, rax
  je .L54
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-208]
  mov rdx, [rbp-224]
  call vuna_Base_x46_Class_x46_Eq_x46__x61__x61_
  test rax, rax
  je .L56
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-24], rax
  jmp .L39
  .L56:
  mov rax, 0
  .L57:
  jmp .L55
  .L54:
  mov rax, 0
  .L55:
  jmp .L53
  .L52:
  mov rax, 0
  .L53:
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L49:
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEq
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEq:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L58:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_canonEdges
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_canonEdges
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEqCanon
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_combineWith
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_combineWith:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L60
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call rt_eq_int
  test rax, rax
  je .L62
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L64
  mov rax, 1
  jmp .L65
  .L64:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  .L65:
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_combineWith
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L63
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L59
  .L63:
  jmp .L61
  .L60:
  cmp qword ptr [rbp-40], 0
  jne .L66
  .L60x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L69
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_combineWith
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L69:
  cmp qword ptr [rbp-40], 0
  jne .L71
  .L69x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L73:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeGo
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_canonEdges
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L74:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L75
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  test rax, rax
  je .L77
  mov rax, 1
  jmp .L78
  .L77:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L74
  .L78:
  jmp .L76
  .L75:
  cmp qword ptr [rbp-32], 0
  jne .L79
  .L75x:
  mov rax, 0
  jmp .L80
  .L79:
  call rt_trap_impossible
  .L80:
  .L76:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphIdempotent
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphIdempotent:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L81:
  mov rdi, [rbp-16]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeEdges
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEq
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphOK
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphOK:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L82:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphIdempotent
  test rax, rax
  je .L83
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasStrict
  .L83:
  mov rax, 1
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphsOK
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphsOK:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L86
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphOK
  test rax, rax
  je .L88
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L85
  .L88:
  mov rax, 0
  .L89:
  jmp .L87
  .L86:
  cmp qword ptr [rbp-32], 0
  jne .L90
  .L86x:
  mov rax, 1
  jmp .L91
  .L90:
  call rt_trap_impossible
  .L91:
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableGraphCap
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableGraphCap:
  mov rax, 512
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L92:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L93
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L94
  .L93:
  cmp qword ptr [rbp-48], 1
  jne .L95
  .L93x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-24]
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
  .L95:
  call rt_trap_impossible
  .L96:
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableInsertPair
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableInsertPair:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L97:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L98
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-88]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  jmp .L99
  .L98:
  cmp qword ptr [rbp-56], 1
  jne .L100
  .L98x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L99:
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-104]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListHas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListHas:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L102:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L103
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesEq
  test rax, rax
  je .L105
  mov rax, 1
  jmp .L106
  .L105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L102
  .L106:
  jmp .L104
  .L103:
  cmp qword ptr [rbp-40], 0
  jne .L107
  .L103x:
  mov rax, 0
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListSubset
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListSubset:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L110
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListHas
  test rax, rax
  je .L112
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L109
  .L112:
  mov rax, 0
  .L113:
  jmp .L111
  .L110:
  cmp qword ptr [rbp-40], 0
  jne .L114
  .L110x:
  mov rax, 1
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAddPair
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAddPair:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L116:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableLookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L117
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L118
  .L117:
  cmp qword ptr [rbp-56], 1
  jne .L119
  .L117x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  jmp .L120
  .L119:
  call rt_trap_impossible
  .L120:
  .L118:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableInsertPair
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAdd
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L121:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableLookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L122
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAddPair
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
  mov rax, [rbp-80]
  jmp .L123
  .L122:
  cmp qword ptr [rbp-56], 1
  jne .L124
  .L122x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListHas
  test rax, rax
  je .L126
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, 1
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
  mov rax, [rbp-112]
  jmp .L127
  .L126:
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableGraphCap]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_ge_int
  test rax, rax
  je .L128
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  jmp .L129
  .L128:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAddPair
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  .L129:
  .L127:
  jmp .L125
  .L124:
  call rt_trap_impossible
  .L125:
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_innerEntries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_innerEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L130:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L131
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
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_innerEntries
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L132
  .L131:
  cmp qword ptr [rbp-40], 0
  jne .L133
  .L131x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L134
  .L133:
  call rt_trap_impossible
  .L134:
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntriesGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntriesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L135:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L136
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
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_innerEntries
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntriesGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L136:
  cmp qword ptr [rbp-32], 0
  jne .L138
  .L136x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L137:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L140:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntriesGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize_lam142
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize_lam142:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L141:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize_lam142_2]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepHsGraphs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepHsGraphs:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L143:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L144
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
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_composeEdges
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAdd
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  test rax, rax
  je .L146
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-48], rax
  jmp .L143
  .L146:
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  .L147:
  jmp .L145
  .L144:
  cmp qword ptr [rbp-64], 0
  jne .L148
  .L144x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L149
  .L148:
  call rt_trap_impossible
  .L149:
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepHs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepHs:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L150:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L151
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov rdx, [rbp-24]
  mov rcx, [rbp-96]
  mov r8, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepHsGraphs
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  test rax, rax
  je .L153
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-40], rax
  jmp .L150
  .L153:
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  .L154:
  jmp .L152
  .L151:
  cmp qword ptr [rbp-56], 0
  jne .L155
  .L151x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rax, 1
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L156
  .L155:
  call rt_trap_impossible
  .L156:
  .L152:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepOne
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepOne:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L157:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-24]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L158
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L159
  .L158:
  cmp qword ptr [rbp-64], 1
  jne .L160
  .L158x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepHs
  .L160:
  call rt_trap_impossible
  .L161:
  .L159:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepGraphs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepGraphs:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L162:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L163
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepOne
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  test rax, rax
  je .L165
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-48], rax
  jmp .L162
  .L165:
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  .L166:
  jmp .L164
  .L163:
  cmp qword ptr [rbp-64], 0
  jne .L167
  .L163x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L168
  .L167:
  call rt_trap_impossible
  .L168:
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L169:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L170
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
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-88]
  mov rcx, [rbp-24]
  mov r8, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepGraphs
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  test rax, rax
  je .L172
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-32], rax
  jmp .L169
  .L172:
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  .L173:
  jmp .L171
  .L170:
  cmp qword ptr [rbp-48], 0
  jne .L174
  .L170x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L171:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStep
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStep:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L176:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStepGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSubset
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSubset:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L178
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableLookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L180
  mov rax, 0
  jmp .L181
  .L180:
  cmp qword ptr [rbp-120], 1
  jne .L182
  .L180x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphListSubset
  test rax, rax
  je .L184
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L177
  .L184:
  mov rax, 0
  .L185:
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  .L181:
  jmp .L179
  .L178:
  cmp qword ptr [rbp-40], 0
  jne .L186
  .L178x:
  mov rax, 1
  jmp .L187
  .L186:
  call rt_trap_impossible
  .L187:
  .L179:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSame
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSame:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L188:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call rt_nat_to_int
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-72]
  call rt_eq_int
  test rax, rax
  je .L189
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSubset
  .L189:
  mov rax, 0
  .L190:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureLoop
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureLoop:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L191:
  test rbx, rbx
  jg .L192
  .L191x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L193
  .L192:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureStep
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  test rax, rax
  je .L194
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSame
  test rax, rax
  je .L196
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L197
  .L196:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L191
  .L197:
  jmp .L195
  .L194:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  .L195:
  .L193:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_basesUpToGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_basesUpToGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L198:
  jmp .L200
  .L199:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov rbx, rax
  .L200:
  test rbx, rbx
  jg .L199
  .L200x:
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_basesUpTo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_basesUpTo:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L201:
  mov rax, [rbp-16]
  test rax, rax
  jge .L202
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  jmp .L203
  .L202:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_basesUpToGo
  .L203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasBase
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasBase:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L204:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L205
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L207
  mov rax, 1
  jmp .L208
  .L207:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L204
  .L208:
  jmp .L206
  .L205:
  cmp qword ptr [rbp-40], 0
  jne .L209
  .L205x:
  mov rax, 0
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L206:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_dedupBases
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_dedupBases:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L211:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L212
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasBase
  test rax, rax
  je .L214
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L211
  .L214:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_dedupBases
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  .L215:
  jmp .L213
  .L212:
  cmp qword ptr [rbp-32], 0
  jne .L216
  .L212x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L217
  .L216:
  call rt_trap_impossible
  .L217:
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L218:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1232
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L219:
  test rbx, rbx
  jg .L220
  .L219x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L221
  .L220:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L222
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_sizeOfVarStrict
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L224
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L226
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_maxBaseOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_basesUpTo
  .L226:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L227:
  jmp .L225
  .L224:
  cmp qword ptr [rbp-104], 1
  jne .L228
  .L224x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L229
  .L228:
  call rt_trap_impossible
  .L229:
  .L225:
  jmp .L223
  .L222:
  cmp qword ptr [rbp-64], 3
  jne .L230
  .L222x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-40], rax
  jmp .L219
  .L230:
  cmp qword ptr [rbp-64], 4
  jne .L232
  .L230x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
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
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesArgsF
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-344]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L232:
  cmp qword ptr [rbp-64], 5
  jne .L234
  .L232x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+48]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-432], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rcx, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-472]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L234:
  cmp qword ptr [rbp-64], 6
  jne .L236
  .L234x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindsF
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders_1]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rcx, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, [rbp-616]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L236:
  cmp qword ptr [rbp-64], 7
  jne .L238
  .L236x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rcx, [rbp-672]
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-680], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-688]
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rcx, [rbp-712]
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesAltsF
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, [rbp-720]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L238:
  cmp qword ptr [rbp-64], 8
  jne .L240
  .L238x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rcx, [rbp-784]
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rcx, [rbp-824]
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-832], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rcx, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rsi, [rbp-872]
  mov qword ptr [rbp-872], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-880]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L240:
  cmp qword ptr [rbp-64], 9
  jne .L242
  .L240x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-40], rax
  jmp .L219
  .L242:
  cmp qword ptr [rbp-64], 10
  jne .L244
  .L242x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rcx, [rbp-960]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesFieldsF
  .L244:
  cmp qword ptr [rbp-64], 11
  jne .L246
  .L244x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-992]
  mov rsi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rcx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-1024], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1032]
  mov rsi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rcx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesFieldsF
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, [rbp-1064]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L246:
  cmp qword ptr [rbp-64], 12
  jne .L248
  .L246x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1088]
  mov rsi, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rcx, [rbp-1112]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesStmtsF
  .L248:
  cmp qword ptr [rbp-64], 13
  jne .L250
  .L248x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1136]
  mov rsi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rcx, [rbp-1160]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesPartsF
  .L250:
  cmp qword ptr [rbp-64], 1
  jne .L252
  .L250x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  jmp .L253
  .L252:
  cmp qword ptr [rbp-64], 2
  jne .L254
  .L252x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-1208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  jmp .L255
  .L254:
  cmp qword ptr [rbp-64], 14
  jne .L256
  .L254x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-1232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  jmp .L257
  .L256:
  call rt_trap_impossible
  .L257:
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  .L233:
  .L231:
  .L223:
  .L221:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesArgsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesArgsF:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L258:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L259
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L261
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L262
  .L261:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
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
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesArgsF
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L262:
  jmp .L260
  .L259:
  cmp qword ptr [rbp-56], 0
  jne .L263
  .L259x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L264
  .L263:
  call rt_trap_impossible
  .L264:
  .L260:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesFieldsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesFieldsF:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L265:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L266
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
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L268
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L269
  .L268:
  mov rax, [rbp-16]
  sub rax, 1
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
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesFieldsF
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L269:
  jmp .L267
  .L266:
  cmp qword ptr [rbp-56], 0
  jne .L270
  .L266x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  .L267:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindsF:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L272:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L273
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L275
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L276
  .L275:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindingF
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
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
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindsF
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L276:
  jmp .L274
  .L273:
  cmp qword ptr [rbp-56], 0
  jne .L277
  .L273x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L278
  .L277:
  call rt_trap_impossible
  .L278:
  .L274:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindingF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindingF:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L279:
  mov rax, [rbp-16]
  test rax, rax
  jg .L280
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L281
  .L280:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L282
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  jmp .L283
  .L282:
  cmp qword ptr [rbp-72], 1
  jne .L284
  .L282x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesClausesF
  jmp .L285
  .L284:
  call rt_trap_impossible
  .L285:
  .L283:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L286
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-248]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L286:
  cmp qword ptr [rbp-184], 0
  jne .L288
  .L286x:
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L287:
  .L281:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesAltsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesAltsF:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L290:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L291
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L293
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L294
  .L293:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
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
  mov rcx, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesAltsF
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L294:
  jmp .L292
  .L291:
  cmp qword ptr [rbp-56], 0
  jne .L295
  .L291x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L296
  .L295:
  call rt_trap_impossible
  .L296:
  .L292:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesClausesF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesClausesF:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L297:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L298
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L300
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L301
  .L300:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesClausesF
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-208]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L301:
  jmp .L299
  .L298:
  cmp qword ptr [rbp-56], 0
  jne .L302
  .L298x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L299:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesStmtsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesStmtsF:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L304:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L305
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L307
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L308
  .L307:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L309
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_patBinders
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesStmtsF
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L309:
  cmp qword ptr [rbp-96], 1
  jne .L311
  .L309x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesStmtsF
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L311:
  cmp qword ptr [rbp-96], 2
  jne .L313
  .L311x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesBindsF
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingPatBinders_1]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rcx, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesStmtsF
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-440]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L313:
  call rt_trap_impossible
  .L314:
  .L312:
  .L310:
  .L308:
  jmp .L306
  .L305:
  cmp qword ptr [rbp-56], 0
  jne .L315
  .L305x:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  jmp .L316
  .L315:
  call rt_trap_impossible
  .L316:
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesPartsF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesPartsF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L317:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L318
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  test rbx, rbx
  jg .L320
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L321
  .L320:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L322
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L317
  .L322:
  cmp qword ptr [rbp-96], 1
  jne .L324
  .L322x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesPartsF
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L324:
  call rt_trap_impossible
  .L325:
  .L323:
  .L321:
  jmp .L319
  .L318:
  cmp qword ptr [rbp-56], 0
  jne .L326
  .L318x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L327
  .L326:
  call rt_trap_impossible
  .L327:
  .L319:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L328:
  mov rdi, 32
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprBudget
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGoF
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBases
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBases:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBasesGo
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_dedupBases
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesJ
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesJ:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L330:
  mov rax, [rbp-16]
  test rax, rax
  jg .L331
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L332
  .L331:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesJ
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  .L332:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesI
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesI:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L333:
  mov rax, [rbp-16]
  test rax, rax
  jg .L334
  mov rax, [rbp-16]
  test rax, rax
  jne .L336
  mov rdi, [rbp-24]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesJ
  .L336:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  .L337:
  jmp .L335
  .L334:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesJ
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesI
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L335:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L338:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defArity
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_sub
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_defArity
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdgesI
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgeAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgeAt:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L339:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L340
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L341
  .L340:
  cmp qword ptr [rbp-104], 1
  jne .L342
  .L340x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+32]
  push rax
  mov rax, [rbp-192]
  push rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov r8, [rbp-168]
  mov r9, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_relOfArg
  add rsp, 16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L344
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_scIsStrict
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  jmp .L345
  .L344:
  cmp qword ptr [rbp-224], 0
  jne .L346
  .L344x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasBase
  test rax, rax
  je .L348
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rax, 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  jmp .L349
  .L348:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  .L349:
  jmp .L347
  .L346:
  call rt_trap_impossible
  .L347:
  .L345:
  jmp .L343
  .L342:
  call rt_trap_impossible
  .L343:
  .L341:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_nthDeps
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_nthDeps:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L350:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L351
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L353
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L354
  .L353:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L350
  .L354:
  jmp .L352
  .L351:
  cmp qword ptr [rbp-40], 0
  jne .L355
  .L351x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L356
  .L355:
  call rt_trap_impossible
  .L356:
  .L352:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesJ
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesJ:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L357:
  mov rax, [rbp-24]
  test rax, rax
  jg .L358
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L359
  .L358:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_nthDeps
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgeAt
  add rsp, 16
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  sub rax, 1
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
  sub rsp, 8
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  push rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesJ
  add rsp, 16
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L359:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesI
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesI:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L360:
  mov rax, [rbp-16]
  test rax, rax
  jg .L361
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  push rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesJ
  add rsp, 16
  jmp .L362
  .L361:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_nat_to_int
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  sub rsp, 8
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  push rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r8, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r9, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesJ
  add rsp, 16
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r9, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesI
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L362:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBases
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBases:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBases
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L363:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  test rax, rax
  je .L364
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindEdges
  .L364:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_maxBaseOf
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_argBases_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L366
  mov rsi, [rbp-104]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L367
  .L366:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L367:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-128]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, [rbp-160]
  mov r9, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesI
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_initialTableGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_initialTableGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov rbx, rax
  .L368:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L369
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  je .L371
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteEdgesOf
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableAdd
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-168]
  mov rbx, rax
  jmp .L368
  .L371:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  .L372:
  jmp .L370
  .L369:
  cmp qword ptr [rbp-80], 0
  jne .L373
  .L369x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-208], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L374
  .L373:
  call rt_trap_impossible
  .L374:
  .L370:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_initialTable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_initialTable:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L375:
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
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-120]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_initialTableGo
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctClosureFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctClosureFuel:
  mov rax, 240
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckEntries
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L376:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L377
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_str_eq
  test rax, rax
  je .L379
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphsOK
  test rax, rax
  je .L381
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L376
  .L381:
  mov rax, 0
  .L382:
  jmp .L380
  .L379:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L376
  .L380:
  jmp .L378
  .L377:
  cmp qword ptr [rbp-32], 0
  jne .L383
  .L377x:
  mov rax, 1
  jmp .L384
  .L383:
  call rt_trap_impossible
  .L384:
  .L378:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckTable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckTable:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L385:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckEntries
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_strictEdgeText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_strictEdgeText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L386:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_weakEdgeText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_weakEdgeText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L387:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeText:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L388:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  test rax, rax
  je .L389
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_strictEdgeText
  .L389:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_weakEdgeText
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesText:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L391:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L392
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L394
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeText
  .L394:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeText
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesText
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L395:
  jmp .L393
  .L392:
  cmp qword ptr [rbp-32], 0
  jne .L396
  .L392x:
  lea rax, [rip + .Llit_3]
  jmp .L397
  .L396:
  call rt_trap_impossible
  .L397:
  .L393:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_badGraphText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_badGraphText:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L398:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L399
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_graphOK
  test rax, rax
  je .L401
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L398
  .L401:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgesText
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_badGraphText
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  .L402:
  jmp .L400
  .L399:
  cmp qword ptr [rbp-40], 0
  jne .L403
  .L399x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L404
  .L403:
  call rt_trap_impossible
  .L404:
  .L400:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadTextGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadTextGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  .L405:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L406
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_str_eq
  test rax, rax
  je .L408
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_badGraphText
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadTextGo
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L408:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L405
  .L406:
  cmp qword ptr [rbp-32], 0
  jne .L410
  .L406x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L411
  .L410:
  call rt_trap_impossible
  .L411:
  .L407:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadText:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L412:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableEntries
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadTextGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctDiag
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctDiag:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L413:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBadText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L414:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindPairText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindPairText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L415:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rsi, [rdx+8]
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindPairText
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindPairText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindPairText
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindDetailOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindDetailOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L416:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindPairText_1]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_dedup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L417
  lea rax, [rip + .Llit_3]
  jmp .L418
  .L417:
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  .L418:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_firstBlindSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_firstBlindSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L419:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L420
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_isBlindSite
  test rax, rax
  je .L422
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanFile
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L424
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L419
  .L424:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  .L425:
  jmp .L423
  .L422:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L419
  .L423:
  jmp .L421
  .L420:
  cmp qword ptr [rbp-32], 0
  jne .L426
  .L420x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L427
  .L426:
  call rt_trap_impossible
  .L427:
  .L421:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBlindNote
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBlindNote:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L428:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindDetailOf
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L429
  lea rax, [rip + .Llit_3]
  jmp .L430
  .L429:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindDetailOf
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-40]
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  .L430:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L431:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 41
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-112], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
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
  mov rdx, [rbp-112]
  mov rax, [rdx+40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+56]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+120]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-112]
  mov rax, [rdx+128]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-120]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-288], rax
  mov rsi, [rbp-24]
  mov rdi, [rbp-288]
  call rt_str_concat
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-288]
  call rt_str_concat
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_appendMessage
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_markGaveUp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_markGaveUp:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L432:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isGaveUp
  test rax, rax
  je .L433
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_str_eq
  test rax, rax
  je .L435
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_gaveUpDetail
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
  .L435:
  mov rax, [rbp-32]
  .L436:
  jmp .L434
  .L433:
  mov rax, [rbp-32]
  .L434:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctGaveUpDetail
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctGaveUpDetail:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableGraphCap]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-16]
  call rt_str_concat
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-16]
  call rt_str_concat
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctClosureFuel]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-16]
  call rt_str_concat
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_13]
  mov rsi, rax
  mov rdi, [rbp-16]
  call rt_str_concat
  mov qword ptr [rbp-16], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_countGraphs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_countGraphs:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize_1]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckGo:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L437:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-24]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Walk_x46_siteCollect
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_blindDetailOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctBlindNote
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  call rt_nat_to_int
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCounter
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCounter
  mov rdi, [rbp-24]
  mov rsi, [rbp-64]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_initialTable
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  test rax, rax
  je .L438
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCounter
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctClosureFuel]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_closureLoop
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-264], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctClosureFuel]
  mov rsi, [rbp-256]
  call rt_sub
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCounter
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tableSize
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCounter
  mov rax, [rbp-248]
  test rax, rax
  je .L440
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckTable
  test rax, rax
  je .L442
  mov rax, 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  jmp .L443
  .L442:
  mov rax, [rbp-72]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  call rt_str_eq
  test rax, rax
  je .L444
  mov rax, [rbp-80]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctDiag
  mov rsi, rax
  mov rdi, [rbp-352]
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-352]
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_appendMessage
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-376]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_appendMessage
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  jmp .L445
  .L444:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_firstBlindSpan
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L446
  mov rdi, [rbp-88]
  mov rsi, [rbp-72]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  jmp .L447
  .L446:
  cmp qword ptr [rbp-408], 1
  jne .L448
  .L446x:
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-72]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withFallbackSpan
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  jmp .L449
  .L448:
  call rt_trap_impossible
  .L449:
  .L447:
  .L445:
  .L443:
  jmp .L441
  .L440:
  mov rax, [rbp-80]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-88]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctGaveUpDetail]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_appendMessage
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  .L441:
  jmp .L439
  .L438:
  mov rax, [rbp-80]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-88]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctGaveUpDetail]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_appendMessage
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  .L439:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheck_lam451
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheck_lam451:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheckGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheck
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheck:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L450:
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-64], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_sctCheck_lam451]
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
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCheck
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramNamesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L452:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L453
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
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L455
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramNamesOf
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L456
  .L455:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L452
  .L456:
  jmp .L454
  .L453:
  cmp qword ptr [rbp-32], 0
  jne .L457
  .L453x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L458
  .L457:
  call rt_trap_impossible
  .L458:
  .L454:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramIndexGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramIndexGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L459:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L460
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L462
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L464
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L465
  .L464:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L459
  .L465:
  jmp .L463
  .L462:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L459
  .L463:
  jmp .L461
  .L460:
  cmp qword ptr [rbp-48], 0
  jne .L466
  .L460x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L467
  .L466:
  call rt_trap_impossible
  .L467:
  .L461:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L468:
  test rbx, rbx
  jg .L469
  .L468x:
  mov rax, 0
  jmp .L470
  .L469:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 8
  jne .L471
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_guardPosVar
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L473
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_eq
  .L473:
  cmp qword ptr [rbp-96], 0
  jne .L475
  .L473x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
  test rax, rax
  je .L477
  mov rax, 1
  jmp .L478
  .L477:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  jmp .L468
  .L478:
  jmp .L476
  .L475:
  call rt_trap_impossible
  .L476:
  .L474:
  jmp .L472
  .L471:
  cmp qword ptr [rbp-48], 7
  jne .L479
  .L471x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyAltFuelGuardF
  .L479:
  cmp qword ptr [rbp-48], 6
  jne .L481
  .L479x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
  test rax, rax
  je .L483
  mov rax, 1
  jmp .L484
  .L483:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyBindFuelGuardF
  .L484:
  jmp .L482
  .L481:
  cmp qword ptr [rbp-48], 3
  jne .L485
  .L481x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  jmp .L468
  .L485:
  cmp qword ptr [rbp-48], 0
  jne .L487
  .L485x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L488
  .L487:
  cmp qword ptr [rbp-48], 1
  jne .L489
  .L487x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L490
  .L489:
  cmp qword ptr [rbp-48], 2
  jne .L491
  .L489x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L492
  .L491:
  cmp qword ptr [rbp-48], 4
  jne .L493
  .L491x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L494
  .L493:
  cmp qword ptr [rbp-48], 5
  jne .L495
  .L493x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+48]
  mov rax, 0
  jmp .L496
  .L495:
  cmp qword ptr [rbp-48], 9
  jne .L497
  .L495x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L498
  .L497:
  cmp qword ptr [rbp-48], 10
  jne .L499
  .L497x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L500
  .L499:
  cmp qword ptr [rbp-48], 11
  jne .L501
  .L499x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L502
  .L501:
  cmp qword ptr [rbp-48], 12
  jne .L503
  .L501x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L504
  .L503:
  cmp qword ptr [rbp-48], 13
  jne .L505
  .L503x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L506
  .L505:
  cmp qword ptr [rbp-48], 14
  jne .L507
  .L505x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L508
  .L507:
  call rt_trap_impossible
  .L508:
  .L506:
  .L504:
  .L502:
  .L500:
  .L498:
  .L496:
  .L494:
  .L492:
  .L490:
  .L488:
  .L486:
  .L482:
  .L480:
  .L472:
  .L470:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyAltFuelGuardF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyAltFuelGuardF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L509:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L510
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L512
  mov rax, 0
  jmp .L513
  .L512:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
  test rax, rax
  je .L514
  mov rax, 1
  jmp .L515
  .L514:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L509
  .L515:
  .L513:
  jmp .L511
  .L510:
  cmp qword ptr [rbp-48], 0
  jne .L516
  .L510x:
  mov rax, 0
  jmp .L517
  .L516:
  call rt_trap_impossible
  .L517:
  .L511:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyBindFuelGuardF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyBindFuelGuardF:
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
  .L518:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L519
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L521
  mov rax, 0
  jmp .L522
  .L521:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingHasFuelGuardF
  test rax, rax
  je .L523
  mov rax, 1
  jmp .L524
  .L523:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L518
  .L524:
  .L522:
  jmp .L520
  .L519:
  cmp qword ptr [rbp-48], 0
  jne .L525
  .L519x:
  mov rax, 0
  jmp .L526
  .L525:
  call rt_trap_impossible
  .L526:
  .L520:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingHasFuelGuardF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_bindingHasFuelGuardF:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L527:
  mov rax, [rbp-16]
  test rax, rax
  jg .L528
  mov rax, 0
  jmp .L529
  .L528:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L530
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
  jmp .L531
  .L530:
  cmp qword ptr [rbp-56], 1
  jne .L532
  .L530x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyClauseFuelGuardF
  jmp .L533
  .L532:
  call rt_trap_impossible
  .L533:
  .L531:
  test rax, rax
  je .L534
  .L531x:
  mov rax, 1
  jmp .L535
  .L534:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L536
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
  .L536:
  cmp qword ptr [rbp-152], 0
  jne .L538
  .L536x:
  mov rax, 0
  jmp .L539
  .L538:
  call rt_trap_impossible
  .L539:
  .L537:
  .L535:
  .L529:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyClauseFuelGuardF
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_anyClauseFuelGuardF:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L540:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L541
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L543
  mov rax, 0
  jmp .L544
  .L543:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
  test rax, rax
  je .L545
  mov rax, 1
  jmp .L546
  .L545:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L540
  .L546:
  .L544:
  jmp .L542
  .L541:
  cmp qword ptr [rbp-48], 0
  jne .L547
  .L541x:
  mov rax, 0
  jmp .L548
  .L547:
  call rt_trap_impossible
  .L548:
  .L542:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuard
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuard:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L549:
  mov rdi, 32
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstQuery_x46_exprBudget
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuardF
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_guardParamGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_guardParamGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L550:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L551
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_hasFuelGuard
  test rax, rax
  je .L553
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L554
  .L553:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L550
  .L554:
  jmp .L552
  .L551:
  cmp qword ptr [rbp-40], 0
  jne .L555
  .L551x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L556
  .L555:
  call rt_trap_impossible
  .L556:
  .L552:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L557:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L558
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L559
  .L558:
  cmp qword ptr [rbp-40], 1
  jne .L560
  .L558x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramNamesOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_guardParamGo
  .L560:
  call rt_trap_impossible
  .L561:
  .L559:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamIndexOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamIndexOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L562:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L563
  mov rax, 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  jmp .L564
  .L563:
  cmp qword ptr [rbp-48], 1
  jne .L565
  .L563x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamNameOf
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L567
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-112]
  mov rdx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramIndexGo
  .L567:
  cmp qword ptr [rbp-104], 0
  jne .L569
  .L567x:
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  mov rdx, 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramIndexGo
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L571
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  jmp .L572
  .L571:
  cmp qword ptr [rbp-128], 0
  jne .L573
  .L571x:
  mov rax, 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  jmp .L574
  .L573:
  call rt_trap_impossible
  .L574:
  .L572:
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L568:
  jmp .L566
  .L565:
  call rt_trap_impossible
  .L566:
  .L564:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_callerFuelName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_callerFuelName:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L575:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamNameOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L576
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L577
  .L576:
  cmp qword ptr [rbp-40], 0
  jne .L578
  .L576x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L580
  lea rax, [rip + .Llit_3]
  jmp .L581
  .L580:
  cmp qword ptr [rbp-64], 1
  jne .L582
  .L580x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramNamesOf
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L584
  lea rax, [rip + .Llit_3]
  jmp .L585
  .L584:
  cmp qword ptr [rbp-104], 1
  jne .L586
  .L584x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  jmp .L587
  .L586:
  call rt_trap_impossible
  .L587:
  .L585:
  jmp .L583
  .L582:
  call rt_trap_impossible
  .L583:
  .L581:
  jmp .L579
  .L578:
  call rt_trap_impossible
  .L579:
  .L577:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L588:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_clausesOfDefTbl
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L589
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L590
  .L589:
  cmp qword ptr [rbp-40], 1
  jne .L591
  .L589x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramNamesOf
  .L591:
  call rt_trap_impossible
  .L592:
  .L590:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteFuelStrict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteFuelStrict:
  push rbp
  mov rbp, rsp
  sub rsp, 1328
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L593:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L594
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_nthExpr
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L596
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L597
  .L596:
  cmp qword ptr [rbp-104], 1
  jne .L598
  .L596x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L600
  mov rax, [rbp-120]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 4
  jne .L602
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L604
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov rdi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isSubOpName
  test rax, rax
  je .L606
  mov rax, [rbp-176]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L608
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 0
  jne .L610
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+16]
  mov rax, [rbp-256]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L612
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-296]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L614
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-328]
  mov rax, [rdx+16]
  mov rdx, [rbp-320]
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 0
  jne .L616
  mov rax, [rbp-344]
  test rax, rax
  jle .L618
  mov rdi, [rbp-280]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  jmp .L619
  .L618:
  mov rax, 0
  .L619:
  test rax, rax
  je .L620
  .L619x:
  mov rax, 1
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  jmp .L621
  .L620:
  mov rax, 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  .L621:
  jmp .L617
  .L616:
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  .L617:
  jmp .L615
  .L614:
  mov rax, 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  .L615:
  jmp .L613
  .L612:
  mov rax, 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  .L613:
  jmp .L611
  .L610:
  mov rax, 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  .L611:
  jmp .L609
  .L608:
  mov rax, 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  .L609:
  jmp .L607
  .L606:
  mov rax, 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  .L607:
  jmp .L605
  .L604:
  mov rax, 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  .L605:
  jmp .L603
  .L602:
  mov rax, 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  .L603:
  jmp .L601
  .L600:
  cmp qword ptr [rbp-136], 1
  jne .L622
  .L600x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 14
  jne .L624
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  jmp .L625
  .L624:
  cmp qword ptr [rbp-560], 13
  jne .L626
  .L624x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-608]
  mov qword ptr [rdx], 0
  mov rax, [rbp-608]
  jmp .L627
  .L626:
  cmp qword ptr [rbp-560], 12
  jne .L628
  .L626x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  jmp .L629
  .L628:
  cmp qword ptr [rbp-560], 11
  jne .L630
  .L628x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  jmp .L631
  .L630:
  cmp qword ptr [rbp-560], 10
  jne .L632
  .L630x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  jmp .L633
  .L632:
  cmp qword ptr [rbp-560], 9
  jne .L634
  .L632x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-728]
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  jmp .L635
  .L634:
  cmp qword ptr [rbp-560], 8
  jne .L636
  .L634x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  mov rdx, [rbp-552]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  jmp .L637
  .L636:
  cmp qword ptr [rbp-560], 7
  jne .L638
  .L636x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  jmp .L639
  .L638:
  cmp qword ptr [rbp-560], 6
  jne .L640
  .L638x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  mov rdx, [rbp-552]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-840]
  mov qword ptr [rdx], 0
  mov rax, [rbp-840]
  jmp .L641
  .L640:
  cmp qword ptr [rbp-560], 5
  jne .L642
  .L640x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  mov rdx, [rbp-552]
  mov rax, [rdx+32]
  mov rdx, [rbp-552]
  mov rax, [rdx+40]
  mov rdx, [rbp-552]
  mov rax, [rdx+48]
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  jmp .L643
  .L642:
  cmp qword ptr [rbp-560], 4
  jne .L644
  .L642x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  mov rax, [rbp-904]
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 0
  jne .L646
  mov rdx, [rbp-928]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-928]
  mov rax, [rdx+16]
  mov rdi, [rbp-944]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isSubOpName
  test rax, rax
  je .L648
  mov rax, [rbp-912]
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-976], rax
  cmp qword ptr [rbp-976], 1
  jne .L650
  mov rdx, [rbp-968]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-968]
  mov rax, [rdx+16]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 0
  jne .L652
  mov rdx, [rbp-1000]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-1000]
  mov rax, [rdx+16]
  mov rax, [rbp-992]
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1040], rax
  cmp qword ptr [rbp-1040], 1
  jne .L654
  mov rdx, [rbp-1032]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rdx, [rbp-1032]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 1
  jne .L656
  mov rdx, [rbp-1064]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-1064]
  mov rax, [rdx+16]
  mov rdx, [rbp-1056]
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  cmp qword ptr [rbp-1104], 0
  jne .L658
  mov rdi, [rbp-1016]
  mov rsi, [rbp-536]
  call rt_str_eq
  test rax, rax
  je .L660
  mov rax, [rbp-1080]
  test rax, rax
  jle .L662
  mov rax, 1
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-1120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  jmp .L663
  .L662:
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1128]
  .L663:
  jmp .L661
  .L660:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1136]
  .L661:
  jmp .L659
  .L658:
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  .L659:
  jmp .L657
  .L656:
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1152]
  .L657:
  jmp .L655
  .L654:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  .L655:
  jmp .L653
  .L652:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1168]
  .L653:
  jmp .L651
  .L650:
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1176]
  .L651:
  jmp .L649
  .L648:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  .L649:
  jmp .L647
  .L646:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  .L647:
  jmp .L645
  .L644:
  cmp qword ptr [rbp-560], 3
  jne .L664
  .L644x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1224]
  jmp .L665
  .L664:
  cmp qword ptr [rbp-560], 2
  jne .L666
  .L664x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, [rbp-1248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1248]
  jmp .L667
  .L666:
  cmp qword ptr [rbp-560], 1
  jne .L668
  .L666x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-1272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  jmp .L669
  .L668:
  cmp qword ptr [rbp-560], 0
  jne .L670
  .L668x:
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdi, [rbp-1280]
  mov rsi, [rbp-536]
  call rt_str_eq
  test rax, rax
  je .L672
  mov rax, 0
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-1304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  jmp .L673
  .L672:
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-1312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1312]
  .L673:
  jmp .L671
  .L670:
  call rt_trap_impossible
  .L671:
  .L669:
  .L667:
  .L665:
  .L645:
  .L643:
  .L641:
  .L639:
  .L637:
  .L635:
  .L633:
  .L631:
  .L629:
  .L627:
  .L625:
  jmp .L623
  .L622:
  call rt_trap_impossible
  .L623:
  .L601:
  jmp .L599
  .L598:
  call rt_trap_impossible
  .L599:
  .L597:
  jmp .L595
  .L594:
  cmp qword ptr [rbp-56], 0
  jne .L674
  .L594x:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1320]
  jmp .L675
  .L674:
  call rt_trap_impossible
  .L675:
  .L595:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelEdgesGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelEdgesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L676:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L677
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_memName
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_paramsOf
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamNameOf
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_callerFuelName
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamIndexOf
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-168]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_siteFuelStrict
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L679
  mov rax, 0
  jmp .L680
  .L679:
  cmp qword ptr [rbp-264], 1
  jne .L681
  .L679x:
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  jmp .L682
  .L681:
  call rt_trap_impossible
  .L682:
  .L680:
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  test rax, rax
  je .L683
  mov rax, [rbp-64]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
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
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-360], rax
  mov rax, 0
  mov qword ptr [rbp-368], rax
  mov rax, 0
  mov qword ptr [rbp-376], rax
  mov rax, 0
  mov qword ptr [rbp-384], rax
  mov rax, 0
  mov qword ptr [rbp-392], rax
  mov rax, 0
  mov qword ptr [rbp-400], rax
  mov rax, 0
  mov qword ptr [rbp-408], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  jmp .L684
  .L683:
  mov rax, [rbp-40]
  .L684:
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-40], rax
  jmp .L676
  .L677:
  cmp qword ptr [rbp-56], 0
  jne .L685
  .L677x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L686
  .L685:
  call rt_trap_impossible
  .L686:
  .L678:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelEdgesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelEdgesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L687:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelEdgesGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_memberGuarded
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_memberGuarded:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L688:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelParamNameOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L689
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L690
  .L689:
  cmp qword ptr [rbp-40], 0
  jne .L691
  .L689x:
  mov rax, 0
  jmp .L692
  .L691:
  call rt_trap_impossible
  .L692:
  .L690:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L693:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L694
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_memberGuarded
  test rax, rax
  je .L696
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L693
  .L696:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  .L697:
  jmp .L695
  .L694:
  cmp qword ptr [rbp-40], 0
  jne .L698
  .L694x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L699
  .L698:
  call rt_trap_impossible
  .L699:
  .L695:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_allWeakEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_allWeakEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L700:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L701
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
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_allWeakEdges
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L702
  .L701:
  cmp qword ptr [rbp-32], 0
  jne .L703
  .L701x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L704
  .L703:
  call rt_trap_impossible
  .L704:
  .L702:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_onlyUnguarded
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_onlyUnguarded:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L705:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L706
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L708
  mov rdi, [rbp-128]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L710
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_onlyUnguarded
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L711
  .L710:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L705
  .L711:
  jmp .L709
  .L708:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L705
  .L709:
  jmp .L707
  .L706:
  cmp qword ptr [rbp-40], 0
  jne .L712
  .L706x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L713
  .L712:
  call rt_trap_impossible
  .L713:
  .L707:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedCycle
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedCycle:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L714:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_onlyUnguarded
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_allWeakEdges
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycle
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelAcceptable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelAcceptable:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L715:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L716
  mov rax, 1
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L717
  .L716:
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_unguardedCycle
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  xor rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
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
  mov rax, [rbp-136]
  .L717:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeModeOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeModeOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L718:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeModeOf
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeModeOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeModeOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tryFuelThread
vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_tryFuelThread:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L719:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-24]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Walk_x46_siteCollect
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelEdgesOf
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_edgeModeOf_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_filterModes
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_joinComma
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  test rax, rax
  jg .L720
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  jmp .L721
  .L720:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_fuelAcceptable
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_hasWeakCycle
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_mergeGiveUp
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_isGaveUp
  test rax, rax
  je .L722
  mov rax, [rbp-120]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Measure_x46_gaveUpDetail
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Scc_x46_gaveUpDiagnostic
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  jmp .L723
  .L722:
  mov rax, [rbp-152]
  test rax, rax
  je .L724
  mov rdi, [rbp-176]
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L725
  .L724:
  mov rax, 0
  .L725:
  test rax, rax
  je .L726
  .L725x:
  mov rax, 0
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
  jmp .L727
  .L726:
  mov rax, [rbp-56]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  .L727:
  .L723:
  .L721:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
