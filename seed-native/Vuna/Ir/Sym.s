.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 31
  .ascii "Vuna.Ir.Sym.irRtMachineSymText\000"
.Llit_1:
  .quad 10
  .ascii "@ir@d@self"
.Llit_2:
  .quad 18
  .ascii "@ir@d@handleInline"
.Llit_3:
  .quad 13
  .ascii "@ir@d@handleA"
.Llit_4:
  .quad 14
  .ascii "@ir@d@resumeNt"
.Llit_5:
  .quad 12
  .ascii "@ir@d@resume"
.Llit_6:
  .quad 12
  .ascii "@ir@d@handle"
.Llit_7:
  .quad 13
  .ascii "@ir@d@perform"
.Llit_8:
  .quad 10
  .ascii "@ir@m@done"
.Llit_9:
  .quad 9
  .ascii "@ir@m@run"
.Llit_10:
  .quad 12
  .ascii "@ir@m@runEff"
.Llit_11:
  .quad 11
  .ascii "@ir@m@apply"
.Llit_12:
  .quad 10
  .ascii "@ir@m@self"
.Llit_13:
  .quad 12
  .ascii "@ir@m@handle"
.Llit_14:
  .quad 13
  .ascii "@ir@m@perform"
.Llit_15:
  .quad 12
  .ascii "@ir@cps@self"
.Llit_16:
  .quad 14
  .ascii "@ir@cps@handle"
.Llit_17:
  .quad 15
  .ascii "@ir@cps@perform"
.Llit_18:
  .quad 24
  .ascii "Vuna.Ir.Sym.irRtSymText\000"
.Llit_19:
  .quad 19
  .ascii "Vuna.Ir.Sym.symTbl\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms_lam0
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms_lam0:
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms_lam0_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractAllSyms]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1:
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1_1]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-104], rdx
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-136], rdx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-168], rdx
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-184], rdx
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-200], rdx
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-216], rdx
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-232], rdx
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-248], rdx
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-264], rdx
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov qword ptr [rbp-280], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSymText
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSymText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 16
  jne .L3
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  cmp rbx, 15
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  jmp .L6
  .L5:
  cmp rbx, 14
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_3]
  jmp .L8
  .L7:
  cmp rbx, 13
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_4]
  jmp .L10
  .L9:
  cmp rbx, 12
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_5]
  jmp .L12
  .L11:
  cmp rbx, 11
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_6]
  jmp .L14
  .L13:
  cmp rbx, 10
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_7]
  jmp .L16
  .L15:
  cmp rbx, 9
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_8]
  jmp .L18
  .L17:
  cmp rbx, 8
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_9]
  jmp .L20
  .L19:
  cmp rbx, 7
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_10]
  jmp .L22
  .L21:
  cmp rbx, 6
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_11]
  jmp .L24
  .L23:
  cmp rbx, 5
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_12]
  jmp .L26
  .L25:
  cmp rbx, 4
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_13]
  jmp .L28
  .L27:
  cmp rbx, 3
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_14]
  jmp .L30
  .L29:
  cmp rbx, 2
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_15]
  jmp .L32
  .L31:
  cmp rbx, 1
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_16]
  jmp .L34
  .L33:
  test rbx, rbx
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_17]
  jmp .L36
  .L35:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L38
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSymText
  .L38:
  test rbx, rbx
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  .L40:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42
vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L43
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSymText
  jmp .L44
  .L43:
  test rbx, rbx
  jne .L45
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  jmp .L46
  .L45:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L46:
  .L44:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl
vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L47:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-16]
  mov rdx, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_symTbl]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
.globl vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
.section .note.GNU-stack,"",@progbits
