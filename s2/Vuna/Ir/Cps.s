.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 23
  .ascii "Base.Effect.Core.Scoped"
.Llit_1:
  .quad 32
  .ascii "Base.Effect.Core.Scoped.MkScoped"
.Llit_2:
  .quad 13
  .ascii "Core.runThunk"
.Llit_3:
  .quad 12
  .ascii "Core.runPure"
.Llit_4:
  .quad 11
  .ascii "Core.runEff"
.Llit_5:
  .quad 12
  .ascii "Core.runMain"
.Llit_6:
  .quad 28
  .ascii "Base.Effect.Core.runDetached"
.Llit_7:
  .quad 29
  .ascii "Base.Effect.Core.handleScoped"
.Llit_8:
  .quad 6
  .ascii "__cpsV"
.Llit_9:
  .quad 6
  .ascii "__cpsK"
.Llit_10:
  .quad 6
  .ascii "__cpsU"
.Llit_11:
  .quad 6
  .ascii "__cpsA"
.Llit_12:
  .quad 1
  .ascii "_"
.Llit_13:
  .quad 7
  .ascii "__cpsId"
.Llit_14:
  .quad 34
  .ascii "CPS: unexpected trampoline shape: "
.Llit_15:
  .quad 36
  .ascii "CPS: unexpected handleScoped shape: "
.Llit_16:
  .quad 4
  .ascii "wild"
.Llit_17:
  .quad 3
  .ascii "nat"
.Llit_18:
  .quad 3
  .ascii "arm"
.Llit_19:
  .quad 14
  .ascii "@vuna@handle@o"
.Llit_20:
  .quad 6
  .ascii "__mchV"
.Llit_21:
  .quad 6
  .ascii "__mchK"
.Llit_22:
  .quad 7
  .ascii "__mchTK"
.Llit_23:
  .quad 6
  .ascii "__mchR"
.Llit_24:
  .quad 14
  .ascii "@vuna@noresume"
.Llit_25:
  .quad 7
  .ascii "__mEffU"
.Llit_26:
  .quad 1
  .ascii "?"
.Llit_27:
  .quad 21
  .ascii "Base.Effect.Core.Rest"
.Llit_28:
  .quad 32
  .ascii "Base.Effect.Core.Rest.MkRestTail"
.Llit_29:
  .quad 32
  .ascii "Base.Effect.Core.Rest.MkRestCont"
.Llit_30:
  .quad 8
  .ascii "__mDoneV"
.Llit_31:
  .quad 42
  .ascii "machine CPS: unexpected trampoline shape: "
.Llit_32:
  .quad 27
  .ascii "Base.Effect.Core.handleCore"
.Llit_33:
  .quad 29
  .ascii "Base.Effect.Core.handleCoreAt"
.Llit_34:
  .quad 30
  .ascii "Base.Effect.Core.handleCoreLin"
.Llit_35:
  .quad 27
  .ascii "Base.Effect.Core.handleWith"
.Llit_36:
  .quad 29
  .ascii "Base.Effect.Core.handleWithAt"
.Llit_37:
  .quad 17
  .ascii "Core.handleCoreId"
.Llit_38:
  .quad 19
  .ascii "Core.handleCoreAtId"
.Llit_39:
  .quad 32
  .ascii "Base.Effect.Core.handleCoreLinId"
.Llit_40:
  .quad 29
  .ascii "Base.Effect.Core.handleWithId"
.Llit_41:
  .quad 31
  .ascii "Base.Effect.Core.handleWithAtId"
.Llit_42:
  .quad 35
  .ascii "Base.Effect.Core.handleScopedDirect"
.Llit_43:
  .quad 27
  .ascii "Base.Effect.Core.handleSelf"
.Llit_44:
  .quad 22
  .ascii "Base.Effect.Core.scope"
.Llit_45:
  .quad 28
  .ascii "Base.Effect.Core.pushCleanup"
.Llit_46:
  .quad 27
  .ascii "Base.Effect.Core.popCleanup"
.Llit_47:
  .quad 24
  .ascii "Base.Effect.Core.Control"
.Llit_48:
  .quad 9
  .ascii "__mCleanU"
.Llit_49:
  .quad 9
  .ascii "__mCleanK"
.Llit_50:
  .quad 14
  .ascii ".MkPushCleanup"
.Llit_51:
  .quad 24
  .ascii "Base.Effect.Core.Cleanup"
.Llit_52:
  .quad 34
  .ascii "Base.Effect.Core.Cleanup.MkCleanup"
.Llit_53:
  .quad 13
  .ascii ".MkPopCleanup"
.Llit_54:
  .quad 6
  .ascii "MkSelf"
.Llit_55:
  .quad 8
  .ascii "MkHandle"
.Llit_56:
  .quad 9
  .ascii "MkPerform"
.Llit_57:
  .quad 7
  .ascii "MkApply"
.Llit_58:
  .quad 6
  .ascii "MkDone"
.Llit_59:
  .quad 1
  .ascii "."
.Llit_60:
  .quad 27
  .ascii "Base.Effect.Core.machineRun"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irCpsPerformName
vuna_Vuna_x46_Ir_x46_Cps_x46_irCpsPerformName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irCpsHandleName
vuna_Vuna_x46_Ir_x46_Cps_x46_irCpsHandleName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irCpsSelfName
vuna_Vuna_x46_Ir_x46_Cps_x46_irCpsSelfName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMPerformName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMPerformName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMHandleName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMHandleName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMSelfName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMSelfName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMApplyName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMApplyName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMRunEffName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMRunEffName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMRunName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMRunName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irMDoneName
vuna_Vuna_x46_Ir_x46_Cps_x46_irMDoneName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-24], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irScopedTypeName
vuna_Vuna_x46_Ir_x46_Cps_x46_irScopedTypeName:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_irScopedMkCtor
vuna_Vuna_x46_Ir_x46_Cps_x46_irScopedMkCtor:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runThunkName
vuna_Vuna_x46_Ir_x46_Cps_x46_runThunkName:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runPureName
vuna_Vuna_x46_Ir_x46_Cps_x46_runPureName:
  lea rax, [rip + .Llit_3]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runEffName
vuna_Vuna_x46_Ir_x46_Cps_x46_runEffName:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runMainName
vuna_Vuna_x46_Ir_x46_Cps_x46_runMainName:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runDetachedName
vuna_Vuna_x46_Ir_x46_Cps_x46_runDetachedName:
  lea rax, [rip + .Llit_6]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_handleScopedName
vuna_Vuna_x46_Ir_x46_Cps_x46_handleScopedName:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelBase
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelBase:
  mov rax, 64
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfBody
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfBody:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_cpsFuelBase]
  mov qword ptr [rbp-24], rax
  mov rax, 8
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
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsSize
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsSize:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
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
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L4
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsSize
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L4:
  cmp qword ptr [rbp-64], 1
  jne .L6
  .L4x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call rt_add
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsSize
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L6:
  call rt_trap_impossible
  .L7:
  .L5:
  jmp .L3
  .L2:
  cmp qword ptr [rbp-32], 0
  jne .L8
  .L2x:
  mov rax, 0
  jmp .L9
  .L8:
  call rt_trap_impossible
  .L9:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfDefs
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L10:
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_cpsFuelBase]
  mov qword ptr [rbp-24], rax
  mov rax, 8
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsSize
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
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_binderEq
vuna_Vuna_x46_Ir_x46_Cps_x46_binderEq:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L11:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_memBinder
vuna_Vuna_x46_Ir_x46_Cps_x46_memBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L12:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L13
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_binderEq
  test rax, rax
  je .L15
  mov rax, 1
  jmp .L16
  .L15:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L12
  .L16:
  jmp .L14
  .L13:
  cmp qword ptr [rbp-40], 0
  jne .L17
  .L13x:
  mov rax, 0
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased
vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders_lam21
vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders_lam21:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L20:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders_lam21_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L22:
  mov rax, 0
  mov r11, 1
  mov r10, rdi
  mov r8, 1000000000000000
  imul r10, r8
  add r11, r10
  mov r10, rsi
  mov r8, 1000000
  imul r10, r8
  add r11, r10
  add r11, rdx
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L23:
  mov rdi, 9
  mov rsi, 0
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L24:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_mkIrBinder
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
vuna_Vuna_x46_Ir_x46_Cps_x46_freshV:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rdi, 1
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_freshK
vuna_Vuna_x46_Ir_x46_Cps_x46_freshK:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L26:
  mov rdi, 2
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_freshU
vuna_Vuna_x46_Ir_x46_Cps_x46_freshU:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rdi, 3
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_freshA
vuna_Vuna_x46_Ir_x46_Cps_x46_freshA:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L28:
  mov rdi, 4
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-40]
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L29:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L30
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L29
  .L30:
  cmp qword ptr [rbp-40], 0
  jne .L32
  .L30x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L33
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L34:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L35
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L36
  .L35:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkCtor
vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L37:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  call rt_str_eq
  test rax, rax
  je .L38
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  call rt_str_eq
  jmp .L39
  .L38:
  mov rax, 0
  .L39:
  test rax, rax
  je .L40
  .L39x:
  mov rax, 1
  jmp .L41
  .L40:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irScopedTypeName]
  call rt_str_eq
  test rax, rax
  je .L42
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irScopedMkCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L42:
  mov rax, 0
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkAlt
vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L44:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L45
  mov rax, 0
  jmp .L46
  .L45:
  cmp qword ptr [rbp-40], 1
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkCtor
  .L47:
  call rt_trap_impossible
  .L48:
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_thunkBindersOfAlt
vuna_Vuna_x46_Ir_x46_Cps_x46_thunkBindersOfAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L49:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkAlt
  test rax, rax
  je .L50
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  .L50:
  lea rax, [rip + rt_zero_ctor]
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  test rbx, rbx
  jg .L53
  .L52x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L54
  .L53:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L55
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  cmp qword ptr [rbp-40], 1
  jne .L57
  .L55x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L58
  .L57:
  call rt_trap_impossible
  .L58:
  .L56:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltDirect
vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltDirect:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  test rbx, rbx
  jg .L60
  .L59x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L61
  .L60:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L62
  lea rax, [rip + rt_zero_ctor]
  jmp .L63
  .L62:
  cmp qword ptr [rbp-40], 1
  jne .L64
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltDirect
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltDirect
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
  .L63:
  .L61:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltCps
vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltCps:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L66:
  test rbx, rbx
  jg .L67
  .L66x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L68
  .L67:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L69
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-56], 1
  jne .L71
  .L69x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAlt
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltCps
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
  .L68:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mapFieldsDirect
vuna_Vuna_x46_Ir_x46_Cps_x46_mapFieldsDirect:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L73:
  test rbx, rbx
  jg .L74
  .L73x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L75
  .L74:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L76
  lea rax, [rip + rt_zero_ctor]
  jmp .L77
  .L76:
  cmp qword ptr [rbp-40], 1
  jne .L78
  .L76x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapFieldsDirect
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L79
  .L78:
  call rt_trap_impossible
  .L79:
  .L77:
  .L75:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L80:
  test rbx, rbx
  jg .L81
  .L80x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L82
  .L81:
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 14
  jne .L83
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsApp
  .L83:
  cmp qword ptr [rbp-160], 17
  jne .L85
  .L83x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-320], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  mov rax, [rbp-256]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, [rbp-408]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltCps
  mov qword ptr [rbp-424], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-328]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-440], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-288]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-456], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-40], rax
  jmp .L80
  .L85:
  cmp qword ptr [rbp-160], 18
  jne .L87
  .L85x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+32]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-496], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
  mov qword ptr [rbp-504], rax
  mov qword ptr [rbp-512], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  mov rax, [rbp-504]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-592], rdx
  mov rax, [rbp-472]
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov rdx, [rbp-624]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAltMaybe
  mov qword ptr [rbp-640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-656]
  mov rdx, [rbp-664]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAltMaybe
  mov qword ptr [rbp-680], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-688]
  mov rsi, [rbp-696]
  mov rdx, [rbp-704]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAltMaybe
  mov qword ptr [rbp-720], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-592]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-736], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-536]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-752], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-40], rax
  jmp .L80
  .L87:
  cmp qword ptr [rbp-160], 16
  jne .L89
  .L87x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
  mov qword ptr [rbp-784], rax
  mov qword ptr [rbp-792], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-848], rdx
  mov rax, [rbp-784]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-880]
  mov rsi, [rbp-888]
  mov rdx, [rbp-896]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  mov qword ptr [rbp-912], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-920]
  mov rsi, [rbp-928]
  mov rdx, [rbp-936]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  mov qword ptr [rbp-952], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-872]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-968], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-816]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-984], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-40], rax
  jmp .L80
  .L89:
  cmp qword ptr [rbp-160], 12
  jne .L91
  .L89x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1008], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
  mov qword ptr [rbp-1016], rax
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  mov rax, [rbp-992]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1112], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1120]
  mov rsi, [rbp-1128]
  mov rdx, [rbp-1136]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  mov qword ptr [rbp-1152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1088]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1168], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1048]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1184], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-40], rax
  jmp .L80
  .L91:
  cmp qword ptr [rbp-160], 7
  jne .L93
  .L91x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1232]
  mov rsi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rcx, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  mov qword ptr [rbp-1264], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1272], 0
  jmp .L94
  .L93:
  cmp qword ptr [rbp-160], 0
  jne .L95
  .L93x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1296], rax
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1360]
  mov rsi, rax
  mov qword ptr [rbp-1368], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1376], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1384], 0
  jmp .L96
  .L95:
  cmp qword ptr [rbp-160], 1
  jne .L97
  .L95x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1472]
  mov rsi, rax
  mov qword ptr [rbp-1480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L98
  .L97:
  cmp qword ptr [rbp-160], 2
  jne .L99
  .L97x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1544], rax
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1608]
  mov rsi, rax
  mov qword ptr [rbp-1616], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  jmp .L100
  .L99:
  cmp qword ptr [rbp-160], 3
  jne .L101
  .L99x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1680], rax
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1736], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1744]
  mov rsi, rax
  mov qword ptr [rbp-1752], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1760], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1768], 0
  jmp .L102
  .L101:
  cmp qword ptr [rbp-160], 4
  jne .L103
  .L101x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1816], rax
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  mov qword ptr [rbp-1888], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  jmp .L104
  .L103:
  cmp qword ptr [rbp-160], 5
  jne .L105
  .L103x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1928], rax
  call rt_alloc16
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1984], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2000], rax
  mov rdi, [rbp-1992]
  mov rsi, rax
  mov qword ptr [rbp-2000], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2008], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2016], 0
  jmp .L106
  .L105:
  cmp qword ptr [rbp-160], 6
  jne .L107
  .L105x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2048], rax
  call rt_alloc16
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2120], rax
  mov rdi, [rbp-2112]
  mov rsi, rax
  mov qword ptr [rbp-2120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2136], 0
  jmp .L108
  .L107:
  cmp qword ptr [rbp-160], 8
  jne .L109
  .L107x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2160], rax
  call rt_alloc16
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2248], 0
  jmp .L110
  .L109:
  cmp qword ptr [rbp-160], 9
  jne .L111
  .L109x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2272], rax
  call rt_alloc16
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2344], rax
  mov rdi, [rbp-2336]
  mov rsi, rax
  mov qword ptr [rbp-2344], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2360], 0
  jmp .L112
  .L111:
  cmp qword ptr [rbp-160], 10
  jne .L113
  .L111x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  call rt_alloc16
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2456], rax
  mov rdi, [rbp-2448]
  mov rsi, rax
  mov qword ptr [rbp-2456], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2464], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  jmp .L114
  .L113:
  cmp qword ptr [rbp-160], 11
  jne .L115
  .L113x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2496], rax
  call rt_alloc16
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2552], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2560]
  mov rsi, rax
  mov qword ptr [rbp-2568], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2576], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2584], 0
  jmp .L116
  .L115:
  cmp qword ptr [rbp-160], 13
  jne .L117
  .L115x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2624], rax
  call rt_alloc16
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rdx, [rbp-2648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2672], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2680], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2688], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2696], rax
  mov rdi, [rbp-2688]
  mov rsi, rax
  mov qword ptr [rbp-2696], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2704], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2712], 0
  jmp .L118
  .L117:
  cmp qword ptr [rbp-160], 15
  jne .L119
  .L117x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rbp-2736], rax
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov rdx, [rbp-2760]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2784], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2808], rax
  mov rdi, [rbp-2800]
  mov rsi, rax
  mov qword ptr [rbp-2808], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2816], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2824], 0
  jmp .L120
  .L119:
  cmp qword ptr [rbp-160], 19
  jne .L121
  .L119x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc16
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2896], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2904], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2920], rax
  mov rdi, [rbp-2912]
  mov rsi, rax
  mov qword ptr [rbp-2920], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-2928], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdx, [rbp-2936]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2936], 0
  jmp .L122
  .L121:
  cmp qword ptr [rbp-160], 20
  jne .L123
  .L121x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov rax, [rdx+32]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-2992], rax
  call rt_alloc16
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rbp-3008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-3024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3048], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3064], rax
  mov rdi, [rbp-3056]
  mov rsi, rax
  mov qword ptr [rbp-3064], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-3072], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3080], 0
  jmp .L124
  .L123:
  call rt_trap_impossible
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
  .L96:
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  .L84:
  .L82:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAlt
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L125:
  mov rax, [rbp-16]
  test rax, rax
  jg .L126
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L127
  .L126:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_thunkBindersOfAlt
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L127:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAltMaybe
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAltMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L128:
  mov rax, [rbp-16]
  test rax, rax
  jg .L129
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L130
  .L129:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L131
  lea rax, [rip + rt_zero_ctor]
  jmp .L132
  .L131:
  cmp qword ptr [rbp-56], 1
  jne .L133
  .L131x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsAlt
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L134
  .L133:
  call rt_trap_impossible
  .L134:
  .L132:
  .L130:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L135:
  test rbx, rbx
  jg .L136
  .L135x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L137
  .L136:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L138
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L139
  .L138:
  cmp qword ptr [rbp-176], 1
  jne .L140
  .L138x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
  mov qword ptr [rbp-304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r8, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r9, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L140:
  call rt_trap_impossible
  .L141:
  .L139:
  .L137:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L142:
  test rbx, rbx
  jg .L143
  .L142x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  .L143:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsApp
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsApp:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4720], 0
  mov qword ptr [rbp-4536], 0
  mov qword ptr [rbp-4528], 0
  mov qword ptr [rbp-4520], 0
  mov qword ptr [rbp-4512], 0
  mov qword ptr [rbp-4504], 0
  mov qword ptr [rbp-4320], 0
  mov qword ptr [rbp-4136], 0
  mov qword ptr [rbp-4128], 0
  mov qword ptr [rbp-4120], 0
  mov qword ptr [rbp-4112], 0
  mov qword ptr [rbp-4104], 0
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rbp-3712], 0
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L145:
  test rbx, rbx
  jg .L146
  .L145x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L147
  .L146:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-152], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshV
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L148
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_memBinder
  test rax, rax
  je .L150
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall
  .L150:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r8, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov r9, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-376], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L148:
  cmp r12, 1
  jne .L152
  .L148x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov qword ptr [rbp-400], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runThunkName]
  call rt_str_eq
  test rax, rax
  je .L154
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall
  .L154:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-464], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rcx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov r8, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov r9, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-592], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L152:
  cmp r12, 5
  jne .L156
  .L152x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 0
  jne .L158
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rdx+8]
  mov r13, [rdx]
  cmp r13, 41
  jne .L160
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsSelfName]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall
  .L160:
  cmp r13, 40
  jne .L162
  .L160x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsHandleName]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall
  .L162:
  cmp r13, 39
  jne .L164
  .L162x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsPerformName]
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsThunkCall
  .L164:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-896]
  mov rsi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rcx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov r8, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov r9, rax
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L158:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-1008], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1072]
  mov rsi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rcx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov r8, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r9, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-1136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-984]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L159:
  jmp .L157
  .L156:
  cmp r12, 2
  jne .L166
  .L156x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-1216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1240], rax
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1280]
  mov rsi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rcx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov r8, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov r9, rax
  mov qword ptr [rbp-1336], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-1344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1192]
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L166:
  cmp r12, 3
  jne .L168
  .L166x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-1424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1448], rax
  call rt_alloc16
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1488]
  mov rsi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rcx, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov r8, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov r9, rax
  mov qword ptr [rbp-1544], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-1552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1568], rax
  mov rdi, [rbp-1400]
  mov rsi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L168:
  cmp r12, 4
  jne .L170
  .L168x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1656], rax
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1696]
  mov rsi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rcx, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov r8, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov r9, rax
  mov qword ptr [rbp-1752], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-1760], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1608]
  mov rsi, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L170:
  cmp r12, 6
  jne .L172
  .L170x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1848], rax
  call rt_alloc16
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1880], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1928], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1944], rax
  mov rdi, [rbp-1888]
  mov rsi, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rcx, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov r8, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov r9, rax
  mov qword ptr [rbp-1944], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-1952], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  mov rdi, [rbp-1800]
  mov rsi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L172:
  cmp r12, 7
  jne .L174
  .L172x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-2024], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2032], rax
  call rt_alloc32
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2048], rax
  call rt_alloc16
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2080], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2144], rax
  mov rdi, [rbp-2088]
  mov rsi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rcx, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov r8, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov r9, rax
  mov qword ptr [rbp-2144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-2152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2000]
  mov rsi, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L174:
  cmp r12, 8
  jne .L176
  .L174x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-2208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2216], rax
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2232], rax
  call rt_alloc16
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2280], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2312], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2272]
  mov rsi, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rcx, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov r8, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov r9, rax
  mov qword ptr [rbp-2328], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-2336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rbp-2352], rax
  mov rdi, [rbp-2184]
  mov rsi, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rdx, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L176:
  cmp r12, 9
  jne .L178
  .L176x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-2392], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2416], rax
  call rt_alloc16
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2464], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2496], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2512], rax
  mov rdi, [rbp-2456]
  mov rsi, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov rcx, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov r8, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov r9, rax
  mov qword ptr [rbp-2512], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-2520], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rdx, [rbp-2528]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2536], rax
  mov rdi, [rbp-2368]
  mov rsi, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L178:
  cmp r12, 10
  jne .L180
  .L178x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-2568], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-2576], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2584], rax
  call rt_alloc32
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2600], rax
  call rt_alloc16
  mov qword ptr [rbp-2608], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rdx, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2680], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2688], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2696], rax
  mov rdi, [rbp-2640]
  mov rsi, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rdx, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rcx, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov r8, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov r9, rax
  mov qword ptr [rbp-2696], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-2704], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2720], rax
  mov rdi, [rbp-2552]
  mov rsi, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L180:
  cmp r12, 11
  jne .L182
  .L180x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-2752], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-2760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2768], rax
  call rt_alloc32
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2784], rax
  call rt_alloc16
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2880], rax
  mov rdi, [rbp-2824]
  mov rsi, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rdx, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rcx, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov r8, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov r9, rax
  mov qword ptr [rbp-2880], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-2888], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2904], rax
  mov rdi, [rbp-2736]
  mov rsi, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rdx, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L182:
  cmp r12, 12
  jne .L184
  .L182x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-2960], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2968], rax
  call rt_alloc32
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-2984], rax
  call rt_alloc16
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-3000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-3016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3032], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-3048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3064], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3080], rax
  mov rdi, [rbp-3024]
  mov rsi, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rdx, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rcx, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov r8, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov r9, rax
  mov qword ptr [rbp-3080], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-3088], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rbp-3104], rax
  mov rdi, [rbp-2936]
  mov rsi, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L184:
  cmp r12, 13
  jne .L186
  .L184x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3144], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-3152], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-3160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3184], rax
  call rt_alloc16
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-3240], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-3248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3280], rax
  mov rdi, [rbp-3224]
  mov rsi, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov rcx, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov r8, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov r9, rax
  mov qword ptr [rbp-3280], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-3288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rbp-3304], rax
  mov rdi, [rbp-3136]
  mov rsi, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L186:
  cmp r12, 14
  jne .L188
  .L186x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3344], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-3352], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-3360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3368], rax
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov rdx, [rbp-3376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rbp-3384], rax
  call rt_alloc16
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-3416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-3440], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-3448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3456], 0
  mov qword ptr [rbp-3464], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3480], rax
  mov rdi, [rbp-3424]
  mov rsi, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov rdx, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov rcx, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov r8, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov r9, rax
  mov qword ptr [rbp-3480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-3488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3384]
  mov qword ptr [rbp-3384], 0
  mov rdx, [rbp-3496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov rdx, [rbp-3496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rdx, [rbp-3496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rbp-3504], rax
  mov rdi, [rbp-3336]
  mov rsi, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L188:
  cmp r12, 15
  jne .L190
  .L188x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3528], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-3536], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-3544], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3552], rax
  call rt_alloc32
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov rdx, [rbp-3560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  mov rdx, [rbp-3560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3568], rax
  call rt_alloc16
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3576], 0
  mov qword ptr [rbp-3584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rbp-3600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3616], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-3624], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-3632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov rdx, [rbp-3640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3640], 0
  mov qword ptr [rbp-3648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3656], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3664], rax
  mov rdi, [rbp-3608]
  mov rsi, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov rdx, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov rcx, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov r8, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov r9, rax
  mov qword ptr [rbp-3664], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-3672], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3688], rax
  mov rdi, [rbp-3520]
  mov rsi, [rbp-3528]
  mov qword ptr [rbp-3528], 0
  mov rdx, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L190:
  cmp r12, 16
  jne .L192
  .L190x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3728], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-3736], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-3744], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3752], rax
  call rt_alloc32
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3744]
  mov qword ptr [rbp-3744], 0
  mov rdx, [rbp-3760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3752]
  mov qword ptr [rbp-3752], 0
  mov rdx, [rbp-3760]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3760], 0
  mov qword ptr [rbp-3768], rax
  call rt_alloc16
  mov qword ptr [rbp-3776], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rbp-3784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov rdx, [rbp-3792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3792], 0
  mov qword ptr [rbp-3800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3816], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-3824], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-3832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov rdx, [rbp-3840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rbp-3848], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3856], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3864], rax
  mov rdi, [rbp-3808]
  mov rsi, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov rdx, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov rcx, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov r8, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov r9, rax
  mov qword ptr [rbp-3864], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-3872], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rbp-3888], rax
  mov rdi, [rbp-3720]
  mov rsi, [rbp-3728]
  mov qword ptr [rbp-3728], 0
  mov rdx, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L192:
  cmp r12, 17
  jne .L194
  .L192x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3928], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3936], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-3944], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-3952], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3960], rax
  call rt_alloc32
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3968], 0
  mov qword ptr [rbp-3976], rax
  call rt_alloc16
  mov qword ptr [rbp-3984], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-3992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov rdx, [rbp-4000]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4000], 0
  mov qword ptr [rbp-4008], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4024], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-4032], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4048], 0
  mov qword ptr [rbp-4056], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4064], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4072], rax
  mov rdi, [rbp-4016]
  mov rsi, [rbp-4024]
  mov qword ptr [rbp-4024], 0
  mov rdx, [rbp-4032]
  mov qword ptr [rbp-4032], 0
  mov rcx, [rbp-4056]
  mov qword ptr [rbp-4056], 0
  mov r8, [rbp-4064]
  mov qword ptr [rbp-4064], 0
  mov r9, rax
  mov qword ptr [rbp-4072], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-4080], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4088], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3976]
  mov qword ptr [rbp-3976], 0
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4008]
  mov qword ptr [rbp-4008], 0
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-4088], 0
  mov qword ptr [rbp-4096], rax
  mov rdi, [rbp-3928]
  mov rsi, [rbp-3936]
  mov qword ptr [rbp-3936], 0
  mov rdx, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L194:
  cmp r12, 18
  jne .L196
  .L194x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+40]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-4152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-4160], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-4168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4176], rax
  call rt_alloc32
  mov qword ptr [rbp-4184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4168]
  mov qword ptr [rbp-4168], 0
  mov rdx, [rbp-4184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov rdx, [rbp-4184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4184], 0
  mov qword ptr [rbp-4192], rax
  call rt_alloc16
  mov qword ptr [rbp-4200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-4200], 0
  mov qword ptr [rbp-4208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov rdx, [rbp-4216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rbp-4224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4240], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-4248], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-4256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  mov rdx, [rbp-4264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4264], 0
  mov qword ptr [rbp-4272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4288], rax
  mov rdi, [rbp-4232]
  mov rsi, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov rdx, [rbp-4248]
  mov qword ptr [rbp-4248], 0
  mov rcx, [rbp-4272]
  mov qword ptr [rbp-4272], 0
  mov r8, [rbp-4280]
  mov qword ptr [rbp-4280], 0
  mov r9, rax
  mov qword ptr [rbp-4288], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-4296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4304], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov rdx, [rbp-4304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4224]
  mov qword ptr [rbp-4224], 0
  mov rdx, [rbp-4304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4296]
  mov qword ptr [rbp-4296], 0
  mov rdx, [rbp-4304]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-4304], 0
  mov qword ptr [rbp-4312], rax
  mov rdi, [rbp-4144]
  mov rsi, [rbp-4152]
  mov qword ptr [rbp-4152], 0
  mov rdx, [rbp-4160]
  mov qword ptr [rbp-4160], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L196:
  cmp r12, 19
  jne .L198
  .L196x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-4336], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-4344], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-4352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4360], rax
  call rt_alloc32
  mov qword ptr [rbp-4368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4352]
  mov qword ptr [rbp-4352], 0
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4360]
  mov qword ptr [rbp-4360], 0
  mov rdx, [rbp-4368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4368], 0
  mov qword ptr [rbp-4376], rax
  call rt_alloc16
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-4384], 0
  mov qword ptr [rbp-4392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4392]
  mov qword ptr [rbp-4392], 0
  mov rdx, [rbp-4400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4400], 0
  mov qword ptr [rbp-4408], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4424], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-4432], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-4440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4440]
  mov qword ptr [rbp-4440], 0
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4448], 0
  mov qword ptr [rbp-4456], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4464], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4472], rax
  mov rdi, [rbp-4416]
  mov rsi, [rbp-4424]
  mov qword ptr [rbp-4424], 0
  mov rdx, [rbp-4432]
  mov qword ptr [rbp-4432], 0
  mov rcx, [rbp-4456]
  mov qword ptr [rbp-4456], 0
  mov r8, [rbp-4464]
  mov qword ptr [rbp-4464], 0
  mov r9, rax
  mov qword ptr [rbp-4472], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-4480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4488], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-4376]
  mov qword ptr [rbp-4376], 0
  mov rdx, [rbp-4488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4408]
  mov qword ptr [rbp-4408], 0
  mov rdx, [rbp-4488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4480]
  mov qword ptr [rbp-4480], 0
  mov rdx, [rbp-4488]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-4488], 0
  mov qword ptr [rbp-4496], rax
  mov rdi, [rbp-4328]
  mov rsi, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov rdx, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L198:
  cmp r12, 20
  jne .L200
  .L198x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+40]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-4552], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-4560], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-4568], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4576], rax
  call rt_alloc32
  mov qword ptr [rbp-4584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4568]
  mov qword ptr [rbp-4568], 0
  mov rdx, [rbp-4584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4576]
  mov qword ptr [rbp-4576], 0
  mov rdx, [rbp-4584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4584], 0
  mov qword ptr [rbp-4592], rax
  call rt_alloc16
  mov qword ptr [rbp-4600], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-4600], 0
  mov qword ptr [rbp-4608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4608]
  mov qword ptr [rbp-4608], 0
  mov rdx, [rbp-4616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4616], 0
  mov qword ptr [rbp-4624], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4640], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-4648], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-4656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4656]
  mov qword ptr [rbp-4656], 0
  mov rdx, [rbp-4664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4664], 0
  mov qword ptr [rbp-4672], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4680], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4688], rax
  mov rdi, [rbp-4632]
  mov rsi, [rbp-4640]
  mov qword ptr [rbp-4640], 0
  mov rdx, [rbp-4648]
  mov qword ptr [rbp-4648], 0
  mov rcx, [rbp-4672]
  mov qword ptr [rbp-4672], 0
  mov r8, [rbp-4680]
  mov qword ptr [rbp-4680], 0
  mov r9, rax
  mov qword ptr [rbp-4688], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsArgs
  mov qword ptr [rbp-4696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4704], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-4592]
  mov qword ptr [rbp-4592], 0
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4624]
  mov qword ptr [rbp-4624], 0
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4696]
  mov qword ptr [rbp-4696], 0
  mov rdx, [rbp-4704]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-4704], 0
  mov qword ptr [rbp-4712], rax
  mov rdi, [rbp-4544]
  mov rsi, [rbp-4552]
  mov qword ptr [rbp-4552], 0
  mov rdx, [rbp-4560]
  mov qword ptr [rbp-4560], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  .L200:
  call rt_trap_impossible
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  .L187:
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  .L173:
  .L171:
  .L169:
  .L167:
  .L157:
  .L153:
  .L149:
  .L147:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam217
vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam217:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshA
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam218
vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam218:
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
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L202:
  test rbx, rbx
  jg .L203
  .L202x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L204
  .L203:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 2
  jne .L205
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isThunkCtor
  test rax, rax
  je .L207
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L209
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 13
  jne .L211
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L213
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshK
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsExpr
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L214
  .L213:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-408], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-432], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  .L214:
  jmp .L212
  .L211:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-488], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  .L212:
  jmp .L210
  .L209:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-544], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  .L210:
  jmp .L208
  .L207:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-600], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  .L208:
  jmp .L206
  .L205:
  cmp r12, 20
  jne .L215
  .L205x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-648], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshU
  mov qword ptr [rbp-656], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_freshK
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam217]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-680], rax
  mov rdi, 0
  mov rsi, [rbp-640]
  call vuna_Base_x46_Data_x46_List_x46_range
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-696], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-704]
  mov rsi, rax
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-720], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam218_1]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-768], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-792], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-832], rax
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-976], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-992], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1016], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-640]
  test rax, rax
  jg .L219
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  jmp .L220
  .L219:
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-1040], rax
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L220:
  jmp .L216
  .L215:
  cmp r12, 3
  jne .L221
  .L215x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1128]
  mov rsi, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L222
  .L221:
  cmp r12, 4
  jne .L223
  .L221x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1216]
  mov rsi, rax
  mov qword ptr [rbp-1224], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1248]
  mov rsi, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapFieldsDirect
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L224
  .L223:
  cmp r12, 6
  jne .L225
  .L223x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1312]
  mov rsi, rax
  mov qword ptr [rbp-1320], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  jmp .L226
  .L225:
  cmp r12, 7
  jne .L227
  .L225x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1376], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-1384]
  mov rsi, rax
  mov qword ptr [rbp-1392], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1400], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  jmp .L228
  .L227:
  cmp r12, 12
  jne .L229
  .L227x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1448]
  mov rsi, rax
  mov qword ptr [rbp-1456], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1472]
  mov rsi, rax
  mov qword ptr [rbp-1480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L230
  .L229:
  cmp r12, 13
  jne .L231
  .L229x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1544]
  mov rsi, rax
  mov qword ptr [rbp-1552], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1560], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  jmp .L232
  .L231:
  cmp r12, 14
  jne .L233
  .L231x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1608]
  mov rsi, rax
  mov qword ptr [rbp-1616], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1624], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1632]
  mov rsi, rax
  mov qword ptr [rbp-1640], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1648], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1656], 0
  jmp .L234
  .L233:
  cmp r12, 15
  jne .L235
  .L233x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1664], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1672]
  mov rsi, rax
  mov qword ptr [rbp-1680], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1696], 0
  jmp .L236
  .L235:
  cmp r12, 16
  jne .L237
  .L235x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1712], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1720], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1728]
  mov rsi, rax
  mov qword ptr [rbp-1736], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1744], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1760], rax
  mov rdi, [rbp-1752]
  mov rsi, rax
  mov qword ptr [rbp-1760], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1768], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-1776]
  mov rsi, rax
  mov qword ptr [rbp-1784], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1800], 0
  jmp .L238
  .L237:
  cmp r12, 17
  jne .L239
  .L237x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1808], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1816], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1824], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1864], rax
  mov rdi, [rbp-1856]
  mov rsi, rax
  mov qword ptr [rbp-1864], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  mov qword ptr [rbp-1888], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapAltDirect
  mov qword ptr [rbp-1896], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  jmp .L240
  .L239:
  cmp r12, 18
  jne .L241
  .L239x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1912], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1928], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1936], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, [rbp-1952]
  mov rsi, rax
  mov qword ptr [rbp-1960], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1976], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1984]
  mov rsi, rax
  mov qword ptr [rbp-1992], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltMaybe
  mov qword ptr [rbp-2000], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-2016], rax
  mov rdi, [rbp-2008]
  mov rsi, rax
  mov qword ptr [rbp-2016], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltMaybe
  mov qword ptr [rbp-2024], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-2040], rax
  mov rdi, [rbp-2032]
  mov rsi, rax
  mov qword ptr [rbp-2040], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltMaybe
  mov qword ptr [rbp-2048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  jmp .L242
  .L241:
  cmp r12, 19
  jne .L243
  .L241x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2080], rax
  mov rdi, [rbp-2072]
  mov rsi, rax
  mov qword ptr [rbp-2080], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mapDirect
  mov qword ptr [rbp-2088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  jmp .L244
  .L243:
  test r12, r12
  jne .L245
  .L243x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L246
  .L245:
  cmp r12, 1
  jne .L247
  .L245x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L248
  .L247:
  cmp r12, 5
  jne .L249
  .L247x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L250
  .L249:
  cmp r12, 8
  jne .L251
  .L249x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L252
  .L251:
  cmp r12, 9
  jne .L253
  .L251x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L254
  .L253:
  cmp r12, 10
  jne .L255
  .L253x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L256
  .L255:
  cmp r12, 11
  jne .L257
  .L255x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L258
  .L257:
  call rt_trap_impossible
  .L258:
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L246:
  .L244:
  .L242:
  .L240:
  .L238:
  .L236:
  .L234:
  .L232:
  .L230:
  .L228:
  .L226:
  .L224:
  .L222:
  .L216:
  .L206:
  .L204:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltDirect
vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltDirect:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L259:
  mov rax, [rbp-16]
  test rax, rax
  jg .L260
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L261
  .L260:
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
  sub rax, 1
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
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L261:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltMaybe
vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L262:
  mov rax, [rbp-16]
  test rax, rax
  jg .L263
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L264
  .L263:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L265
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  cmp qword ptr [rbp-40], 1
  jne .L267
  .L265x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformAltDirect
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L268
  .L267:
  call rt_trap_impossible
  .L268:
  .L266:
  .L264:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_identityCont
vuna_Vuna_x46_Ir_x46_Cps_x46_identityCont:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rdi, 1
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_trampolineBody
vuna_Vuna_x46_Ir_x46_Cps_x46_trampolineBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L269:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 14
  jne .L270
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 14
  jne .L272
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L274
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runThunkName]
  call rt_str_eq
  test rax, rax
  je .L276
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_identityCont]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L277
  .L276:
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L277:
  jmp .L275
  .L274:
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call rt_str_concat
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L275:
  jmp .L273
  .L272:
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L273:
  jmp .L271
  .L270:
  cmp rbx, 7
  jne .L278
  .L270x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_trampolineBody
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L280
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  jmp .L281
  .L280:
  cmp qword ptr [rbp-384], 0
  jne .L282
  .L280x:
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-440], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L283
  .L282:
  call rt_trap_impossible
  .L283:
  .L281:
  jmp .L279
  .L278:
  cmp rbx, 13
  jne .L284
  .L278x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_trampolineBody
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L286
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L287
  .L286:
  cmp qword ptr [rbp-504], 0
  jne .L288
  .L286x:
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-560], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L287:
  jmp .L285
  .L284:
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, rax
  mov qword ptr [rbp-600], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L285:
  .L279:
  .L271:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlt
vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L290:
  mov rax, [rbp-16]
  test rax, rax
  jg .L291
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L292
  .L291:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfBody
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L293
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L294
  .L293:
  cmp qword ptr [rbp-96], 0
  jne .L295
  .L293x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L296
  .L295:
  call rt_trap_impossible
  .L296:
  .L294:
  .L292:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L297:
  test rbx, rbx
  jg .L298
  .L297x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L299
  .L298:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L300
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L301
  .L300:
  cmp qword ptr [rbp-64], 1
  jne .L302
  .L300x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L304
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L305
  .L304:
  cmp qword ptr [rbp-136], 0
  jne .L306
  .L304x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlts
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L308
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L309
  .L308:
  cmp qword ptr [rbp-208], 0
  jne .L310
  .L308x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L311
  .L310:
  call rt_trap_impossible
  .L311:
  .L309:
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L305:
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L301:
  .L299:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_selfBody
vuna_Vuna_x46_Ir_x46_Cps_x46_selfBody:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1648
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L312:
  test r12, r12
  jg .L313
  .L312x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L314
  .L313:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L315
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L316
  .L315:
  cmp rbx, 19
  jne .L317
  .L315x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L318
  .L317:
  cmp rbx, 18
  jne .L319
  .L317x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L320
  .L319:
  cmp rbx, 16
  jne .L321
  .L319x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call rt_str_concat
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L322
  .L321:
  cmp rbx, 15
  jne .L323
  .L321x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L324
  .L323:
  cmp rbx, 14
  jne .L325
  .L323x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 5
  jne .L327
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L329
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 41
  jne .L331
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsSelfName]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_identityCont]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L332
  .L331:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L332:
  jmp .L330
  .L329:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov qword ptr [rbp-576], 0
  call rt_str_concat
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L330:
  jmp .L328
  .L327:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L328:
  jmp .L326
  .L325:
  cmp rbx, 12
  jne .L333
  .L325x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call rt_str_concat
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L334
  .L333:
  cmp rbx, 11
  jne .L335
  .L333x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rsi, rax
  mov qword ptr [rbp-704], 0
  call rt_str_concat
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L336
  .L335:
  cmp rbx, 10
  jne .L337
  .L335x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call rt_str_concat
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  jmp .L338
  .L337:
  cmp rbx, 9
  jne .L339
  .L337x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov qword ptr [rbp-784], 0
  call rt_str_concat
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L340
  .L339:
  cmp rbx, 8
  jne .L341
  .L339x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, rax
  mov qword ptr [rbp-824], 0
  call rt_str_concat
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  jmp .L342
  .L341:
  cmp rbx, 6
  jne .L343
  .L341x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call rt_str_concat
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L344
  .L343:
  cmp rbx, 5
  jne .L345
  .L343x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call rt_str_concat
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  jmp .L346
  .L345:
  cmp rbx, 4
  jne .L347
  .L345x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rsi, rax
  mov qword ptr [rbp-976], 0
  call rt_str_concat
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  jmp .L348
  .L347:
  cmp rbx, 3
  jne .L349
  .L347x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, rax
  mov qword ptr [rbp-1040], 0
  call rt_str_concat
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L350
  .L349:
  cmp rbx, 2
  jne .L351
  .L349x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rsi, rax
  mov qword ptr [rbp-1104], 0
  call rt_str_concat
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  jmp .L352
  .L351:
  cmp rbx, 1
  jne .L353
  .L351x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call rt_str_concat
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L354
  .L353:
  test rbx, rbx
  jne .L355
  .L353x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rsi, rax
  mov qword ptr [rbp-1184], 0
  call rt_str_concat
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L356
  .L355:
  cmp rbx, 17
  jne .L357
  .L355x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1232], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1240]
  mov rsi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfAlts
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1272], rax
  cmp qword ptr [rbp-1272], 1
  jne .L359
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L360
  .L359:
  cmp qword ptr [rbp-1272], 0
  jne .L361
  .L359x:
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  jmp .L362
  .L361:
  call rt_trap_impossible
  .L362:
  .L360:
  jmp .L358
  .L357:
  cmp rbx, 7
  jne .L363
  .L357x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1376], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1384], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1392]
  mov rsi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, rax
  mov qword ptr [rbp-1408], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfBody
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1424], rax
  cmp qword ptr [rbp-1424], 1
  jne .L365
  mov rdx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  jmp .L366
  .L365:
  cmp qword ptr [rbp-1424], 0
  jne .L367
  .L365x:
  mov rdx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1504], 0
  jmp .L368
  .L367:
  call rt_trap_impossible
  .L368:
  .L366:
  jmp .L364
  .L363:
  cmp rbx, 13
  jne .L369
  .L363x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1520], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1528], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1536]
  mov rsi, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, rax
  mov qword ptr [rbp-1552], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfBody
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1568], rax
  cmp qword ptr [rbp-1568], 1
  jne .L371
  mov rdx, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1592], 0
  jmp .L372
  .L371:
  cmp qword ptr [rbp-1568], 0
  jne .L373
  .L371x:
  mov rdx, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1648], 0
  jmp .L374
  .L373:
  call rt_trap_impossible
  .L374:
  .L372:
  jmp .L370
  .L369:
  call rt_trap_impossible
  .L370:
  .L364:
  .L358:
  .L356:
  .L354:
  .L352:
  .L350:
  .L348:
  .L346:
  .L344:
  .L342:
  .L340:
  .L338:
  .L336:
  .L334:
  .L326:
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  .L314:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformDef
vuna_Vuna_x46_Ir_x46_Cps_x46_transformDef:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov r14, rdi
  mov qword ptr [rbp-24], rsi
  .L375:
  test r14, r14
  jg .L376
  .L375x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L377
  .L376:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L378
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov r13, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-48]
  mov r12, [rdx+48]
  mov rdx, [rbp-48]
  mov rbx, [rdx+56]
  mov rdx, [rbp-48]
  mov rax, [rdx+64]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runPureName]
  call rt_str_eq
  test rax, rax
  je .L380
  mov rax, 1
  jmp .L381x
  .L380:
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runEffName]
  call rt_str_eq
  .L381:
  test rax, rax
  je .L382
  .L381x:
  mov rax, 1
  jmp .L383x
  .L382:
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runMainName]
  call rt_str_eq
  .L383:
  test rax, rax
  je .L384
  .L383x:
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_trampolineBody
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L386
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L387
  .L386:
  cmp qword ptr [rbp-136], 0
  jne .L388
  .L386x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], r13
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], r12
  mov qword ptr [rbp-224], rbx
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, r13
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, r12
  mov rdx, [rbp-240]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-240]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L389
  .L388:
  call rt_trap_impossible
  .L389:
  .L387:
  jmp .L385
  .L384:
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_handleScopedName]
  call rt_str_eq
  test rax, rax
  je .L390
  mov rax, r14
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_selfBody
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L392
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L393
  .L392:
  cmp qword ptr [rbp-296], 0
  jne .L394
  .L392x:
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-336], rax
  mov qword ptr [rbp-344], r13
  mov rax, [rbp-80]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-376], r12
  mov qword ptr [rbp-384], rbx
  mov rax, [rbp-120]
  mov qword ptr [rbp-392], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, r13
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+40], rax
  mov rax, r12
  mov rdx, [rbp-400]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-400]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L395
  .L394:
  call rt_trap_impossible
  .L395:
  .L393:
  jmp .L391
  .L390:
  mov rax, [rbp-64]
  mov qword ptr [rbp-424], rax
  mov qword ptr [rbp-432], r13
  mov rax, [rbp-80]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-448], rax
  mov rax, r14
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-480], r12
  mov qword ptr [rbp-488], rbx
  mov rax, [rbp-120]
  mov qword ptr [rbp-496], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, r13
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+40], rax
  mov rax, r12
  mov rdx, [rbp-504]
  mov qword ptr [rdx+48], rax
  mov rax, rbx
  mov rdx, [rbp-504]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L391:
  .L385:
  jmp .L379
  .L378:
  call rt_trap_impossible
  .L379:
  .L377:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_transformDefs
vuna_Vuna_x46_Ir_x46_Cps_x46_transformDefs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L396:
  test rbx, rbx
  jg .L397
  .L396x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L398
  .L397:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L399
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L400
  .L399:
  cmp qword ptr [rbp-56], 1
  jne .L401
  .L399x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDef
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L403
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L404
  .L403:
  cmp qword ptr [rbp-120], 0
  jne .L405
  .L403x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_transformDefs
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L407
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L408
  .L407:
  cmp qword ptr [rbp-184], 0
  jne .L409
  .L407x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L410
  .L409:
  call rt_trap_impossible
  .L410:
  .L408:
  jmp .L406
  .L405:
  call rt_trap_impossible
  .L406:
  .L404:
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L400:
  .L398:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L411:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L412
  lea rax, [rip + .Llit_16]
  jmp .L413
  .L412:
  cmp rbx, 2
  jne .L414
  .L412x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L414:
  cmp rbx, 1
  jne .L416
  .L414x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L416:
  test rbx, rbx
  jne .L418
  .L416x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L419
  .L418:
  call rt_trap_impossible
  .L419:
  .L417:
  .L415:
  .L413:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mIsOp
vuna_Vuna_x46_Ir_x46_Cps_x46_mIsOp:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L420:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L421
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L421:
  mov rax, 0
  .L422:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mResumeGo
vuna_Vuna_x46_Ir_x46_Cps_x46_mResumeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L423:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L424
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mIsOp
  test rax, rax
  je .L426
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L428
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L429
  .L428:
  cmp qword ptr [rbp-64], 0
  jne .L430
  .L428x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L431
  .L430:
  call rt_trap_impossible
  .L431:
  .L429:
  jmp .L427
  .L426:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L423
  .L427:
  jmp .L425
  .L424:
  cmp qword ptr [rbp-32], 0
  jne .L432
  .L424x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L433
  .L432:
  call rt_trap_impossible
  .L433:
  .L425:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mResumption
vuna_Vuna_x46_Ir_x46_Cps_x46_mResumption:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L434:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mResumeGo
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mEraseHead
vuna_Vuna_x46_Ir_x46_Cps_x46_mEraseHead:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L435:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L436
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L435
  .L436:
  cmp qword ptr [rbp-32], 14
  jne .L438
  .L436x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 5
  jne .L440
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L442
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 20
  jne .L444
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  jmp .L435
  .L444:
  mov rax, [rbp-16]
  .L445:
  jmp .L443
  .L442:
  mov rax, [rbp-16]
  .L443:
  jmp .L441
  .L440:
  mov rax, [rbp-16]
  .L441:
  jmp .L439
  .L438:
  mov rax, [rbp-16]
  .L439:
  .L437:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mStripErase
vuna_Vuna_x46_Ir_x46_Cps_x46_mStripErase:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L446:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L447
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 5
  jne .L449
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L451
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 20
  jne .L453
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L446
  .L453:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L454:
  jmp .L452
  .L451:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L452:
  jmp .L450
  .L449:
  mov rax, [rbp-16]
  .L450:
  jmp .L448
  .L447:
  cmp qword ptr [rbp-32], 7
  jne .L455
  .L447x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L446
  .L455:
  mov rax, [rbp-16]
  .L456:
  .L448:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mIsResumeAppGo
vuna_Vuna_x46_Ir_x46_Cps_x46_mIsResumeAppGo:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L457:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L458
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mEraseHead
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L460
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L460:
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L462
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mEraseHead
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L464
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L464:
  mov rax, 0
  .L465:
  jmp .L463
  .L462:
  cmp qword ptr [rbp-168], 0
  jne .L466
  .L462x:
  mov rax, 0
  jmp .L467
  .L466:
  call rt_trap_impossible
  .L467:
  .L463:
  .L461:
  jmp .L459
  .L458:
  mov rax, 0
  .L459:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mIsResumeApp
vuna_Vuna_x46_Ir_x46_Cps_x46_mIsResumeApp:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L468:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStripErase
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mIsResumeAppGo
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mIsVarOf
vuna_Vuna_x46_Ir_x46_Cps_x46_mIsVarOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L469:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mEraseHead
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L470
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L470:
  mov rax, 0
  .L471:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mResumeSplit
vuna_Vuna_x46_Ir_x46_Cps_x46_mResumeSplit:
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L472:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStripErase
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 5
  jne .L473
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L475
  mov rdx, [rbp-88]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 20
  jne .L477
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L479
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mIsVarOf
  test rax, rax
  je .L481
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L483
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L484
  .L483:
  cmp qword ptr [rbp-168], 0
  jne .L485
  .L483x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L486
  .L485:
  call rt_trap_impossible
  .L486:
  .L484:
  jmp .L482
  .L481:
  lea rax, [rip + rt_zero_ctor]
  .L482:
  jmp .L480
  .L479:
  cmp qword ptr [rbp-136], 0
  jne .L487
  .L479x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L480:
  jmp .L478
  .L477:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mIsVarOf
  test rax, rax
  je .L489
  mov rax, [rbp-56]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L491
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-296]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L492
  .L491:
  cmp qword ptr [rbp-304], 0
  jne .L493
  .L491x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L494
  .L493:
  call rt_trap_impossible
  .L494:
  .L492:
  jmp .L490
  .L489:
  lea rax, [rip + rt_zero_ctor]
  .L490:
  .L478:
  jmp .L476
  .L475:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mIsVarOf
  test rax, rax
  je .L495
  mov rax, [rbp-56]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 1
  jne .L497
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L498
  .L497:
  cmp qword ptr [rbp-416], 0
  jne .L499
  .L497x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L500
  .L499:
  call rt_trap_impossible
  .L500:
  .L498:
  jmp .L496
  .L495:
  lea rax, [rip + rt_zero_ctor]
  .L496:
  .L476:
  jmp .L474
  .L473:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mIsVarOf
  test rax, rax
  je .L501
  mov rax, [rbp-56]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 1
  jne .L503
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-520]
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-560], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L504
  .L503:
  cmp qword ptr [rbp-528], 0
  jne .L505
  .L503x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L504:
  jmp .L502
  .L501:
  lea rax, [rip + rt_zero_ctor]
  .L502:
  .L474:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L507:
  mov rdi, 5
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshK
vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshK:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L508:
  mov rdi, 6
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshTailK
vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshTailK:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L509:
  mov rdi, 7
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshR
vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshR:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L510:
  mov rdi, 8
  mov rsi, [rbp-16]
  mov rdx, 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsSynthId
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
vuna_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L511:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L512
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 8
  jne .L514
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L514:
  mov rax, 0
  .L515:
  jmp .L513
  .L512:
  mov rax, 0
  .L513:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
vuna_gv_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isEffContLambda
vuna_Vuna_x46_Ir_x46_Cps_x46_isEffContLambda:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy_1]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isEffThunkBody
vuna_Vuna_x46_Ir_x46_Cps_x46_isEffThunkBody:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L516:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L517
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L519
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 13
  jne .L521
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L523
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  call rt_str_eq
  test rax, rax
  je .L525
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L525:
  mov rax, 0
  .L526:
  jmp .L524
  .L523:
  mov rax, 0
  .L524:
  jmp .L522
  .L521:
  mov rax, 0
  .L522:
  jmp .L520
  .L519:
  mov rax, 0
  .L520:
  jmp .L518
  .L517:
  mov rax, 0
  .L518:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mRunEffTerm
vuna_Vuna_x46_Ir_x46_Cps_x46_mRunEffTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L527:
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunEffName]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mNoResumption
vuna_Vuna_x46_Ir_x46_Cps_x46_mNoResumption:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rdi, 3
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isTailCont
vuna_Vuna_x46_Ir_x46_Cps_x46_isTailCont:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L528:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L529
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
  .L529:
  mov rax, 0
  .L530:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mEffContLambda
vuna_Vuna_x46_Ir_x46_Cps_x46_mEffContLambda:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L531:
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshK
  mov qword ptr [rbp-56], rax
  mov rdi, 4
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-80], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mRunEffTerm
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L532:
  test rbx, rbx
  jg .L533
  .L532x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L534
  .L533:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L535
  lea rax, [rip + rt_zero_ctor]
  jmp .L536
  .L535:
  cmp qword ptr [rbp-56], 1
  jne .L537
  .L535x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, rbx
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
  mov rcx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAlts
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L538
  .L537:
  call rt_trap_impossible
  .L538:
  .L536:
  .L534:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L539:
  mov rax, [rbp-16]
  test rax, rax
  jg .L540
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L541
  .L540:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L542
  lea rax, [rip + rt_zero_ctor]
  jmp .L543
  .L542:
  cmp qword ptr [rbp-56], 1
  jne .L544
  .L542x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L545
  .L544:
  call rt_trap_impossible
  .L545:
  .L543:
  .L541:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsArgs
vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L546:
  test rbx, rbx
  jg .L547
  .L546x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L548
  .L547:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L549
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L550
  .L549:
  cmp qword ptr [rbp-200], 1
  jne .L551
  .L549x:
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rcx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov r8, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov r9, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsArgs
  mov qword ptr [rbp-512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  .L551:
  call rt_trap_impossible
  .L552:
  .L550:
  .L548:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApply
vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApply:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L553:
  test rbx, rbx
  jg .L554
  .L553x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L556
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L557
  .L556:
  cmp qword ptr [rbp-56], 1
  jne .L558
  .L556x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L559
  .L558:
  call rt_trap_impossible
  .L559:
  .L557:
  jmp .L555
  .L554:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L560
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L562
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  .L562:
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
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
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-464], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rcx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov r8, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r9, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApplyArgs
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  .L560:
  cmp qword ptr [rbp-280], 0
  jne .L564
  .L560x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-584], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  jmp .L565
  .L564:
  call rt_trap_impossible
  .L565:
  .L561:
  .L555:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApplyArgs
vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApplyArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L566:
  test rbx, rbx
  jg .L567
  .L566x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L568
  .L567:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L569
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L570
  .L569:
  cmp qword ptr [rbp-208], 1
  jne .L571
  .L569x:
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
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
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rcx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov r8, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov r9, rax
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApplyArgs
  mov qword ptr [rbp-528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  .L571:
  call rt_trap_impossible
  .L572:
  .L570:
  .L568:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
vuna_Vuna_x46_Ir_x46_Cps_x46_mCps:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3248
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L573:
  test rbx, rbx
  jg .L574
  .L573x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L575
  .L574:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mIsResumeApp
  test rax, rax
  je .L576
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isTailCont
  test rax, rax
  je .L578
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L579
  .L578:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L579:
  jmp .L577
  .L576:
  mov rax, [rbp-40]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 12
  jne .L580
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-464], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  mov rax, [rbp-432]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-560]
  mov rsi, [rbp-568]
  mov rdx, [rbp-576]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-592], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-528]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-608], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-488]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-624], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-40], rax
  jmp .L573
  .L580:
  cmp qword ptr [rbp-424], 17
  jne .L582
  .L580x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-656], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-664], rax
  mov qword ptr [rbp-672], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  mov rax, [rbp-632]
  mov qword ptr [rbp-736], rax
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  mov rax, [rbp-664]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-792], rdx
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov rdx, [rbp-816]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAlts
  mov qword ptr [rbp-832], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-736]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-848], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-696]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-864], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-40], rax
  jmp .L573
  .L582:
  cmp qword ptr [rbp-424], 16
  jne .L584
  .L582x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-888], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-896], rax
  mov qword ptr [rbp-904], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-928], rdx
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-944], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-960], rdx
  mov rax, [rbp-896]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-984], rdx
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-992]
  mov rsi, [rbp-1000]
  mov rdx, [rbp-1008]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-1024], rax
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1032]
  mov rsi, [rbp-1040]
  mov rdx, [rbp-1048]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-1064], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-984]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1080], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-928]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1096], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-40], rax
  jmp .L573
  .L584:
  cmp qword ptr [rbp-424], 18
  jne .L586
  .L584x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1136], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-1144], rax
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1208], rdx
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1232], rdx
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1240], rax
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov rdx, [rbp-1264]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAltM
  mov qword ptr [rbp-1280], rax
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1288]
  mov rsi, [rbp-1296]
  mov rdx, [rbp-1304]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAltM
  mov qword ptr [rbp-1320], rax
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1328]
  mov rsi, [rbp-1336]
  mov rdx, [rbp-1344]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsAltM
  mov qword ptr [rbp-1360], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1232]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-1376], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1176]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1392], rdx
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-40], rax
  jmp .L573
  .L586:
  cmp qword ptr [rbp-424], 7
  jne .L588
  .L586x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1432], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1440]
  mov rsi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rcx, rax
  mov qword ptr [rbp-1464], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-1472], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L589
  .L588:
  cmp qword ptr [rbp-424], 6
  jne .L590
  .L588x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1504]
  mov rsi, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rcx, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov r8, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsArgs
  .L590:
  cmp qword ptr [rbp-424], 13
  jne .L592
  .L590x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1560], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1568], rax
  mov rdi, [rbp-1560]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
  test rax, rax
  je .L594
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1584], rax
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1648]
  mov rsi, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rcx, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov r8, rax
  mov qword ptr [rbp-1680], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mEffContLambda
  mov qword ptr [rbp-1688], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1696], 0
  jmp .L595
  .L594:
  call rt_alloc16
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1712], rax
  call rt_alloc16
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1776], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L595:
  jmp .L593
  .L592:
  cmp qword ptr [rbp-424], 14
  jne .L596
  .L592x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-1816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1816]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1848], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1872], rax
  mov rdi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1880], rax
  mov rdi, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rsi, rax
  mov qword ptr [rbp-1880], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1824]
  mov rsi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mCpsApply
  .L596:
  cmp qword ptr [rbp-424], 0
  jne .L598
  .L596x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1912], rax
  call rt_alloc16
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, [rbp-1936]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1976], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-1984]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1984], 0
  jmp .L599
  .L598:
  cmp qword ptr [rbp-424], 1
  jne .L600
  .L598x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-2008], rax
  call rt_alloc16
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2072], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2080]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2080], 0
  jmp .L601
  .L600:
  cmp qword ptr [rbp-424], 2
  jne .L602
  .L600x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2128], rax
  call rt_alloc16
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2200], 0
  jmp .L603
  .L602:
  cmp qword ptr [rbp-424], 3
  jne .L604
  .L602x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2248], rax
  call rt_alloc16
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2320], 0
  jmp .L605
  .L604:
  cmp qword ptr [rbp-424], 4
  jne .L606
  .L604x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2368], rax
  call rt_alloc16
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2432], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2440], 0
  jmp .L607
  .L606:
  cmp qword ptr [rbp-424], 5
  jne .L608
  .L606x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2464], rax
  call rt_alloc16
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2536], 0
  jmp .L609
  .L608:
  cmp qword ptr [rbp-424], 8
  jne .L610
  .L608x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rbp-2560], rax
  call rt_alloc16
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2584], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2584]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2632], 0
  jmp .L611
  .L610:
  cmp qword ptr [rbp-424], 9
  jne .L612
  .L610x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2656], rax
  call rt_alloc16
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2680]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rdx, [rbp-2680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rdx, [rbp-2696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2704], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2720], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rdx, [rbp-2728]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2728], 0
  jmp .L613
  .L612:
  cmp qword ptr [rbp-424], 10
  jne .L614
  .L612x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2752], rax
  call rt_alloc16
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rbp-2784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rdx, [rbp-2792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2816], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2824], 0
  jmp .L615
  .L614:
  cmp qword ptr [rbp-424], 11
  jne .L616
  .L614x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc16
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2896], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2912], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2920], 0
  jmp .L617
  .L616:
  cmp qword ptr [rbp-424], 15
  jne .L618
  .L616x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-2944], rax
  call rt_alloc16
  mov qword ptr [rbp-2952], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-2968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-2976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rdx, [rbp-2984]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3008], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3016], 0
  jmp .L619
  .L618:
  cmp qword ptr [rbp-424], 19
  jne .L620
  .L618x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3040], rax
  call rt_alloc16
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rbp-3056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3064]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rdx, [rbp-3064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rbp-3072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3112], 0
  jmp .L621
  .L620:
  cmp qword ptr [rbp-424], 20
  jne .L622
  .L620x:
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov rdx, [rbp-416]
  mov rax, [rdx+32]
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3168], rax
  call rt_alloc16
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3232], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  jmp .L623
  .L622:
  call rt_trap_impossible
  .L623:
  .L621:
  .L619:
  .L617:
  .L615:
  .L613:
  .L611:
  .L609:
  .L607:
  .L605:
  .L603:
  .L601:
  .L599:
  .L597:
  .L593:
  .L591:
  .L589:
  .L587:
  .L585:
  .L583:
  .L581:
  .L577:
  .L575:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy_lam631
vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy_lam631:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy
vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L624:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L625
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased
  test rax, rax
  je .L627
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L624
  .L627:
  test rbx, rbx
  jg .L629
  .L627x:
  mov rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L624
  .L629:
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy_lam631_1]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L632
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L633
  .L632:
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L633:
  .L630:
  .L628:
  jmp .L626
  .L625:
  cmp qword ptr [rbp-48], 0
  jne .L634
  .L625x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L635
  .L634:
  call rt_trap_impossible
  .L635:
  .L626:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_findRuntimeBinderIdx
vuna_Vuna_x46_Ir_x46_Cps_x46_findRuntimeBinderIdx:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L636:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L637
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased
  test rax, rax
  je .L639
  add r13, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L636
  .L639:
  cmp r12, rbx
  jne .L641
  .L639x:
  mov rax, r13
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L642
  .L641:
  add r13, 1
  add r12, 1
  shl r12, 1
  sar r12, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L636
  .L642:
  .L640:
  jmp .L638
  .L637:
  cmp qword ptr [rbp-56], 0
  jne .L643
  .L637x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L644
  .L643:
  call rt_trap_impossible
  .L644:
  .L638:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_nthBinder
vuna_Vuna_x46_Ir_x46_Cps_x46_nthBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L645:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L646
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L648
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L649
  .L648:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L645
  .L649:
  jmp .L647
  .L646:
  cmp qword ptr [rbp-40], 0
  jne .L650
  .L646x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L651
  .L650:
  call rt_trap_impossible
  .L651:
  .L647:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_takeBinders
vuna_Vuna_x46_Ir_x46_Cps_x46_takeBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L652:
  mov rax, [rbp-16]
  test rax, rax
  jg .L653
  lea rax, [rip + rt_zero_ctor]
  jmp .L654
  .L653:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L655
  lea rax, [rip + rt_zero_ctor]
  jmp .L656
  .L655:
  cmp qword ptr [rbp-40], 1
  jne .L657
  .L655x:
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
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_takeBinders
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L658
  .L657:
  call rt_trap_impossible
  .L658:
  .L656:
  .L654:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_dropBinders
vuna_Vuna_x46_Ir_x46_Cps_x46_dropBinders:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L659:
  test rbx, rbx
  jg .L660
  .L659x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L661
  .L660:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L662
  lea rax, [rip + rt_zero_ctor]
  jmp .L663
  .L662:
  cmp qword ptr [rbp-40], 1
  jne .L664
  .L662x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L659
  .L664:
  call rt_trap_impossible
  .L665:
  .L663:
  .L661:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder_lam667
vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder_lam667:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Cps_x46_binderErased
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder
vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L666:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_takeBinders
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_dropBinders
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder_lam667_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-104], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_nthBinder
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L668
  lea rax, [rip + rt_zero_ctor]
  jmp .L669
  .L668:
  cmp qword ptr [rbp-120], 1
  jne .L670
  .L668x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L671
  .L670:
  call rt_trap_impossible
  .L671:
  .L669:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L672:
  test rbx, rbx
  jg .L673
  .L672x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L674
  .L673:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mResumeSplit
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L675
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 2
  jne .L677
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetList
  mov qword ptr [rbp-176], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L678
  .L677:
  cmp r12, 3
  jne .L679
  .L677x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-280], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L680
  .L679:
  cmp r12, 4
  jne .L681
  .L679x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rcx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rcx, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetFields
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L682
  .L681:
  cmp r12, 6
  jne .L683
  .L681x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rcx, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetList
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L684
  .L683:
  cmp r12, 7
  jne .L685
  .L683x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rcx, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-576], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L686
  .L685:
  cmp r12, 12
  jne .L687
  .L685x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-624]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rcx, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-656], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rcx, rax
  mov qword ptr [rbp-688], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L688
  .L687:
  cmp r12, 13
  jne .L689
  .L687x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-744], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-752]
  mov rsi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rcx, rax
  mov qword ptr [rbp-776], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-784], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  jmp .L690
  .L689:
  cmp r12, 14
  jne .L691
  .L689x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-832]
  mov rsi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rcx, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-872]
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rcx, rax
  mov qword ptr [rbp-896], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-904], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  jmp .L692
  .L691:
  cmp r12, 15
  jne .L693
  .L691x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-928]
  mov rsi, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rcx, rax
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  jmp .L694
  .L693:
  cmp r12, 16
  jne .L695
  .L693x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rcx, rax
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-1032], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rcx, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1080]
  mov rsi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rcx, rax
  mov qword ptr [rbp-1104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-1112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  jmp .L696
  .L695:
  cmp r12, 17
  jne .L697
  .L695x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1176]
  mov rsi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rcx, rax
  mov qword ptr [rbp-1200], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-1208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1216]
  mov rsi, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rcx, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAlts
  mov qword ptr [rbp-1248], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L698
  .L697:
  cmp r12, 18
  jne .L699
  .L697x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rcx, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1352]
  mov rsi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rcx, rax
  mov qword ptr [rbp-1376], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAltM
  mov qword ptr [rbp-1384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1392]
  mov rsi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rcx, rax
  mov qword ptr [rbp-1416], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAltM
  mov qword ptr [rbp-1424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1432]
  mov rsi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rcx, rax
  mov qword ptr [rbp-1456], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAltM
  mov qword ptr [rbp-1464], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  jmp .L700
  .L699:
  cmp r12, 19
  jne .L701
  .L699x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1480], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1488]
  mov rsi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rcx, rax
  mov qword ptr [rbp-1512], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetList
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  jmp .L702
  .L701:
  cmp r12, 20
  jne .L703
  .L701x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1544], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1560], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1608]
  mov rsi, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rcx, rax
  mov qword ptr [rbp-1632], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-1640], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1600]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1648], 0
  jmp .L704
  .L703:
  test r12, r12
  jne .L705
  .L703x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L706
  .L705:
  cmp r12, 1
  jne .L707
  .L705x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L708
  .L707:
  cmp r12, 5
  jne .L709
  .L707x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L710
  .L709:
  cmp r12, 8
  jne .L711
  .L709x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L712
  .L711:
  cmp r12, 9
  jne .L713
  .L711x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L714
  .L713:
  cmp r12, 10
  jne .L715
  .L713x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L716
  .L715:
  cmp r12, 11
  jne .L717
  .L715x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L718
  .L717:
  call rt_trap_impossible
  .L718:
  .L716:
  .L714:
  .L712:
  .L710:
  .L708:
  .L706:
  .L704:
  .L702:
  .L700:
  .L698:
  .L696:
  .L694:
  .L692:
  .L690:
  .L688:
  .L686:
  .L684:
  .L682:
  .L680:
  .L678:
  jmp .L676
  .L675:
  cmp qword ptr [rbp-64], 1
  jne .L719
  .L675x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1728], rax
  mov rdx, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1752], rax
  cmp qword ptr [rbp-1752], 0
  jne .L721
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L722
  .L721:
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshV
  mov qword ptr [rbp-1760], rax
  mov qword ptr [rbp-1768], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1792], rax
  call rt_alloc16
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1824], rax
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1840], rax
  call rt_alloc16
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rsi, rax
  mov qword ptr [rbp-1928], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-1936], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  call rt_alloc16
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1984], rax
  call rt_alloc16
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-2008]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runDetachedName]
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc16
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2072], rax
  call rt_alloc16
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-2128], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-2136], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-2144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-2160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2168], rax
  call rt_alloc32
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2184], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rdx, [rbp-2208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L722:
  jmp .L720
  .L719:
  call rt_trap_impossible
  .L720:
  .L676:
  .L674:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDetList
vuna_Vuna_x46_Ir_x46_Cps_x46_mDetList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L723:
  test rbx, rbx
  jg .L724
  .L723x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L725
  .L724:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L726
  lea rax, [rip + rt_zero_ctor]
  jmp .L727
  .L726:
  cmp qword ptr [rbp-56], 1
  jne .L728
  .L726x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetList
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L729
  .L728:
  call rt_trap_impossible
  .L729:
  .L727:
  .L725:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDetFields
vuna_Vuna_x46_Ir_x46_Cps_x46_mDetFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L730:
  test rbx, rbx
  jg .L731
  .L730x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L732
  .L731:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L733
  lea rax, [rip + rt_zero_ctor]
  jmp .L734
  .L733:
  cmp qword ptr [rbp-56], 1
  jne .L735
  .L733x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetFields
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L736
  .L735:
  call rt_trap_impossible
  .L736:
  .L734:
  .L732:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L737:
  test rbx, rbx
  jg .L738
  .L737x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L739
  .L738:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L740
  lea rax, [rip + rt_zero_ctor]
  jmp .L741
  .L740:
  cmp qword ptr [rbp-56], 1
  jne .L742
  .L740x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, rbx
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
  mov rcx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAlts
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L743
  .L742:
  call rt_trap_impossible
  .L743:
  .L741:
  .L739:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mDetAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L744:
  mov rax, [rbp-16]
  test rax, rax
  jg .L745
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L746
  .L745:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L747
  lea rax, [rip + rt_zero_ctor]
  jmp .L748
  .L747:
  cmp qword ptr [rbp-56], 1
  jne .L749
  .L747x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L750
  .L749:
  call rt_trap_impossible
  .L750:
  .L748:
  .L746:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mSym
vuna_Vuna_x46_Ir_x46_Cps_x46_mSym:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L751:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L752
  mov rdx, [rbp-24]
  mov rdx, [rdx+8]
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L754
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMSelfName]
  jmp .L755
  .L754:
  cmp rbx, 1
  jne .L756
  .L754x:
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMHandleName]
  jmp .L757
  .L756:
  test rbx, rbx
  jne .L758
  .L756x:
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMPerformName]
  jmp .L759
  .L758:
  mov rax, [rbp-16]
  .L759:
  .L757:
  .L755:
  jmp .L753
  .L752:
  mov rax, [rbp-16]
  .L753:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1408
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L760:
  test rbx, rbx
  jg .L761
  .L760x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L762
  .L761:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 5
  jne .L763
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSym
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L764
  .L763:
  cmp r12, 6
  jne .L765
  .L763x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSym
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListS
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L766
  .L765:
  cmp r12, 2
  jne .L767
  .L765x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListS
  mov qword ptr [rbp-200], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L768
  .L767:
  cmp r12, 3
  jne .L769
  .L767x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L770
  .L769:
  cmp r12, 4
  jne .L771
  .L769x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsS
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L772
  .L771:
  cmp r12, 7
  jne .L773
  .L771x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  jmp .L774
  .L773:
  cmp r12, 12
  jne .L775
  .L773x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-552], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-600], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L776
  .L775:
  cmp r12, 13
  jne .L777
  .L775x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-648], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-672], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L778
  .L777:
  cmp r12, 14
  jne .L779
  .L777x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-704], rax
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-720], rax
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov rsi, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov rsi, rax
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-816], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L780
  .L779:
  cmp r12, 16
  jne .L781
  .L779x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-920], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  jmp .L782
  .L781:
  cmp r12, 17
  jne .L783
  .L781x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1008]
  mov rsi, rax
  mov qword ptr [rbp-1016], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-1024], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov rsi, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltsM
  mov qword ptr [rbp-1048], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L784
  .L783:
  cmp r12, 18
  jne .L785
  .L783x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1096], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1104]
  mov rsi, rax
  mov qword ptr [rbp-1112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltMM
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1160]
  mov rsi, rax
  mov qword ptr [rbp-1168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltMM
  mov qword ptr [rbp-1176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1184]
  mov rsi, rax
  mov qword ptr [rbp-1192], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltMM
  mov qword ptr [rbp-1200], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  jmp .L786
  .L785:
  cmp r12, 19
  jne .L787
  .L785x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1224]
  mov rsi, rax
  mov qword ptr [rbp-1232], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListS
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  jmp .L788
  .L787:
  cmp r12, 20
  jne .L789
  .L787x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1328]
  mov rsi, rax
  mov qword ptr [rbp-1336], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-1344], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], 0
  jmp .L790
  .L789:
  test r12, r12
  jne .L791
  .L789x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L792
  .L791:
  cmp r12, 1
  jne .L793
  .L791x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L794
  .L793:
  cmp r12, 8
  jne .L795
  .L793x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L796
  .L795:
  cmp r12, 9
  jne .L797
  .L795x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L798
  .L797:
  cmp r12, 10
  jne .L799
  .L797x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L800
  .L799:
  cmp r12, 11
  jne .L801
  .L799x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L802
  .L801:
  cmp r12, 15
  jne .L803
  .L801x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L804
  .L803:
  call rt_trap_impossible
  .L804:
  .L802:
  .L800:
  .L798:
  .L796:
  .L794:
  .L792:
  .L790:
  .L788:
  .L786:
  .L784:
  .L782:
  .L780:
  .L778:
  .L776:
  .L774:
  .L772:
  .L770:
  .L768:
  .L766:
  .L764:
  .L762:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mListS
vuna_Vuna_x46_Ir_x46_Cps_x46_mListS:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L805:
  test rbx, rbx
  jg .L806
  .L805x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L807
  .L806:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L808
  lea rax, [rip + rt_zero_ctor]
  jmp .L809
  .L808:
  cmp qword ptr [rbp-40], 1
  jne .L810
  .L808x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListS
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L811
  .L810:
  call rt_trap_impossible
  .L811:
  .L809:
  .L807:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsS
vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsS:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L812:
  test rbx, rbx
  jg .L813
  .L812x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L814
  .L813:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L815
  lea rax, [rip + rt_zero_ctor]
  jmp .L816
  .L815:
  cmp qword ptr [rbp-40], 1
  jne .L817
  .L815x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsS
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L818
  .L817:
  call rt_trap_impossible
  .L818:
  .L816:
  .L814:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltsM
vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltsM:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L819:
  test rbx, rbx
  jg .L820
  .L819x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L821
  .L820:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L822
  lea rax, [rip + rt_zero_ctor]
  jmp .L823
  .L822:
  cmp qword ptr [rbp-40], 1
  jne .L824
  .L822x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltsM
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L825
  .L824:
  call rt_trap_impossible
  .L825:
  .L823:
  .L821:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltMM
vuna_Vuna_x46_Ir_x46_Cps_x46_mSymsAltMM:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L826:
  mov rax, [rbp-16]
  test rax, rax
  jg .L827
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L828
  .L827:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L829
  lea rax, [rip + rt_zero_ctor]
  jmp .L830
  .L829:
  cmp qword ptr [rbp-40], 1
  jne .L831
  .L829x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L832
  .L831:
  call rt_trap_impossible
  .L832:
  .L830:
  .L828:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDoneCont
vuna_Vuna_x46_Ir_x46_Cps_x46_mDoneCont:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov rdi, 5
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMDoneName]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-160]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-224], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-64]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mTrampolineBody
vuna_Vuna_x46_Ir_x46_Cps_x46_mTrampolineBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L833:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 14
  jne .L834
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 14
  jne .L836
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 14
  jne .L838
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L840
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runThunkName]
  call rt_str_eq
  test rax, rax
  je .L842
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunName]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_mDoneCont]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_applyAll
  mov qword ptr [rbp-368], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L843
  .L842:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov qword ptr [rbp-408], 0
  call rt_str_concat
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L843:
  jmp .L841
  .L840:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call rt_str_concat
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L841:
  jmp .L839
  .L838:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L839:
  jmp .L837
  .L836:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L837:
  jmp .L835
  .L834:
  cmp rbx, 7
  jne .L844
  .L834x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mTrampolineBody
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 1
  jne .L846
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L847
  .L846:
  cmp qword ptr [rbp-560], 0
  jne .L848
  .L846x:
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-616], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L849
  .L848:
  call rt_trap_impossible
  .L849:
  .L847:
  jmp .L845
  .L844:
  cmp rbx, 13
  jne .L850
  .L844x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mTrampolineBody
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 1
  jne .L852
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L853
  .L852:
  cmp qword ptr [rbp-680], 0
  jne .L854
  .L852x:
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  jmp .L855
  .L854:
  call rt_trap_impossible
  .L855:
  .L853:
  jmp .L851
  .L850:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, rax
  mov qword ptr [rbp-776], 0
  call rt_str_concat
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L851:
  .L845:
  .L835:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mBodyOf
vuna_Vuna_x46_Ir_x46_Cps_x46_mBodyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L856:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L857
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L858
  .L857:
  cmp qword ptr [rbp-32], 0
  jne .L859
  .L857x:
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L860
  .L859:
  call rt_trap_impossible
  .L860:
  .L858:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_defArities
vuna_Vuna_x46_Ir_x46_Cps_x46_defArities:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L861:
  mov rax, [rbp-16]
  test rax, rax
  jg .L862
  lea rax, [rip + rt_zero_ctor]
  jmp .L863
  .L862:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L864
  lea rax, [rip + rt_zero_ctor]
  jmp .L865
  .L864:
  cmp qword ptr [rbp-40], 1
  jne .L866
  .L864x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_defArities
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L867
  .L866:
  call rt_trap_impossible
  .L867:
  .L865:
  .L863:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_defSigs
vuna_Vuna_x46_Ir_x46_Cps_x46_defSigs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L868:
  mov rax, [rbp-16]
  test rax, rax
  jg .L869
  lea rax, [rip + rt_zero_ctor]
  jmp .L870
  .L869:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L871
  lea rax, [rip + rt_zero_ctor]
  jmp .L872
  .L871:
  cmp qword ptr [rbp-40], 1
  jne .L873
  .L871x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_defSigs
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L874
  .L873:
  call rt_trap_impossible
  .L874:
  .L872:
  .L870:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_handlerTables
vuna_Vuna_x46_Ir_x46_Cps_x46_handlerTables:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L875:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_defArities
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_defSigs
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_arityOf
vuna_Vuna_x46_Ir_x46_Cps_x46_arityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L876:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L877
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L879
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L879:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L876
  .L877:
  cmp qword ptr [rbp-40], 0
  jne .L881
  .L877x:
  mov rax, 0
  jmp .L882
  .L881:
  call rt_trap_impossible
  .L882:
  .L878:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_sigOf
vuna_Vuna_x46_Ir_x46_Cps_x46_sigOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L883:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L884
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L886
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L886:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L883
  .L884:
  cmp qword ptr [rbp-40], 0
  jne .L888
  .L884x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L889
  .L888:
  call rt_trap_impossible
  .L889:
  .L885:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
vuna_Vuna_x46_Ir_x46_Cps_x46_funArity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L890:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L891
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L891:
  mov rax, 0
  .L892:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_funResult
vuna_Vuna_x46_Ir_x46_Cps_x46_funResult:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L893:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L894
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  jmp .L893
  .L894:
  mov rax, [rbp-16]
  .L895:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isFunTy
vuna_Vuna_x46_Ir_x46_Cps_x46_isFunTy:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L896:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L897
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L898
  .L897:
  mov rax, 0
  .L898:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTy
vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTy:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L899:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 9
  jne .L900
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 9
  jne .L902
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTy
  test rax, rax
  je .L904
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L899
  .L904:
  mov rax, 0
  .L905:
  jmp .L903
  .L902:
  mov rax, 0
  .L903:
  jmp .L901
  .L900:
  cmp qword ptr [rbp-40], 8
  jne .L906
  .L900x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 8
  jne .L908
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call rt_str_eq
  test rax, rax
  je .L910
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTyList
  .L910:
  mov rax, 0
  .L911:
  jmp .L909
  .L908:
  mov rax, 0
  .L909:
  jmp .L907
  .L906:
  cmp qword ptr [rbp-40], 7
  jne .L912
  .L906x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 7
  jne .L914
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-24], rax
  jmp .L899
  .L914:
  mov rax, 0
  .L915:
  jmp .L913
  .L912:
  cmp qword ptr [rbp-40], 6
  jne .L916
  .L912x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 6
  jne .L918
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-24], rax
  jmp .L899
  .L918:
  mov rax, 0
  .L919:
  jmp .L917
  .L916:
  cmp qword ptr [rbp-40], 0
  jne .L920
  .L916x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L922
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  xor rax, rax
  mov r11, [rbp-208]
  mov r10, [rbp-232]
  cmp r11, r10
  sete al
  jmp .L923
  .L922:
  mov rax, 0
  .L923:
  jmp .L921
  .L920:
  cmp qword ptr [rbp-40], 5
  jne .L924
  .L920x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 5
  jne .L926
  mov rax, 1
  jmp .L927
  .L926:
  mov rax, 0
  .L927:
  jmp .L925
  .L924:
  cmp qword ptr [rbp-40], 4
  jne .L928
  .L924x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 4
  jne .L930
  mov rax, 1
  jmp .L931
  .L930:
  mov rax, 0
  .L931:
  jmp .L929
  .L928:
  cmp qword ptr [rbp-40], 3
  jne .L932
  .L928x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 3
  jne .L934
  mov rax, 1
  jmp .L935
  .L934:
  mov rax, 0
  .L935:
  jmp .L933
  .L932:
  cmp qword ptr [rbp-40], 2
  jne .L936
  .L932x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 2
  jne .L938
  mov rax, 1
  jmp .L939
  .L938:
  mov rax, 0
  .L939:
  jmp .L937
  .L936:
  cmp qword ptr [rbp-40], 1
  jne .L940
  .L936x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L942
  mov rax, 1
  jmp .L943
  .L942:
  mov rax, 0
  .L943:
  jmp .L941
  .L940:
  call rt_trap_impossible
  .L941:
  .L937:
  .L933:
  .L929:
  .L925:
  .L921:
  .L917:
  .L913:
  .L907:
  .L901:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTyList
vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTyList:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L944:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L945
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L947
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTy
  test rax, rax
  je .L949
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L944
  .L949:
  mov rax, 0
  .L950:
  jmp .L948
  .L947:
  mov rax, 0
  .L948:
  jmp .L946
  .L945:
  cmp qword ptr [rbp-40], 0
  jne .L951
  .L945x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L953
  mov rax, 1
  jmp .L954
  .L953:
  mov rax, 0
  .L954:
  jmp .L952
  .L951:
  call rt_trap_impossible
  .L952:
  .L946:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_contIndexGo
vuna_Vuna_x46_Ir_x46_Cps_x46_contIndexGo:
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
  .L955:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 9
  jne .L956
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isFunTy
  test rax, rax
  je .L958
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funResult
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTy
  jmp .L959
  .L958:
  mov rax, 0
  .L959:
  test rax, rax
  je .L960
  .L959x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L961
  .L960:
  add rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L955
  .L961:
  jmp .L957
  .L956:
  lea rax, [rip + rt_zero_ctor]
  .L957:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_contIndexInSig
vuna_Vuna_x46_Ir_x46_Cps_x46_contIndexInSig:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L962:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funResult
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_contIndexGo
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_clauseTySearch
vuna_Vuna_x46_Ir_x46_Cps_x46_clauseTySearch:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L963:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 9
  jne .L964
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isFunTy
  test rax, rax
  je .L966
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funResult
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sameIrTy
  jmp .L967
  .L966:
  mov rax, 0
  .L967:
  test rax, rax
  je .L968
  .L967x:
  mov rax, 1
  jmp .L969
  .L968:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L963
  .L969:
  jmp .L965
  .L964:
  mov rax, 0
  .L965:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseTy
vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L970:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funResult
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_clauseTySearch
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_hasClauseParam
vuna_Vuna_x46_Ir_x46_Cps_x46_hasClauseParam:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L971:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L972
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseTy
  test rax, rax
  je .L974
  mov rax, 1
  jmp .L975
  .L974:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L971
  .L975:
  jmp .L973
  .L972:
  mov rax, 0
  .L973:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isHandlerCombinatorTy
vuna_Vuna_x46_Ir_x46_Cps_x46_isHandlerCombinatorTy:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L976:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
  mov qword ptr [rbp-24], rax
  mov rax, 2
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L977
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funResult
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
  jmp .L978
  .L977:
  mov rax, 0
  .L978:
  test rax, rax
  je .L979
  .L978x:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_hasClauseParam
  .L979:
  mov rax, 0
  .L980:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isCoreHandleCombinator
vuna_Vuna_x46_Ir_x46_Cps_x46_isCoreHandleCombinator:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L981:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L982
  mov rax, 1
  jmp .L983x
  .L982:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L983:
  test rax, rax
  je .L984
  .L983x:
  mov rax, 1
  jmp .L985x
  .L984:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L985:
  test rax, rax
  je .L986
  .L985x:
  mov rax, 1
  jmp .L987x
  .L986:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L987:
  test rax, rax
  je .L988
  .L987x:
  mov rax, 1
  jmp .L989x
  .L988:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L989:
  test rax, rax
  je .L990
  .L989x:
  mov rax, 1
  jmp .L991x
  .L990:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L991:
  test rax, rax
  je .L992
  .L991x:
  mov rax, 1
  jmp .L993x
  .L992:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L993:
  test rax, rax
  je .L994
  .L993x:
  mov rax, 1
  jmp .L995x
  .L994:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L995:
  test rax, rax
  je .L996
  .L995x:
  mov rax, 1
  jmp .L997x
  .L996:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L997:
  test rax, rax
  je .L998
  .L997x:
  mov rax, 1
  jmp .L999
  .L998:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L999:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isHandleCombinator
vuna_Vuna_x46_Ir_x46_Cps_x46_isHandleCombinator:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1000:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sigOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1001
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L1003
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isCoreHandleCombinator
  .L1003:
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isHandlerCombinatorTy
  test rax, rax
  je .L1005
  mov rax, 1
  jmp .L1006
  .L1005:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isCoreHandleCombinator
  .L1006:
  .L1004:
  jmp .L1002
  .L1001:
  cmp qword ptr [rbp-64], 0
  jne .L1007
  .L1001x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isCoreHandleCombinator
  .L1007:
  call rt_trap_impossible
  .L1008:
  .L1002:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_clauseArityOf
vuna_Vuna_x46_Ir_x46_Cps_x46_clauseArityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1009:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sigOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1010
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L1012
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
  .L1012:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_arityOf
  .L1010:
  cmp qword ptr [rbp-64], 0
  jne .L1014
  .L1010x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_arityOf
  .L1014:
  call rt_trap_impossible
  .L1015:
  .L1011:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseGlobal
vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1016:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_sigOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1017
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_funArity
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L1019
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseTy
  .L1019:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_arityOf
  mov qword ptr [rbp-120], rax
  mov rax, 2
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
  .L1017:
  cmp qword ptr [rbp-64], 0
  jne .L1021
  .L1017x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_arityOf
  mov qword ptr [rbp-160], rax
  mov rax, 2
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
  .L1021:
  call rt_trap_impossible
  .L1022:
  .L1018:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf
vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L1023:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1024
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L1024:
  cmp qword ptr [rbp-32], 0
  jne .L1026
  .L1024x:
  mov rax, 0
  jmp .L1027
  .L1026:
  call rt_trap_impossible
  .L1027:
  .L1025:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_lastTwoSplit
vuna_Vuna_x46_Ir_x46_Cps_x46_lastTwoSplit:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1028:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1029
  lea rax, [rip + rt_zero_ctor]
  jmp .L1030
  .L1029:
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_findRuntimeBinderIdx
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1031
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder
  .L1031:
  cmp qword ptr [rbp-104], 0
  jne .L1033
  .L1031x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1034
  .L1033:
  call rt_trap_impossible
  .L1034:
  .L1032:
  .L1030:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_clauseSplit
vuna_Vuna_x46_Ir_x46_Cps_x46_clauseSplit:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1035:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1036
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_lastTwoSplit
  .L1036:
  cmp qword ptr [rbp-40], 1
  jne .L1038
  .L1036x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_contIndexInSig
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1040
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L1042
  mov rdi, 0
  mov rsi, 0
  mov rdx, [rbp-72]
  mov rcx, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_findRuntimeBinderIdx
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1044
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder
  .L1044:
  cmp qword ptr [rbp-112], 0
  jne .L1046
  .L1044x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_lastTwoSplit
  .L1046:
  call rt_trap_impossible
  .L1047:
  .L1045:
  jmp .L1043
  .L1042:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_lastTwoSplit
  .L1043:
  jmp .L1041
  .L1040:
  cmp qword ptr [rbp-64], 0
  jne .L1048
  .L1040x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_lastTwoSplit
  .L1048:
  call rt_trap_impossible
  .L1049:
  .L1041:
  jmp .L1039
  .L1038:
  call rt_trap_impossible
  .L1039:
  .L1037:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParams
vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParams:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1050:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_clauseSplit
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1051
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1052
  .L1051:
  cmp qword ptr [rbp-40], 0
  jne .L1053
  .L1051x:
  mov rax, 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy
  .L1053:
  call rt_trap_impossible
  .L1054:
  .L1052:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_fuelOf
vuna_Vuna_x46_Ir_x46_Cps_x46_fuelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  .p2align 4
  .L1055:
  mov rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_clauseGlobals
vuna_Vuna_x46_Ir_x46_Cps_x46_clauseGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1056:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_fuelOf
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_le_int
  test rax, rax
  je .L1057
  lea rax, [rip + rt_zero_ctor]
  jmp .L1058
  .L1057:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1059
  lea rax, [rip + rt_zero_ctor]
  jmp .L1060
  .L1059:
  cmp qword ptr [rbp-56], 1
  jne .L1061
  .L1059x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1063
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseGlobal
  test rax, rax
  je .L1065
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_clauseArityOf
  mov qword ptr [rbp-104], rax
  mov rax, 2
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_ge_int
  jmp .L1066
  .L1065:
  mov rax, 0
  .L1066:
  test rax, rax
  je .L1067
  .L1066x:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_clauseGlobals
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1068
  .L1067:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  jmp .L1056
  .L1068:
  jmp .L1064
  .L1063:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L1069
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isClauseGlobal
  test rax, rax
  je .L1071
  mov rdi, [rbp-16]
  mov rsi, [rbp-192]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_clauseArityOf
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-216], rax
  mov rax, 2
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_ge_int
  jmp .L1072
  .L1071:
  mov rax, 0
  .L1072:
  test rax, rax
  je .L1073
  .L1072x:
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_clauseGlobals
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L1074
  .L1073:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  jmp .L1056
  .L1074:
  jmp .L1070
  .L1069:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  jmp .L1056
  .L1070:
  .L1064:
  jmp .L1062
  .L1061:
  call rt_trap_impossible
  .L1062:
  .L1060:
  .L1058:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1120
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1075:
  test rbx, rbx
  jg .L1076
  .L1075x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1077
  .L1076:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 14
  jne .L1078
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1080
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isHandleCombinator
  test rax, rax
  je .L1082
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_clauseGlobals
  jmp .L1083
  .L1082:
  lea rax, [rip + rt_zero_ctor]
  .L1083:
  jmp .L1081
  .L1080:
  lea rax, [rip + rt_zero_ctor]
  .L1081:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1078:
  cmp qword ptr [rbp-48], 2
  jne .L1084
  .L1078x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList
  .L1084:
  cmp qword ptr [rbp-48], 3
  jne .L1086
  .L1084x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  jmp .L1075
  .L1086:
  cmp qword ptr [rbp-48], 4
  jne .L1088
  .L1086x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsFields
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1088:
  cmp qword ptr [rbp-48], 6
  jne .L1090
  .L1088x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, [rbp-424]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList
  .L1090:
  cmp qword ptr [rbp-48], 7
  jne .L1092
  .L1090x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-32], rax
  jmp .L1075
  .L1092:
  cmp qword ptr [rbp-48], 12
  jne .L1094
  .L1092x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov rdx, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, [rbp-528]
  mov rdx, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1094:
  cmp qword ptr [rbp-48], 13
  jne .L1096
  .L1094x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-568]
  mov qword ptr [rbp-32], rax
  jmp .L1075
  .L1096:
  cmp qword ptr [rbp-48], 16
  jne .L1098
  .L1096x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, [rbp-608]
  mov rdx, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, [rbp-640]
  mov rdx, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, [rbp-672]
  mov rdx, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1098:
  cmp qword ptr [rbp-48], 17
  jne .L1100
  .L1098x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-736], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rsi, [rbp-744]
  mov rdx, rax
  mov qword ptr [rbp-752], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-768], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-776]
  mov rdx, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAlts
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1100:
  cmp qword ptr [rbp-48], 18
  jne .L1102
  .L1100x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-840], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, [rbp-848]
  mov rdx, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, [rbp-880]
  mov rdx, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAltM
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-904], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, [rbp-912]
  mov rdx, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAltM
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-936], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rsi, [rbp-944]
  mov rdx, rax
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAltM
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, rax
  mov qword ptr [rbp-968], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1102:
  cmp qword ptr [rbp-48], 19
  jne .L1104
  .L1102x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rsi, [rbp-1000]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList
  .L1104:
  cmp qword ptr [rbp-48], 20
  jne .L1106
  .L1104x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-32], rax
  jmp .L1075
  .L1106:
  cmp qword ptr [rbp-48], 0
  jne .L1108
  .L1106x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1109
  .L1108:
  cmp qword ptr [rbp-48], 1
  jne .L1110
  .L1108x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1111
  .L1110:
  cmp qword ptr [rbp-48], 5
  jne .L1112
  .L1110x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1113
  .L1112:
  cmp qword ptr [rbp-48], 8
  jne .L1114
  .L1112x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1115
  .L1114:
  cmp qword ptr [rbp-48], 9
  jne .L1116
  .L1114x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1117
  .L1116:
  cmp qword ptr [rbp-48], 10
  jne .L1118
  .L1116x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1119
  .L1118:
  cmp qword ptr [rbp-48], 11
  jne .L1120
  .L1118x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1121
  .L1120:
  cmp qword ptr [rbp-48], 15
  jne .L1122
  .L1120x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1123
  .L1122:
  call rt_trap_impossible
  .L1123:
  .L1121:
  .L1119:
  .L1117:
  .L1115:
  .L1113:
  .L1111:
  .L1109:
  .L1107:
  .L1105:
  .L1103:
  .L1101:
  .L1099:
  .L1097:
  .L1095:
  .L1093:
  .L1091:
  .L1089:
  .L1087:
  .L1085:
  .L1079:
  .L1077:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1124:
  test rbx, rbx
  jg .L1125
  .L1124x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1126
  .L1125:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1127
  lea rax, [rip + rt_zero_ctor]
  jmp .L1128
  .L1127:
  cmp qword ptr [rbp-48], 1
  jne .L1129
  .L1127x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsList
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1129:
  call rt_trap_impossible
  .L1130:
  .L1128:
  .L1126:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsFields
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1131:
  test rbx, rbx
  jg .L1132
  .L1131x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1133
  .L1132:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1134
  lea rax, [rip + rt_zero_ctor]
  jmp .L1135
  .L1134:
  cmp qword ptr [rbp-48], 1
  jne .L1136
  .L1134x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsFields
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1136:
  call rt_trap_impossible
  .L1137:
  .L1135:
  .L1133:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1138:
  test rbx, rbx
  jg .L1139
  .L1138x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1140
  .L1139:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1141
  lea rax, [rip + rt_zero_ctor]
  jmp .L1142
  .L1141:
  cmp qword ptr [rbp-48], 1
  jne .L1143
  .L1141x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAlts
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1143:
  call rt_trap_impossible
  .L1144:
  .L1142:
  .L1140:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobalsAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1145:
  mov rax, [rbp-24]
  test rax, rax
  jg .L1146
  lea rax, [rip + rt_zero_ctor]
  jmp .L1147
  .L1146:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1148
  lea rax, [rip + rt_zero_ctor]
  jmp .L1149
  .L1148:
  cmp qword ptr [rbp-48], 1
  jne .L1150
  .L1148x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  .L1150:
  call rt_trap_impossible
  .L1151:
  .L1149:
  .L1147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefsGo
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1152:
  test rbx, rbx
  jg .L1153
  .L1152x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1154
  .L1153:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1155
  lea rax, [rip + rt_zero_ctor]
  jmp .L1156
  .L1155:
  cmp qword ptr [rbp-48], 1
  jne .L1157
  .L1155x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBodyOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandlerGlobals
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefsGo
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1157:
  call rt_trap_impossible
  .L1158:
  .L1156:
  .L1154:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefs
vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1159:
  mov rdi, 100000
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_handlerTables
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefsGo
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_memName
vuna_Vuna_x46_Ir_x46_Cps_x46_memName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1160:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1161
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call rt_str_eq
  test rax, rax
  je .L1163
  mov rax, 1
  jmp .L1164
  .L1163:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1160
  .L1164:
  jmp .L1162
  .L1161:
  cmp qword ptr [rbp-40], 0
  jne .L1165
  .L1161x:
  mov rax, 0
  jmp .L1166
  .L1165:
  call rt_trap_impossible
  .L1166:
  .L1162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_scopedName
vuna_Vuna_x46_Ir_x46_Cps_x46_scopedName:
  lea rax, [rip + .Llit_7]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_scopedDirectName
vuna_Vuna_x46_Ir_x46_Cps_x46_scopedDirectName:
  lea rax, [rip + .Llit_42]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_selfName
vuna_Vuna_x46_Ir_x46_Cps_x46_selfName:
  lea rax, [rip + .Llit_43]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_scopeName
vuna_Vuna_x46_Ir_x46_Cps_x46_scopeName:
  lea rax, [rip + .Llit_44]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cleanupPushName
vuna_Vuna_x46_Ir_x46_Cps_x46_cleanupPushName:
  lea rax, [rip + .Llit_45]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cleanupPopName
vuna_Vuna_x46_Ir_x46_Cps_x46_cleanupPopName:
  lea rax, [rip + .Llit_46]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2016
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1167:
  test rbx, rbx
  jg .L1168
  .L1167x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1169
  .L1168:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 14
  jne .L1170
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1172
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopedName]
  call rt_str_eq
  test rax, rax
  je .L1174
  mov rax, 1
  jmp .L1175x
  .L1174:
  mov rdi, [rbp-160]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopedDirectName]
  call rt_str_eq
  .L1175:
  test rax, rax
  je .L1176
  .L1175x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L1177
  .L1176:
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_selfName]
  call rt_str_eq
  test rax, rax
  je .L1178
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopeName]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-448], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L1179
  .L1178:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1179:
  .L1177:
  jmp .L1173
  .L1172:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-640], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1173:
  jmp .L1171
  .L1170:
  cmp r12, 6
  jne .L1180
  .L1170x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedList
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  jmp .L1181
  .L1180:
  cmp r12, 2
  jne .L1182
  .L1180x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-768], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-776]
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedList
  mov qword ptr [rbp-800], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L1183
  .L1182:
  cmp r12, 3
  jne .L1184
  .L1182x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-888], rax
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  jmp .L1185
  .L1184:
  cmp r12, 4
  jne .L1186
  .L1184x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-968]
  mov rsi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-1000], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1008]
  mov rsi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, rax
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedFields
  mov qword ptr [rbp-1032], rax
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  jmp .L1187
  .L1186:
  cmp r12, 7
  jne .L1188
  .L1186x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1120]
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L1189
  .L1188:
  cmp r12, 12
  jne .L1190
  .L1188x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1192]
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, rax
  mov qword ptr [rbp-1208], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L1191
  .L1190:
  cmp r12, 13
  jne .L1192
  .L1190x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, rax
  mov qword ptr [rbp-1320], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  jmp .L1193
  .L1192:
  cmp r12, 16
  jne .L1194
  .L1192x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1360], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1368]
  mov rsi, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1400]
  mov rsi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, rax
  mov qword ptr [rbp-1416], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1432]
  mov rsi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, rax
  mov qword ptr [rbp-1448], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  jmp .L1195
  .L1194:
  cmp r12, 17
  jne .L1196
  .L1194x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1472], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1504], rax
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1544]
  mov rsi, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, rax
  mov qword ptr [rbp-1560], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1568], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-1576]
  mov rsi, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, rax
  mov qword ptr [rbp-1592], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAlts
  mov qword ptr [rbp-1600], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1608], 0
  jmp .L1197
  .L1196:
  cmp r12, 18
  jne .L1198
  .L1196x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1632], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1640], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1648], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1672], rax
  mov rdi, [rbp-1656]
  mov rsi, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rdx, rax
  mov qword ptr [rbp-1672], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1696]
  mov rsi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, rax
  mov qword ptr [rbp-1712], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAltM
  mov qword ptr [rbp-1720], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1728]
  mov rsi, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, rax
  mov qword ptr [rbp-1744], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAltM
  mov qword ptr [rbp-1752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1760]
  mov rsi, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, rax
  mov qword ptr [rbp-1776], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAltM
  mov qword ptr [rbp-1784], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1792], 0
  jmp .L1199
  .L1198:
  cmp r12, 19
  jne .L1200
  .L1198x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1808]
  mov rsi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, rax
  mov qword ptr [rbp-1824], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedList
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  jmp .L1201
  .L1200:
  cmp r12, 20
  jne .L1202
  .L1200x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1848], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1856], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1864], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1872], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1912], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1936], rax
  mov rdi, [rbp-1920]
  mov rsi, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rdx, rax
  mov qword ptr [rbp-1936], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-1944], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1952], 0
  jmp .L1203
  .L1202:
  test r12, r12
  jne .L1204
  .L1202x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1205
  .L1204:
  cmp r12, 1
  jne .L1206
  .L1204x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1207
  .L1206:
  cmp r12, 5
  jne .L1208
  .L1206x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1209
  .L1208:
  cmp r12, 8
  jne .L1210
  .L1208x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1211
  .L1210:
  cmp r12, 9
  jne .L1212
  .L1210x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1213
  .L1212:
  cmp r12, 10
  jne .L1214
  .L1212x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1215
  .L1214:
  cmp r12, 11
  jne .L1216
  .L1214x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1217
  .L1216:
  cmp r12, 15
  jne .L1218
  .L1216x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1219
  .L1218:
  call rt_trap_impossible
  .L1219:
  .L1217:
  .L1215:
  .L1213:
  .L1211:
  .L1209:
  .L1207:
  .L1205:
  .L1203:
  .L1201:
  .L1199:
  .L1197:
  .L1195:
  .L1193:
  .L1191:
  .L1189:
  .L1187:
  .L1185:
  .L1183:
  .L1181:
  .L1171:
  .L1169:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedList
vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1220:
  test rbx, rbx
  jg .L1221
  .L1220x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1222
  .L1221:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1223
  lea rax, [rip + rt_zero_ctor]
  jmp .L1224
  .L1223:
  cmp qword ptr [rbp-48], 1
  jne .L1225
  .L1223x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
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
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedList
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1226
  .L1225:
  call rt_trap_impossible
  .L1226:
  .L1224:
  .L1222:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedFields
vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1227:
  test rbx, rbx
  jg .L1228
  .L1227x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1229
  .L1228:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1230
  lea rax, [rip + rt_zero_ctor]
  jmp .L1231
  .L1230:
  cmp qword ptr [rbp-48], 1
  jne .L1232
  .L1230x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedFields
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L1233
  .L1232:
  call rt_trap_impossible
  .L1233:
  .L1231:
  .L1229:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1234:
  test rbx, rbx
  jg .L1235
  .L1234x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1236
  .L1235:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1237
  lea rax, [rip + rt_zero_ctor]
  jmp .L1238
  .L1237:
  cmp qword ptr [rbp-48], 1
  jne .L1239
  .L1237x:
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
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAlts
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L1240
  .L1239:
  call rt_trap_impossible
  .L1240:
  .L1238:
  .L1236:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1241:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1242
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1243
  .L1242:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1244
  lea rax, [rip + rt_zero_ctor]
  jmp .L1245
  .L1244:
  cmp qword ptr [rbp-48], 1
  jne .L1246
  .L1244x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L1247
  .L1246:
  call rt_trap_impossible
  .L1247:
  .L1245:
  .L1243:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlerLam
vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlerLam:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1248:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mResumption
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1249
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1250
  .L1249:
  cmp qword ptr [rbp-48], 1
  jne .L1251
  .L1249x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshTailK
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshR
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L1252
  .L1251:
  call rt_trap_impossible
  .L1252:
  .L1250:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mListH
vuna_Vuna_x46_Ir_x46_Cps_x46_mListH:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1253:
  test rbx, rbx
  jg .L1254
  .L1253x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1255
  .L1254:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1256
  lea rax, [rip + rt_zero_ctor]
  jmp .L1257
  .L1256:
  cmp qword ptr [rbp-40], 1
  jne .L1258
  .L1256x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListH
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1259
  .L1258:
  call rt_trap_impossible
  .L1259:
  .L1257:
  .L1255:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsH
vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsH:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1260:
  test rbx, rbx
  jg .L1261
  .L1260x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1262
  .L1261:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1263
  lea rax, [rip + rt_zero_ctor]
  jmp .L1264
  .L1263:
  cmp qword ptr [rbp-40], 1
  jne .L1265
  .L1263x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsH
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1266
  .L1265:
  call rt_trap_impossible
  .L1266:
  .L1264:
  .L1262:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1376
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1267:
  test rbx, rbx
  jg .L1268
  .L1267x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1269
  .L1268:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 13
  jne .L1270
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlerLam
  .L1270:
  cmp r12, 2
  jne .L1272
  .L1270x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListH
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1273
  .L1272:
  cmp r12, 3
  jne .L1274
  .L1272x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L1275
  .L1274:
  cmp r12, 4
  jne .L1276
  .L1274x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFieldsH
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L1277
  .L1276:
  cmp r12, 6
  jne .L1278
  .L1276x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListH
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L1279
  .L1278:
  cmp r12, 7
  jne .L1280
  .L1278x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-536], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  jmp .L1281
  .L1280:
  cmp r12, 12
  jne .L1282
  .L1280x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L1283
  .L1282:
  cmp r12, 14
  jne .L1284
  .L1282x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-720], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-744], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  mov qword ptr [rbp-760], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-768], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L1285
  .L1284:
  cmp r12, 16
  jne .L1286
  .L1284x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov rsi, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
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
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-872], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  jmp .L1287
  .L1286:
  cmp r12, 17
  jne .L1288
  .L1286x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-960]
  mov rsi, rax
  mov qword ptr [rbp-968], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-976], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-984]
  mov rsi, rax
  mov qword ptr [rbp-992], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAlts
  mov qword ptr [rbp-1000], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L1289
  .L1288:
  cmp r12, 18
  jne .L1290
  .L1288x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1048], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1056]
  mov rsi, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1080], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov rsi, rax
  mov qword ptr [rbp-1096], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAltM
  mov qword ptr [rbp-1104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov rsi, rax
  mov qword ptr [rbp-1120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAltM
  mov qword ptr [rbp-1128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAltM
  mov qword ptr [rbp-1152], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L1291
  .L1290:
  cmp r12, 19
  jne .L1292
  .L1290x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1176]
  mov rsi, rax
  mov qword ptr [rbp-1184], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mListH
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L1293
  .L1292:
  cmp r12, 20
  jne .L1294
  .L1292x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-1296], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1304], 0
  jmp .L1295
  .L1294:
  test r12, r12
  jne .L1296
  .L1294x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1297
  .L1296:
  cmp r12, 1
  jne .L1298
  .L1296x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1299
  .L1298:
  cmp r12, 5
  jne .L1300
  .L1298x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1301
  .L1300:
  cmp r12, 8
  jne .L1302
  .L1300x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1303
  .L1302:
  cmp r12, 9
  jne .L1304
  .L1302x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1305
  .L1304:
  cmp r12, 10
  jne .L1306
  .L1304x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1307
  .L1306:
  cmp r12, 11
  jne .L1308
  .L1306x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1309
  .L1308:
  cmp r12, 15
  jne .L1310
  .L1308x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1311
  .L1310:
  call rt_trap_impossible
  .L1311:
  .L1309:
  .L1307:
  .L1305:
  .L1303:
  .L1301:
  .L1299:
  .L1297:
  .L1295:
  .L1293:
  .L1291:
  .L1289:
  .L1287:
  .L1285:
  .L1283:
  .L1281:
  .L1279:
  .L1277:
  .L1275:
  .L1273:
  .L1271:
  .L1269:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1312:
  test rbx, rbx
  jg .L1313
  .L1312x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1314
  .L1313:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1315
  lea rax, [rip + rt_zero_ctor]
  jmp .L1316
  .L1315:
  cmp qword ptr [rbp-40], 1
  jne .L1317
  .L1315x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAlts
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L1318
  .L1317:
  call rt_trap_impossible
  .L1318:
  .L1316:
  .L1314:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlersAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1319:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1320
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1321
  .L1320:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1322
  lea rax, [rip + rt_zero_ctor]
  jmp .L1323
  .L1322:
  cmp qword ptr [rbp-40], 1
  jne .L1324
  .L1322x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1325
  .L1324:
  call rt_trap_impossible
  .L1325:
  .L1323:
  .L1321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_lastBinderOf
vuna_Vuna_x46_Ir_x46_Cps_x46_lastBinderOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L1326:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1327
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
  jne .L1329
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L1330
  .L1329:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1326
  .L1330:
  jmp .L1328
  .L1327:
  cmp qword ptr [rbp-32], 0
  jne .L1331
  .L1327x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1332
  .L1331:
  call rt_trap_impossible
  .L1332:
  .L1328:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlerFun
vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlerFun:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1333:
  test rbx, rbx
  jg .L1334
  .L1333x:
  mov rax, [rbp-32]
  jmp .L1335
  .L1334:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 13
  jne .L1336
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParams
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1338
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshTailK
  mov qword ptr [rbp-144], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mFreshR
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1340
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, [rbp-328]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCps
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-240]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L1341
  .L1340:
  mov rax, [rbp-128]
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov rdx, [rbp-456]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDetachedExpr
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mScopedCalls
  mov qword ptr [rbp-480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-368]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-496], rdx
  mov rax, [rbp-120]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-568], rax
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-600], rdx
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-616], rdx
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-688], rdx
  mov rax, [rbp-496]
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-664]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-712], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-568]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1341:
  jmp .L1339
  .L1338:
  cmp qword ptr [rbp-96], 0
  jne .L1342
  .L1338x:
  mov rax, [rbp-32]
  jmp .L1343
  .L1342:
  call rt_trap_impossible
  .L1343:
  .L1339:
  jmp .L1337
  .L1336:
  mov rax, [rbp-32]
  .L1337:
  .L1335:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_lamRuntimeArity
vuna_Vuna_x46_Ir_x46_Cps_x46_lamRuntimeArity:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1344:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 13
  jne .L1345
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_lenOf
  .L1345:
  mov rax, [rbp-16]
  .L1346:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isContBinder
vuna_Vuna_x46_Ir_x46_Cps_x46_isContBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1347:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mBNameText
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L1348
  mov rax, 1
  jmp .L1349x
  .L1348:
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  .L1349:
  test rax, rax
  je .L1350
  .L1349x:
  mov rax, 1
  jmp .L1351
  .L1350:
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
  .L1351:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1648
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1352:
  test rbx, rbx
  jg .L1353
  .L1352x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1354
  .L1353:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 14
  jne .L1355
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1357
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isContBinder
  test rax, rax
  je .L1359
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMApplyName]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L1360
  .L1359:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1360:
  jmp .L1358
  .L1357:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-424], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1358:
  jmp .L1356
  .L1355:
  cmp r12, 6
  jne .L1361
  .L1355x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysList
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  jmp .L1362
  .L1361:
  cmp r12, 2
  jne .L1363
  .L1361x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysList
  mov qword ptr [rbp-568], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L1364
  .L1363:
  cmp r12, 3
  jne .L1365
  .L1363x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-648], rax
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-680], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  jmp .L1366
  .L1365:
  cmp r12, 4
  jne .L1367
  .L1365x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysFields
  mov qword ptr [rbp-776], rax
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-808], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  jmp .L1368
  .L1367:
  cmp r12, 7
  jne .L1369
  .L1367x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-856], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-880], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L1370
  .L1369:
  cmp r12, 12
  jne .L1371
  .L1369x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  mov rsi, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-968], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  jmp .L1372
  .L1371:
  cmp r12, 13
  jne .L1373
  .L1371x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov rsi, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1040], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1048], 0
  jmp .L1374
  .L1373:
  cmp r12, 16
  jne .L1375
  .L1373x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov rsi, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1096], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1104]
  mov rsi, rax
  mov qword ptr [rbp-1112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1128]
  mov rsi, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L1376
  .L1375:
  cmp r12, 17
  jne .L1377
  .L1375x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1232]
  mov rsi, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1256]
  mov rsi, rax
  mov qword ptr [rbp-1264], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAlts
  mov qword ptr [rbp-1272], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L1378
  .L1377:
  cmp r12, 18
  jne .L1379
  .L1377x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1328]
  mov rsi, rax
  mov qword ptr [rbp-1336], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1360]
  mov rsi, rax
  mov qword ptr [rbp-1368], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAltM
  mov qword ptr [rbp-1376], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-1384]
  mov rsi, rax
  mov qword ptr [rbp-1392], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAltM
  mov qword ptr [rbp-1400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1408]
  mov rsi, rax
  mov qword ptr [rbp-1416], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAltM
  mov qword ptr [rbp-1424], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  jmp .L1380
  .L1379:
  cmp r12, 19
  jne .L1381
  .L1379x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1448]
  mov rsi, rax
  mov qword ptr [rbp-1456], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysList
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  jmp .L1382
  .L1381:
  cmp r12, 20
  jne .L1383
  .L1381x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1480], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1552]
  mov rsi, rax
  mov qword ptr [rbp-1560], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-1568], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1544]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1576], 0
  jmp .L1384
  .L1383:
  test r12, r12
  jne .L1385
  .L1383x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1386
  .L1385:
  cmp r12, 1
  jne .L1387
  .L1385x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1388
  .L1387:
  cmp r12, 5
  jne .L1389
  .L1387x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1390
  .L1389:
  cmp r12, 8
  jne .L1391
  .L1389x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1392
  .L1391:
  cmp r12, 9
  jne .L1393
  .L1391x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1394
  .L1393:
  cmp r12, 10
  jne .L1395
  .L1393x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1396
  .L1395:
  cmp r12, 11
  jne .L1397
  .L1395x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1398
  .L1397:
  cmp r12, 15
  jne .L1399
  .L1397x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1400
  .L1399:
  call rt_trap_impossible
  .L1400:
  .L1398:
  .L1396:
  .L1394:
  .L1392:
  .L1390:
  .L1388:
  .L1386:
  .L1384:
  .L1382:
  .L1380:
  .L1378:
  .L1376:
  .L1374:
  .L1372:
  .L1370:
  .L1368:
  .L1366:
  .L1364:
  .L1362:
  .L1356:
  .L1354:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysList
vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1401:
  test rbx, rbx
  jg .L1402
  .L1401x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1403
  .L1402:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1404
  lea rax, [rip + rt_zero_ctor]
  jmp .L1405
  .L1404:
  cmp qword ptr [rbp-40], 1
  jne .L1406
  .L1404x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1407
  .L1406:
  call rt_trap_impossible
  .L1407:
  .L1405:
  .L1403:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysFields
vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1408:
  test rbx, rbx
  jg .L1409
  .L1408x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1410
  .L1409:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1411
  lea rax, [rip + rt_zero_ctor]
  jmp .L1412
  .L1411:
  cmp qword ptr [rbp-40], 1
  jne .L1413
  .L1411x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysFields
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1414
  .L1413:
  call rt_trap_impossible
  .L1414:
  .L1412:
  .L1410:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1415:
  test rbx, rbx
  jg .L1416
  .L1415x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1417
  .L1416:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1418
  lea rax, [rip + rt_zero_ctor]
  jmp .L1419
  .L1418:
  cmp qword ptr [rbp-40], 1
  jne .L1420
  .L1418x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAlts
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L1421
  .L1420:
  call rt_trap_impossible
  .L1421:
  .L1419:
  .L1417:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1422:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1423
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1424
  .L1423:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1425
  lea rax, [rip + rt_zero_ctor]
  jmp .L1426
  .L1425:
  cmp qword ptr [rbp-40], 1
  jne .L1427
  .L1425x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1428
  .L1427:
  call rt_trap_impossible
  .L1428:
  .L1426:
  .L1424:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-416], 0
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
  .L1429:
  test rbx, rbx
  jg .L1430
  .L1429x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1431
  .L1430:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 15
  jne .L1432
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1433
  .L1432:
  cmp r12, 11
  jne .L1434
  .L1432x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1435
  .L1434:
  cmp r12, 10
  jne .L1436
  .L1434x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1437
  .L1436:
  cmp r12, 9
  jne .L1438
  .L1436x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1439
  .L1438:
  cmp r12, 8
  jne .L1440
  .L1438x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1441
  .L1440:
  cmp r12, 5
  jne .L1442
  .L1440x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1443
  .L1442:
  cmp r12, 1
  jne .L1444
  .L1442x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1445
  .L1444:
  test r12, r12
  jne .L1446
  .L1444x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1447
  .L1446:
  cmp r12, 20
  jne .L1448
  .L1446x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-200], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L1449
  .L1448:
  cmp r12, 19
  jne .L1450
  .L1448x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedList
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L1451
  .L1450:
  cmp r12, 18
  jne .L1452
  .L1450x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAltM
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAltM
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAltM
  mov qword ptr [rbp-392], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L1453
  .L1452:
  cmp r12, 17
  jne .L1454
  .L1452x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAlts
  mov qword ptr [rbp-520], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L1455
  .L1454:
  cmp r12, 16
  jne .L1456
  .L1454x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-552], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L1457
  .L1456:
  cmp r12, 14
  jne .L1458
  .L1456x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  cmp qword ptr [rbp-672], 14
  jne .L1460
  mov rdx, [rbp-664]
  mov rax, [rdx+8]
  mov rdx, [rbp-664]
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 5
  jne .L1462
  mov rdx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  cmp qword ptr [rbp-736], 1
  jne .L1464
  mov rdx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-760], rax
  cmp qword ptr [rbp-760], 5
  jne .L1466
  mov rax, [rbp-656]
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 13
  jne .L1468
  mov rdx, [rbp-768]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-768]
  mov rax, [rdx+16]
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+24]
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 1
  jne .L1470
  mov rdx, [rbp-808]
  mov rax, [rdx+8]
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-848], rax
  cmp qword ptr [rbp-848], 0
  jne .L1472
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunName]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1016], rax
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1120]
  mov rsi, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_mDoneCont]
  mov qword ptr [rbp-1160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L1473
  .L1472:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1256]
  mov rsi, rax
  mov qword ptr [rbp-1264], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1473:
  jmp .L1471
  .L1470:
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1320], rax
  call rt_alloc16
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1376]
  mov rsi, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1400]
  mov rsi, rax
  mov qword ptr [rbp-1408], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1416], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1471:
  jmp .L1469
  .L1468:
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1440], rax
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-1496]
  mov rsi, rax
  mov qword ptr [rbp-1504], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1520]
  mov rsi, rax
  mov qword ptr [rbp-1528], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1536], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1469:
  jmp .L1467
  .L1466:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1560], rax
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1608], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1616]
  mov rsi, rax
  mov qword ptr [rbp-1624], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1648], rax
  mov rdi, [rbp-1640]
  mov rsi, rax
  mov qword ptr [rbp-1648], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1656], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1467:
  jmp .L1465
  .L1464:
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1680], rax
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1728], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  mov qword ptr [rbp-1744], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1760]
  mov rsi, rax
  mov qword ptr [rbp-1768], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1776], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1465:
  jmp .L1463
  .L1462:
  call rt_alloc16
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1800], rax
  call rt_alloc16
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1864], rax
  mov rdi, [rbp-1856]
  mov rsi, rax
  mov qword ptr [rbp-1864], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  mov qword ptr [rbp-1888], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1463:
  jmp .L1461
  .L1460:
  call rt_alloc16
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1920], rax
  call rt_alloc16
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1984], rax
  mov rdi, [rbp-1976]
  mov rsi, rax
  mov qword ptr [rbp-1984], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-1992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-2008], rax
  mov rdi, [rbp-2000]
  mov rsi, rax
  mov qword ptr [rbp-2008], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2016], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1461:
  jmp .L1459
  .L1458:
  cmp r12, 12
  jne .L1474
  .L1458x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2032], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2040], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2056], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2072], rax
  mov rdi, [rbp-2064]
  mov rsi, rax
  mov qword ptr [rbp-2072], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2080], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2096], rax
  mov rdi, [rbp-2088]
  mov rsi, rax
  mov qword ptr [rbp-2096], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2112], 0
  jmp .L1475
  .L1474:
  cmp r12, 7
  jne .L1476
  .L1474x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2128], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2160]
  mov rsi, rax
  mov qword ptr [rbp-2168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2184], 0
  jmp .L1477
  .L1476:
  cmp r12, 4
  jne .L1478
  .L1476x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2200], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2256]
  mov rsi, rax
  mov qword ptr [rbp-2264], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedFields
  mov qword ptr [rbp-2272], rax
  call rt_alloc16
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2304], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  jmp .L1479
  .L1478:
  cmp r12, 3
  jne .L1480
  .L1478x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2320], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2328], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2336], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2352], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2360], rax
  mov rdi, [rbp-2352]
  mov rsi, rax
  mov qword ptr [rbp-2360], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2368], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2384], rax
  call rt_alloc16
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2424], 0
  jmp .L1481
  .L1480:
  cmp r12, 2
  jne .L1482
  .L1480x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2432], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2440], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2464], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2480], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2496], rax
  mov rdi, [rbp-2488]
  mov rsi, rax
  mov qword ptr [rbp-2496], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedList
  mov qword ptr [rbp-2504], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2512]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2512], 0
  jmp .L1483
  .L1482:
  cmp r12, 6
  jne .L1484
  .L1482x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2520], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2552], rax
  mov rdi, [rbp-2544]
  mov rsi, rax
  mov qword ptr [rbp-2552], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedList
  mov qword ptr [rbp-2560], rax
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  jmp .L1485
  .L1484:
  cmp r12, 13
  jne .L1486
  .L1484x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2584], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2592], rax
  mov rdi, [rbp-2584]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
  test rax, rax
  je .L1488
  mov rdi, [rbp-2592]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isEffThunkBody
  mov qword ptr [rbp-2600], rax
  mov rdi, rax
  mov qword ptr [rbp-2600], 0
  call vuna_Core_x46_not
  jmp .L1489
  .L1488:
  mov rax, 0
  .L1489:
  test rax, rax
  je .L1490
  .L1489x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2608], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_mNoResumption]
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2640], rax
  mov rdi, [rbp-2608]
  mov rsi, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rcx, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mEffContLambda
  .L1490:
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2656], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2664], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2672], rax
  mov rdi, [rbp-2664]
  mov rsi, rax
  mov qword ptr [rbp-2672], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-2680], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rdx, [rbp-2688]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1491:
  jmp .L1487
  .L1486:
  call rt_trap_impossible
  .L1487:
  .L1485:
  .L1483:
  .L1481:
  .L1479:
  .L1477:
  .L1475:
  .L1459:
  .L1457:
  .L1455:
  .L1453:
  .L1451:
  .L1449:
  .L1447:
  .L1445:
  .L1443:
  .L1441:
  .L1439:
  .L1437:
  .L1435:
  .L1433:
  .L1431:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedList
vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1492:
  test rbx, rbx
  jg .L1493
  .L1492x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1494
  .L1493:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1495
  lea rax, [rip + rt_zero_ctor]
  jmp .L1496
  .L1495:
  cmp qword ptr [rbp-40], 1
  jne .L1497
  .L1495x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1498
  .L1497:
  call rt_trap_impossible
  .L1498:
  .L1496:
  .L1494:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedFields
vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1499:
  test rbx, rbx
  jg .L1500
  .L1499x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1501
  .L1500:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1502
  lea rax, [rip + rt_zero_ctor]
  jmp .L1503
  .L1502:
  cmp qword ptr [rbp-40], 1
  jne .L1504
  .L1502x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedFields
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1505
  .L1504:
  call rt_trap_impossible
  .L1505:
  .L1503:
  .L1501:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1506:
  test rbx, rbx
  jg .L1507
  .L1506x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1508
  .L1507:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1509
  lea rax, [rip + rt_zero_ctor]
  jmp .L1510
  .L1509:
  cmp qword ptr [rbp-40], 1
  jne .L1511
  .L1509x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAlts
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L1512
  .L1511:
  call rt_trap_impossible
  .L1512:
  .L1510:
  .L1508:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1513:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1514
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1515
  .L1514:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1516
  lea rax, [rip + rt_zero_ctor]
  jmp .L1517
  .L1516:
  cmp qword ptr [rbp-40], 1
  jne .L1518
  .L1516x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1519
  .L1518:
  call rt_trap_impossible
  .L1519:
  .L1517:
  .L1515:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef
vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1520:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1521
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfBody
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mMarked
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1522
  .L1521:
  call rt_trap_impossible
  .L1522:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysDef
vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysDef:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1523:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1524
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfBody
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mApplys
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1525
  .L1524:
  call rt_trap_impossible
  .L1525:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_machineCtl
vuna_Vuna_x46_Ir_x46_Cps_x46_machineCtl:
  lea rax, [rip + .Llit_47]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mCleanupDef
vuna_Vuna_x46_Ir_x46_Cps_x46_mCleanupDef:
  push rbp
  mov rbp, rsp
  sub rsp, 1008
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1526:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_cleanupPushName]
  call rt_str_eq
  test rax, rax
  je .L1527
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 13
  jne .L1529
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_lastBinderOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1531
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, 6
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-176], rax
  mov rdi, 7
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-280], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-320]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-400], rdx
  mov rdi, 7
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-280]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-496], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-240]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-512], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-536], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-136]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-552], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-96]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1532
  .L1531:
  cmp qword ptr [rbp-80], 0
  jne .L1533
  .L1531x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1534
  .L1533:
  call rt_trap_impossible
  .L1534:
  .L1532:
  jmp .L1530
  .L1529:
  lea rax, [rip + rt_zero_ctor]
  .L1530:
  jmp .L1528
  .L1527:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_cleanupPopName]
  call rt_str_eq
  test rax, rax
  je .L1535
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 13
  jne .L1537
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-584]
  mov rax, [rdx+16]
  mov rdx, [rbp-584]
  mov rax, [rdx+24]
  mov rax, [rbp-600]
  mov qword ptr [rbp-624], rax
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-664], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-672], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-680], rax
  mov rdi, 6
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-688], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-704], rax
  mov rdi, 7
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-712], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-728], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-808], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-816], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-816]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-832], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-840], rax
  mov rdi, 7
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFixedId
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-848]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mkBinderAt
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-880], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-808]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-920], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-768]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-936], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-960], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-664]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-976], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-624]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1538
  .L1537:
  lea rax, [rip + rt_zero_ctor]
  .L1538:
  jmp .L1536
  .L1535:
  lea rax, [rip + rt_zero_ctor]
  .L1536:
  .L1528:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_machineCtorOf
vuna_Vuna_x46_Ir_x46_Cps_x46_machineCtorOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1539:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1540
  mov rdx, [rbp-24]
  mov rdx, [rdx+8]
  mov rbx, [rdx]
  cmp rbx, 5
  jne .L1542
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1543
  .L1542:
  cmp rbx, 4
  jne .L1544
  .L1542x:
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1545
  .L1544:
  cmp rbx, 3
  jne .L1546
  .L1544x:
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1547
  .L1546:
  cmp rbx, 6
  jne .L1548
  .L1546x:
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1549
  .L1548:
  cmp rbx, 9
  jne .L1550
  .L1548x:
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1551
  .L1550:
  lea rax, [rip + rt_zero_ctor]
  .L1551:
  .L1549:
  .L1547:
  .L1545:
  .L1543:
  jmp .L1541
  .L1540:
  lea rax, [rip + rt_zero_ctor]
  .L1541:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_machineArgsOf
vuna_Vuna_x46_Ir_x46_Cps_x46_machineArgsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1552:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1553
  mov rdx, [rbp-32]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L1555
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1557
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1559
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1561
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1563
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L1565
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1565:
  mov rax, [rbp-24]
  .L1566:
  jmp .L1564
  .L1563:
  mov rax, [rbp-24]
  .L1564:
  jmp .L1562
  .L1561:
  mov rax, [rbp-24]
  .L1562:
  jmp .L1560
  .L1559:
  mov rax, [rbp-24]
  .L1560:
  jmp .L1558
  .L1557:
  mov rax, [rbp-24]
  .L1558:
  jmp .L1556
  .L1555:
  cmp qword ptr [rbp-64], 4
  jne .L1567
  .L1555x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L1569
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L1571
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L1573
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-384]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 1
  jne .L1575
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 1
  jne .L1577
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-448]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L1579
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-480]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 1
  jne .L1581
  mov rdx, [rbp-512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-512]
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 1
  jne .L1583
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov rdx, [rbp-544]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  mov rax, [rbp-568]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1583:
  mov rax, [rbp-24]
  .L1584:
  jmp .L1582
  .L1581:
  mov rax, [rbp-24]
  .L1582:
  jmp .L1580
  .L1579:
  mov rax, [rbp-24]
  .L1580:
  jmp .L1578
  .L1577:
  mov rax, [rbp-24]
  .L1578:
  jmp .L1576
  .L1575:
  mov rax, [rbp-24]
  .L1576:
  jmp .L1574
  .L1573:
  mov rax, [rbp-24]
  .L1574:
  jmp .L1572
  .L1571:
  mov rax, [rbp-24]
  .L1572:
  jmp .L1570
  .L1569:
  mov rax, [rbp-24]
  .L1570:
  jmp .L1568
  .L1567:
  mov rax, [rbp-24]
  .L1568:
  .L1556:
  jmp .L1554
  .L1553:
  mov rax, [rbp-24]
  .L1554:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1585:
  test rbx, rbx
  jg .L1586
  .L1585x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1587
  .L1586:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 6
  jne .L1588
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_machineCtorOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1590
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_59]
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_machineArgsOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L1591
  .L1590:
  cmp qword ptr [rbp-72], 0
  jne .L1592
  .L1590x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L1594
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 8
  jne .L1596
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L1598
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1600
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L1601
  .L1600:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-360], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1601:
  jmp .L1599
  .L1598:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1599:
  jmp .L1597
  .L1596:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1597:
  jmp .L1595
  .L1594:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-480], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1595:
  jmp .L1593
  .L1592:
  call rt_trap_impossible
  .L1593:
  .L1591:
  jmp .L1589
  .L1588:
  cmp r12, 14
  jne .L1602
  .L1588x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_flattenApp
  mov qword ptr [rbp-544], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 5
  jne .L1604
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_machineCtorOf
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 1
  jne .L1606
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-616], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  mov qword ptr [rbp-624], rax
  lea rax, [rip + .Llit_59]
  mov rsi, rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  call rt_str_concat
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  call rt_str_concat
  mov qword ptr [rbp-624], rax
  mov qword ptr [rbp-632], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_machineArgsOf
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-664], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  jmp .L1607
  .L1606:
  cmp qword ptr [rbp-600], 0
  jne .L1608
  .L1606x:
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 1
  jne .L1610
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 8
  jne .L1612
  mov rax, [rbp-560]
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-728], rax
  cmp qword ptr [rbp-728], 1
  jne .L1614
  mov rdx, [rbp-720]
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-760], rax
  cmp qword ptr [rbp-760], 0
  jne .L1616
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-872], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  jmp .L1617
  .L1616:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap
  .L1617:
  jmp .L1615
  .L1614:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-936]
  mov rsi, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-928]
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap
  .L1615:
  jmp .L1613
  .L1612:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-968]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap
  .L1613:
  jmp .L1611
  .L1610:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1008], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  mov rsi, rax
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1008]
  mov rsi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap
  .L1611:
  jmp .L1609
  .L1608:
  call rt_trap_impossible
  .L1609:
  .L1607:
  jmp .L1605
  .L1604:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1056]
  mov rsi, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1048]
  mov rsi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap
  .L1605:
  jmp .L1603
  .L1602:
  cmp r12, 2
  jne .L1618
  .L1602x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1144]
  mov rsi, rax
  mov qword ptr [rbp-1152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-1160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  jmp .L1619
  .L1618:
  cmp r12, 3
  jne .L1620
  .L1618x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1240], rax
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L1621
  .L1620:
  cmp r12, 4
  jne .L1622
  .L1620x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1320]
  mov rsi, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1352]
  mov rsi, rax
  mov qword ptr [rbp-1360], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsFields
  mov qword ptr [rbp-1368], rax
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  jmp .L1623
  .L1622:
  cmp r12, 7
  jne .L1624
  .L1622x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1456]
  mov rsi, rax
  mov qword ptr [rbp-1464], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1472], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L1625
  .L1624:
  cmp r12, 12
  jne .L1626
  .L1624x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1520]
  mov rsi, rax
  mov qword ptr [rbp-1528], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1544]
  mov rsi, rax
  mov qword ptr [rbp-1552], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1560], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  jmp .L1627
  .L1626:
  cmp r12, 13
  jne .L1628
  .L1626x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1608], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1616]
  mov rsi, rax
  mov qword ptr [rbp-1624], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1632], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1640], 0
  jmp .L1629
  .L1628:
  cmp r12, 16
  jne .L1630
  .L1628x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1664], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1672]
  mov rsi, rax
  mov qword ptr [rbp-1680], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1696]
  mov rsi, rax
  mov qword ptr [rbp-1704], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1712], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-1720]
  mov rsi, rax
  mov qword ptr [rbp-1728], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  jmp .L1631
  .L1630:
  cmp r12, 17
  jne .L1632
  .L1630x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1752], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1768], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1784], rax
  call rt_alloc16
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1824]
  mov rsi, rax
  mov qword ptr [rbp-1832], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1840], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1848]
  mov rsi, rax
  mov qword ptr [rbp-1856], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAlts
  mov qword ptr [rbp-1864], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  jmp .L1633
  .L1632:
  cmp r12, 18
  jne .L1634
  .L1632x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1888], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1896], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1904], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1912], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1920]
  mov rsi, rax
  mov qword ptr [rbp-1928], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, [rbp-1952]
  mov rsi, rax
  mov qword ptr [rbp-1960], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAltM
  mov qword ptr [rbp-1968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1984], rax
  mov rdi, [rbp-1976]
  mov rsi, rax
  mov qword ptr [rbp-1984], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAltM
  mov qword ptr [rbp-1992], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-2008], rax
  mov rdi, [rbp-2000]
  mov rsi, rax
  mov qword ptr [rbp-2008], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAltM
  mov qword ptr [rbp-2016], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  jmp .L1635
  .L1634:
  cmp r12, 19
  jne .L1636
  .L1634x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2032], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2048], rax
  mov rdi, [rbp-2040]
  mov rsi, rax
  mov qword ptr [rbp-2048], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2064], 0
  jmp .L1637
  .L1636:
  cmp r12, 20
  jne .L1638
  .L1636x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2080], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2088], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2096], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-2144]
  mov rsi, rax
  mov qword ptr [rbp-2152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-2160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2136]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  jmp .L1639
  .L1638:
  test r12, r12
  jne .L1640
  .L1638x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1641
  .L1640:
  cmp r12, 1
  jne .L1642
  .L1640x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1643
  .L1642:
  cmp r12, 5
  jne .L1644
  .L1642x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1645
  .L1644:
  cmp r12, 8
  jne .L1646
  .L1644x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1647
  .L1646:
  cmp r12, 9
  jne .L1648
  .L1646x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1649
  .L1648:
  cmp r12, 10
  jne .L1650
  .L1648x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1651
  .L1650:
  cmp r12, 11
  jne .L1652
  .L1650x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1653
  .L1652:
  cmp r12, 15
  jne .L1654
  .L1652x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1655
  .L1654:
  call rt_trap_impossible
  .L1655:
  .L1653:
  .L1651:
  .L1649:
  .L1647:
  .L1645:
  .L1643:
  .L1641:
  .L1639:
  .L1637:
  .L1635:
  .L1633:
  .L1631:
  .L1629:
  .L1627:
  .L1625:
  .L1623:
  .L1621:
  .L1619:
  .L1603:
  .L1589:
  .L1587:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1656:
  test rbx, rbx
  jg .L1657
  .L1656x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1658
  .L1657:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1659
  lea rax, [rip + rt_zero_ctor]
  jmp .L1660
  .L1659:
  cmp qword ptr [rbp-40], 1
  jne .L1661
  .L1659x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1662
  .L1661:
  call rt_trap_impossible
  .L1662:
  .L1660:
  .L1658:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsFields
vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1663:
  test rbx, rbx
  jg .L1664
  .L1663x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1665
  .L1664:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1666
  lea rax, [rip + rt_zero_ctor]
  jmp .L1667
  .L1666:
  cmp qword ptr [rbp-40], 1
  jne .L1668
  .L1666x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsFields
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1669
  .L1668:
  call rt_trap_impossible
  .L1669:
  .L1667:
  .L1665:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1670:
  test rbx, rbx
  jg .L1671
  .L1670x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1672
  .L1671:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1673
  lea rax, [rip + rt_zero_ctor]
  jmp .L1674
  .L1673:
  cmp qword ptr [rbp-40], 1
  jne .L1675
  .L1673x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAlts
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L1676
  .L1675:
  call rt_trap_impossible
  .L1676:
  .L1674:
  .L1672:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1677:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1678
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1679
  .L1678:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1680
  lea rax, [rip + rt_zero_ctor]
  jmp .L1681
  .L1680:
  cmp qword ptr [rbp-40], 1
  jne .L1682
  .L1680x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1683
  .L1682:
  call rt_trap_impossible
  .L1683:
  .L1681:
  .L1679:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap
vuna_Vuna_x46_Ir_x46_Cps_x46_foldAppMap:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1684:
  test rbx, rbx
  jg .L1685
  .L1684x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1686
  .L1685:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1687
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1688
  .L1687:
  cmp qword ptr [rbp-48], 1
  jne .L1689
  .L1687x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov rbx, rax
  jmp .L1684
  .L1689:
  call rt_trap_impossible
  .L1690:
  .L1688:
  .L1686:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal
vuna_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal:
  lea rax, [rip + .Llit_60]
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_machineSeedRoots
vuna_Vuna_x46_Ir_x46_Cps_x46_machineSeedRoots:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runDetachedName]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_addDepOnce
vuna_Vuna_x46_Ir_x46_Cps_x46_addDepOnce:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1691:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_memName
  test rax, rax
  je .L1692
  mov rax, [rbp-24]
  jmp .L1693
  .L1692:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1693:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDef
vuna_Vuna_x46_Ir_x46_Cps_x46_mDef:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1694:
  test rbx, rbx
  jg .L1695
  .L1694x:
  mov rax, [rbp-32]
  jmp .L1696
  .L1695:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1697
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov r14, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-40]
  mov r13, [rdx+48]
  mov rdx, [rbp-40]
  mov r12, [rdx+56]
  mov rdx, [rbp-40]
  mov rax, [rdx+64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_memName
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mCleanupDef
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1699
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L1700
  .L1699:
  cmp qword ptr [rbp-136], 0
  jne .L1701
  .L1699x:
  mov rax, [rbp-120]
  test rax, rax
  je .L1703
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlerFun
  jmp .L1704
  .L1703:
  mov rax, [rbp-88]
  .L1704:
  jmp .L1702
  .L1701:
  call rt_trap_impossible
  .L1702:
  .L1700:
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  test rax, rax
  je .L1705
  mov rax, r14
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_lamRuntimeArity
  jmp .L1706
  .L1705:
  mov rax, r14
  .L1706:
  mov qword ptr [rbp-200], rax
  cmp rax, r14
  jne .L1707
  mov rax, [rbp-80]
  jmp .L1708
  .L1707:
  lea rax, [rip + rt_zero_ctor]
  .L1708:
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mHandlers
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSyms
  mov qword ptr [rbp-248], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runDetachedName]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L1709
  mov rdi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runDetachedName]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_addDepOnce
  jmp .L1710
  .L1709:
  mov rax, [rbp-72]
  .L1710:
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-56]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runPureName]
  call rt_str_eq
  test rax, rax
  je .L1711
  mov rax, 1
  jmp .L1712x
  .L1711:
  mov rdi, [rbp-56]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runEffName]
  call rt_str_eq
  .L1712:
  test rax, rax
  je .L1713
  .L1712x:
  mov rax, 1
  jmp .L1714x
  .L1713:
  mov rdi, [rbp-56]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runMainName]
  call rt_str_eq
  .L1714:
  test rax, rax
  je .L1715
  .L1714x:
  mov rdi, [rbp-56]
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mTrampolineBody
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 0
  jne .L1717
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], r13
  mov qword ptr [rbp-336], r12
  mov rax, [rbp-112]
  mov qword ptr [rbp-344], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rax, r13
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, r12
  mov rdx, [rbp-352]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1718
  .L1717:
  cmp qword ptr [rbp-272], 1
  jne .L1719
  .L1717x:
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-400], rax
  mov qword ptr [rbp-408], r13
  mov qword ptr [rbp-416], r12
  mov rax, [rbp-112]
  mov qword ptr [rbp-424], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+40], rax
  mov rax, r13
  mov rdx, [rbp-432]
  mov qword ptr [rdx+48], rax
  mov rax, r12
  mov rdx, [rbp-432]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1720
  .L1719:
  call rt_trap_impossible
  .L1720:
  .L1718:
  jmp .L1716
  .L1715:
  mov rax, [rbp-56]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-480], r13
  mov qword ptr [rbp-488], r12
  mov rax, [rbp-112]
  mov qword ptr [rbp-496], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+40], rax
  mov rax, r13
  mov rdx, [rbp-504]
  mov qword ptr [rdx+48], rax
  mov rax, r12
  mov rdx, [rbp-504]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  .L1716:
  jmp .L1698
  .L1697:
  call rt_trap_impossible
  .L1698:
  .L1696:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mDefs
vuna_Vuna_x46_Ir_x46_Cps_x46_mDefs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1721:
  test rbx, rbx
  jg .L1722
  .L1721x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1723
  .L1722:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1724
  lea rax, [rip + rt_zero_ctor]
  jmp .L1725
  .L1724:
  cmp qword ptr [rbp-48], 1
  jne .L1726
  .L1724x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDef
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDefs
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1727
  .L1726:
  call rt_trap_impossible
  .L1727:
  .L1725:
  .L1723:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_isMachineProtocolName
vuna_Vuna_x46_Ir_x46_Cps_x46_isMachineProtocolName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1728:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1729
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1730
  .L1729:
  cmp qword ptr [rbp-32], 1
  jne .L1731
  .L1729x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1732
  .L1731:
  call rt_trap_impossible
  .L1732:
  .L1730:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1733:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 20
  jne .L1734
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1734:
  cmp qword ptr [rbp-32], 19
  jne .L1736
  .L1734x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachine
  .L1736:
  cmp qword ptr [rbp-32], 18
  jne .L1738
  .L1736x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1740
  mov rax, 1
  jmp .L1741
  .L1740:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAltM
  test rax, rax
  je .L1742
  mov rax, 1
  jmp .L1743
  .L1742:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAltM
  test rax, rax
  je .L1744
  mov rax, 1
  jmp .L1745
  .L1744:
  mov rdi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAltM
  .L1745:
  .L1743:
  .L1741:
  jmp .L1739
  .L1738:
  cmp qword ptr [rbp-32], 17
  jne .L1746
  .L1738x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1748
  mov rax, 1
  jmp .L1749
  .L1748:
  mov rdi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAlts
  .L1749:
  jmp .L1747
  .L1746:
  cmp qword ptr [rbp-32], 16
  jne .L1750
  .L1746x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1752
  mov rax, 1
  jmp .L1753
  .L1752:
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1754
  mov rax, 1
  jmp .L1755
  .L1754:
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1755:
  .L1753:
  jmp .L1751
  .L1750:
  cmp qword ptr [rbp-32], 14
  jne .L1756
  .L1750x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1758
  mov rax, 1
  jmp .L1759
  .L1758:
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1759:
  jmp .L1757
  .L1756:
  cmp qword ptr [rbp-32], 13
  jne .L1760
  .L1756x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1760:
  cmp qword ptr [rbp-32], 12
  jne .L1762
  .L1760x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1764
  mov rax, 1
  jmp .L1765
  .L1764:
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1765:
  jmp .L1763
  .L1762:
  cmp qword ptr [rbp-32], 7
  jne .L1766
  .L1762x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1766:
  cmp qword ptr [rbp-32], 4
  jne .L1768
  .L1766x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1770
  mov rax, 1
  jmp .L1771
  .L1770:
  mov rdi, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineFields
  .L1771:
  jmp .L1769
  .L1768:
  cmp qword ptr [rbp-32], 3
  jne .L1772
  .L1768x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-312]
  mov qword ptr [rbp-16], rax
  jmp .L1733
  .L1772:
  cmp qword ptr [rbp-32], 2
  jne .L1774
  .L1772x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl]
  call rt_str_eq
  test rax, rax
  je .L1776
  mov rax, 1
  jmp .L1777
  .L1776:
  mov rdi, [rbp-368]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachine
  .L1777:
  jmp .L1775
  .L1774:
  cmp qword ptr [rbp-32], 6
  jne .L1778
  .L1774x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isMachineProtocolName
  test rax, rax
  je .L1780
  mov rax, 1
  jmp .L1781
  .L1780:
  mov rdi, [rbp-384]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachine
  .L1781:
  jmp .L1779
  .L1778:
  cmp qword ptr [rbp-32], 5
  jne .L1782
  .L1778x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_isMachineProtocolName
  .L1782:
  cmp qword ptr [rbp-32], 1
  jne .L1784
  .L1782x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_isCoreHandleCombinator
  test rax, rax
  je .L1786
  mov rax, 1
  jmp .L1787
  .L1786:
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_runThunkName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1787:
  jmp .L1785
  .L1784:
  mov rax, 0
  .L1785:
  .L1783:
  .L1779:
  .L1775:
  .L1773:
  .L1769:
  .L1767:
  .L1763:
  .L1761:
  .L1757:
  .L1751:
  .L1747:
  .L1739:
  .L1737:
  .L1735:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachine
vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachine:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1788:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1789
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1791
  mov rax, 1
  jmp .L1792
  .L1791:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1788
  .L1792:
  jmp .L1790
  .L1789:
  cmp qword ptr [rbp-32], 0
  jne .L1793
  .L1789x:
  mov rax, 0
  jmp .L1794
  .L1793:
  call rt_trap_impossible
  .L1794:
  .L1790:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineFields
vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineFields:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1795:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1796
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1798
  mov rax, 1
  jmp .L1799
  .L1798:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1795
  .L1799:
  jmp .L1797
  .L1796:
  cmp qword ptr [rbp-32], 0
  jne .L1800
  .L1796x:
  mov rax, 0
  jmp .L1801
  .L1800:
  call rt_trap_impossible
  .L1801:
  .L1797:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAlts
vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1802:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1803
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBodyOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1805
  mov rax, 1
  jmp .L1806
  .L1805:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1802
  .L1806:
  jmp .L1804
  .L1803:
  cmp qword ptr [rbp-32], 0
  jne .L1807
  .L1803x:
  mov rax, 0
  jmp .L1808
  .L1807:
  call rt_trap_impossible
  .L1808:
  .L1804:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAltM
vuna_Vuna_x46_Ir_x46_Cps_x46_anyMachineAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1809:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1810
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBodyOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  .L1810:
  cmp qword ptr [rbp-32], 0
  jne .L1812
  .L1810x:
  mov rax, 0
  jmp .L1813
  .L1812:
  call rt_trap_impossible
  .L1813:
  .L1811:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_usesMachineLoop
vuna_Vuna_x46_Ir_x46_Cps_x46_usesMachineLoop:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1814:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1815
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1817
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1814
  .L1817:
  cmp qword ptr [rbp-64], 1
  jne .L1819
  .L1817x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mentionsMachine
  test rax, rax
  je .L1821
  mov rax, 1
  jmp .L1822
  .L1821:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1814
  .L1822:
  jmp .L1820
  .L1819:
  call rt_trap_impossible
  .L1820:
  .L1818:
  jmp .L1816
  .L1815:
  cmp qword ptr [rbp-32], 0
  jne .L1823
  .L1815x:
  mov rax, 0
  jmp .L1824
  .L1823:
  call rt_trap_impossible
  .L1824:
  .L1816:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsDef
vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsDef:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1825:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1826
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfBody
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mSteps
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L1828
  mov rdi, [rip + rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_addDepOnce
  jmp .L1829
  .L1828:
  mov rax, [rbp-56]
  .L1829:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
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
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1827
  .L1826:
  call rt_trap_impossible
  .L1827:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runMachineStages_lam1837
vuna_Vuna_x46_Ir_x46_Cps_x46_runMachineStages_lam1837:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1838
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1838:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L1839:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_runMachineStages
vuna_Vuna_x46_Ir_x46_Cps_x46_runMachineStages:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1830:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1831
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
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassBefore
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1833
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L1834
  .L1833:
  cmp qword ptr [rbp-104], 0
  jne .L1835
  .L1833x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Cps_x46_runMachineStages_lam1837]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_PassTable_x46_passSpan
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1840
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L1841
  .L1840:
  cmp qword ptr [rbp-176], 0
  jne .L1842
  .L1840x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_PassTable_x46_checkPassAfter
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L1844
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L1845
  .L1844:
  cmp qword ptr [rbp-224], 0
  jne .L1846
  .L1844x:
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L1848
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1850
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L1851
  .L1850:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-32], rax
  jmp .L1830
  .L1851:
  jmp .L1849
  .L1848:
  cmp qword ptr [rbp-272], 0
  jne .L1852
  .L1848x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-32], rax
  jmp .L1830
  .L1852:
  call rt_trap_impossible
  .L1853:
  .L1849:
  jmp .L1847
  .L1846:
  call rt_trap_impossible
  .L1847:
  .L1845:
  jmp .L1843
  .L1842:
  call rt_trap_impossible
  .L1843:
  .L1841:
  jmp .L1836
  .L1835:
  call rt_trap_impossible
  .L1836:
  .L1834:
  jmp .L1832
  .L1831:
  cmp qword ptr [rbp-48], 0
  jne .L1854
  .L1831x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L1855
  .L1854:
  call rt_trap_impossible
  .L1855:
  .L1832:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefs
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1856:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfDefs
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_transformDefs
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1858
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1858:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1859
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1859:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsFuelOfDefs
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Cps_x46_mDefs
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef
vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1860
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1860:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mApplysDef
vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mApplysDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mApplysDef
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1861
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1861:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mApplysDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mStepsDef
vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mStepsDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_mStepsDef
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1862
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1862:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mStepsDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1863
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1863:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_effCaseToLetDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_annotateDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1857:
  mov rdi, 100000
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_collectHandleOpsDefs
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irCps]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1858]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineHandlers]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1859]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineMark]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1860_1]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineApply]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1861_1]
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
  mov qword ptr [rbp-168], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineSteps]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1862_1]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irTailAnnotate]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1863_1]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsMachine
vuna_Vuna_x46_Ir_x46_Cps_x46_cpsDefsMachine:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1864:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Cps_x46_runMachineStages
.section .note.GNU-stack,"",@progbits
