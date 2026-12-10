.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 10
  .ascii "@ir@d@self"
.Llit_1:
  .quad 18
  .ascii "@ir@d@handleInline"
.Llit_2:
  .quad 13
  .ascii "@ir@d@handleA"
.Llit_3:
  .quad 14
  .ascii "@ir@d@resumeNt"
.Llit_4:
  .quad 12
  .ascii "@ir@d@resume"
.Llit_5:
  .quad 12
  .ascii "@ir@d@handle"
.Llit_6:
  .quad 13
  .ascii "@ir@d@perform"
.Llit_7:
  .quad 10
  .ascii "@ir@m@done"
.Llit_8:
  .quad 9
  .ascii "@ir@m@run"
.Llit_9:
  .quad 12
  .ascii "@ir@m@runEff"
.Llit_10:
  .quad 11
  .ascii "@ir@m@apply"
.Llit_11:
  .quad 10
  .ascii "@ir@m@self"
.Llit_12:
  .quad 12
  .ascii "@ir@m@handle"
.Llit_13:
  .quad 13
  .ascii "@ir@m@perform"
.Llit_14:
  .quad 12
  .ascii "@ir@cps@self"
.Llit_15:
  .quad 14
  .ascii "@ir@cps@handle"
.Llit_16:
  .quad 15
  .ascii "@ir@cps@perform"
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
  mov rax, 4564
  mov [rip + rt_alloc_owner], rax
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
  mov rax, 4565
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1_1]
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Ir_x36_46_x36_Sym_x36_46_x36_IrRtMachineSym]
  call vuna_Base_x46_Class_x46_Enumerate_x46_allValues
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms:
  mov rax, 4566
  mov [rip + rt_alloc_owner], rax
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
  mov rax, 4567
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 16
  jne .L3
  lea rax, [rip + .Llit_0]
  jmp .L4
  .L3:
  cmp rbx, 15
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_1]
  jmp .L6
  .L5:
  cmp rbx, 14
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_2]
  jmp .L8
  .L7:
  cmp rbx, 13
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_3]
  jmp .L10
  .L9:
  cmp rbx, 12
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_4]
  jmp .L12
  .L11:
  cmp rbx, 11
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_5]
  jmp .L14
  .L13:
  cmp rbx, 10
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_6]
  jmp .L16
  .L15:
  cmp rbx, 9
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_7]
  jmp .L18
  .L17:
  cmp rbx, 8
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_8]
  jmp .L20
  .L19:
  cmp rbx, 7
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_9]
  jmp .L22
  .L21:
  cmp rbx, 6
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_10]
  jmp .L24
  .L23:
  cmp rbx, 5
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_11]
  jmp .L26
  .L25:
  cmp rbx, 4
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_12]
  jmp .L28
  .L27:
  cmp rbx, 3
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_13]
  jmp .L30
  .L29:
  cmp rbx, 2
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_14]
  jmp .L32
  .L31:
  cmp rbx, 1
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_15]
  jmp .L34
  .L33:
  test rbx, rbx
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_16]
  jmp .L36
  .L35:
  call rt_trap_impossible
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
  mov rax, 4568
  mov [rip + rt_alloc_owner], rax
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
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L38
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSymText
  .L38:
  cmp qword ptr [rbp-32], 0
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  .L40:
  call rt_trap_impossible
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42
vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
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
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl
vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl:
  mov rax, 4569
  mov [rip + rt_alloc_owner], rax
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
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9333
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9331
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText:
  mov rax, 4570
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L43:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-16]
  mov rdx, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_symTbl]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9344
.globl vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
.section .note.GNU-stack,"",@progbits
