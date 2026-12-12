.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 28
  .ascii "Vuna.Ir.Canonical.canonName\000"
.Llit_1:
  .quad 31
  .ascii "Vuna.Ir.Canonical.canonBinders\000"
.Llit_2:
  .quad 26
  .ascii "Vuna.Ir.Canonical.canonIr\000"
.Llit_3:
  .quad 27
  .ascii "Vuna.Ir.Canonical.canonIrs\000"
.Llit_4:
  .quad 29
  .ascii "Vuna.Ir.Canonical.canonPairs\000"
.Llit_5:
  .quad 28
  .ascii "Vuna.Ir.Canonical.canonAlts\000"
.Llit_6:
  .quad 27
  .ascii "Vuna.Ir.Canonical.canonAlt\000"
.Llit_7:
  .quad 32
  .ascii "Vuna.Ir.Canonical.canonMaybeAlt\000"
.Llit_8:
  .quad 34
  .ascii "Vuna.Ir.Canonical.renumberDefFrom\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_emptyBinders
vuna_Vuna_x46_Ir_x46_Canonical_x46_emptyBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9417
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonName
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2
  .L1:
  cmp qword ptr [rbp-40], 1
  jne .L3
  .L1x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L4
  .L3:
  mov rax, [rbp-24]
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinder
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L6
  mov rax, 1
  jmp .L7x
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_eq_int
  .L7:
  test rax, rax
  je .L8
  .L7x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  jmp .L9
  .L8:
  mov qword ptr [rbp-88], rbx
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, r11
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonName
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-168], rdx
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L9:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinders
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinders:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L10:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L11
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinder
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L13
  mov rax, 1
  jmp .L14x
  .L13:
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_eq_int
  .L14:
  test rax, rax
  je .L15
  .L14x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L16
  .L15:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9418
  .L16:
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinders
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L12
  .L11:
  test rbx, rbx
  jne .L17
  .L11x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L18
  .L17:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L18:
  .L12:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L19:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L20
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L22
  mov rax, 1
  jmp .L23x
  .L22:
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  .L23:
  test rax, rax
  je .L24
  .L23x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L25
  .L24:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-152]
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L26
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-288], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L27
  .L26:
  test r13, r13
  jne .L28
  .L26x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L29
  .L28:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L29:
  .L27:
  .L25:
  jmp .L21
  .L20:
  cmp r12, 1
  jne .L30
  .L20x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-376], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L31
  .L30:
  cmp r12, 2
  jne .L32
  .L30x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-408], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-416], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIrs
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-472], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  jmp .L33
  .L32:
  cmp r12, 3
  jne .L34
  .L32x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-536], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  mov qword ptr [rbp-544], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-592], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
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
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L35
  .L34:
  cmp r12, 4
  jne .L36
  .L34x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-648], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-656], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  mov qword ptr [rbp-680], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonPairs
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-736], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  jmp .L37
  .L36:
  cmp r12, 5
  jne .L38
  .L36x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-808], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  jmp .L39
  .L38:
  cmp r12, 6
  jne .L40
  .L38x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIrs
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-848], rax
  mov qword ptr [rbp-840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L41
  .L40:
  cmp r12, 7
  jne .L42
  .L40x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-928], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-976], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L43
  .L42:
  cmp r12, 8
  jne .L44
  .L42x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1040], rax
  mov qword ptr [rbp-1048], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L45
  .L44:
  cmp r12, 9
  jne .L46
  .L44x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1088], rax
  mov qword ptr [rbp-1096], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  jmp .L47
  .L46:
  cmp r12, 10
  jne .L48
  .L46x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  mov qword ptr [rbp-1144], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L49
  .L48:
  cmp r12, 11
  jne .L50
  .L48x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1184], rax
  mov qword ptr [rbp-1192], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L51
  .L50:
  cmp r12, 12
  jne .L52
  .L50x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1216], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1224], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  mov qword ptr [rbp-1248], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinders
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1280], rax
  mov rdi, rax
  mov qword ptr [rbp-1280], 0
  mov rsi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1296], rax
  mov qword ptr [rbp-1288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  jmp .L53
  .L52:
  cmp r12, 13
  jne .L54
  .L52x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1368], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1376], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1384], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinders
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1416], rax
  mov rdi, rax
  mov qword ptr [rbp-1416], 0
  mov rsi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1432], rax
  mov qword ptr [rbp-1424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L55
  .L54:
  cmp r12, 14
  jne .L56
  .L54x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1512], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1520], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1536], rax
  mov qword ptr [rbp-1528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1544], rax
  mov rdi, rax
  mov qword ptr [rbp-1544], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1560], rax
  mov qword ptr [rbp-1552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1624], 0
  jmp .L57
  .L56:
  cmp r12, 15
  jne .L58
  .L56x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1632], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-1632], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1648], rax
  mov qword ptr [rbp-1640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1696], 0
  jmp .L59
  .L58:
  cmp r12, 16
  jne .L60
  .L58x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1712], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1720], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1736], rax
  mov qword ptr [rbp-1728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1744], rax
  mov rdi, rax
  mov qword ptr [rbp-1744], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1760], rax
  mov qword ptr [rbp-1752], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1768], rax
  mov rdi, rax
  mov qword ptr [rbp-1768], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1784], rax
  mov qword ptr [rbp-1776], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1816], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  jmp .L61
  .L60:
  cmp r12, 17
  jne .L62
  .L60x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1864], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1872], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1880], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1896], rax
  mov qword ptr [rbp-1888], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  mov rdi, rax
  mov qword ptr [rbp-1904], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlts
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1920], rax
  mov qword ptr [rbp-1912], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-1992]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1992], 0
  jmp .L63
  .L62:
  cmp r12, 18
  jne .L64
  .L62x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2000], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2016], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2024], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2032], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-2056], rax
  mov rdi, [rbp-2040]
  mov rsi, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, rax
  mov qword ptr [rbp-2056], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2072], rax
  mov qword ptr [rbp-2064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2080], rax
  mov rdi, rax
  mov qword ptr [rbp-2080], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonMaybeAlt
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2096], rax
  mov qword ptr [rbp-2088], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2104], rax
  mov rdi, rax
  mov qword ptr [rbp-2104], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonMaybeAlt
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2120], rax
  mov qword ptr [rbp-2112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2128], rax
  mov rdi, rax
  mov qword ptr [rbp-2128], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonMaybeAlt
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2144], rax
  mov qword ptr [rbp-2136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2160], rax
  mov qword ptr [rbp-2168], rbx
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2192], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2224], 0
  jmp .L65
  .L64:
  cmp r12, 19
  jne .L66
  .L64x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2232], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-2232], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIrs
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2248], rax
  mov qword ptr [rbp-2240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2296], 0
  jmp .L67
  .L66:
  cmp r12, 20
  jne .L68
  .L66x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2312], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2320], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2328], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2336], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-2336], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2352], rax
  mov qword ptr [rbp-2344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2368], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2400], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2392]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2416], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2432], 0
  jmp .L69
  .L68:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L69:
  .L67:
  .L65:
  .L63:
  .L61:
  .L59:
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIrs
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIrs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L70:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L71
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIrs
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L72
  .L71:
  test rbx, rbx
  jne .L73
  .L71x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L74
  .L73:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L74:
  .L72:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonPairs
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L75:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L76
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonPairs
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L77
  .L76:
  test rbx, rbx
  jne .L78
  .L76x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L79
  .L78:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L79:
  .L77:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlts
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L80:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L81
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlt
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlts
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L82
  .L81:
  test rbx, rbx
  jne .L83
  .L81x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L84
  .L83:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L84:
  .L82:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlt
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L85:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonBinders
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonMaybeAlt
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonMaybeAlt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L86:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L87
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonAlt
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L88
  .L87:
  test rbx, rbx
  jne .L89
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L90
  .L89:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L90:
  .L88:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_renumberDefFrom
vuna_Vuna_x46_Ir_x46_Canonical_x46_renumberDefFrom:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L91:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L92
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Canonical_x46_emptyBinders]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_canonIr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rbp-128]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L93
  .L92:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L94:
  mov rdi, 1
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Canonical_x46_renumberDefFrom
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
.globl vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef
vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonGroup
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonGroup:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonGroup
vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonGroup:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Canonical_x46_canonGroup
.globl vuna_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeUnit
vuna_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonGroup_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
