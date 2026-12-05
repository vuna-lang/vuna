.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 18
  .ascii "vuna.codegen.check"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_instSymsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_instSymsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgInsts
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtProjectDecls
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtProjectDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleTopoDecls
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_lam3
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_lam3:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_lam3_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName_1]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedGlobals
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedInsts
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName_1]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedClasses
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L4:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_resolvedParts
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_resolvedParts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_resolvedWarns
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_resolvedWarns:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_resolvedModules
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_resolvedModules:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared_lam10
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared_lam10:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_terminationContext
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared_lam9
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared_lam9:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Derive_x46_expandDerivings
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared_lam10]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L8:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_maybeAddHasFieldInstances
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Records_x46_prepareDeclsWithRecords
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtElabFullWithPrepared_lam9]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_checkDtProgramOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_checkDtProgramOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L11:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Program_x46_checkProgramCodegenOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtCheckScoped_lam13
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtCheckScoped_lam13:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Program_x46_checkProgramCodegenOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtCheckScoped
vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtCheckScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L12:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Dt_x46_Util_x46_dtCheckScoped_lam13]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
.section .note.GNU-stack,"",@progbits
