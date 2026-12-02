.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 32
  .ascii "internal invariant violated: <0>"
.Llit_1:
  .quad 70
  .ascii "<0> ran out of fuel (compiler invariant: the phase must make progress)"
.Llit_2:
  .quad 33
  .ascii "\347\274\226\350\257\221\345\231\250\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\350\242\253\347\240\264\345\235\217"
.Llit_3:
  .quad 63
  .ascii "\351\230\266\346\256\265\347\207\203\346\226\231\350\200\227\345\260\275\357\274\210\347\274\226\350\257\221\345\231\250\344\270\215\345\217\230\351\207\217\357\274\232\351\230\266\346\256\265\345\277\205\351\241\273\346\216\250\350\277\233\357\274\211"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icCodeText
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icCodeText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Ic_x36_46_x36_IcCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L3
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L3:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L4:
  jmp .L2
  .L1:
  call rt_trap_impossible
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icCode
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icCode:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Ic_x36_46_x36_IcCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L6
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L8
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  jmp .L9
  .L8:
  cmp qword ptr [rbp-64], 0
  jne .L10
  .L8x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L11
  .L10:
  call rt_trap_impossible
  .L11:
  .L9:
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L12
  mov rsi, [rbp-104]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L12:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L13:
  jmp .L7
  .L6:
  call rt_trap_impossible
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icTemplate
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icTemplate:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L14:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L15
  lea rax, [rip + .Llit_0]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-32], 0
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_1]
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icDesc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icDesc:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L20
  lea rax, [rip + .Llit_2]
  jmp .L21
  .L20:
  cmp qword ptr [rbp-32], 0
  jne .L22
  .L20x:
  lea rax, [rip + .Llit_3]
  jmp .L23
  .L22:
  call rt_trap_impossible
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_allIcCodes
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_allIcCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Ic_x36_46_x36_IcCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L24
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L25
  .L24:
  call rt_trap_impossible
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icAll
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_icAll:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Ic_x46_allIcCodes]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map_x36_s8
.section .note.GNU-stack,"",@progbits
