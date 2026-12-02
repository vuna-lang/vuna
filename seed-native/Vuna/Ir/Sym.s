.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 10
  .ascii "@ir@m@done"
.Llit_1:
  .quad 9
  .ascii "@ir@m@run"
.Llit_2:
  .quad 12
  .ascii "@ir@m@runEff"
.Llit_3:
  .quad 11
  .ascii "@ir@m@apply"
.Llit_4:
  .quad 10
  .ascii "@ir@m@self"
.Llit_5:
  .quad 12
  .ascii "@ir@m@handle"
.Llit_6:
  .quad 13
  .ascii "@ir@m@perform"
.Llit_7:
  .quad 12
  .ascii "@ir@cps@self"
.Llit_8:
  .quad 14
  .ascii "@ir@cps@handle"
.Llit_9:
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractAllSyms]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms:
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
  mov rsi, [rbp-24]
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
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L3
  lea rax, [rip + .Llit_0]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-32], 8
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_1]
  jmp .L6
  .L5:
  cmp qword ptr [rbp-32], 7
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_2]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 6
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_3]
  jmp .L10
  .L9:
  cmp qword ptr [rbp-32], 5
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_4]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-32], 4
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_5]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-32], 3
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_6]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-32], 2
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_7]
  jmp .L18
  .L17:
  cmp qword ptr [rbp-32], 1
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_8]
  jmp .L20
  .L19:
  cmp qword ptr [rbp-32], 0
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_9]
  jmp .L22
  .L21:
  call rt_trap_impossible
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
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L23:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L24
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSymText
  .L24:
  cmp qword ptr [rbp-32], 0
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
  .L26:
  call rt_trap_impossible
  .L27:
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam28
vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam28:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl
vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam28_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-48]
  mov rcx, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText
vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L29:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rip + rt_caf_Vuna_x46_Ir_x46_Sym_x46_symTbl]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
.section .note.GNU-stack,"",@progbits
