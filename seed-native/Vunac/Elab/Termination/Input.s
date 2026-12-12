.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 1
  .ascii "#"
.Llit_1:
  .quad 40
  .ascii "Vunac.Elab.Termination.Input.tblOfPairs\000"
.Llit_2:
  .quad 45
  .ascii "Vunac.Elab.Termination.Input.lookupCtorClass\000"
.Llit_3:
  .quad 37
  .ascii "Vunac.Elab.Termination.Input.shapeGo\000"
.Llit_4:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.defShape\000"
.Llit_5:
  .quad 37
  .ascii "Vunac.Elab.Termination.Input.stripGo\000"
.Llit_6:
  .quad 41
  .ascii "Vunac.Elab.Termination.Input.convBinders\000"
.Llit_7:
  .quad 0
  .ascii ""
.Llit_8:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.applyAcc\000"
.Llit_9:
  .quad 37
  .ascii "Vunac.Elab.Termination.Input.nestApp\000"
.Llit_10:
  .quad 46
  .ascii "Vunac.Elab.Termination.Input.recordFieldTable\000"
.Llit_11:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.peelLams\000"
.Llit_12:
  .quad 42
  .ascii "Vunac.Elab.Termination.Input.dictFieldsOf\000"
.Llit_13:
  .quad 42
  .ascii "Vunac.Elab.Termination.Input.dictSymbolOf\000"
.Llit_14:
  .quad 35
  .ascii "Vunac.Elab.Termination.Input.nthAt\000"
.Llit_15:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.teleName\000"
.Llit_16:
  .quad 41
  .ascii "Vunac.Elab.Termination.Input.fieldNameAt\000"
.Llit_17:
  .quad 36
  .ascii "Vunac.Elab.Termination.Input.takeGo\000"
.Llit_18:
  .quad 36
  .ascii "Vunac.Elab.Termination.Input.dropGo\000"
.Llit_19:
  .quad 40
  .ascii "Vunac.Elab.Termination.Input.applyNamed\000"
.Llit_20:
  .quad 39
  .ascii "Vunac.Elab.Termination.Input.appGlobal\000"
.Llit_21:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.convExpr\000"
.Llit_22:
  .quad 36
  .ascii "Vunac.Elab.Termination.Input.convGo\000"
.Llit_23:
  .quad 39
  .ascii "Vunac.Elab.Termination.Input.convGoApp\000"
.Llit_24:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.convLeaf\000"
.Llit_25:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.convArgs\000"
.Llit_26:
  .quad 38
  .ascii "Vunac.Elab.Termination.Input.convAlts\000"
.Llit_27:
  .quad 47
  .ascii "Vunac.Elab.Termination.Input.dictFieldGroupsGo\000"
.Llit_28:
  .quad 43
  .ascii "Vunac.Elab.Termination.Input.groupsOfDefGo\000"
.Llit_29:
  .quad 40
  .ascii "Vunac.Elab.Termination.Input.peelToCase\000"
.Llit_30:
  .quad 40
  .ascii "Vunac.Elab.Termination.Input.appHeadVar\000"
.Llit_31:
  .quad 2
  .ascii "_f"
.Llit_32:
  .quad 40
  .ascii "Vunac.Elab.Termination.Input.parseNatGo\000"
.Llit_33:
  .quad 45
  .ascii "Vunac.Elab.Termination.Input.projectionShape\000"
.Llit_34:
  .quad 45
  .ascii "Vunac.Elab.Termination.Input.projectionTable\000"
.section .text
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictGroupKey
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictGroupKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L5:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName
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
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dictCtorName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L8
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9359
  .L8:
  test rbx, rbx
  jne .L10
  .L8x:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9331
  .L10:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_lam13
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_lam13:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_lam13_1]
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
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_lookupCtorClass
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_lookupCtorClass:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L15
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dictCtorName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L17
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  jmp .L18
  .L17:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L14
  .L18:
  jmp .L16
  .L15:
  cmp qword ptr [rbp-40], 0
  jne .L19
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L20:
  .L16:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_lookupDictClass
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_lookupDictClass:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L21:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapeGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapeGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  .L22:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L23
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  test rax, rax
  je .L25
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L27
  mov rax, r12
  jmp .L28
  .L27:
  mov rax, r12
  add rax, 1
  .L28:
  mov r12, rax
  jmp .L22
  .L25:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L29
  mov rax, rbx
  jmp .L30
  .L29:
  mov rax, rbx
  add rax, 1
  .L30:
  mov rbx, rax
  jmp .L22
  .L23:
  mov qword ptr [rbp-96], r12
  mov qword ptr [rbp-104], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, r12
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  .L24:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapeOfTy
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapeOfTy:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L31:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapeGo
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L32:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L33
  lea rax, [rip + rt_zero_ctor]
  jmp .L34
  .L33:
  cmp rbx, 1
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapeOfTy
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L36
  .L35:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L36:
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripGo:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L38
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 5
  jne .L40
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  call vuna_Core_x46_not
  test rax, rax
  je .L42
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L43
  .L42:
  mov rax, 0
  .L43:
  test rax, rax
  je .L44
  .L43x:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L45
  .L44:
  mov rax, 0
  .L45:
  test rax, rax
  je .L46
  .L45x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  jmp .L47
  .L46:
  mov rax, [rbp-32]
  .L47:
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-32], rax
  jmp .L37
  .L40:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L41:
  jmp .L39
  .L38:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L39:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripLeading
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripLeading:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripGo
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convBinders
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L49:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L50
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
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L52
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L49
  .L52:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convBinders
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-32], 0
  jne .L54
  .L50x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L55
  .L54:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L55:
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_altPattern
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_altPattern:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L57
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L58
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convBinders
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L58:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L59:
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L60
  mov rax, [rbp-24]
  jmp .L61
  .L60:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tagApply
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tagApply:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-120]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nestApp
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nestApp:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L63:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L64
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L63
  .L64:
  cmp qword ptr [rbp-48], 0
  jne .L66
  .L64x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L67
  .L66:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable_lam74
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable_lam74:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L70
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataFields
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L72
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L69
  .L72:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable_lam74]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L70:
  cmp qword ptr [rbp-32], 0
  jne .L75
  .L70x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L76
  .L75:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L76:
  .L71:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelLams
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelLams:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L77:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L78
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L77
  .L78:
  mov rax, [rbp-16]
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldsOf
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldsOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L80:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelLams
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 7
  jne .L81
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L83
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L84
  .L83:
  test rbx, rbx
  jne .L85
  .L83x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L86
  .L85:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-104]
  call rt_trap_case
  .L86:
  .L84:
  jmp .L82
  .L81:
  lea rax, [rip + rt_zero_ctor]
  .L82:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L87:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L88
  lea rax, [rip + rt_zero_ctor]
  jmp .L89
  .L88:
  cmp r12, 1
  jne .L90
  .L88x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelLams
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 7
  jne .L92
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_lookupCtorClass
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L94
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L95
  .L94:
  test rbx, rbx
  jne .L96
  .L94x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L97
  .L96:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-88]
  call rt_trap_case
  .L97:
  .L95:
  jmp .L93
  .L92:
  lea rax, [rip + rt_zero_ctor]
  .L93:
  jmp .L91
  .L90:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  call rt_trap_case
  .L91:
  .L89:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolsOf
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L98:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L99
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L100
  .L99:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L100:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_mapMaybe
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L101:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L102
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L104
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L105
  .L104:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L101
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-40], 0
  jne .L106
  .L102x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L107
  .L106:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L107:
  .L103:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_teleName
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_teleName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L108:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L109
  lea rax, [rip + rt_zero_ctor]
  jmp .L110
  .L109:
  cmp rbx, 1
  jne .L111
  .L109x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L112
  .L111:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L112:
  .L110:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldNameAt
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldNameAt:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  .L113:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L114
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, r13
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L116
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L117
  .L116:
  test rbx, rbx
  jne .L118
  .L116x:
  mov rdi, [rbp-40]
  mov rsi, r13
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_teleName
  .L118:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-112]
  call rt_trap_case
  .L119:
  .L117:
  jmp .L115
  .L114:
  test r12, r12
  jne .L120
  .L114x:
  mov rdi, [rbp-40]
  mov rsi, r13
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_teleName
  .L120:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-88]
  call rt_trap_case
  .L121:
  .L115:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L122:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L123
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L125
  lea rax, [rip + rt_zero_ctor]
  jmp .L126
  .L125:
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
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeGo
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L126:
  jmp .L124
  .L123:
  test rbx, rbx
  jne .L127
  .L123x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L128
  .L127:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L128:
  .L124:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeCount
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeCount:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L129:
  mov rax, [rbp-16]
  test rax, rax
  jg .L130
  lea rax, [rip + rt_zero_ctor]
  jmp .L131
  .L130:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeGo
  .L131:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L132:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L133
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L135
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L136
  .L135:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L132
  .L136:
  jmp .L134
  .L133:
  cmp qword ptr [rbp-40], 0
  jne .L137
  .L133x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L138
  .L137:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L138:
  .L134:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropCount
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropCount:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L139:
  mov rax, [rbp-16]
  test rax, rax
  jg .L140
  mov rax, [rbp-24]
  jmp .L141
  .L140:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropGo
  .L141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L142:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L143
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropCount
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L145
  mov rax, [rbp-176]
  jmp .L146
  .L145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_takeCount
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-264], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropCount
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-280]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nestApp
  .L146:
  jmp .L144
  .L143:
  test rbx, rbx
  jne .L147
  .L143x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-368]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L147:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-80]
  call rt_trap_case
  .L148:
  .L144:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_appGlobal
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_appGlobal:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L149:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 1
  jne .L150
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L152
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L154
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_lookupDictClass
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L156
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L158
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L160
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
  .L160:
  cmp rbx, 1
  jne .L162
  .L160x:
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictGroupKey
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  mov rax, [rbp-128]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-392]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L162:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-296]
  call rt_trap_case
  .L163:
  .L161:
  jmp .L159
  .L158:
  test r12, r12
  jne .L164
  .L158x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
  .L164:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-232]
  call rt_trap_case
  .L165:
  .L159:
  jmp .L157
  .L156:
  test r13, r13
  jne .L166
  .L156x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
  .L166:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-168]
  call rt_trap_case
  .L167:
  .L157:
  jmp .L155
  .L154:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
  .L155:
  jmp .L153
  .L152:
  test r14, r14
  jne .L168
  .L152x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
  .L168:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-104]
  call rt_trap_case
  .L169:
  .L153:
  jmp .L151
  .L150:
  test r15, r15
  jne .L170
  .L150x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyNamed
  .L170:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-80]
  call rt_trap_case
  .L171:
  .L151:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L172:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_NatView_x46_natTermValue
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L173
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L174
  .L173:
  test rbx, rbx
  jne .L175
  .L173x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo
  .L175:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L176:
  .L174:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo:
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L177:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 17
  jne .L178
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L178:
  cmp qword ptr [rbp-48], 16
  jne .L180
  .L178x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L180:
  cmp qword ptr [rbp-48], 15
  jne .L182
  .L180x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L182:
  cmp qword ptr [rbp-48], 14
  jne .L184
  .L182x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L184:
  cmp qword ptr [rbp-48], 13
  jne .L186
  .L184x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L186:
  cmp qword ptr [rbp-48], 18
  jne .L188
  .L186x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L188:
  cmp qword ptr [rbp-48], 12
  jne .L190
  .L188x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L190:
  cmp qword ptr [rbp-48], 11
  jne .L192
  .L190x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L192:
  cmp qword ptr [rbp-48], 10
  jne .L194
  .L192x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L194:
  cmp qword ptr [rbp-48], 9
  jne .L196
  .L194x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L196:
  cmp qword ptr [rbp-48], 8
  jne .L198
  .L196x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L198:
  cmp qword ptr [rbp-48], 7
  jne .L200
  .L198x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L200:
  cmp qword ptr [rbp-48], 4
  jne .L202
  .L200x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L202:
  cmp qword ptr [rbp-48], 3
  jne .L204
  .L202x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L204:
  cmp qword ptr [rbp-48], 2
  jne .L206
  .L204x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L206:
  cmp qword ptr [rbp-48], 1
  jne .L208
  .L206x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L208:
  cmp qword ptr [rbp-48], 0
  jne .L210
  .L208x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L210:
  cmp qword ptr [rbp-48], 5
  jne .L212
  .L210x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L214
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L216
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  jmp .L177
  .L216:
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  mov qword ptr [rbp-520], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo
  mov qword ptr [rbp-576], rax
  mov rax, 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdi, rax
  mov qword ptr [rbp-600], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-608], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-584]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  .L217:
  jmp .L215
  .L214:
  cmp qword ptr [rbp-400], 0
  jne .L218
  .L214x:
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L220
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  jmp .L177
  .L220:
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-688], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rdi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-728], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L221:
  jmp .L219
  .L218:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-400]
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_trap_case
  .L219:
  .L215:
  jmp .L213
  .L212:
  cmp qword ptr [rbp-48], 6
  jne .L222
  .L212x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-744]
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 2
  jne .L224
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_primEraseName]
  call rt_str_eq
  test rax, rax
  je .L226
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L177
  .L226:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGoApp
  .L224:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGoApp
  .L225:
  jmp .L223
  .L222:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L223:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L203:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGoApp
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGoApp:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L228:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 6
  jne .L229
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L231
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo
  .L231:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convGo
  .L229:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
  .L230:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convLeaf:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1520
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L233:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L234
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_appGlobal
  .L234:
  test rbx, rbx
  jne .L236
  .L234x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L236:
  cmp rbx, 7
  jne .L238
  .L236x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convArgs
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tagApply
  .L238:
  cmp rbx, 8
  jne .L240
  .L238x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convArgs
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tagApply
  .L240:
  cmp rbx, 17
  jne .L242
  .L240x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convArgs
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tagApply
  .L242:
  cmp rbx, 10
  jne .L244
  .L242x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, rax
  mov rcx, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldNameAt
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L246
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-400], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L246:
  test r12, r12
  jne .L248
  .L246x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L248:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  call rt_trap_case
  .L249:
  .L247:
  jmp .L245
  .L244:
  cmp rbx, 11
  jne .L250
  .L244x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L250:
  cmp rbx, 9
  jne .L252
  .L250x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convAlts
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdi, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-576], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L252:
  cmp rbx, 15
  jne .L254
  .L252x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-632], rax
  mov rdi, rax
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdi, rax
  mov qword ptr [rbp-672], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-680], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L254:
  cmp rbx, 12
  jne .L256
  .L254x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rbp-736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L256:
  cmp rbx, 18
  jne .L258
  .L256x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L258:
  cmp rbx, 14
  jne .L260
  .L258x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rdi, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L260:
  cmp rbx, 13
  jne .L262
  .L260x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov rdi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rsi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L262:
  cmp rbx, 16
  jne .L264
  .L262x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdi, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L264:
  cmp rbx, 1
  jne .L266
  .L264x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1080], rax
  mov rax, 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rdi, rax
  mov qword ptr [rbp-1104], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L266:
  cmp rbx, 3
  jne .L268
  .L266x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1152], rax
  mov rax, 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rbp-1168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdi, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L268:
  cmp rbx, 4
  jne .L270
  .L268x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1256], rax
  mov rax, 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rbp-1272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  mov rdi, rax
  mov qword ptr [rbp-1280], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rsi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L270:
  cmp rbx, 5
  jne .L272
  .L270x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1360], rax
  mov rax, 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rdi, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rsi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L272:
  cmp rbx, 6
  jne .L274
  .L272x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1456], rax
  mov rax, 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rbp-1472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1480], rax
  mov rdi, rax
  mov qword ptr [rbp-1480], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rsi, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_applyAcc
  .L274:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L275:
  .L273:
  .L271:
  .L269:
  .L267:
  .L265:
  .L263:
  .L261:
  .L259:
  .L257:
  .L255:
  .L253:
  .L251:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convArgs
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L276:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L277
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L279
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L276
  .L279:
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convArgs
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L280:
  jmp .L278
  .L277:
  cmp qword ptr [rbp-40], 0
  jne .L281
  .L277x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L282
  .L281:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L282:
  .L278:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convAlts
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L283:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L284
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_altPattern
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convAlts
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L285
  .L284:
  test rbx, rbx
  jne .L286
  .L284x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L287
  .L286:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L287:
  .L285:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroupsGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroupsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  .L288:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L289
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9349
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L291
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  add rbx, 1
  jmp .L288
  .L291:
  cmp qword ptr [rbp-160], 1
  jne .L293
  .L291x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L295
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  add rbx, 1
  jmp .L288
  .L295:
  cmp qword ptr [rbp-208], 1
  jne .L297
  .L295x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-232], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_nthAt
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L299
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  add rbx, 1
  jmp .L288
  .L299:
  cmp qword ptr [rbp-256], 1
  jne .L301
  .L299x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripLeading
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictGroupKey
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rcx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroupsGo
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L302
  .L301:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, [rbp-256]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call rt_trap_case
  .L302:
  .L300:
  jmp .L298
  .L297:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, [rbp-208]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_trap_case
  .L298:
  .L296:
  jmp .L294
  .L293:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, [rbp-160]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_trap_case
  .L294:
  .L292:
  jmp .L290
  .L289:
  cmp qword ptr [rbp-64], 0
  jne .L303
  .L289x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L304
  .L303:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L304:
  .L290:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroups
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroups:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L305:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroupsGo
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDefGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDefGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L306:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L307
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  cmp r12, 1
  jne .L309
  .L307x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member_x36_s9360
  test rax, rax
  je .L311
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldsOf
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L313
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_stripLeading
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_convExpr
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L314
  .L313:
  cmp rbx, 1
  jne .L315
  .L313x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictFieldGroups
  .L315:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-104]
  call rt_trap_case
  .L316:
  .L314:
  .L312:
  jmp .L310
  .L309:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  call rt_trap_case
  .L310:
  .L308:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L317:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Maybe_x46_fromMaybe
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDefGo
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelToCase
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelToCase:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L318:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L319
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L321
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L323
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  jmp .L324
  .L323:
  lea rax, [rip + rt_zero_ctor]
  .L324:
  jmp .L322
  .L321:
  lea rax, [rip + rt_zero_ctor]
  .L322:
  jmp .L320
  .L319:
  cmp qword ptr [rbp-32], 5
  jne .L325
  .L319x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L318
  .L325:
  lea rax, [rip + rt_zero_ctor]
  .L326:
  .L320:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_appHeadVar
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_appHeadVar:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L327:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L328
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L329
  .L328:
  cmp qword ptr [rbp-32], 6
  jne .L330
  .L328x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-80]
  mov qword ptr [rbp-16], rax
  jmp .L327
  .L330:
  lea rax, [rip + rt_zero_ctor]
  .L331:
  .L329:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldVarPrefix
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldVarPrefix:
  lea rax, [rip + .Llit_31]
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_parseNatGo
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_parseNatGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  .L332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L333
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  cmp rax, 48
  jl .L335
  mov r11, rax
  mov r10, 57
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L336
  .L335:
  mov rax, 0
  .L336:
  test rax, rax
  je .L337
  .L336x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  imul r12, 10
  mov r11, [rbp-56]
  sub r11, 48
  add r12, r11
  add rbx, 1
  jmp .L332
  .L337:
  lea rax, [rip + rt_zero_ctor]
  .L338:
  jmp .L334
  .L333:
  cmp qword ptr [rbp-48], 0
  jne .L339
  .L333x:
  test rbx, rbx
  jne .L341
  lea rax, [rip + rt_zero_ctor]
  jmp .L342
  .L341:
  mov qword ptr [rbp-72], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r12
  mov rax, rdx
  .L342:
  jmp .L340
  .L339:
  lea rdi, [rip + .Llit_32]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L340:
  .L334:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_parseNat
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_parseNat:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L343:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_parseNatGo
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldIndexOfVar
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldIndexOfVar:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L344:
  mov rdi, [rip + rt_caf_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldVarPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L345
  mov rdi, [rip + rt_caf_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldVarPrefix]
  call rt_str_length
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dropGo
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_parseNat
  .L345:
  lea rax, [rip + rt_zero_ctor]
  .L346:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionShape
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionShape:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L347:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L348
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peelToCase
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L350
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_appHeadVar
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L352
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldIndexOfVar
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L354
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltName
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L355
  .L354:
  test rbx, rbx
  jne .L356
  .L354x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L357
  .L356:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-104]
  call rt_trap_case
  .L357:
  .L355:
  jmp .L353
  .L352:
  test r12, r12
  jne .L358
  .L352x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L359
  .L358:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-80]
  call rt_trap_case
  .L359:
  .L353:
  jmp .L351
  .L350:
  test r13, r13
  jne .L360
  .L350x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L361
  .L360:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-48]
  call rt_trap_case
  .L361:
  .L351:
  jmp .L349
  .L348:
  test r14, r14
  jne .L362
  .L348x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L363
  .L362:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-24]
  call rt_trap_case
  .L363:
  .L349:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionTable
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionTable:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L364:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L365
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionShape
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L367
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L364
  .L367:
  cmp qword ptr [rbp-80], 1
  jne .L369
  .L367x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionTable
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L370
  .L369:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, [rbp-80]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L370:
  .L368:
  jmp .L366
  .L365:
  cmp qword ptr [rbp-32], 0
  jne .L371
  .L365x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L372
  .L371:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L372:
  .L366:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf
.globl vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl
vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl
.globl vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_elabTermInput
vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_elabTermInput:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L373:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projectionTable
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolsOf
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_recordFieldTable
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair_1]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair_1]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair_1]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_tblOfPairs
  mov qword ptr [rbp-256], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-272], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef_2]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L374
  mov rsi, [rbp-288]
  mov rdi, [rbp-280]
  mov r11, [rdi]
  call r11
  jmp .L375
  .L374:
  sub rsp, 8
  mov rax, [rbp-288]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-280]
  call rt_apply
  add rsp, 16
  .L375:
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf_1]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-336], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_1]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
