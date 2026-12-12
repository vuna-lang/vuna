.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 24
  .ascii "Vuna.Ir.TailMark.addDef\000"
.Llit_1:
  .quad 29
  .ascii "Vuna.Ir.TailMark.stripTailAt\000"
.Llit_2:
  .quad 27
  .ascii "Vuna.Ir.TailMark.stripAltM\000"
.Llit_3:
  .quad 28
  .ascii "Vuna.Ir.TailMark.annotateAt\000"
.Llit_4:
  .quad 34
  .ascii "Vuna.Ir.TailMark.annotateAltMaybe\000"
.Llit_5:
  .quad 29
  .ascii "Vuna.Ir.TailMark.annotateDef\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_addDef
vuna_Vuna_x46_Ir_x46_TailMark_x46_addDef:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9346
  .L1:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_addDef
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_addDef:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_addDef
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_arityTableOf
vuna_Vuna_x46_Ir_x46_TailMark_x46_arityTableOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_addDef_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9318
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable
vuna_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L4:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-24]
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9336
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_tailFuelOf
vuna_Vuna_x46_Ir_x46_TailMark_x46_tailFuelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L5:
  mov rax, 64
  mov qword ptr [rbp-24], rax
  mov rax, 16
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripField
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripField:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_stripField
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripAlt
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAlt
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1344
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  test rbx, rbx
  jg .L7
  .L6x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L8
  .L7:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 15
  jne .L9
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  sub rbx, 1
  mov qword ptr [rbp-24], rax
  jmp .L6
  .L9:
  cmp qword ptr [rbp-40], 0
  jne .L11
  .L9x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L12
  .L11:
  cmp qword ptr [rbp-40], 1
  jne .L13
  .L11x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L14
  .L13:
  cmp qword ptr [rbp-40], 2
  jne .L15
  .L13x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt_2]
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L17
  mov rsi, [rbp-136]
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r11, [rdi]
  call r11
  jmp .L18
  .L17:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L18:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L16
  .L15:
  cmp qword ptr [rbp-40], 3
  jne .L19
  .L15x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-248], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L20
  .L19:
  cmp qword ptr [rbp-40], 4
  jne .L21
  .L19x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripField_2]
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L23
  mov rsi, [rbp-336]
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r11, [rdi]
  call r11
  jmp .L24
  .L23:
  sub rsp, 8
  mov rax, [rbp-336]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-328]
  call rt_apply
  add rsp, 16
  .L24:
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-368], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L22
  .L21:
  cmp qword ptr [rbp-40], 5
  jne .L25
  .L21x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L26
  .L25:
  cmp qword ptr [rbp-40], 6
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-408], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt_2]
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L29
  mov rsi, [rbp-424]
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov r11, [rdi]
  call r11
  jmp .L30
  .L29:
  sub rsp, 8
  mov rax, [rbp-424]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-416]
  call rt_apply
  add rsp, 16
  .L30:
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L28
  .L27:
  cmp qword ptr [rbp-40], 7
  jne .L31
  .L27x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-520], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L32
  .L31:
  cmp qword ptr [rbp-40], 8
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L34
  .L33:
  cmp qword ptr [rbp-40], 9
  jne .L35
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L36
  .L35:
  cmp qword ptr [rbp-40], 10
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L38
  .L37:
  cmp qword ptr [rbp-40], 11
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L40
  .L39:
  cmp qword ptr [rbp-40], 12
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-640], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L42
  .L41:
  cmp qword ptr [rbp-40], 13
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-712], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L44
  .L43:
  cmp qword ptr [rbp-40], 14
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-800], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L46
  .L45:
  cmp qword ptr [rbp-40], 16
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-832], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov rsi, rax
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-856], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-880], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-888]
  mov rsi, rax
  mov qword ptr [rbp-896], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-904], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  jmp .L48
  .L47:
  cmp qword ptr [rbp-40], 17
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-920], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-928], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-936], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-960], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-984], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripAlt_2]
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-992]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L51
  mov rsi, [rbp-1000]
  mov rdi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov r11, [rdi]
  call r11
  jmp .L52
  .L51:
  sub rsp, 8
  mov rax, [rbp-1000]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-992]
  call rt_apply
  add rsp, 16
  .L52:
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rsi, rax
  mov qword ptr [rbp-1016], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1024], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L50
  .L49:
  cmp qword ptr [rbp-40], 18
  jne .L53
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1048], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1056], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1064], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov rsi, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov rsi, rax
  mov qword ptr [rbp-1120], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAltM
  mov qword ptr [rbp-1128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAltM
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1160]
  mov rsi, rax
  mov qword ptr [rbp-1168], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAltM
  mov qword ptr [rbp-1176], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L54
  .L53:
  cmp qword ptr [rbp-40], 19
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt_2]
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1200]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L57
  mov rsi, [rbp-1208]
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov r11, [rdi]
  call r11
  jmp .L58
  .L57:
  sub rsp, 8
  mov rax, [rbp-1208]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-1200]
  call rt_apply
  add rsp, 16
  .L58:
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rsi, rax
  mov qword ptr [rbp-1224], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  jmp .L56
  .L55:
  cmp qword ptr [rbp-40], 20
  jne .L59
  .L55x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1256], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1264], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1272], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1312], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1320]
  mov rsi, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-1336], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1312]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  jmp .L60
  .L59:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L60:
  .L56:
  .L54:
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
  .L28:
  .L26:
  .L22:
  .L20:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_stripField
vuna_Vuna_x46_Ir_x46_TailMark_x46_stripField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L61:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAlt
vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L62:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAltM
vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAltM:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L64
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripAlt
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L65
  .L64:
  test rbx, rbx
  jne .L66
  .L64x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L67
  .L66:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L68:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_tailFuelOf
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateField
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateField:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateField
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2048
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  .L69:
  test rbx, rbx
  jg .L70
  .L69x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L71
  .L70:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L72
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L73
  .L72:
  cmp r12, 1
  jne .L74
  .L72x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  test r13, r13
  je .L76
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L78
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov r11, [rdi]
  call r11
  jmp .L79
  .L78:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L79:
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L80
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  test rax, rax
  jne .L82
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L83
  .L82:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L83:
  jmp .L81
  .L80:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L81:
  jmp .L77
  .L76:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L77:
  jmp .L75
  .L74:
  cmp r12, 2
  jne .L84
  .L74x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-224], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt_4]
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-280], rax
  mov rax, 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L86
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r11, [rdi]
  call r11
  jmp .L87
  .L86:
  sub rsp, 8
  mov rax, [rbp-288]
  push rax
  mov rax, [rbp-280]
  push rax
  mov rax, [rbp-272]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-264]
  call rt_apply
  add rsp, 32
  .L87:
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-312], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L85
  .L84:
  cmp r12, 3
  jne .L88
  .L84x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rax, 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov rcx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L89
  .L88:
  cmp r12, 4
  jne .L90
  .L88x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-472], rax
  mov rax, 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov rcx, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateField_3]
  mov qword ptr [rbp-512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-512]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L92
  mov rsi, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov r11, [rdi]
  call r11
  jmp .L93
  .L92:
  mov rax, [rbp-528]
  push rax
  mov rax, [rbp-520]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-512]
  call rt_apply
  add rsp, 16
  .L93:
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-560], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L91
  .L90:
  cmp r12, 5
  jne .L94
  .L90x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  test r13, r13
  je .L96
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L97
  .L96:
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L97:
  jmp .L95
  .L94:
  cmp r12, 6
  jne .L98
  .L94x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt_4]
  mov qword ptr [rbp-648], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-664], rax
  mov rax, 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-648]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L100
  mov rsi, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rcx, [rbp-672]
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov r11, [rdi]
  call r11
  jmp .L101
  .L100:
  sub rsp, 8
  mov rax, [rbp-672]
  push rax
  mov rax, [rbp-664]
  push rax
  mov rax, [rbp-656]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-648]
  call rt_apply
  add rsp, 32
  .L101:
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-696], rax
  test r13, r13
  je .L102
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L103
  .L102:
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L103:
  jmp .L99
  .L98:
  cmp r12, 7
  jne .L104
  .L98x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-776], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-816], rax
  mov r11, r13
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-840], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  jmp .L105
  .L104:
  cmp r12, 8
  jne .L106
  .L104x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L107
  .L106:
  cmp r12, 9
  jne .L108
  .L106x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L109
  .L108:
  cmp r12, 10
  jne .L110
  .L108x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L111
  .L110:
  cmp r12, 11
  jne .L112
  .L110x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L113
  .L112:
  cmp r12, 12
  jne .L114
  .L112x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-896], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-912], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-928], rax
  mov rax, 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-920]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov rcx, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-952], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-968], rax
  mov r11, r13
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-960]
  mov rsi, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-992], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  jmp .L115
  .L114:
  cmp r12, 13
  jne .L116
  .L114x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1040], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1056], rax
  mov rax, 1
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1048]
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov rcx, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1080], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  jmp .L117
  .L116:
  cmp r12, 14
  jne .L118
  .L116x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1104], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1128], rax
  mov rax, 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1120]
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov rcx, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1168], rax
  mov rax, 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1160]
  mov rsi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov rcx, rax
  mov qword ptr [rbp-1184], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1192], rax
  test r13, r13
  je .L120
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  jmp .L121
  .L120:
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L121:
  jmp .L119
  .L118:
  cmp r12, 15
  jne .L122
  .L118x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1296], rax
  mov rax, 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1288]
  mov rsi, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov rcx, rax
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  jmp .L123
  .L122:
  cmp r12, 16
  jne .L124
  .L122x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1344], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1368], rax
  mov rax, 0
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1360]
  mov rsi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1376]
  mov rcx, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1408], rax
  mov r11, r13
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1424], rax
  mov rdi, [rbp-1400]
  mov rsi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1424], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1432], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1448], rax
  mov r11, r13
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1440]
  mov rsi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1464], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1472], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L125
  .L124:
  cmp r12, 17
  jne .L126
  .L124x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1496], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1504], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1544], rax
  mov rax, 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1536]
  mov rsi, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1552]
  mov rcx, rax
  mov qword ptr [rbp-1560], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1568], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt_4]
  mov qword ptr [rbp-1576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1592], rax
  mov qword ptr [rbp-1600], r13
  mov rax, [rbp-1576]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L128
  mov rsi, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rcx, r13
  mov rdi, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov r11, [rdi]
  call r11
  jmp .L129
  .L128:
  sub rsp, 8
  mov rax, [rbp-1600]
  push rax
  mov rax, [rbp-1592]
  push rax
  mov rax, [rbp-1584]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1576]
  call rt_apply
  add rsp, 32
  .L129:
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rsi, rax
  mov qword ptr [rbp-1616], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1624], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  jmp .L127
  .L126:
  cmp r12, 18
  jne .L130
  .L126x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1640], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1648], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1656], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1664], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1688], rax
  mov rax, 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1680]
  mov rsi, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, [rbp-1696]
  mov rcx, rax
  mov qword ptr [rbp-1704], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1720], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1736], rax
  mov r11, r13
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1728]
  mov rsi, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1752], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAltMaybe
  mov qword ptr [rbp-1760], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1776], rax
  mov r11, r13
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1768]
  mov rsi, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1792], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAltMaybe
  mov qword ptr [rbp-1800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1816], rax
  mov r11, r13
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1808]
  mov rsi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1832], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAltMaybe
  mov qword ptr [rbp-1840], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  jmp .L131
  .L130:
  cmp r12, 19
  jne .L132
  .L130x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt_4]
  mov qword ptr [rbp-1864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1880], rax
  mov rax, 0
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1864]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L134
  mov rsi, [rbp-1872]
  mov rdx, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rcx, [rbp-1888]
  mov rdi, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov r11, [rdi]
  call r11
  jmp .L135
  .L134:
  sub rsp, 8
  mov rax, [rbp-1888]
  push rax
  mov rax, [rbp-1880]
  push rax
  mov rax, [rbp-1872]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1864]
  call rt_apply
  add rsp, 32
  .L135:
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1904], rax
  mov rdi, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rsi, rax
  mov qword ptr [rbp-1904], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1920], 0
  jmp .L133
  .L132:
  cmp r12, 20
  jne .L136
  .L132x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1928], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1936], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1944], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1952], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2008], rax
  mov rax, 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-2024], rax
  mov rdi, [rbp-2000]
  mov rsi, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2016]
  mov rcx, rax
  mov qword ptr [rbp-2024], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-2032], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1992]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2040], 0
  jmp .L137
  .L136:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L137:
  .L133:
  .L131:
  .L127:
  .L125:
  .L123:
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L99:
  .L95:
  .L91:
  .L89:
  .L85:
  .L75:
  .L73:
  .L71:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateField
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateField:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L138:
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov rcx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L139:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov rcx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAltMaybe
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAltMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L140:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L141
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rcx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L142
  .L141:
  test rbx, rbx
  jne .L143
  .L141x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L144
  .L143:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L144:
  .L142:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDef
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDef:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L145:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L146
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_tailFuelOf
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-200], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L147
  .L146:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateDef
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateDef:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDef
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDefsWith
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDefsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L148:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateDef_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L149
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L150
  .L149:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L150:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateBody
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateBody:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L151:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_tailFuelOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
.globl vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable
vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable
.globl vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDefs
vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L152:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_arityTableOf
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L153
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L154
  .L153:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L154:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDefsWith
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
