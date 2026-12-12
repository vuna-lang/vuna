.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 32
  .ascii "Vuna.Ir.PassTable.optLevelToInt\000"
.Llit_1:
  .quad 10
  .ascii "vuna.pass."
.Llit_2:
  .quad 6
  .ascii "ir.cps"
.Llit_3:
  .quad 2
  .ascii "ir"
.Llit_4:
  .quad 5
  .ascii "lower"
.Llit_5:
  .quad 19
  .ascii "ir.machine.handlers"
.Llit_6:
  .quad 15
  .ascii "ir.machine.mark"
.Llit_7:
  .quad 4
  .ascii "mark"
.Llit_8:
  .quad 16
  .ascii "ir.machine.apply"
.Llit_9:
  .quad 16
  .ascii "ir.machine.steps"
.Llit_10:
  .quad 16
  .ascii "ir.tail.annotate"
.Llit_11:
  .quad 10
  .ascii "native.cps"
.Llit_12:
  .quad 6
  .ascii "native"
.Llit_13:
  .quad 18
  .ascii "native.ir-simplify"
.Llit_14:
  .quad 4
  .ascii "fold"
.Llit_15:
  .quad 24
  .ascii "native.ir-simplify.again"
.Llit_16:
  .quad 17
  .ascii "native.specialize"
.Llit_17:
  .quad 6
  .ascii "inline"
.Llit_18:
  .quad 10
  .ascii "native.lsr"
.Llit_19:
  .quad 13
  .ascii "native.inline"
.Llit_20:
  .quad 19
  .ascii "native.inline.again"
.Llit_21:
  .quad 13
  .ascii "native.devirt"
.Llit_22:
  .quad 16
  .ascii "native.let-float"
.Llit_23:
  .quad 10
  .ascii "native.cse"
.Llit_24:
  .quad 18
  .ascii "native.inline.tail"
.Llit_25:
  .quad 15
  .ascii "native.simplify"
.Llit_26:
  .quad 20
  .ascii "native.merge-tail-if"
.Llit_27:
  .quad 12
  .ascii "native.alias"
.Llit_28:
  .quad 20
  .ascii "native.fold-nat-sums"
.Llit_29:
  .quad 18
  .ascii "native.fold-affine"
.Llit_30:
  .quad 12
  .ascii "native.prune"
.Llit_31:
  .quad 5
  .ascii "prune"
.Llit_32:
  .quad 18
  .ascii "native.alias.again"
.Llit_33:
  .quad 17
  .ascii "native.float-lets"
.Llit_34:
  .quad 12
  .ascii "native.reach"
.Llit_35:
  .quad 13
  .ascii "native.params"
.Llit_36:
  .quad 15
  .ascii "native.validate"
.Llit_37:
  .quad 11
  .ascii "native.emit"
.Llit_38:
  .quad 11
  .ascii "native.init"
.Llit_39:
  .quad 33
  .ascii "Vuna.Ir.PassTable.checkPassAfter\000"
.Llit_40:
  .quad 5
  .ascii "pass "
.Llit_41:
  .quad 2
  .ascii ": "
.Llit_42:
  .quad 34
  .ascii "Vuna.Ir.PassTable.checkPassBefore\000"
.Llit_43:
  .quad 11
  .ascii " (before): "
.Llit_44:
  .quad 34
  .ascii "Vuna.Ir.PassTable.checkHeadBefore\000"
.Llit_45:
  .quad 32
  .ascii "Vuna.Ir.PassTable.checkAfterAll\000"
.Llit_46:
  .quad 31
  .ascii "Vuna.Ir.PassTable.selectStages\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_optLevelToInt
vuna_Vuna_x46_Ir_x46_PassTable_x46_optLevelToInt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L1
  mov rax, 3
  jmp .L2
  .L1:
  cmp rbx, 2
  jne .L3
  .L1x:
  mov rax, 2
  jmp .L4
  .L3:
  cmp rbx, 1
  jne .L5
  .L3x:
  mov rax, 1
  jmp .L6
  .L5:
  test rbx, rbx
  jne .L7
  .L5x:
  mov rax, 0
  jmp .L8
  .L7:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_optLevelOfInt
vuna_Vuna_x46_Ir_x46_PassTable_x46_optLevelOfInt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  mov rax, [rbp-16]
  cmp rax, 3
  ja .L15
  lea r11, [rip + .L14]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L14:
  .quad .L10
  .quad .L11
  .quad .L12
  .quad .L13
  .L10:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L16
  .L11:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L16
  .L12:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L16
  .L13:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L16
  .L15:
  lea rax, [rip + rt_zero_ctor]
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig
vuna_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-24], rdx
  mov rax, 16
  mov qword ptr [rbp-32], rax
  mov rax, 64
  mov qword ptr [rbp-40], rax
  mov rax, 600
  mov qword ptr [rbp-48], rax
  mov rax, 128
  mov qword ptr [rbp-56], rax
  mov rax, 32
  mov qword ptr [rbp-64], rax
  mov rax, 8
  mov qword ptr [rbp-72], rax
  mov rax, 64
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_passEventName
vuna_Vuna_x46_Ir_x46_PassTable_x46_passEventName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L17:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_passSpan
vuna_Vuna_x46_Ir_x46_PassTable_x46_passSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_PassTable_x46_passEventName
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsPure
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_irCps
vuna_Vuna_x46_Ir_x46_PassTable_x46_irCps:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineHandlers
vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineHandlers:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineMark
vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineMark:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineApply
vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineApply:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineSteps
vuna_Vuna_x46_Ir_x46_PassTable_x46_irMachineSteps:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_irTailAnnotate
vuna_Vuna_x46_Ir_x46_PassTable_x46_irTailAnnotate:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeCps
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeCps:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplify
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplify:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplifyAgain
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplifyAgain:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeSpecialize
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeSpecialize:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeLsr
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeLsr:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInline
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInline:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineAgain
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineAgain:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeDevirt
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeDevirt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeLetFloat
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeLetFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeCse
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeCse:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineTail
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineTail:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeSimplify
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeSimplify:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeMergeTailIf
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeMergeTailIf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeAlias
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeAlias:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldNatSums
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldNatSums:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldAffine
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldAffine:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativePrune
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativePrune:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeAliasAgain
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeAliasAgain:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeFloatLets
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeFloatLets:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeReach
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeReach:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeParams
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeParams:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeValidate
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeValidate:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeEmit
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeEmit:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInit
vuna_Vuna_x46_Ir_x46_PassTable_x46_nativeInit:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-64], rdx
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassAfter
vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassAfter:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+48]
  test rax, rax
  je .L20
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_validateScopedDefs
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L22
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rsi, [rdx]
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_41]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagText
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L23
  .L22:
  test rbx, rbx
  jne .L24
  .L22x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L25
  .L24:
  lea rdi, [rip + .Llit_39]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L25:
  .L23:
  jmp .L21
  .L20:
  mov rax, 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassBefore
vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassBefore:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+40]
  test rax, rax
  je .L27
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_validateScopedDefs
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L29
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rsi, [rdx]
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_43]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagText
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L30
  .L29:
  test rbx, rbx
  jne .L31
  .L29x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L32
  .L31:
  lea rdi, [rip + .Llit_42]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L32:
  .L30:
  jmp .L28
  .L27:
  mov rax, 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L28:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_checkHeadBefore
vuna_Vuna_x46_Ir_x46_PassTable_x46_checkHeadBefore:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L34
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassBefore
  .L34:
  test rbx, rbx
  jne .L36
  .L34x:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L37
  .L36:
  lea rdi, [rip + .Llit_44]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L37:
  .L35:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_checkAfterAll
vuna_Vuna_x46_Ir_x46_PassTable_x46_checkAfterAll:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L38:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L39
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassAfter
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L41
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L42
  .L41:
  cmp qword ptr [rbp-88], 0
  jne .L43
  .L41x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L38
  .L43:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L44:
  .L42:
  jmp .L40
  .L39:
  cmp qword ptr [rbp-32], 0
  jne .L45
  .L39x:
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L46
  .L45:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L46:
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_takeLast
vuna_Vuna_x46_Ir_x46_PassTable_x46_takeLast:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vuna_x46_Ir_x46_PassTable_x46_selectStages
vuna_Vuna_x46_Ir_x46_PassTable_x46_selectStages:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rax, [rbp-16]
  test rax, rax
  je .L49
  mov rax, [rbp-24]
  jmp .L50
  .L49:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L51
  lea rax, [rip + rt_zero_ctor]
  jmp .L52
  .L51:
  cmp rbx, 1
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, 1
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_PassTable_x46_takeLast
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L54
  .L53:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L54:
  .L52:
  .L50:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
